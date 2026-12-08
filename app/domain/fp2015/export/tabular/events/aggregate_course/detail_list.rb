# frozen_string_literal: true

#  Copyright (c) 2014-2026 Insieme Schweiz. This file is part of
#  hitobito and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_insieme.

module Fp2015::Export::Tabular::Events
  class AggregateCourse::DetailList < DetailList
    ATTRIBUTES = [
      :name, :group_names, :plain_text_description,
      :date_0_label, :date_0_location, :date_0_duration,
      :date_1_label, :date_1_location, :date_1_duration,
      :date_2_label, :date_2_location, :date_2_duration,
      :contact_name, :contact_address, :contact_zip_code, :contact_town,
      :contact_email, :contact_phone_numbers,
      :leader_name, :leader_address, :leader_zip_code, :leader_town,
      :leader_email, :leader_phone_numbers,
      :teamer_count, :participant_count, :applicant_count,
      :leistungskategorie, :fachkonzept, :year, :subventioniert,
      :inputkriterien, :kursart, :spezielle_unterkunft, :anzahl_kurse,
      *COURSE_RECORD_ATTRS
    ].freeze

    def title_header_values
      row = Array.new(18)
      row[0] = @group_name
      row[2] = reporting_year
      row[10] = document_title
      row[56] = "#{I18n.t("global.printed")}: "
      row[57] = printed_at
      row
    end

    def title
      I18n.t("activerecord.models.event/aggregate_course.other")
    end
  end
end
