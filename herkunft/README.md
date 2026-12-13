# Herkunft und Aufbereitung

[Zur Sammlung](../README.md) · [Messgrößen und Einheitendefinitionen](../daten/README.md) · [Fremdinhalte und Quellen](../DRITTINHALTE.md)

Die Sammlung beruht auf den überlieferten Ordnern *Bachelorarbeit* und *FWPF Licht am Modell* von Christina Königl. Die privaten Originale blieben unverändert. Die Zuordnung folgt den Probencodes, Messwerten und Versuchsprotokollen. Alte Datei- und Blattnamen stehen zur Rückverfolgung in den Quellennachweisen und den jeweiligen Messköpfen.

## Reflexionsmessungen

[reflexion.csv](reflexion.csv) verbindet jede Probe mit dem ursprünglichen Dateinamen, der Sammelmappe und dem zugehörigen Blatt. SHA-256-Prüfsummen unterscheiden die Originale von den bereinigten Kopien.

1. Der Code hinter `Bez:` in A9 bestimmt die Probe. Bei der Bachelorthesis verbindet die Probennummer den Code mit dem Blatt *Musterübersicht*, A7:I75, in *Reflexionsgrade BA gesamt.xlsm*. Die Spalten H und I liefern die historischen Werte R und Rmel. Die entsprechende gedruckte Übersicht steht in Tabelle 3 der Thesis. Bei den Testfarben liefern *FWPF Reflexionsgrade gesamt.xlsx* und S. 6–7 der Projektdokumentation die Zuordnung zu Anstrich und Mischung.
2. Die Messköpfe A1:A90 sowie die Spalten für Wellenlänge und Reflexionsgrad A91:B131 stimmen zwischen allen Einzeldateien und ihren Sammelblättern überein. So ließ sich auch das irreführende Register „GR Probe70.Sample“ in *Probe01.xlsx* eindeutig `BV01` zuordnen. Maßgeblich sind hier A9 und das Blatt *Probe01* der Sammelmappe.
3. Die [94 Excel-Dateien](../daten/reflexion/xlsx/) tragen den jeweiligen Probencode. Dokumenteigenschaften, lokale Speicherpfade und Druckerinformationen wurden aus den Kopien entfernt. Zellinhalte und gemeinsame Zeichenketten wurden beim Bereinigen unverändert übernommen. Die [Spektraltabelle](../daten/reflexion/spektren.csv) enthält die Messwerte in Originaleinheiten ohne Glättung, Normierung oder Ergänzung.
4. Die Anzeigenamen in [proben.csv](../daten/reflexion/proben.csv) verwenden die deutschen und englischen Bezeichnungen des abgestimmten Spectran-Katalogs. Der Code ist der gemeinsame Schlüssel. Die Produktangaben folgen der Musterübersicht. Die [Vorschau der Testfarben](../dokumente/projektarbeit/testfarben.png) ist eine neue Darstellung dieser Messwerte.

**Messgerät.** Für die Reflexionsmessungen beider Arbeiten kam ein **PerkinElmer Lambda 1050** zum Einsatz. Das bestätigen das Gerätefeld A12 der Messdateien und die Bachelorthesis (S. 124). Die abweichende Bezeichnung „Lambda 900“ in der Studienarbeit (S. 8) und im Softwaretext (A14) ist in den Quellen unverändert geblieben.

Die Messköpfe nennen Spectralon als Referenz (A9) und eine 150-mm-Kugel mit Blick nach unten (A25). Einfallswinkel und Behandlung des Glanzanteils sind darin nicht angegeben.

## Modellmessungen

Die Dokumentation beschreibt den Versuchsaufbau und das JETI Specbos 1201 auf S. 5–12. Die Bachelorthesis führt die Versuche für Farben und Holzoberflächen in Tabellen 1 und 2 auf. Die Messdateien stammen aus den Ordnern *02_Modellmessungen* und *02_Modellmessungen Holzmaterialien*.

