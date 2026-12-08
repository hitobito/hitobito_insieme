# frozen_string_literal: true

#  Copyright (c) 2014-2026 Insieme Schweiz. This file is part of
#  hitobito and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_insieme.

module Fp2026::Export::Tabular::Events
  class DetailList < ::Export::Tabular::Events::List
    def initialize(list, group_name, year)
      @group_name = group_name
      @year = year
      @list = list
      add_header_rows
    end

    COURSE_RECORD_ATTRS = [
      :kursdauer,
      ## effektiv teilnehmende
      :teilnehmende_behinderte, :teilnehmende_mehrfachbehinderte,
      :teilnehmende_angehoerige, :teilnehmende_weitere,
      ## absenztage
      :absenzen_behinderte, :absenzen_angehoerige, :absenzen_weitere,
      ## total teilnehmerinnentage
      :tage_behinderte, :tage_angehoerige, :tage_weitere,
      ## total betreuungsstunden
      :betreuungsstunden,
      ## betreuerinnen
      :leiterinnen, :fachpersonen,
      :hilfspersonal_mit_honorar, :hilfspersonal_ohne_honorar,
      :betreuerinnen,
      ## personal ohne betreuungsfunktion
      :kuechenpersonal,
      ## direkter aufwand
      :honorare_inkl_sozialversicherung, :unterkunft, :uebriges,
      :direkter_aufwand,
      # ertrag
      :beitraege_teilnehmende,
      # auswertungen
      :gemeinkostenanteil, :total_vollkosten,
      :total_tage_teilnehmende, :vollkosten_pro_le
    ].freeze

    ATTRIBUTES = [
      :name, :group_names, :number, :plain_text_description, :state, :location,
      :date_0_label, :date_0_location, :date_0_duration,
      :date_1_label, :date_1_location, :date_1_duration,
      :date_2_label, :date_2_location, :date_2_duration,
      :contact_name, :contact_address, :contact_zip_code, :contact_town,
      :contact_email, :contact_phone_numbers,
      :leader_name, :leader_address, :leader_zip_code, :leader_town,
      :leader_email, :leader_phone_numbers,
      :motto, :cost, :application_opening_at, :application_closing_at,
      :maximum_participants, :external_applications, :priorization,
      :teamer_count, :participant_count, :applicant_count,
      :leistungskategorie, :fachkonzept, :year, :subventioniert,
      :spezielle_unterkunft, :anzahl_kurse,
      *COURSE_RECORD_ATTRS
    ].freeze

    self.row_class = Export::Tabular::Events::DetailRow

    private

    def build_attribute_labels
      labels = super
      add_additional_course_record_labels(labels)
      labels.slice(*self.class::ATTRIBUTES)
    end

    def add_additional_course_record_labels(labels)
      COURSE_RECORD_ATTRS.each do |attr|
        add_course_record_label(labels, attr)
      end
    end

    def add_header_rows
      header_rows << []
      header_rows << title_header_values
      header_rows << []
    end

    def title_header_values
      row = Array.new(71)
      row[0] = @group_name
      row[3] = reporting_year
      row[12] = document_title
      row[63] = "#{I18n.t("global.printed")}: "
      row[67] = printed_at
      row
    end

    def document_title
      "#{I18n.t("event.lists.courses.xlsx_export_title")}: #{title}"
    end

    def title
      I18n.t("export/tabular/events.title")
    end

    def reporting_year
      "#{I18n.t("cost_accounting.index.reporting_year")}: #{@year}"
    end

    def printed_at
      I18n.l(Time.zone.today) + Time.zone.now.strftime(" %H:%M")
    end
  end
end
