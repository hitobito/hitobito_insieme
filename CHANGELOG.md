# Hitobito Insieme Changelog

## unreleased

* Die Personennummer wird in der Personensuche nicht mehr vorangestellt, sondern wie im Core nach Ort und Jahrgang angezeigt, z.B. `Muster Hans, Bern (2010; 123)` (hitobito_pbs#474)
* Die insieme-spezifischen Korrespondenz- und Rechnungsadressen wurden in zusätzliche Adressen mit strukturierter Adresse überführt. Die Rechnungsadresse wird neu mit der Kategorie "Rechnungsadresse" erfasst. Die bisherigen Adressfelder sind auch aus dem JSON-API und den Exporten entfernt (hitobito_insieme#195)
* Fehlende Übersetzungen der Eingabefelder in der Kostenrechnung und im Kursreport der Featureperioden 2020, 2022, 2024 und 2026 ergänzt (hitobito_insieme#202)

## Version 2.8

* fp2026 für neue Featureperiode 2026 hinzugefügt
* fp2024 für neue BSV-Vertragsperiode 2024-2027 hinzugefügt (hitobito_insieme#204)
* Gruppen ID wird als Insieme-ID auf der Gruppenseite angezeigt (hitobito_insieme#189)
* AHV Nummern wurden den Personen entfernt (hitobito_insieme#192)
* Neue Rollen wurden hinzugefügt und Berechtigungen von bestehenden Rollen angepasst (hitobito_insieme#188)
* Diverse Controlling Exporte enthalten nun die group_id als "Insieme-ID" (hitobito_insieme#190) 

## Version 2.7

* Eigene Startseite nach User-Login aktiviert (hitobito_insieme#150)

## Version 2.0

*  Möglichkeit, Personen ohne Rollen zu löschen an einige Rollen vergeben (hitobito_insieme#151)

## Version 1.28

*  Adjust insieme specific labels for addresses and contactables
*  Featureperiode 2022 hinzugefügt (hitobito_insieme#125)
*  FTE-Berechnung angepasst (hitobito_insieme#125)
*  Export "Kennzahlen pro Verein" und Finanzierungsgrad des aktuellen Jahres erweitert (hitobito_insieme#134)

## Version 1.27

*  Export "Kennzahlen pro Verein" um Sozialberatung erweitert (hitobito_insieme#104)
*  Anzeige des "IV Finanzierungsgrad" auf der Kapitalsubstratseite (hitobito_insieme#105)

## Version 1.26

*   Anpassung und Erweiterung der Exporte

## Version 1.22

*   Unterstützung für die Vertragperiode ab 2020

## Version 1.14

*   Zusätzliche Rechte für die Rolle Controlling im Dachverein

## Version 1.13

*   Jahr Freeze
*   Anpassung Dateinamen Kursexporte
*   Optimierungen Kostenrechnung
*   Excel-Export Kursstatistik und Kostenrechnung
*   PDF-Export Kostenrechnung
*   Zeiterfassung: Zusammenzug aller Vereine

## Version 1.10

*   Dachverband Controlling: Zusätzliche Spalten bei Kennzahlen pro Verein für Kursreporting, Lufeb Stunden und Pensen.
*   Dachverband Controlling: Konsolidierte Kursstatistik Exporte.