- Die 90 [SPC-Dateien](../daten/modell/spc/) sind bytegleich mit den Originalen. Nur die äußeren Dateinamen folgen den eindeutigen Messcodes. Die darin gespeicherten Spektren von 380 bis 780 nm wurden mit R ausgelesen. Die Dateiköpfe und die Excel-Einheiten bestimmen die Messgröße.
- Ein Excel-Export enthält jeweils 81 Werte in 5-nm-Schritten, entweder in A65:B145 oder A123:B203. Für jeden der 97 Exporte wurde unter allen 90 SPC-Dateien genau ein Spektrum derselben Messgröße gefunden, das an allen 81 Wellenlängen übereinstimmt. Die absolute Toleranz je Wert beträgt 10⁻¹² in der jeweiligen Originaleinheit. Die Versuchskennung wurde mit dem Ergebnis abgeglichen. Bei mehrfachen Exporten stimmten jeweils auch Datum, Uhrzeit und Integrationszeit überein.
- [modell.csv](modell.csv) ordnet jede Exportdatei einer Messung zu. Die Spalten `xlsx`, `name_in_xlsx` und `spc` dokumentieren die ursprünglichen Namen. `range` bezeichnet den Zellbereich. Die SHA-256-Prüfsummen gelten für die Originaldateien. Bei sieben Messungen gibt es je zwei Exporte. Alle bleiben mit ihren jeweiligen CCT-Angaben nachvollziehbar, während das [Messverzeichnis](../daten/modell/messungen.csv) jede Messung einmal führt.
- [geraetewerte.csv](geraetewerte.csv) enthält die weiteren belegten Feld-Wert-Paare vor dem Spektralblock. `id`, `collection` und `xlsx` identifizieren den Export, `row` die Zeile in der Quelldatei. Die Feldnamen und Einheiten stammen aus der Gerätesoftware. Historische Kennwerte wurden übernommen, ohne ihre Berechnungsverfahren neu zu bewerten.

## Dokumente und Auswahl

Die Bachelorthesis und die Projektdokumentation erhielten Lesezeichen und bereinigte Metadaten. Auf der Titelseite der Thesis wurde die Zeile mit der Matrikelnummer aus dem PDF-Inhalt entfernt. Der Seitenumfang blieb erhalten. Die Folien liegen als statischer PDF-Export ohne Vortragsnotizen oder Animationen vor.

Die Onlinefassung vom 11. Dezember 2026 enthält folgende redaktionelle Änderungen.

- **Fotos.** Vier externe Fotos ohne geklärte Rechte zur Online-Veröffentlichung wurden durch Hinweise ersetzt. Das betrifft in der Bachelorthesis das Strandfoto (Abb. 01, S. 4), die Kantenfiltergläser (Abb. 08, S. 10) sowie das LED-Modul und das Spektroradiometer (Abb. 16 und 17, S. 18). Die beiden Produktfotos entfielen auch in der Studienarbeit (S. 6 und 8) und in der Präsentation (Folie 6).
- **Tabelle.** Auf S. 12 der Bachelorthesis ersetzt eine eigene, durchsuchbare Tabelle die ursprüngliche Grafik der Abb. 10. Die drei Lichtfarben und die Bereiche der ähnlichsten Farbtemperatur entsprechen der Vorlage. Die Arbeit nennt dafür DIN EN 12464-1:2011-08, S. 17. Beide Grenzwerte, 3.300 K und 5.300 K, gehören zur Gruppe „neutralweiß“. Die Quelle steht direkt unter der Tabelle und wie bisher im Bildnachweis auf S. 122.
- **Bildnachweise.** Ein gekennzeichneter Nachtrag auf S. 123 der Bachelorthesis nennt Sigrid Loch, GRAFT und Tobias Hein. Die ursprünglichen Bildunterschriften und Quellen bleiben zur Zuordnung erhalten. Die [Aufstellung der Fremdinhalte](../DRITTINHALTE.md) erläutert die Verwendung der einzelnen Vorlagen sowie die Rolle der Pläne, Visualisierungen und Produkte.

