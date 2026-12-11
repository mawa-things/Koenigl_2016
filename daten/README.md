# Messdaten lesen

[Zur Sammlung](../README.md) · [Quellen und Prüfungen](../herkunft/README.md)

Die CSV-Dateien verwenden UTF-8, ein Komma als Feldtrenner und einen Punkt als Dezimalzeichen. Leere Felder bedeuten „nicht angegeben“ oder „nicht zutreffend“. Codes, Artikelnummern und Mischungsverhältnisse beim Import als Text behandeln. In beiden Messreihen reicht das Spektrum von 380 bis 780 nm.

## Reflexion an Oberflächen

[proben.csv](reflexion/proben.csv) enthält eine Zeile je Probe. [spektren.csv](reflexion/spektren.csv) enthält je Probe 41 Zeilen im Abstand von 10 nm. Der Schlüssel ist `code`. Die Kombination aus `code` und `wavelength_nm` ist eindeutig.

| Feld | Bedeutung |
| --- | --- |
| `code`, `name_de`, `name_en` | Einheitlicher Probencode aus dem Messkopf und zugehörige Anzeigenamen auf Deutsch und Englisch. Die [Einzeldatei](reflexion/xlsx/) trägt den Code als Dateinamen. |
| `collection`, `group` | `ba` für die Bachelorthesis mit `interior` (51 Innenausbaumaterialien) und `ncs` (18 Farbmuster). `fwpf` für die Studienarbeit mit `paint` (25 Anstriche). |
| `material`, `brand`, `colour`, `product`, `article` | Material, Hersteller, visueller Farbeindruck, Produkt- oder Farbbezeichnung und Artikel- bzw. NCS-Nummer. Führende Nullen sind Teil der Bezeichnung. |
| `hue`, `mix` | Farbgruppe und Mischungsverhältnis Farbe zu Weiß. `pure` steht für die unvermischte Farbe, `white` für die gemeinsame weiße Referenz. |
| `reflectance_pct` | Spektraler Reflexionsgrad in Prozent. Für den Wertebereich 0 bis 1 durch 100 teilen. |
| `R_pct`, `Rmel_pct` | Historische zusammengefasste Prozentwerte der Bachelorthesis aus dem Blatt „Musterübersicht“. Die ursprüngliche Gewichtung unterscheidet sich von einer Neuberechnung mit D65. |

Die Innenausbaumaterialien umfassen Böden, Möbelflächen, Tapeten, Stoffe und Fliesen. Bei den NCS-Mustern bezeichnet etwa `WF05` eine konkret gemessene Probe. Der Wert gilt für dieses Muster und ist kein allgemeiner Sollwert der NCS-Farbe.

Bei den Testanstrichen steht `W` für Weiß, `Y` für Gelb, `G` für Grün, `R` für Rot und `B` für Blau. Die vier Buntfarben ohne Zahl sind unvermischt. Die Zahl gibt an, wie viele Teile Weiß auf einen Teil Farbe kommen. Somit gehört `B10` zur Mischung 1:10. Die Dokumentation zeigt die Reihe auf S. 7.

### Beispiel in R

Im Hauptverzeichnis des Repositories ausführen.

```r
proben <- read.csv("daten/reflexion/proben.csv", colClasses = "character",
                   fileEncoding = "UTF-8")
werte <- read.csv("daten/reflexion/spektren.csv")
code <- proben$code[proben$article == "0520-Y20R" & proben$group == "ncs"]
kurve <- werte[werte$code == code, ]
stopifnot(identical(code, "WF05"), nrow(kurve) == 41L)
plot(kurve$wavelength_nm, kurve$reflectance_pct, type = "b", ylim = c(0, 100),
     xlab = "Wellenlänge (nm)", ylab = "Reflexionsgrad (%)")
```

## Licht im Modell

[Messverzeichnis](modell/messungen.csv) und [SPC-Dateien](modell/spc/) verwenden dieselbe `id`. Pro ID gibt es 401 Werte in Schritten von 1 nm. Das Raster stammt aus der jeweiligen Gerätedatei. Die Schrittweite allein beschreibt nicht die optische Auflösung des Geräts.

| Größe | Datei und Wertefeld | Einheit und Umfang |
| --- | --- | --- |
| Spektrale Bestrahlungsstärke | [Ee.csv](modell/Ee.csv) · `Ee_W_m2_nm` | W/(m²·nm), 88 Spektren einschließlich Modellreferenzen |
| Spektrale Strahldichte | [Le.csv](modell/Le.csv) · `Le_W_m2_sr_nm` | W/(m²·sr·nm), zwei gemeinsame Strahlerreferenzen |

Die Spektren beschreiben das Licht am Messpunkt oder das der Referenzstrahler. Sie sind für einen Import als Oberflächenreflexion ungeeignet.

- `collection` bezeichnet die Arbeit. Die zwei gemeinsamen Strahlerreferenzen erscheinen jeweils einmal unter `ba+fwpf`.
- `sample_code` verbindet eine Einzelprobe mit dem Probenverzeichnis. Bei Kombinationen und Referenzmessungen bleibt das Feld leer.
- `setting_K` ist die im Dateicode angegebene Leuchteneinstellung. Die am Messpunkt ermittelte ähnlichste Farbtemperatur kann davon abweichen.
- `date`, `time` und `integration_ms` stammen aus dem Excel-Export. Die Uhrzeit ist ohne Zeitzone und nur minutengenau überliefert.
- Bei einer einzelnen Testfarbe folgt auf den Probencode die Leuchteneinstellung, etwa `B10_5000K`. Flächenkombinationen tragen die Anteile in Prozent, etwa `W97-B03_2700K` für 97 % Weiß und 3 % Blau. `R50-B50` und `Y17-G17-R33-B33` folgen derselben Regel.
- `REF_YYYY-MM-DD` kennzeichnet die Modellreferenz des Messtags. Die Zahlen in `STRAHLER_2925` und `STRAHLER_5625` sind überlieferte Kennungen der Strahlerreferenzen.

### Prüfhinweise

**Fünf Rotmessungen** tragen in mindestens einem Quelldateinamen den Zusatz „Fehler“. Das Feld `flag` enthält bei `R_5000K`, `R1_5000K`, `R5_5000K`, `R10_5000K` und `R20_5000K` deshalb `fehlerhinweis`. Für jede dieser Messungen stimmen die Spektralwerte beider Exporte überein. Ein Export weist für die Farbtemperatur 0 K aus, der andere einen von null verschiedenen Wert. Die Ursache ist offen. Die Null ist als überlieferter Exportwert zu behandeln und für eine physikalische Auswertung der Farbtemperatur ungeeignet.

**Geänderter Abstand.** `R_5000K_distanz` ist eine eigene Messung vom 11. Dezember 2015. Der Dateiname weist auf einen größeren Messabstand hin. Sie ist mit `abstand` gekennzeichnet und bleibt von `R_5000K` vom 14. Dezember 2015 getrennt.

**Gemeinsame Strahlerreferenzen.** Auch hier enthalten die beiden Arbeiten für dasselbe Spektrum unterschiedliche Farbtemperaturen. [Die Exporte stehen nebeneinander im Herkunftsnachweis](../herkunft/modell.csv). Für die sieben Paare wurde keine Farbtemperatur ausgewählt oder gemittelt. Ein leeres `flag` bedeutet nur, dass kein entsprechender Versuchsvermerk vorliegt.
