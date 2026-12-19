/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousCutMapping
public import TopologyByExample.Theorems.HomogeneousOrder
public import TopologyByExample.Theorems.HomogeneousLine
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.UrysohnsLemma

/-!
# A connected Polish image detects the line

A regular separable homogeneous cut space is the real line as soon as it
contains a nontrivial connected continuous image of a Polish space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

/-- A nontrivial connected regular T₁ space is uncountable. -/
theorem uncountable [T3Space X] [PreconnectedSpace X] [Nontrivial X] : Uncountable X := by
  constructor
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨f, hx, hy, _⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    isClosed_singleton (disjoint_singleton.mpr hxy)
  have hc := (countable_range f).mono (intermediate_value_univ x y f.continuous)
  rw [show f x = 0 from hx (mem_singleton _), show f y = 1 from hy (mem_singleton _)] at hc
  exact (not_le.mpr zero_lt_one) (Cardinal.Real.Icc_countable_iff.mp hc)

variable [T3Space X] [SeparableSpace X] [HomogeneousSpace X] [hc : HasCutPoint X]

/-- In a separable homogeneous regular T₁ space with a cut point, a single
nontrivial connected continuous image of a Polish space forces the line. -/
theorem line_of_connected_polish_image {P : Type*} [TopologicalSpace P] [PolishSpace P]
    (g : P → X) (hg : Continuous g) (hs : IsPreconnected (range g))
    (ht : (range g).Nontrivial) : Nonempty (X ≃ₜ ℝ) := by
  obtain ⟨x, hx, y, hy, hxy⟩ := ht
  have : Nontrivial X := ⟨x, y, hxy⟩
  have : Uncountable X := uncountable
  obtain ⟨o, ho, hside⟩ := HomogeneousOrder.exists_order_of_uncountable hc.exists_point
  obtain ⟨f, hf, he⟩ := HomogeneousOrder.exists_line hside
  have hnt : (f '' range g).Nontrivial :=
    ⟨_, mem_image_of_mem _ hx, _, mem_image_of_mem _ hy, f.injective.ne hxy⟩
  obtain ⟨a, ha, b, hb, hab⟩ := hnt.exists_lt
  have hne : ¬ IsMeagre (range (f ∘ g)) := by
    rw [range_comp]
    intro hm
    exact not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.mpr hab)
      (hm.mono (Ioo_subset_Icc_self.trans ((hs.image _ hf.continuousOn).Icc_subset ha hb)))
  exact ⟨f.toHomeomorphOfContinuousOpen hf
    (isOpenMap_of_nonmeagre_image f hf f.bijective he g hg hne)⟩

/-- The line criterion using the universal nonempty Polish source. -/
theorem line_iff : Nonempty (X ≃ₜ ℝ) ↔
    ∃ g : (ℕ → ℕ) → X, Continuous g ∧ IsPreconnected (range g) ∧ (range g).Nontrivial := by
  constructor
  · rintro ⟨e⟩
    obtain ⟨g, hg, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective ℝ
    have : Nontrivial X := e.symm.injective.nontrivial
    refine ⟨e.symm ∘ g, e.symm.continuous.comp hg, ?_⟩
    rw [(e.symm.surjective.comp hs).range_eq]
    exact ⟨isPreconnected_univ, nontrivial_univ⟩
  rintro ⟨g, hg, hs, ht⟩
  exact line_of_connected_polish_image g hg hs ht

end TopologyByExample.HomogeneousCut
