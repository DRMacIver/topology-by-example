/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.DiscreteSubset

/-!
# Testing sequential closedness on compact Hausdorff subspaces

In a well-filtered T₁ space the cofinite subsets of an infinite countable set
cannot all be compact. Extract an infinite discrete subset, then adjoin the limit
when the original set is the range of a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactTests

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- A countably infinite set in a well-filtered T₁ space contains an infinite discrete set. -/
theorem infinite_discrete_subset [WellFilteredSpace X] {R : Set X}
    (hc : R.Countable) (hi : R.Infinite) :
    ∃ D ⊆ R, D.Infinite ∧ IsDiscrete D := by
  let F : Set (Set X) := {S | S ⊆ R ∧ (R \ S).Finite}
  have hn : F.Nonempty := ⟨R, Subset.rfl, by simp⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro A ⟨ha, hfa⟩ B ⟨hb, hfb⟩
    exact ⟨A ∩ B, ⟨inter_subset_left.trans ha,
      (hfa.union hfb).subset (by grind)⟩, inter_subset_left, inter_subset_right⟩
  have he : ⋂₀ F ⊆ (∅ : Set X) := by
    intro x hx
    have h : R \ {x} ∈ F := ⟨sdiff_subset, (finite_singleton x).subset (by grind)⟩
    exact False.elim ((mem_sInter.mp hx _ h).2 rfl)
  by_contra! h
  have hcs : ∀ S ∈ F, IsCompact S ∧ IsSaturated S := by
    intro S hs
    refine ⟨(hc.mono hs.1).isLindelof.isCompact ?_, Subset.antisymm ?_ (subset_saturation S)⟩
    · apply isCountablyCompact_iff_infinite_subset_has_accPt.mpr
      intro D hD hiD
      by_contra! ha
      exact h D (hD.trans hs.1) hiD (isDiscrete_iff_discreteTopology.mpr
        (discreteTopology_of_noAccPts fun x hx ↦ ha x (hD hx)))
    · intro x hx
      by_contra hxs
      have hu : S ⊆ {x}ᶜ := by simpa using hxs
      exact mem_sInter.mp hx _ ⟨isOpen_compl_singleton, hu⟩ rfl
  obtain ⟨S, hs, hse⟩ :=
    WellFilteredSpace.exists_subset_of_sInter_subset F hn hd hcs ∅ isOpen_empty he
  exact hi (hs.2.subset fun x hx ↦ ⟨hx, fun hxs ↦ hse hxs⟩)

private theorem t2_insert {D : Set X} (hd : IsDiscrete D) (x : X) :
    T2Space (↥(insert x D)) := by
  have iso (a : ↥(insert x D)) (ha : a.val ≠ x) : IsOpen ({a} : Set (↥(insert x D))) := by
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd a.val
      ((mem_insert_iff.mp a.property).resolve_left ha)
    have eq : (Subtype.val : ↥(insert x D) → X) ⁻¹' (U ∩ {x}ᶜ) = {a} := by
      ext b
      have hb := mem_insert_iff.mp b.property
      simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff,
        ← Subtype.val_inj]
      constructor
      · rintro ⟨hbu, hbx⟩
        have h : b.val ∈ U ∩ D := ⟨hbu, hb.resolve_left hbx⟩
        rwa [he, mem_singleton_iff] at h
      · intro h
        have ha' : a.val ∈ U ∩ D := he.symm ▸ mem_singleton a.val
        exact h.symm ▸ And.intro ha'.1 ha
    exact eq ▸ (hu.inter isOpen_compl_singleton).preimage continuous_subtypeVal
  constructor
  intro a b hab
  by_cases ha : a.val = x
  · have hb : b.val ≠ x := fun h ↦ hab (Subtype.ext (ha.trans h.symm))
    exact ⟨{b}ᶜ, {b}, isOpen_compl_singleton, iso b hb, hab, rfl, disjoint_compl_left⟩
  exact ⟨{a}, {a}ᶜ, iso a ha, isOpen_compl_singleton, rfl, Ne.symm hab, disjoint_compl_right⟩

/-- Compact Hausdorff subspaces detect closedness in well-filtered sequential T₁ spaces. -/
theorem kThree_of_sequential_wellFiltered [WellFilteredSpace X] [SequentialSpace X] :
    KThree X := by
  constructor
  intro A h
  apply IsSeqClosed.isClosed
  intro u x hu hx
  by_contra hxa
  have hr : range u ⊆ A := range_subset_iff.mpr hu
  have hi : (range u).Infinite := fun hf ↦ hxa (hr (hf.isClosed.mem_of_tendsto hx
    (Eventually.of_forall fun n ↦ mem_range_self n)))
  obtain ⟨D, hdr, hdi, hd⟩ := infinite_discrete_subset (countable_range u) hi
  have ht : Tendsto (Subtype.val : D → X) cofinite (𝓝 x) := by
    rw [← Nat.cofinite_eq_atTop] at hx
    intro U hU
    have hf := (mem_cofinite.mp (hx hU)).image u
    apply mem_cofinite.mpr
    refine (hf.preimage (Subtype.val_injective.injOn)).subset ?_
    intro d hdu
    obtain ⟨n, hn⟩ := hdr d.property
    exact ⟨n, fun hnu ↦ hdu (show d.val ∈ U from hn ▸ hnu), hn⟩
  have hk : IsCompact (insert x D) := by
    simpa only [Subtype.range_coe] using ht.isCompact_insert_range_of_cofinite
  have := isCompact_iff_compactSpace.mp hk
  have hc := (h _ hk (t2_insert hd x)).isCompact.image continuous_subtypeVal
  rw [image_preimage_eq_inter_range, Subtype.range_coe, show A ∩ insert x D = D from
    by have := hdr.trans hr; grind] at hc
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have hf := (isCompact_iff_isCompact_univ.mp hc).finite_of_discrete
  exact hdi (by simpa using hf.image (Subtype.val : D → X))

end TopologyByExample.CompactTests
