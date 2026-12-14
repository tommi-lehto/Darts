# Darts-sovellus – suunnitelma

## Tarkoitus
Paras mahdollinen darts-sovellus omaan käyttöön: nopea pistekirjaus taulun vieressä ja
ennen kaikkea **kehityksen seuraaminen** – näkyykö harjoittelu tuloksissa ajan mittaan.

## Tavoitteet
- Nopea pisteiden syöttö (vuoron summa näppäimistöllä TAI tikka kerrallaan taulusta).
- Pelimuodot: X01 (301/501/701, double/master/straight out, legit), Cricket,
  Around the Clock, Bob's 27, botti valittavalla tasolla.
- Checkout-ehdotukset, kumoa, ääneen luettu tulos.
- **Kehitysseuranta:** kaikki pelit tallennetaan; per pelaaja trendikuvaajat
  (3-tikan ka, first 9 ka, checkout-%, Bob's 27 -tulos, Cricket MPR),
  liukuva keskiarvo, vertailu "viim. 30 pv vs. sitä edelliset 30 pv",
  henkilökohtaiset ennätykset ja niiden päivämäärät, 100+/140+/180 -määrät.
- Toimii puhelimessa/tabletissa/koneella, offline, tiedot laitteessa (localStorage),
  vienti/tuonti JSON-varmuuskopiona.

## Ei-tavoitteet
Online-moninpeli, käyttäjätilit, palvelin, kamerapohjainen tunnistus.

## Anti-tavoitteet
Hidas tai sotkuinen syöttö kesken pelin; tilastot, jotka katoavat.

## Lähestymistavat
1. **Yksi HTML-tiedosto (vanilla JS), julkaistu artifaktina** – valittu: ei asennusta, linkki toimii heti, offline-tallennus selaimeen.
2. React + Vite -projekti – raskaampi, ei tuo käyttäjälle lisäarvoa tässä koossa.
3. Natiivisovellus – vaatii kauppajulkaisun, hidas.

## Rakentajalle jätetty
Tarkka ulkoasu (tumma, isot napit), botin heittomalli, kuvaajien toteutus (SVG).
