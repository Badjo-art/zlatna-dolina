# Zlatna dolina

Jednostavna 2D platformerska igra izrađena u Godotu 4 (GDScript). Igrač istražuje dolinu, skače po platformama, skuplja novčiće i izbjegava šiljke i jame. Ima tri života. Svaki pogodak vraća ga na početak, a skupljeni bodovi ostaju. Dolaskom do zastave igrač pobjeđuje; gubitkom sva tri života završava porazom. U razini je 10 novčića, devet vrijedi 10 bodova i jedan 25 bodova (ukupno 115).

## Pokretanje

1. Otvoriti Godot Engine 4.x (projekt je postavljen za 4.3 i novije, GL Compatibility).
2. U Project Manageru odabrati Import, zatim `project.godot`.
3. Pokrenuti projekt tipkom F5. Glavni izbornik je glavna scena.

## Tipke

| Tipka | Funkcija |
| --- | --- |
| A / D ili lijeva / desna strelica | Kretanje |
| Razmak, W ili strelica gore | Skok |
| Esc | Pauziranje / nastavak |
| Tab, Shift+Tab ili strelice gore/dolje | Odabir gumba |
| Enter / razmak | Potvrda odabranog gumba |

## Vlastiti signali

| Signal | Emitira | Sluša i obrada |
| --- | --- | --- |
| `skocio` | `igrac.gd` | `razina.gd` pokreće zvuk skoka. |
| `skupljen(vrijednost)` | `novcic.gd` | `razina.gd` dodaje bodove, osvježava HUD i pokreće zvuk. |
| `pogodak` | `opasnost.gd` | `razina.gd` oduzima život, vraća igrača i provjerava poraz. |
| `dosegnut` | `cilj.gd` | `razina.gd` otvara ekran pobjede. |
| `nastavak` | `izbornik_pauze.gd` | `razina.gd` nastavlja igru. |
| `povratak` | `izbornik_pauze.gd` i `ekran_kraja.gd` | `razina.gd` uklanja pauzu i vraća se na glavni izbornik. |
| `ponovna_igra` | `ekran_kraja.gd` | `razina.gd` ponovno učitava razinu. |

Stanje igre (bodovi, životi, završetak) nalazi se u `razina.gd`. HUD ne izračunava stanje, već ga prikazuje. Zvukovi se reproduciraju kroz `AudioStreamPlayer` čvorove u autoloadu `Zvuk`, neovisno o uklanjanju novčića ili pauziranju stabla scene. Sve scene korisničkog sučelja koriste `ui/tema.tres`.

## Izvori i licencije

- **Grafika**: originalni proceduralno nacrtani pixel-art spriteovi i vektorski oblici, izrađeni za ovaj projekt uz ChatGPT. Grafika se stavlja na raspolaganje pod CC0 1.0 (https://creativecommons.org/publicdomain/zero/1.0/).
- **Zvukovi**: originalni sintetički WAV efekti izrađeni za ovaj projekt uz ChatGPT, bez vanjskih uzoraka; CC0 1.0.
- **Font**: `ui/font.tres` je Godot `SystemFont` resurs koji traži Noto Sans, Segoe UI, Arial ili DejaVu Sans na računalu. Ako nema tih fontova, Godot koristi svoj zadani Noto Sans (SIL Open Font License 1.1, https://openfontlicense.org/; izvor https://github.com/notofonts/latin-greek-cyrillic). Fontovi sustava nisu dio repozitorija i zadržavaju svoje izvorne licencije. Noto Sans, Segoe UI, Arial i DejaVu Sans podržavaju hrvatske znakove č, ć, đ, š i ž.
- **Godot Engine**: MIT, https://godotengine.org/license/.

## Provjera funkcionalnosti

- F5 otvara glavni izbornik; Tab/strelice i Enter upravljaju gumbima.
- Skupljanje običnog novčića daje 10 bodova, posebnog 25.
- Dodir šiljaka ili pad u jamu uklanja jedno srce i vraća igrača na početak.
- Esc pauzira kretanje; nastavak, povratak u izbornik i ponovno igranje uklanjaju pauzu.
- Dolazak do zastave prikazuje pobjedu; treći pogodak prikazuje poraz.
- Pri promjeni veličine prozora HUD ostaje uz rubove vidljivog prostora igre.
