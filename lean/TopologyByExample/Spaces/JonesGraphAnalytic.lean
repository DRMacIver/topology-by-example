/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBasic
public import TopologyByExample.Spaces.JonesGraphCantor
public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Closed, Borel and analytic tests for Jones graphs

An uncountable continuous image of an analytic set has a compact
witness on which the map is injective. This lets us pass from
closed sets to analytic tests without enlarging the family of
graph conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal CDHBernstein MeasureTheory

theorem analytic_witness {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] {g : X → Y} (hg : Continuous g) {C : Set X} (hc : AnalyticSet C)
    (hu : ¬(g '' C).Countable) :
    ∃ K ⊆ C, IsCompact K ∧ InjOn g K ∧ #(g '' K) = 𝔠 := by
  obtain ⟨V, _, _, h, hh, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hc
  let := upgradeIsCompletelyMetrizable V
  rw [← range_comp] at hu
  obtain ⟨f, hf, hi⟩ := cantor_map (hg.comp hh) hu
  refine ⟨range (h ∘ f), range_comp_subset_range _ _, isCompact_range (hh.comp hf), ?_, ?_⟩
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ he
    exact congrArg (h ∘ f) (hi he)
  rw [← range_comp, mk_range_eq _ (show Injective (g ∘ (h ∘ f)) from hi)]
  exact card_bits

theorem projection_card {C : Set Plane} (hc : IsClosed C)
    (hu : ¬(Prod.fst '' C).Countable) : #(Prod.fst '' C) = 𝔠 := by
  obtain ⟨K, hs, -, -, he⟩ := analytic_witness continuous_fst hc.analyticSet hu
  exact (mk_set_le _).trans_eq mk_real |>.antisymm
    (he.symm.le.trans (mk_le_mk_of_subset (image_mono hs)))

/-- The closed-set condition includes all analytic tests with
uncountable first projection. -/
theorem Hits.analytic {S : Set Plane} (h : Hits S) {C : Set Plane}
    (hc : AnalyticSet C) (hu : ¬(Prod.fst '' C).Countable) : (S ∩ C).Nonempty := by
  obtain ⟨K, hs, hk, -, he⟩ := analytic_witness continuous_fst hc hu
  refine (h K hk.isClosed ?_).mono (inter_subset_inter_right _ hs)
  rw [← le_aleph0_iff_set_countable, he]
  exact aleph0_lt_continuum.not_ge

/-- The Borel large-graph formulation. -/
theorem hits_iff_borel {S : Set Plane} : Hits S ↔
    ∀ C : Set Plane, MeasurableSet C → #(Prod.fst '' C) = 𝔠 → (S ∩ C).Nonempty := by
  constructor
  · intro h C hc hu
    apply h.analytic hc.analyticSet
    rw [← le_aleph0_iff_set_countable, hu]
    exact aleph0_lt_continuum.not_ge
  exact fun h C hc hu ↦ h C hc.measurableSet (projection_card hc hu)

end TopologyByExample.JonesGraph
