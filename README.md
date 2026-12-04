# Všichni doma a na prášky

Rodinný vánoční web. Celý web je jeden soubor `index.html`. Obrázky jsou v něm vložené, takže stačí ho otevřít v prohlížeči nebo pustit přes GitHub Pages.

## Struktura

- `index.html`: hotový web, tohle se zobrazuje
- `src/p1_head.html`: styly (CSS)
- `src/p2_body.html`: obsah stránky (HTML)
- `src/p3_script.html`: chování (JavaScript)
- `img/`: obrázky (WebP), do stránky se vkládají přes značku `@@IMG:nazev@@`
- `build.sh`: složí `index.html` ze `src/` a `img/`

## Úpravy

Uprav soubory v `src/` a spusť `./build.sh`. Výsledek se zapíše do `index.html`.

## Zveřejnění přes GitHub Pages

V repozitáři otevři Settings → Pages. Jako Source vyber „Deploy from a branch“, větev `main` a složku `/ (root)`, a ulož.
