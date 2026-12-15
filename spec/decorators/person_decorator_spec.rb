# frozen_string_literal: true

#  Copyright (c) 2026, insieme Schweiz. This file is part of
#  hitobito_insieme and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_insieme.

require "spec_helper"

describe PersonDecorator do
  let(:person) do
    Fabricate.build(:person, {
      id: 123,
      number: 456,
      first_name: "Max",
      last_name: "Muster",
      nickname: "Maxi",
      town: "Bern",
      birthday: "14.2.2014"
    })
  end

  describe "#as_typeahead" do
    subject(:label) { person.decorate.as_typeahead[:label] }

    it "includes number" do
      expect(label).to eq "Max Muster / Maxi, Bern (2014; 456)"
    end

    it "includes only number without birthday" do
      person.birthday = nil
      expect(label).to eq "Max Muster / Maxi, Bern (456)"
    end
  end
end
