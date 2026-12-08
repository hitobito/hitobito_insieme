#  Copyright (c) 2026, insieme Schweiz. This file is part of
#  hitobito_insieme and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_insieme.

require "spec_helper"

describe Export::Xlsx::Events::Style do
  list_classes = %w[DetailList ShortList].flat_map do |list_type|
    Featureperioden::Dispatcher.domain_classes("Export::Tabular::Events::#{list_type}")
  end

  list_classes.each do |list_class|
    it "aligns the date styles with the application date columns of #{list_class}" do
      list = list_class.new([], "test group name", "2026")
      styles = Export::Xlsx::Style.for(list_class).default_style_data_rows

      date_columns = [:application_opening_at, :application_closing_at]
        .map { |attr| list.attributes.index(attr) }

      expect(styles.values_at(*date_columns)).to eq [:date, :date]
    end
  end
end
