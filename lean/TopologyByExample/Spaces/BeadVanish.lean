/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BeadChain

/-!
# Vanishing homology on a two-sided chain of copies

The links of each block specialise to its marked point. Thus each
block has the homotopy type of the original space. Consecutive blocks
meet in just one link, allowing induction on the length of an interval
of blocks. Every singular homology class comes from such an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.BeadChain

variable {X : Type*} (p : X)

private def region (a : ℤ) (k : ℕ) : Set (BeadChain p) :=
  ⋃ i ∈ Icc a (a + k), block p i

private theorem region_succ (a : ℤ) (k : ℕ) :
    region p a (k + 1) = region p a k ∪ block p (a + k + 1) := by
  ext z
  constructor
  · intro hz
    obtain ⟨i, ⟨hi, hi'⟩, h⟩ := mem_iUnion₂.mp hz
    by_cases he : i = a + k + 1
    · exact Or.inr (he ▸ h)
    exact Or.inl (mem_iUnion₂.mpr ⟨i, ⟨hi, by omega⟩, h⟩)
  · rintro (hz | hz)
    · obtain ⟨i, ⟨hi, hi'⟩, h⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨i, ⟨hi, by omega⟩, h⟩
    exact mem_iUnion₂.mpr ⟨_, ⟨by omega, by omega⟩, hz⟩

private theorem overlap (a : ℤ) (k : ℕ) :
    region p a k ∩ block p (a + k + 1) = {link (a + k)} := by
  ext z
  constructor
  · rintro ⟨h, hz⟩
    obtain ⟨i, ⟨-, hi⟩, h⟩ := mem_iUnion₂.mp h
    cases z with
    | bead j x =>
      rw [bead_mem_block] at hz h
      omega
    | link j =>
      rw [link_mem_block] at hz h
      exact congrArg link (show j = a + k by omega)
  · rintro rfl
    exact ⟨mem_iUnion₂.mpr ⟨a + k, ⟨by omega, le_rfl⟩,
      (link_mem_block _ _ _).mpr (.inr rfl)⟩, (link_mem_block _ _ _).mpr (.inl (by omega))⟩

variable [TopologicalSpace X]

/-- Collapsing the two links of a block to the marked point is a homotopy equivalence. -/
def blockEquiv (i : ℤ) : ContinuousMap.HomotopyEquiv (block p i) X where
  toFun := (retract p i).comp ⟨Subtype.val, continuous_subtypeVal⟩
  invFun := ⟨fun x ↦ ⟨bead i x, (bead_mem_block p i i x).mpr rfl⟩,
    (inc p i).continuous.subtype_mk _⟩
  left_inv := by
    apply ContinuousMap.Homotopic.symm
    apply SpecializationContractions.homotopic_of_specializes
    intro z
    rw [subtype_specializes_iff]
    change z.val ⤳ bead i (project p i z.val)
    rcases z with ⟨z, rfl | rfl | ⟨x, rfl⟩⟩
    · exact jump_left p i
    · exact jump_right p i
    simpa only [project_self] using (specializes_rfl (x := bead i x))
  right_inv := ⟨(ContinuousMap.Homotopy.refl _).cast rfl (ContinuousMap.ext (project_self p i))⟩

private theorem vanish_union (R : Type) [CommRing R] (n : ℕ)
    {U V : Set X} {x : X} (hu : IsOpen U) (hv : IsOpen V) (he : U ∩ V = {x})
    (hU : Subsingleton (SingularHomology R U (n + 1)))
    (hV : Subsingleton (SingularHomology R V (n + 1))) :
    Subsingleton (SingularHomology R ↥(U ∪ V) (n + 1)) := by
  let r : ↥(U ∪ V) → X := Subtype.val
  have hr : IsEmbedding r := IsEmbedding.subtypeVal
  have hu' := hr.homeomorphOfSubsetRange (s := U)
    (by rw [show range r = U ∪ V from Subtype.range_val]; exact subset_union_left)
  have hv' := hr.homeomorphOfSubsetRange (s := V)
    (by rw [show range r = U ∪ V from Subtype.range_val]; exact subset_union_right)
  have hx : x ∈ U ∩ V := he.symm ▸ mem_singleton x
  let S := r ⁻¹' U ∩ r ⁻¹' V
  have : Nonempty S := ⟨⟨⟨x, Or.inl hx.1⟩, hx⟩⟩
  have eq (z : S) : r z.val = x :=
    mem_singleton_iff.mp (he ▸ (show r z.val ∈ U ∩ V from z.property))
  have : Subsingleton S := ⟨fun z w ↦ Subtype.ext (hr.injective ((eq z).trans (eq w).symm))⟩
  exact PointStar.union_vanish R (hu.preimage hr.continuous) (hv.preimage hr.continuous)
    (by rw [← preimage_union]; exact eq_univ_of_forall fun z ↦ z.property) n
    (Homeomorph.singularHomologyEquiv R hu' (n + 1)).toEquiv.subsingleton
    (Homeomorph.singularHomologyEquiv R hv' (n + 1)).toEquiv.subsingleton

private theorem region_vanish (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X (n + 1))) (a : ℤ) (k : ℕ) :
    Subsingleton (SingularHomology R (region p a k) (n + 1)) := by
  have hb (i : ℤ) :=
    (homotopyEquivSingularHomologyEquiv R (blockEquiv p i) (n + 1)).toEquiv.subsingleton
  induction k with
  | zero =>
    rw [show region p a 0 = block p a by simp [region]]
    exact hb a
  | succ k ih =>
    rw [region_succ]
    exact vanish_union R n (isOpen_biUnion fun i _ ↦ open_block p i)
      (open_block p _) (overlap p a k) ih (hb _)

private theorem compact_region (S : Set (BeadChain p)) (hs : IsCompact S) :
    ∃ a k, S ⊆ region p a k := by
  obtain ⟨F, hF⟩ := compact_blocks p S hs
  obtain ⟨a, ha⟩ := F.finite_toSet.bddBelow
  obtain ⟨b, hb⟩ := F.finite_toSet.bddAbove
  refine ⟨a, (b - a).toNat, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hF hz)
  have hi' : i ≤ b := hb hi
  exact mem_iUnion₂.mpr ⟨i, ⟨ha hi, by omega⟩, h⟩

/-- Vanishing of singular homology in a positive degree passes to the chain of copies. -/
theorem vanish (R : Type) [CommRing R] (n : ℕ)
    (h : Subsingleton (SingularHomology R X (n + 1))) :
    Subsingleton (SingularHomology R (BeadChain p) (n + 1)) := by
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨S, hs, y, rfl⟩ := compact_support_singularHomology R _ x
  obtain ⟨a, k, hS⟩ := compact_region p S hs
  let f : C(S, region p a k) := ⟨inclusion hS, continuous_inclusion hS⟩
  let g : C(region p a k, BeadChain p) := ⟨Subtype.val, continuous_subtypeVal⟩
  change singularHomologyMap R (g.comp f) (n + 1) y = 0
  rw [singularHomologyMap_comp, ConcreteCategory.comp_apply,
    (region_vanish p R n h a k).elim (singularHomologyMap R f (n + 1) y) 0, map_zero]

end TopologyByExample.BeadChain
