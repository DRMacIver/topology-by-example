/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeletedSquareCriterion
public import Mathlib.Topology.Baire.Lemmas

/-!
# Deleted squares of Baire spaces and separable spaces

In a Baire Hausdorff space with a point at which all neighbourhoods have countable
complement, isolated points are dense. The matching criterion therefore tests
functional countability using just these points. In the separable case a countable
dense set gives countable support directly, even without the Baire hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeletedSquare

variable {X : Type} [TopologicalSpace X] [T2Space X] {p : X}
  {Y : Type*} [TopologicalSpace Y] [T2Space Y]

omit [T2Space X] in
private theorem not_open [Uncountable X] (ht : Tendsto (id : X → X) cocountable (𝓝 p)) :
    ¬ IsOpen ({p} : Set X) := by
  intro h
  have hc : ({p}ᶜ : Set X).Countable := mem_cocountable.mp (ht (h.mem_nhds (mem_singleton p)))
  apply not_countable_univ (α := X)
  simpa only [compl_union_self] using hc.union (countable_singleton p)

private theorem trivial_support {X : Type} {Y : Type*} [Countable X] (f : Off X → Y) :
    HasCountableSupport f :=
  ⟨univ, to_countable _, fun x h ↦ (h (mem_univ x)).elim,
    fun x h ↦ (h (mem_univ x)).elim⟩

/-- A countable dense set suffices without any accumulation hypothesis. -/
theorem countable_support_of_separable [SeparableSpace X]
    (ht : Tendsto (id : X → X) cocountable (𝓝 p)) (hδ : IsGδ (diagonal Y))
    (f : C(Off X, Y)) : HasCountableSupport f := by
  by_cases hX : Countable X
  · exact trivial_support f
  let : Uncountable X := ⟨hX⟩
  have : NeBot (𝓝[≠] p) :=
    ⟨fun e ↦ not_open ht ((isOpen_singleton_iff_punctured_nhds p).mpr e)⟩
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let j : ↥(D \ {p}) → X := Subtype.val
  have : Countable ↥(D \ {p}) := (hc.mono sdiff_subset).to_subtype
  have hm : MatchingsAccumulate j := by
    intro ι _ x _ hx _ _
    have hι := hx.uncountable
    exact ((not_countable_iff.mpr hι) inferInstance).elim
  have hd' : Dense (range j) := by
    simpa only [j, Subtype.range_coe] using hd.sdiff_singleton p
  exact hm.countable_support Subtype.val_injective hd' (fun i ↦ i.property.2) ht hδ f

/-- The isolated points of a Baire Hausdorff space with a point having only cocountable
neighbourhoods are dense. -/
theorem dense_isolated [BaireSpace X] (ht : Tendsto (id : X → X) cocountable (𝓝 p)) :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  by_cases hu : U ⊆ {p}
  · have he := Subset.antisymm hu
      (singleton_subset_iff.mpr (show p ∈ U from (mem_singleton_iff.mp (hu hx)) ▸ hx))
    exact ⟨p, he.symm ▸ mem_singleton p, show IsOpen ({p} : Set X) from he ▸ ho⟩
  obtain ⟨y, hy, hne⟩ := not_subset.mp hu
  obtain ⟨V, W, hv, hw, hyv, hpw, hd⟩ := t2_separation (show y ≠ p from hne)
  have hc : (U ∩ V).Countable :=
    (mem_cocountable.mp (ht (hw.mem_nhds hpw))).mono
      (fun _ hz ↦ fun h ↦ disjoint_left.mp hd hz.2 h)
  by_contra h
  apply not_isMeagre_of_isOpen (ho.inter hv) ⟨y, hy, hyv⟩
  have hm : IsMeagre (⋃ z ∈ U ∩ V, ({z} : Set X)) := by
    refine isMeagre_biUnion hc fun z hz ↦ IsNowhereDense.isMeagre ?_
    have : NeBot (𝓝[≠] z) :=
      ⟨fun e ↦ h ⟨z, hz.1, (isOpen_singleton_iff_punctured_nhds z).mpr e⟩⟩
    change interior (closure {z}) = ∅
    rw [closure_singleton]
    exact interior_singleton z
  exact hm.mono fun z hz ↦ mem_iUnion₂.mpr ⟨z, hz, mem_singleton z⟩

/-- In the Baire case one can use the set of all isolated points in the support theorem. -/
theorem countable_support_of_baire [BaireSpace X]
    (ht : Tendsto (id : X → X) cocountable (𝓝 p))
    (hm : MatchingsAccumulate (Subtype.val : {x : X // IsOpen ({x} : Set X)} → X))
    (hδ : IsGδ (diagonal Y)) (f : C(Off X, Y)) : HasCountableSupport f := by
  by_cases hX : Countable X
  · exact trivial_support f
  let : Uncountable X := ⟨hX⟩
  refine hm.countable_support Subtype.val_injective ?_ ?_ ht hδ f
  · exact (dense_isolated ht).mono fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩
  · exact fun i e ↦ not_open ht (e ▸ i.property)

/-- For a Baire Hausdorff space, a point with cocountable neighbourhoods reduces
functional countability of the deleted square to a test on isolated pairs. -/
theorem countable_range_iff_of_baire [BaireSpace X]
    (ht : Tendsto (id : X → X) cocountable (𝓝 p)) :
    (∀ f : C(Off X, ℝ), (range f).Countable) ↔
    MatchingsAccumulate (Subtype.val : {x : X // IsOpen ({x} : Set X)} → X) :=
  ⟨matchingsAccumulate_of_countable_range Subtype.val_injective (fun i ↦ i.property),
    fun hm f ↦ (countable_support_of_baire ht hm isClosed_diagonal.isGδ f).countable_range⟩

end TopologyByExample.DeletedSquare