Die ersetzten Foto- und Tabellenobjekte wurden aus den PDF-Dateien entfernt. Der Vergleich aller gerenderten Seiten vor und nach den jeweiligen Änderungen zeigte Unterschiede nur auf den genannten Bildflächen und im Nachtragsfeld. Die übrigen eingebetteten Bilddaten, die ursprünglichen Textobjekte, die Seitenformate und die Lesezeichen blieben erhalten.

**Wandfarben der Bachelorthesis (13. Dezember 2026).** Auf S. 52, 60, 68, 76, 84, 92 und 100 waren die Lab-Farbwerte von 14 Wandfarbfeldern fälschlich einem sRGB-Profil zugeordnet. Die Redaktion hat die 13 zugehörigen NCS-Farbdefinitionen aus Christina Königls Druckdatei vom 13. Juni 2016 übernommen. Die Farbe `WF15` kommt auf zwei Seiten vor. Beim Vergleich aller 138 PDF-Seiten vor und nach der Korrektur zeigten Apple Quartz, PDFium und Poppler ausschließlich Änderungen innerhalb dieser 14 Felder. Probencodes und Messwerte blieben unverändert.

Die 55 einzelnen Diagramm-PDFs sind in drei Dateien zusammengefasst. Bei den Diagrammen der Bachelorthesis wurden leere Ränder beschnitten und die Raum- bzw. Mustercodes ergänzt. Zwei Bildübersichten zeigen die 40 und 62 Modellfotos in der Reihenfolge der ursprünglichen Bildnummern, verkleinert auf 1080 × 720 Pixel und ohne EXIF- und GPS-Daten. Aus der Aufnahmefolge wurde keine Zuordnung zu einzelnen Messungen abgeleitet.

Außerhalb der Sammlung bleiben die hochauflösenden Kameradateien, Bildschirmbilder der Spektrometersoftware, die bearbeitbare Präsentation und die Arbeitsmappen mit Makros, externen Verknüpfungen oder redundanten Exporten. Die Thesis nennt auf S. 123 Klaus Königl für Excel-Makros und Funktionen. Die separat vorliegende spätere NCS-Übersicht wurde nicht der Abschlussarbeit zugerechnet. Ihre 18 Proben sind über die primäre Musterübersicht erschlossen.

## Prüfung mit R

Im Hauptordner prüft der folgende Befehl die Zuordnung und Prüfsummen der mitgelieferten Messdateien, die Spektralraster sowie alle 3.854 Reflexionswerte und 36.090 Werte der Lichtspektren gegen die CSV-Dateien.

```sh
Rscript --vanilla aufbereitung/spektren.R
```

Mit dem privaten Quellordner lässt sich zusätzlich die Konsolidierung einschließlich der Sammelmappen und aller Modell-Exporte nachprüfen. Der Pfad muss auf den Ordner mit den beiden genannten Unterordnern zeigen.

```sh
Rscript --vanilla aufbereitung/originale.R "/Pfad/zum/Ordner/Koenigl"
```

Beide Prüfungen lesen standardmäßig nur. Mit dem zusätzlichen Argument `--export` schreibt `originale.R` die Modellzuordnung, Gerätewerte und SPC-Kopien, `spektren.R` die drei Spektraltabellen. Die kuratierte Probentabelle, die bereinigten Excel-Dateien und die Dokumente sind Eingaben bzw. redaktionell aufbereitete Bestände. Die Vorschau lässt sich separat erzeugen.

```sh
Rscript --vanilla aufbereitung/abbildung.R
```

Geprüft am 11. Dezember 2026 unter R 4.6.1 mit readxl 1.5.0, readr 2.2.0, digest 0.6.39 und stringi 1.8.7. Die Abbildung entstand mit ggplot2 4.0.3 und ragg 1.5.0. [Lesefunktionen](../aufbereitung/lesen.R) · [Spektralprüfung](../aufbereitung/spektren.R) · [Quellenabgleich](../aufbereitung/originale.R) · [Abbildung](../aufbereitung/abbildung.R)
