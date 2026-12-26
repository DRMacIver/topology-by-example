/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteLineSums
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.MarkedCoarseningLower

/-!
# The two cofinite points over a sum of lines

The two points have a common convergent sequence. Neither is a cut point,
but distinguishing both in a cover forces a triple intersection in a shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

open CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- In the double extension both extra points have only cofinite open neighbourhoods. -/
theorem CofinitePoint.Double.finite_compl {p : CofinitePoint (CofinitePoint X)}
    (hp : p ∈ ({point, base point} : Set (CofinitePoint (CofinitePoint X))))
    {U : Set (CofinitePoint (CofinitePoint X))} (hu : IsOpen U) (hx : p ∈ U) :
    Uᶜ.Finite := by
  rcases hp with rfl | hp
  · exact hu.2 hx
  have he : p = base point := hp
  have hm : base point ∈ U := he ▸ hx
  refine (((hu.1.2 hm).image base).insert point).subset ?_
  rintro (_ | x) hm
  · exact mem_insert _ _
  exact mem_insert_of_mem _ ⟨x, hm, rfl⟩

/-- Every injective sequence of old points tends to both new points. -/
theorem CofinitePoint.Double.not_unique [Infinite X] :
    ¬UniqueSequentialLimitsSpace (CofinitePoint (CofinitePoint X)) := by
  intro h
  let f := Infinite.natEmbedding X
  have hi := base_injective.comp f.injective
  have hi' := base_injective.comp hi
  have ho := hi'.tendsto_cofinite.mono_right cofinite_le
  have ht := (openEmbedding.continuous.tendsto point).comp
    (hi.tendsto_cofinite.mono_right cofinite_le)
  rw [Nat.cofinite_eq_atTop] at ho ht
  cases h.eq_of_tendsto ho ht

namespace CofiniteLineSums

variable {D : Type*} [TopologicalSpace D] [Infinite D]

/-- Deleting one point leaves at least one of the two cofinite points. -/
theorem not_hasCutPoint : ¬HasCutPoint (Space D) := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  obtain ⟨p, hp, hpx⟩ : ∃ p ∈ ({point, base point} : Set (Space D)), p ≠ x := by
    cases x with
    | point => exact ⟨base point, Or.inr rfl, by intro e; cases e⟩
    | base y => exact ⟨point, Or.inl rfl, by intro e; cases e⟩
  apply hx
  intro U V hu hv hc hU hV
  by_contra hn
  rcases hc hpx with hpu | hpv
  · apply large V hv (hV.mono inter_subset_right)
    refine (((Double.finite_compl hp hu hpu).insert x).countable).mono fun y hy ↦ ?_
    exact or_iff_not_imp_left.mpr fun he h ↦ hn ⟨y, he, h, hy⟩
  apply large U hu (hU.mono inter_subset_right)
  refine (((Double.finite_compl hp hv hpv).insert x).countable).mono fun y hy ↦ ?_
  exact or_iff_not_imp_left.mpr fun he h ↦ hn ⟨y, he, hy, h⟩

/-- A finite open cover can force multiplicity at least three in every shrinking. -/
theorem not_dimAtMostOne [DiscreteTopology D] : ¬DimAtMostOneSpace (Space D) := by
  intro h
  have : T1Space (Space D) := t1Space_iff.mpr (t1Space_iff.mpr inferInstance)
  have ht := h.out.encard_le_of_cocountable (C := {point, base point})
    (fun _ hp _ hu hx ↦ (Double.finite_compl hp hu hx).countable) large
  rw [encard_pair (by intro e; cases e), Nat.cast_one] at ht
  exact (by decide : ¬(2 : ℕ∞) ≤ 1) ht

/-- Countably many refinements cannot separate the cofinite points at every ordinary point. -/
theorem not_subparacompact [DiscreteTopology D] : ¬SubparacompactSpace (Space D) := by
  have : T1Space (Space D) := t1Space_iff.mpr (t1Space_iff.mpr inferInstance)
  apply not_subpara_of_common_point (p := point) (q := base point) (by intro h; cases h)
  intro A B ha hb
  have small (n : ℕ) : ((A n)ᶜ ∪ (B n)ᶜ).Countable := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (hb n)
    exact ((mem_cofinite.mp (cofinite_le (ha n))).union
      ((Double.finite_compl (Or.inr rfl) ho hx).subset (compl_subset_compl.mpr hu))).countable
  by_contra! hn
  apply large (univ : Set (Space D)) isOpen_univ univ_nonempty
  refine (countable_iUnion small).mono fun y _ ↦ ?_
  obtain ⟨n, hn⟩ := hn y
  exact mem_iUnion.mpr ⟨n, or_iff_not_imp_left.mpr fun hy h ↦ hn ⟨not_not.mp hy, h⟩⟩

end TopologyByExample.CofiniteLineSums
