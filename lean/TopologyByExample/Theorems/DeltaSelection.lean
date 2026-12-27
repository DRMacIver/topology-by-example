/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaPytkeevCover
public import TopologyByExample.Theorems.GroupableSubcovers
import TopologyByExample.Theorems.GammaPowers

/-!
# The Gerlits–Nagy δ property

The lower limit operation is compatible with uniform finite powers. The countable
refinement by intersections of infinite families permits grouping even in the
absence of a single γ-subcover. Both the δ and γ properties pass to closed subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.SelectionPrinciples

open FinitePowerSelection

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The Gerlits–Nagy δ property is invariant under homeomorphisms. -/
theorem GerlitsNagyDelta.invariant (e : X ≃ₜ Y) : GerlitsNagyDelta X ↔ GerlitsNagyDelta Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective, fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- Every finite power of a δ-space has the δ property. -/
theorem GerlitsNagyDelta.pi (h : GerlitsNagyDelta X) (ι : Type*) [Finite ι] :
    GerlitsNagyDelta (ι → X) := by
  intro U hu L hl hlim
  let D := {A : Set X | ∃ W ∈ L, univ.pi (fun _ : ι ↦ A) ⊆ W}
  have hd : uniformFamily U ⊆ D := by
    rintro A ⟨_, W, hw, hs⟩
    exact ⟨W, hl hw, hs⟩
  obtain ⟨W, hw, hs⟩ := h _ (uniformFamily_isOmega hu) D hd (by
    intro A ha
    choose B hb hAB using ha
    refine ⟨_, hlim B hb, fun x hx ↦ ?_⟩
    have he : ∀ᶠ n in atTop, ∀ i, x i ∈ A n := by
      refine eventually_all.mpr fun i ↦ ?_
      obtain ⟨m, hm⟩ := mem_iUnion.mp (hx i trivial)
      exact eventually_atTop.mpr ⟨m, fun n hn ↦ mem_iInter.mp hm ⟨n, hn⟩⟩
    obtain ⟨m, hm⟩ := eventually_atTop.mp he
    exact mem_iUnion.mpr ⟨m, mem_iInter.mpr fun n ↦
      hAB n.val fun i _ ↦ hm n.val n.property i⟩)
  rw [pi_univ] at hs
  exact univ_subset_iff.mp hs ▸ hw

/-- A countable refinement by intersections of infinite families gives disjoint blocks.
In each round choose a fresh member of each of the first few families. -/
theorem HasPytkeevRefinement.groupable {U : Set (Set X)} (h : HasPytkeevRefinement U univ)
    (hu : U ∈ omegaCovers X) : ∃ V ⊆ U, OmegaGroupable V := by
  classical
  obtain ⟨V, hv, hc⟩ := h
  choose f hmem hfresh using fun i (S : Finset (Set X)) ↦ (hv i).2.exists_notMem_finset S
  let B (n : ℕ) (S : Finset (Set X)) := (Finset.range (n + 1)).image fun i ↦ f i S
  let S : ℕ → Finset (Set X) := Nat.rec ∅ (fun n s ↦ s ∪ B n s)
  have he (n : ℕ) : S (n + 1) = S n ∪ B n (S n) := rfl
  have hm : Monotone S := monotone_nat_of_le_succ fun n ↦ by
    rw [he]
    exact Finset.subset_union_left
  let W (n : ℕ) : Set (Set X) := B n (S n)
  have hw (n i : ℕ) (hi : i ≤ n) : f i (S n) ∈ W n :=
    Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))
  have hd (i j : ℕ) (hij : i < j) : Disjoint (W i) (W j) := by
    refine disjoint_left.mpr fun A ha hb ↦ ?_
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hb
    apply hfresh k (S j)
    apply hm hij
    rw [he]
    exact Finset.mem_union_right _ ha
  refine omegaGroupable_of_blocks hu W (fun n ↦
    ⟨(B n (S n)).finite_toSet, ⟨_, hw n n le_rfl⟩, ?_⟩) (fun i j hij ↦ ?_) fun s ↦ ?_
  · intro A ha
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
    exact (hv i).1 (hmem i (S n))
  · exact hij.lt_or_gt.elim (hd i j) fun hji ↦ (hd j i hji).symm
  obtain ⟨i, hi⟩ := hc s (subset_univ _)
  filter_upwards [eventually_ge_atTop i] with n hn
  exact ⟨_, hw n i hn, hi _ (hmem i (S n))⟩

