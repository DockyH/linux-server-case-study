#!/usr/bin/env bash
# Místní ukázka. Vstupy představují již přečtené údaje z fiktivních odpovědí.
set -u

vyhodnot_web() {
    local port="$1" stav="$2" titulek="$3"
    if [[ "$port" != "8081" ]]; then
        printf '%s' 'jiný port'
    elif [[ "$stav" != "200" ]]; then
        printf '%s' 'neočekávaný stav HTTP'
    elif [[ "$titulek" != "Cvičný web" ]]; then
        printf '%s' 'nesouhlasí titulek'
    else
        printf '%s' 'přijato'
    fi
}

pocet=0
chyby=0

zkouska() {
    local port="$1" stav="$2" titulek="$3" ocekavano="$4" vysledek
    vysledek=$(vyhodnot_web "$port" "$stav" "$titulek")
    pocet=$((pocet + 1))
    printf '%d. %s | HTTP %s | %s → %s\n' "$pocet" "$port" "$stav" "$titulek" "$vysledek"
    if [[ "$vysledek" != "$ocekavano" ]]; then
        printf '   CHYBA. Očekávaný výsledek je „%s“.\n' "$ocekavano" >&2
        chyby=$((chyby + 1))
    fi
}

zkouska 8081 200 'Cvičný web'      'přijato'
zkouska 8081 200 'Výchozí stránka' 'nesouhlasí titulek'
zkouska 80   200 'Cvičný web'      'jiný port'
zkouska 8081 503 'Cvičný web'      'neočekávaný stav HTTP'
zkouska 8081 200 ''                'nesouhlasí titulek'

printf 'Správně vyhodnoceno %d z %d případů.\n' "$((pocet - chyby))" "$pocet"
[[ "$chyby" == 0 ]]
