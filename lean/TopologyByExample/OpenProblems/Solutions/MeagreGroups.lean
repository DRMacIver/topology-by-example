/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Theorems.DenseTranslates

/-!
# Countably many translates of one nowhere dense set

Finitely many translations send pieces of a dense open set W n into V n.
To pack a meagre cover into the disjoint open sets V n, include the complement
of W (n+1) in the n-th piece too. A missed point must already lie outside W 0.
Compare Banakh, Guran and Ravsky, *Characterizing meager paratopological groups*,
Theorem 2.1(2). We follow the catalogue's naming of the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Function Topology MulOpposite

namespace TopologyByExample.OpenProblems.Solutions.MeagreGroups

open RecentProgress3Part2

/-- Nowhere dense pieces in disjoint open sets have nowhere dense union. -/
private theorem combine {X : Type*} [TopologicalSpace X] (V B : ℕ → Set X)
    (ho : ∀ n, IsOpen (V n)) (hd : Pairwise (Disjoint on V))
    (hn : ∀ n, IsNowhereDense (B n)) :
    IsNowhereDense (⋃ n, V n ∩ B n) := by
  let A := ⋃ n, V n ∩ B n
  rw [isNowhereDense_iff_forall_notMem_nhds]
  intro x hx hcl
  obtain ⟨n, hv, hb⟩ := mem_iUnion.mp hx
  have hsub : A ⊆ (V n)ᶜ ∪ B n := by
    intro y hy
    obtain ⟨m, hm, hbm⟩ := mem_iUnion.mp hy
    by_cases h : m = n
    · exact .inr (h ▸ hbm)
    exact .inl fun h' ↦ disjoint_left.mp (hd h) hm h'
  have hdense := closure_mono hsub
  rw [closure_union, (ho n).isClosed_compl.closure_eq] at hdense
  apply isNowhereDense_iff_forall_notMem_nhds.mp (hn n) x hb
  filter_upwards [hcl, (ho n).mem_nhds hv] with y hy hyv
  exact (hdense hy).resolve_left fun h ↦ h hyv

/-- TBE-OP-4432. A meagre Hausdorff semitopological group is left meagre. -/
public theorem op4432 : BanakhMeagerSemitopGroupIsLeftMeager := by
  intro G _ _ ht hT hm
  obtain ⟨S, hs, hc, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨s, hs', h1⟩ := mem_sUnion.mp (hcov (mem_univ (1 : G)))
  obtain ⟨A, rfl⟩ := hc.exists_eq_range ⟨s, hs'⟩
  have hi : Infinite G := by
    by_contra! hf
    have he := (isOpen_discrete s).interior_eq
    rw [← he] at h1
    exact disjoint_left.mp (isNowhereDense_iff_disjoint.mp (hs s hs'))
      (interior_subset h1) (interior_mono subset_closure h1)
  obtain ⟨V, F, ho, hd, hf⟩ := DenseTranslates.exists_disjoint_large G ht.2
  let W (n : ℕ) := ⋃ f ∈ F n, {x : G | x * f ∈ V n}
  have hw (n : ℕ) : IsNowhereDense (W n)ᶜ := by
    refine (isClosed_compl_and_isNowhereDense_compl.mpr ⟨?_, (hf n).2⟩).2
    exact isOpen_biUnion fun f _ ↦ (ho n).preimage (ht.2 f)
  let D (n : ℕ) := A n ∪ (W (n + 1))ᶜ
  let r (c : G) : G ≃ₜ G := ⟨Equiv.mulRight c, ht.2 c, ht.2 c⁻¹⟩
  let B (n : ℕ) := ⋃ f : F n, (r f.val) '' D n
  have hb (n : ℕ) : IsNowhereDense (B n) := by
    have : Finite (F n) := (hf n).1
    apply IsNowhereDense.iUnion
    intro f
    exact (r f.val).isInducing.isNowhereDense_image
      ((hs _ (mem_range_self n)).union (hw (n + 1)))
  let P := (W 0)ᶜ ∪ ⋃ n, V n ∩ B n
  let C : Set G := insert 1 ((fun f : G ↦ f⁻¹) '' (⋃ n, F n))
  refine ⟨P, C, (hw 0).union (combine V B ho hd hb), ?_, ?_⟩
  · exact ((countable_iUnion fun n ↦ (hf n).1.countable).image _).insert _
  intro x
  by_contra h
  have hall (n : ℕ) (hx : x ∈ W n) : x ∉ D n := by
    intro hxd
    obtain ⟨f, hfn, hxf⟩ := mem_iUnion₂.mp hx
    apply h
    refine ⟨x * f, .inr (mem_iUnion.mpr ⟨n, hxf, ?_⟩), f⁻¹,
      .inr (mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hfn⟩)), by simp⟩
    exact mem_iUnion.mpr ⟨⟨f, hfn⟩, x, hxd, rfl⟩
  have hx (n : ℕ) : x ∈ W n := by
    induction n with
    | zero =>
      by_contra hx
      exact h ⟨x, .inl hx, 1, mem_insert _ _, (mul_one _).symm⟩
    | succ n ih =>
      by_contra hx
      exact hall n ih (.inr hx)
  obtain ⟨_, ⟨n, rfl⟩, hxn⟩ := mem_sUnion.mp (hcov (mem_univ x))
  exact hall n (hx n) (.inl hxn)

/-- TBE-OP-4584 follows from TBE-OP-4432 by reversing multiplication. -/
public theorem op4584 :
    BanakhLeftMeagerSemitopGroupIsRightMeager := by
  rintro G _ _ hG hT ⟨A, C, hA, hC, cover⟩
  let r (c : G) : G ≃ₜ G :=
    ⟨Equiv.mulRight c, hG.2 c, hG.2 c⁻¹⟩
  have hm : IsMeagre (univ : Set G) := by
    apply (isMeagre_biUnion hC (f := fun c ↦ r c '' A)
      (fun c _ ↦ ((r c).isInducing.isNowhereDense_image hA).isMeagre)).mono
    intro g _
    obtain ⟨a, ha, c, hc, rfl⟩ := cover g
    exact mem_iUnion₂.mpr ⟨c, hc, a, ha, rfl⟩
  have hop : IsSemitopologicalGroup Gᵐᵒᵖ :=
    ⟨fun g ↦ continuous_op.comp ((hG.2 g.unop).comp continuous_unop),
     fun g ↦ continuous_op.comp ((hG.1 g.unop).comp continuous_unop)⟩
  have hm' : IsMeagre (univ : Set Gᵐᵒᵖ) := by
    simpa only [image_univ, opHomeomorph.surjective.range_eq] using
      opHomeomorph.isInducing.isMeagre_image hm
  obtain ⟨B, D, hB, hD, hcover⟩ := op4432 Gᵐᵒᵖ hop inferInstance hm'
  refine ⟨unop '' B, unop '' D, opHomeomorph.symm.isInducing.isNowhereDense_image hB,
    hD.image _, fun g ↦ ?_⟩
  obtain ⟨b, hb, d, hd, he⟩ := hcover (op g)
  exact ⟨unop d, mem_image_of_mem _ hd, unop b, mem_image_of_mem _ hb, congrArg unop he⟩

end TopologyByExample.OpenProblems.Solutions.MeagreGroups
