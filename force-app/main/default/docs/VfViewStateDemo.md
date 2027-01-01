# Visualforce View State & `transient` Demo

Ukázka chování **View State (limit 170 KB)**, klíčového slova **`transient`** a rozdílu mezi **System Mode** a **User Mode** u Visualforce controllerů.

## Soubory
- `force-app/main/default/classes/demos/VfViewStateDemoController.cls`
- `force-app/main/default/pages/VfViewStateDemo.page`

## Jak to otestovat

### 1. Zapnutí View State debuggeru
1. V Salesforce (vpravo nahoře) klikni na ikonu profilu → **Settings**.
2. V levém menu otevři **Advanced User Details** → **Edit**.
3. Zaškrtni:
   - **Development Mode**
   - **Show View State in Development Mode**
4. Klikni na **Save**.

### 2. Otevření stránky
- V Developer Console klikni u `VfViewStateDemo.page` na **Preview**, nebo
- ručně otevři URL `<tvuj-org>/apex/VfViewStateDemo`.

### 3. Co sledovat
1. **Po prvním načtení:**
   - V textu `message` mají oba seznamy (`inState` i `transient`) stejný počet záznamů.
   - Dole na stránce otevři lištu **View State** → sekce **Controller**:
     - `bikesInState` je zde vidět včetně velikosti v bajtech.
     - `bikesTransient` zde vůbec není (je označen jako `transient`).
2. **Klikni na `Postback (otestovat View State)`:**
   - `bikesInState` zůstane naplněný (obnoví se ze skrytého View State pole).
   - `bikesTransient` je `null` (po skončení prvního požadavku se zahodil).
3. **Klikni na `Znovu načíst data`:**
   - Oba seznamy se znovu načtou z databáze, ale `bikesTransient` se na konci požadavku opět nezapíše do View State.

## Shrnutí (PD1)
- **Držet data mezi kliknutími (postback):** běžná proměnná (hlídat limit **170 KB**).
- **Dočasný velký seznam jen pro zobrazení/export:** přidat `transient`.
- **Bezpečnost:** `Custom Controller` a `Controller Extension` bez `with sharing` a `WITH USER_MODE` běží v **System Mode** (na rozdíl od `StandardController`, který běží v **User Mode**).