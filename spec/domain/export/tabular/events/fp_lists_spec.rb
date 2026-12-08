#  Copyright (c) 2026, insieme Schweiz. This file is part of
#  hitobito_insieme and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_insieme.

require "spec_helper"

describe "Featureperioden event lists" do
  def self.list_classes(list_type)
    Featureperioden::Dispatcher.domain_classes("Export::Tabular::Events::#{list_type}")
  end

  {
    "DetailList" => Event::Course,
    "ShortList" => Event::Course,
    "AggregateCourse::DetailList" => Event::AggregateCourse,
    "AggregateCourse::ShortList" => Event::AggregateCourse
  }.each do |list_type, event_class|
    list_classes(list_type).each do |list_class|
      it "exports exactly the defined attributes in #{list_class}" do
        list = list_class.new([event_class.new], "test group name", "2026")

        expect(list.attributes).to eq list_class::ATTRIBUTES
      end
    end
  end

  list_classes("ShortList").each do |list_class|
    it "leaves out the course attributes for plain events in #{list_class}" do
      list = list_class.new([Event.new], "test group name", "2026")

      expect(list.attributes).to eq list_class::ATTRIBUTES - [
        :number, :state, :priorization,
        :leistungskategorie, :fachkonzept, :year, :subventioniert,
        :inputkriterien, :kursart, :spezielle_unterkunft, :anzahl_kurse
      ]
    end
  end
end
