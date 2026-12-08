# frozen_string_literal: true

#  Copyright (c) 2014-2026 Insieme Schweiz. This file is part of
#  hitobito and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_insieme.

module Fp2020::Export::Tabular::Events
  class AggregateCourse::DetailList < DetailList
    ATTRIBUTES = [
      :name, :group_names, :plain_text_description,
      :leistungskategorie, :fachkonzept, :year, :subventioniert,
      :spezielle_unterkunft, :anzahl_kurse,
      *COURSE_RECORD_ATTRS
    ].freeze

    def title_header_values
      row = Array.new(39)
      row[0] = @group_name
      row[2] = reporting_year
      row[7] = document_title
      row[28] = "#{I18n.t("global.printed")}: "
      row[31] = printed_at
      row
    end

    def title
      I18n.t("activerecord.models.event/aggregate_course.other")
    end
  end
end
