![Ubuntu Server. Linux a sítě. SSH, Apache a Bash.](portfolio-uvod.jpg)

# Linux a ověření webového serveru z Windows

**Závěrečný projekt Linux Akademie ENGETO · leden 2026**

Ve VirtualBoxu jsem zprovoznila Ubuntu Server, nastavila přihlašování klíčem, oprávnění a Apache s PHP. Na jednom pracovním počítači jsem tak mohla řešit obě strany spojení. Virtuální Linux poskytoval službu, Windows sloužily jako klient.

Po prvním restartu Apache se objevila chyba. Když jsem restart po úpravách zopakovala, terminál už žádnou chybu nehlásil. Potřebovala jsem ještě zjistit, co se na požadovaném portu skutečně zobrazí.

**V prohlížeči na hostitelských Windows se na portu 8081 otevřela stránka dodaná školou.**

[Postup a šest snímků z původní práce](https://www.docky.cz/projekty/linux-server)

## Co jsem ověřovala postupně

1. **Síť.** Ve VirtualBoxu jsem spustila Ubuntu Server 24.04 LTS se síťovým mostem. Z Windows přišly všechny čtyři odpovědi na ping. Tím jsem ověřila síťovou dostupnost stroje. Web mohl být stále mimo provoz.
2. **Přístup.** Nastavila jsem přihlašování přes SSH klíčem. Vyzkoušela jsem obě situace. Bez použití klíče server přihlášení odmítl, s klíčem jsem se dostala do systému. Pro správu jsem používala `sudo`.
3. **Web.** Po chybě restartu jsem znovu prošla nastavení portu a virtuálního hostitele v souborech `ports.conf` a `000-default.conf`. Po úpravě a dalším restartu jsem zkontrolovala, že konfigurace pro port 8081 míří do `/srv`, kam jsem umístila dodanou PHP stránku. Pak následovala kontrola z Windows.

## Co bych dnes při řešení chyby uchovala navíc

Z dochovaných snímků dokážu ukázat chybu i funkční výsledek. Chybí mi ale přesné hlášení z protokolu služby a rozdíl před úpravou a po ní. Příčinu proto nedokážu spolehlivě určit. Dnes bych před další změnou přiložila k záznamu o chybě čas, výsledek kontroly konfigurace a příslušnou část protokolu bez citlivých údajů.

## Co z tohoto postupu využívám při správě webu

U [vydávání vlastního webu](https://github.com/DockyH/DockyH/blob/main/pripady/web.md) také odděluji přenos souborů a kontrolu služby. Úspěšný přenos sám neříká, co se otevře návštěvníkovi.

## Malá zkouška pro čtenáře

Co když na správném portu odpoví Apache stavem 200, ale zobrazí výchozí stránku? V nové ukázce pro portfolio kontroluji port, stav odpovědi i očekávaný název stránky.

V adresáři s [ukázkou v Bashi](overeni.sh) spusťte v Linuxu nebo WSL následující příkaz.

```bash
bash overeni.sh
```

Podmínky splňuje jediná z pěti modelových odpovědí. **Pět úspěšných testů** znamená, že skript správně vyhodnotil i čtyři zamítnuté případy. Změňte v kopii skriptu titulek v prvním volání `zkouska` a skript ohlásí nesoulad.

Ukázka vznikla s pomocí AI pro toto portfolio. Pracuje pouze se smyšlenými hodnotami, na žádný server se nepřipojuje. Původní ověření jsem provedla ručně v terminálu a prohlížeči.

---

[Katalog projektů](https://github.com/DockyH/DockyH/blob/main/katalog.md) · [Hana Dočekalová](https://github.com/DockyH) · [Kontakt](mailto:h.docekalova@docky.cz)
