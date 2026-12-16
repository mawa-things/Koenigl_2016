# Licht und Gesundheit
## Planungsbeispiel einer Pflegewohngemeinschaft

**Christina Königl · Technische Hochschule Rosenheim · Fakultät Innenarchitektur · 2016**

[GitHub-Release v1.0.0](https://github.com/mawa-things/Koenigl_2016/releases/tag/v1.0.0) · [Zenodo-DOI 10.5281/zenodo.25279954](https://doi.org/10.5281/zenodo.25279954)

Wie verändern Böden, Möbel und Wandfarben das Licht, das am Auge ankommt? Christina Königl untersuchte diese Frage in einem Raummodell und nutzte die Ergebnisse für die Licht- und Farbplanung einer Pflegewohngemeinschaft. Diese Sammlung verbindet ihre Bachelorthesis mit der vorausgehenden Studienarbeit *Licht am Modell*.

## Messdaten

| Was wird gesucht? | Einstieg | Messwerte |
| --- | --- | --- |
| Reflexion von 51 Innenausbaumaterialien, 18 NCS-Farbmustern und 25 Testanstrichen | [94 Proben mit Codes und Namen](daten/reflexion/proben.csv) | [Reflexionsgrade in Prozent](daten/reflexion/spektren.csv) · [Excel-Einzeldateien](daten/reflexion/xlsx/) |
| Licht im Modell, einschließlich Referenzen | [90 Messungen mit Prüfhinweisen](daten/modell/messungen.csv) | [Bestrahlungsstärke am Messpunkt](daten/modell/Ee.csv) · [Strahldichte der beiden Strahlerreferenzen](daten/modell/Le.csv) · [SPC-Dateien](daten/modell/spc/) |

**Eine Probe finden.** Der Code `WF05` bezeichnet das NCS-Farbmuster 0520-Y20R. Er verbindet den Eintrag im Probenverzeichnis, die 41 Werte in der Reflexionstabelle und die Datei [WF05.xlsx](daten/reflexion/xlsx/WF05.xlsx). Die 25 Testanstriche umfassen vier Farbreihen und eine gemeinsame weiße Referenz.

**Eine Modellmessung finden.** `Y5` bezeichnet eine Mischung aus einem Teil Gelb und fünf Teilen Weiß. `Y5_2700K` bezeichnet die Messung des Lichts im Modell mit diesem Anstrich bei der Leuchteneinstellung 2700 K. Wer die Oberfläche in einer Simulation verwenden möchte, findet ihre Reflexionsgrade unter [Y5](daten/reflexion/xlsx/Y5.xlsx).

![Gemessene Reflexionsgrade der gelben, grünen, roten und blauen Testanstriche, jeweils unvermischt und mit Weiß im Verhältnis 1 zu 5. Die graue, kurz gestrichelte Linie zeigt in allen vier Feldern die weiße Referenz.](dokumente/projektarbeit/testfarben.png)

Die Kurven verbinden die Messpunkte der Studienarbeit im Abstand von 10 nm. [Datenbeschreibung und R-Beispiel](daten/README.md) · [Quellen, Bearbeitungen und Prüfungen](herkunft/README.md)

## Arbeiten und Abbildungen

| Arbeit | Dokumente | Ergänzungen |
| --- | --- | --- |
| **Bachelorthesis**, Sommersemester 2016 | [Licht und Gesundheit. Planungsbeispiel einer Pflegewohngemeinschaft](dokumente/bachelorarbeit/bachelorthesis.pdf) · [PDF herunterladen](dokumente/bachelorarbeit/bachelorthesis.pdf?raw=1) | [Reflexion nach Raum und Musterkarte](dokumente/bachelorarbeit/reflexionsdiagramme.pdf) · [Modellfotos](dokumente/bachelorarbeit/modellfotos.pdf) |
| **Prüfungsstudienarbeit Licht am Modell**, Wintersemester 2015/16 | [Veränderung des Lichtspektrums durch farbige Oberflächen](dokumente/projektarbeit/dokumentation.pdf) · [Präsentation](dokumente/projektarbeit/praesentation.pdf) | [Reflexionsdiagramme](dokumente/projektarbeit/reflexionsdiagramme.pdf) · [Modellversuche](dokumente/projektarbeit/modelldiagramme.pdf) · [Modellfotos](dokumente/projektarbeit/modellfotos.pdf) |

In der Bachelorthesis ersetzt eine eigene Tabelle der Redaktion die ursprüngliche Abb. 10 auf S. 12. Die Einteilung der Lichtfarben bleibt erhalten. Anstelle von vier externen Fotos und ihren Wiederholungen stehen in den drei Hauptdokumenten redaktionelle Hinweise. Messdaten und Versuchszeichnungen sind unverändert. [Alle Bearbeitungen](herkunft/README.md#dokumente-und-auswahl) · [Bildquellen und Zitatzwecke](DRITTINHALTE.md#bachelorthesis)

Die Bachelorthesis verweist unter Quelle [45] auf die Studienarbeit. Im Anhang stehen die Versuchsprotokolle in Tabellen 1 und 2 (S. 126–128) und die Material- und Farbproben in Tabelle 3 (S. 129–130). Durch den Umschlag liegt die PDF-Seite jeweils um eins höher. Die Studienarbeit zeigt die Farbmischungen auf S. 7 und das Messprotokoll auf S. 47.

## Zitieren und nachnutzen

Königl, Christina (2016). *Licht und Gesundheit. Planungsbeispiel einer Pflegewohngemeinschaft*. Bachelorthesis, Technische Hochschule Rosenheim, Fakultät Innenarchitektur. Erstprüfer Prof. Mathias Wambsganß, Zweitprüferin Prof. Ulrike Förschler.

Für die Farbversuche bitte auch die Studienarbeit zitieren.

Königl, Christina (2016). *Veränderung des Lichtspektrums durch farbige Oberflächen*. Prüfungsstudienarbeit Licht am Modell, Wintersemester 2015/16, Technische Hochschule Rosenheim, Fakultät Innenarchitektur.

Die Zitierangaben verwenden den heutigen Hochschulnamen. Die Arbeiten von 2016 entstanden vor der Umbenennung am 1. Oktober 2018. [Hochschulchronik](https://www.th-rosenheim.de/die-hochschule/ueber-uns/100-jahre-technische-hochschule-rosenheim/die-geschichte-der-th-rosenheim-im-ueberblick)

Für die Messdaten bitte zusätzlich die archivierte Version der Sammlung zitieren.

Königl, Christina (2026). *Licht und Gesundheit. Planungsbeispiel einer Pflegewohngemeinschaft* (Version v1.0.0). Zenodo. [https://doi.org/10.5281/zenodo.25279954](https://doi.org/10.5281/zenodo.25279954)

Bei einzelnen Messungen bitte auch den Proben- oder Messcode nennen. Wer einen anderen Git-Stand verwendet, gibt zusätzlich den Commit an. [Versionsübergreifende DOI](https://doi.org/10.5281/zenodo.25279953) · [Maschinenlesbare Zitierangaben](CITATION.cff)

Für Christina Königls eigene Texte, Messdaten, Diagramme, Fotos und Entwürfe gilt [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.de), soweit sie die Rechte einräumen kann. Bei der Nachnutzung bitte Christina Königl, die jeweilige Arbeit und die Quelle nennen, auf die Lizenz verweisen und Änderungen kennzeichnen.

**Ausgenommen sind fremde Texte, Abbildungen, Pläne, 3D-Objekte und andere übernommene Inhalte.** Die [Aufstellung der Fremdinhalte](DRITTINHALTE.md) nennt Quellen, Seiten und den Zweck der Wiedergabe. Für spätere Beiträge der Redaktion entscheiden die jeweiligen Rechteinhaber über die Nachnutzung. [Lizenztext](LICENSE)
