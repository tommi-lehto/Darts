# Darts

Darts-pistelaskuri ja harjoitussovellus puhelimelle: X01, Cricket, Around the Clock ja Bob's 27, botti tasoilla 1–5, lopetusehdotukset, tilastot kehityksen seurantaan sekä areenatyylinen selostaja.

## Käyttö

Koko sovellus on yksi tiedosto, `index.html`. Avaa se selaimessa tai julkaise repo GitHub Pagesilla (Settings → Pages → Deploy from branch → `main` / root).

Selostajan huudot pitää tarjoilla palvelimelta (esim. GitHub Pages tai `python3 -m http.server`); suoraan tiedostosta (`file://`) avattuna huudot eivät lataudu.

## Tiedostot

- `index.html` – sovellus (HTML, CSS ja JavaScript)
- `bg.jpg` – taustakuva
- `voice/*.mp3` – selostajan huudot. Jokainen tiedosto on useamman mp3-pätkän ketju; `index.html`:n `BIDX`-taulukko kertoo kunkin huudon tiedoston, alkukohdan ja pituuden tavuina.
  - `s.mp3`: pisteet 0–180, game on, game shot, match shot, no score
  - `y.mp3`: "You require" 2–170
  - `l1.mp3`, `l2.mp3`: jäljellä olevat pisteet 171–501
- `docs/` – suunnitteludokumentti

## Porukka (Supabase)

GitHub Pagesissa ajettuna sovellus käyttää Supabasea: pelaajat kirjautuvat sähköpostin kirjautumislinkillä ja liittyvät porukkaan liittymiskoodilla. Porukan jäsenet näkevät kaikkien pelit ja tilastot, mutta muokkaavat ja poistavat vain omiaan.

- Tietokannan taulut ja suojaussäännöt: `docs/supabase.sql` (vaihda liittymiskoodi ja aja Supabasen SQL Editorissa).
- Supabasen Authentication → URL Configuration: Site URL ja Redirect URL on sovelluksen Pages-osoite.
- `vendor/supabase.js` on supabase-js 2.119.2 (UMD), mukana repossa, jotta sovellus ei riipu CDN:stä.

## Tietojen tallennus

Pelaajat, pelit ja asetukset tallentuvat selaimen `localStorage`en. Claude-artifaktina ajettuna ne synkronoituvat lisäksi käyttäjän tietokantaan. Oma äänipaketti ja intromusiikki tallentuvat laitteen IndexedDB:hen.

## Äänet

Selostajan ääni on tehty ElevenLabsin Voice Design -toiminnolla (alkuperäinen, keksitty ääni, ei kenenkään oikean henkilön jäljitelmä).
