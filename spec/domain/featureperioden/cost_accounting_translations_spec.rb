# frozen_string_literal: true

#  Copyright (c) 2026, insieme Schweiz. This file is part of
#  hitobito_insieme and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_insieme.

require "spec_helper"

describe "Featureperioden cost accounting translations" do
  (Featureperioden::Dispatcher::KNOWN_BASE_YEARS - [2015]).each do |fp|
    context "fp#{fp}" do
      let(:table) { "Fp#{fp}::CostAccounting::Table".constantize }
      let(:fields) { %w[abgrenzung_fibu] + table::GEMEINKOSTEN_FIELDS + table::SECTION_FIELDS }

      it "has a translation for every input field of the edit form" do
        missing = fields.reject do |field|
          I18n.exists?(field, scope: "fp#{fp}.cost_accounting", locale: :de)
        end

        expect(missing).to be_empty
      end
    end
  end
end
