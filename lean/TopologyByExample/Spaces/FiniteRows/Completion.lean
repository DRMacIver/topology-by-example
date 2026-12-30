/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRows
public import TopologyByExample.Theorems.FiniteRows.Outer
public import TopologyByExample.Theorems.FiniteRows.Dispersion
public import TopologyByExample.Theorems.FiniteRows.Development

/-!
# The real family of countably infinite rows, further invariants

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

theorem not_countable_type : ¬ CountableTypeSpace Space := by
  intro ht
  have := rows.countable_type_iff.mp ht
  rw [all_large, countable_univ_iff] at this
  exact not_countable this

theorem not_pointwise_countable_type : ¬ PointwiseCountableType Space :=
  fun h ↦ not_countable_type (rows.pointwise_iff.mp h)

theorem no_compact_character : ¬ HasCompactSetOfCountableCharacter Space := by
  have : Nonempty Space := ⟨point 0 0⟩
  exact fun h ↦ not_countable_type (rows.one_iff.mp h)

theorem no_dispersion : ¬ HasCountableDispersionSet Space :=
  rows.no_dispersion uncountable_labels

theorem weakly_first_countable : RadialMore.Weak Space := rows.weakly_first_countable

theorem symmetrizable : Develop.Symmetrizable Space := rows.symmetrizable

end TopologyByExample.FiniteRows