/-- Every open ω-cover of a δ-space has a groupable ω-subcover. -/
theorem GerlitsNagyDelta.omegaChooseGroupable (h : GerlitsNagyDelta X) :
    OmegaChooseGroupable X :=
  fun U hu ↦ (h.pytkeev_refinement U hu).groupable hu

private theorem lift_omegaCover {f : X → Y} (hf : IsInducing f) (hr : IsClosed (range f))
    {U : Set (Set X)} (hu : U ∈ omegaCovers X) :
    {B : Set Y | IsOpen B ∧ f ⁻¹' B ∈ U} ∈ omegaCovers Y := by
  classical
  refine mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ h.1)
    (fun h ↦ hu.1.not_univ h.2) fun F ↦ ?_
  let S := (F : Set Y) ∩ range f
  have : Finite S := (F.finite_toSet.inter_of_left _).to_subtype
  choose g hg using fun y : S ↦ y.property.2
  obtain ⟨A, ha, hs⟩ := hu.2.finite_subset (finite_range g).toFinset
  rw [Finite.coe_toFinset] at hs
  obtain ⟨W, hw, he⟩ := hf.isOpen_iff.mp (hu.1.isOpen _ ha)
  refine ⟨W ∪ (range f)ᶜ, ⟨hw.union hr.isOpen_compl, ?_⟩, fun y hy ↦ ?_⟩
  · simpa only [preimage_union, preimage_compl, preimage_range, compl_univ, union_empty, he]
      using ha
  by_cases h : y ∈ range f
  · left
    let z : S := ⟨y, hy, h⟩
    have hz : g z ∈ f ⁻¹' W := he.symm ▸ hs (mem_range_self _)
    exact (show f (g z) = y from hg z) ▸ (show f (g z) ∈ W from hz)
  exact Or.inr h

/-- The γ property pulls back along inducing maps with closed range. -/
theorem OmegaGamma.of_isInducing (h : OmegaGamma Y) {f : X → Y} (hf : IsInducing f)
    (hr : IsClosed (range f)) : OmegaGamma X := by
  intro U hu
  obtain ⟨V, hv, hg⟩ := h _ (lift_omegaCover hf hr hu)
  obtain ⟨A, ha, hi⟩ := hg.2.exists_injective_seq
  have hm (n) : f ⁻¹' A n ∈ U := (hv (ha n)).2
  exact ⟨_, range_subset_iff.mpr hm, range_mem_gammaCovers_of_eventually _
    (fun n ↦ hu.1.isOpen _ (hm n)) (fun n he ↦ hu.1.not_univ (he ▸ hm n))
    fun x ↦ hg.2.eventually_mem_of_injective ha hi (f x)⟩

/-- The δ property pulls back along inducing maps with closed range. -/
theorem GerlitsNagyDelta.of_isInducing (h : GerlitsNagyDelta Y) {f : X → Y}
    (hf : IsInducing f) (hr : IsClosed (range f)) : GerlitsNagyDelta X := by
  intro U hu L hl hlim
  refine h _ (lift_omegaCover hf hr hu) {B | f ⁻¹' B ∈ L} (fun _ hb ↦ hl hb.2) ?_
  intro A ha
  change f ⁻¹' _ ∈ L
  simp only [preimage_iUnion, preimage_iInter]
  exact hlim _ ha

end TopologyByExample.SelectionPrinciples
