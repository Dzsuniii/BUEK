# Gréti – személyes, romantikus weboldal

A csomag tartalma:
- `index.html` – a teljes, mobilbarát weboldal.
- `supabase_setup.sql` – az adatbázistábla és a biztonságos beszúrási jogosultság beállítása.

## 1. Válaszmentés beállítása (Supabase)

A GitHub Pages önmagában statikus tárhely, ezért a válaszok mentéséhez kell egy külön adatbázis. Ez a projekt a Supabase-t használja.

1. Hozz létre egy projektet a https://supabase.com oldalon.
2. A projekt SQL Editor részében futtasd le a `supabase_setup.sql` fájl tartalmát.
3. A Supabase Project Settings → API oldalon másold ki a Project URL-t és a `anon` / publishable kulcsot.
4. Az `index.html` alján keresd meg ezt a két sort:
   `const SUPABASE_URL = "IDE_JON_A_SUPABASE_PROJECT_URL";`
   `const SUPABASE_ANON_KEY = "IDE_JON_A_SUPABASE_ANON_KEY";`
5. Cseréld ki a helyőrzőket a saját projekted adataira.

Fontos:
- Csak az `anon` / publishable kulcsot használd a böngészőben. A `service_role` vagy secret kulcsot SOHA ne tedd az oldalba.
- Az SQL csak új válaszok beszúrását engedélyezi anon látogatóknak; nyilvános olvasást, módosítást és törlést nem.
- A válaszokat a Supabase Table Editor → `replies` táblában tudod elolvasni.
- A táblában a beküldés időpontja is mentésre kerül.

## 2. Közzététel GitHub Pages-en

1. GitHubon hozz létre egy új, lehetőleg privát vagy nyilvános repository-t (például `egy-gondolat-neked`).
2. Töltsd fel az `index.html` fájlt a repository gyökerébe.
3. Repository → Settings → Pages.
4. Build and deployment: `Deploy from a branch`.
5. Branch: `main`, folder: `/ (root)`, majd Save.
6. A GitHub néhány perc múlva megadja az oldal címét.

A GitHub Pages weboldala nyilvánosan megnyitható lesz, ezért ne tegyél bele privát adatot. A válaszokat a Supabase tárolja.

## 3. Tesztelés

Mielőtt elküldöd Grétinek:
- Nyisd meg az oldalt telefonon is.
- Próbálj végigmenni minden lépésen.
- Küldj egy tesztválaszt, és ellenőrizd a Supabase `replies` táblában.
- A tesztválaszt töröld a táblából, mielőtt elküldöd a valódi linket.

## Adatvédelem – fontos

A válasz tartalmát a Supabase projekted tárolja. Aki hozzáfér a Supabase-fiókodhoz, az láthatja a válaszokat. Az oldal nem jeleníti meg a beküldött választ a látogatónak, és a publikus adatbázis-szabályok nem engednek anon olvasást. A beküldés előtt az oldalon jelzett módon a látogató tudja, hogy a válaszát elmented.
