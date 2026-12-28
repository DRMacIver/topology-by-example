/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceMetricExamples
public import TopologyByExample.Spaces.EscapingTraceCovering
public import TopologyByExample.Cardinals.SparseTwin002
public import Mathlib.Analysis.Real.Cardinality

/-!
# The disjoint sum of continuum many lines

The horizontal copies admit complete metrics. A closed discrete
transversal through the components has size continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Cardinal Cardinals Set Topology TopologicalSpace

/-- The indexing set of the lines. -/
abbrev Labels := WithDiscreteTopology ℝ

/-- One line per index, as a disjoint sum. -/
abbrev Lines := Labels × ℝ

theorem labels_size : #Labels = 𝔠 :=
  (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real

theorem lines_size : #Lines = 𝔠 := by
  rw [mk_prod, lift_id, lift_id, labels_size, mk_real, mul_eq_self aleph0_le_continuum]

theorem lines_weight : weight Lines ≤ continuum :=
  weight_le_of_card_character ((card_le_iff aleph0_le_continuum).mpr lines_size.le)
    ((character_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)

theorem lines_complete : ∃ G : ℕ → Set (Set Lines), IsCompleteDevelopment G :=
  completely_metrizable

theorem lines_not_countably_compact : ¬ CountablyCompactSpace Lines := by
  intro h
  let a : Labels := (WithTopology.equiv ℝ ⊥).symm 0
  have he : IsClosedEmbedding (Prod.mk a : ℝ → Lines) :=
    .of_continuous_injective_isClosedMap (.prodMk_right a)
      (isEmbedding_prodMkRight a).injective (isClosedMap_prodMk_left a)
  exact real_not_countably_compact he.countablyCompactSpace

theorem lines_discrete : ∃ D : Set Lines, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  let f : Labels → Lines := fun i ↦ (i, 0)
  have he : IsEmbedding f := isEmbedding_prodMkLeft (0 : ℝ)
  have hc : IsClosedMap f := isClosedMap_prodMk_right (0 : ℝ)
  exact ⟨f '' univ, hc _ isClosed_univ, (isDiscrete_univ_iff.mpr inferInstance).image
    he.isInducing, by rw [mk_image_eq he.injective, mk_univ, labels_size]⟩

theorem lines_not_totally_disconnected : ¬ TotallyDisconnectedSpace Lines := by
  intro h
  let a : Labels := (WithTopology.equiv ℝ ⊥).symm 0
  have ht : Continuous (Prod.mk a : ℝ → Lines) := .prodMk_right a
  have he := (isPreconnected_range ht).subsingleton (mem_range_self (0 : ℝ)) (mem_range_self 1)
  exact zero_ne_one (congrArg Prod.snd he : (0 : ℝ) = 1)

theorem lines_locally_compact : LocallyCompactSpace Lines := inferInstance

/-- An adapted extension of all the lines under CH. -/
def lines (hc : continuum.{0} = ℵ₁) : Data Lines :=
  (choose_ch hc lines_weight).choose

theorem lines_adapted (hc : continuum.{0} = ℵ₁) : (lines hc).Adapted :=
  (choose_ch hc lines_weight).choose_spec.2

end TopologyByExample.EscapingTraces
