/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Group.Petals

/-!
# Countable tightness of the group

At each countable ordinal choose a neighborhood missing all elements under consideration
supported below that ordinal. Choose an element in a smaller neighborhood whose degree
threshold also bounds the number of tests. After thinning, a matrix of colors can reproduce
the values of a later element's tests on an earlier element, contradicting the choice of
the later neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set Topology MooreLSpace

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- Split a test into its contributions from the root and from the enumerated petal.
A coordinate of the root outside the support contributes zero. -/
theorem test_split (c : Ω → Ω → Color) (β : Ω) (x : Rows) (R : Finset Ω)
    {k : ℕ} (a : Fin k → Ω) (ha : ListsPetal (x.support \ R) a) :
    test c β x = (∑ α ∈ R, dot (weight c α β) (x α)) +
      ∑ i, dot (weight c (a i) β) (x (a i)) := by
  have h : x.support ⊆ R ∪ (x.support \ R) := by
    rw [Finset.union_sdiff_self_eq_union]
    exact Finset.subset_union_right
  rw [test, Finsupp.liftAddHom_apply, Finsupp.sum_of_support_subset x h _
    (fun _ _ ↦ map_zero _), Finset.sum_union Finset.disjoint_sdiff,
    ← ha.image_eq, Finset.sum_image ha.inj.injOn]

/-- Among any such choices an earlier element lies in the later neighborhood and is
supported strictly below the later index. -/
theorem exists_earlier (hc : RowPattern d c) (n : Ω → ℕ) (F : Ω → Finset Ω) (x : Ω → Rows)
    (hx : ∀ ξ, x ξ ∈ basic d c (max (n ξ) (F ξ).card) (F ξ)) :
    ∃ ξ η, ξ < η ∧ (∀ α ∈ (x ξ).support, α < η) ∧ x ξ ∈ basic d c (n η) (F η) := by
  classical
  let J : Ω → Finset Ω := fun ξ ↦ insert ξ ((x ξ).support ∪ F ξ)
  have hJ : ∀ ξ, ξ ∈ J ξ := fun ξ ↦ Finset.mem_insert_self _ _
  have hsup (ξ : Ω) : (x ξ).support ⊆ J ξ :=
    Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have htest (ξ : Ω) : F ξ ⊆ J ξ :=
    Finset.subset_union_right.trans (Finset.subset_insert _ _)
  obtain ⟨R, S₀, hS₀, hsep⟩ := exists_separatedPetals J hJ
  obtain ⟨S₁, hs₁, hS₁, k, a, ha⟩ := thin_list hS₀ fun ξ ↦ (x ξ).support \ R
  obtain ⟨S₂, hs₂, hS₂, l, b, hb⟩ := thin_list hS₁ fun ξ ↦ F ξ \ R
  -- Fix the root, the row values, and the binary output in each cell of the rectangle.
  let u := fun ξ i ↦ x ξ (a ξ i)
  let e := fun ξ i j ↦ dot (weight c (a ξ i) (b ξ j)) (u ξ i)
  obtain ⟨S, hs, hS, hconst⟩ := thin_constant hS₂ fun ξ ↦
    (n ξ, (fun r : R ↦ x ξ r), (fun r : R ↦ decide (r.val ∈ F ξ)), u ξ, e ξ)
  simp only [Prod.mk.injEq] at hconst
  have ha' (ξ) (hξ : ξ ∈ S) := ha ξ (hs₂ (hs hξ))
  have hb' (ξ) (hξ : ξ ∈ S) := hb ξ (hs hξ)
  have hsep' := hsep.mono (hs.trans (hs₂.trans hs₁))
  -- Make the matrix using one reference index. A cell may originally see the zero
  -- vector because of its order, but we can always reproduce its bit with a color.
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove hS
  have hu (i) : u ζ i ≠ 0 :=
    Finsupp.mem_support_iff.mp (Finset.sdiff_subset ((ha' ζ hζ).mem i))
  choose M hM using fun i j ↦ exists_color (u ζ i) (hu i) (e ζ i j)
  have hd (ξ) (hξ : ξ ∈ S) (i) : l ≤ d (a ξ i) := by
    have hl : l ≤ (F ξ).card := by
      rw [← (hb' ξ hξ).card]
      exact Finset.card_le_card Finset.sdiff_subset
    exact hl.trans ((le_max_right (n ξ) _).trans
      ((hx ξ).1 _ (Finset.sdiff_subset ((ha' ξ hξ).mem i))))
  obtain ⟨ξ, hξ, η, hη, hlt, hw⟩ := match_petals hc hJ hS hsep' a b
    (fun ξ hξ ↦ ⟨(ha' ξ hξ).inj, fun i ↦
      Finset.sdiff_subset_sdiff (hsup ξ) (Finset.Subset.refl _) ((ha' ξ hξ).mem i)⟩)
    (fun ξ hξ ↦ ⟨(hb' ξ hξ).inj, fun j ↦
      Finset.sdiff_subset_sdiff (htest ξ) (Finset.Subset.refl _) ((hb' ξ hξ).mem j)⟩) hd M
  obtain ⟨hn, hr, hf, -, -⟩ := hconst ξ hξ η hη
  refine ⟨ξ, η, hlt, fun α hα ↦ (hsep' ξ hξ η hη hlt α (hsup ξ hα)).1, ?_, ?_⟩
  · intro α hα
    rw [← hn]
    exact (le_max_left _ _).trans ((hx ξ).1 α hα)
  intro β hβ
  by_cases hroot : β ∈ R
  · have heq := congrFun hf ⟨β, hroot⟩
    apply (hx ξ).2 β
    simpa only [decide_eq_true_eq] using heq.trans (decide_eq_true hβ)
  -- For the remaining tests compare the complete sums with those of the later element.
  have hm : β ∈ Finset.univ.image (b η) := by
    rw [(hb' η hη).image_eq]
    exact Finset.mem_sdiff.mpr ⟨hβ, hroot⟩
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hm
  rw [← (hx η).2 _ hβ, test_split c _ _ R _ (ha' ξ hξ), test_split c _ (x η) R _ (ha' η hη)]
  congr 1
  · refine Finset.sum_congr rfl fun α hα ↦ ?_
    exact congrArg _ (congrFun hr ⟨α, hα⟩)
  · refine Finset.sum_congr rfl fun i _ ↦ ?_
    change dot (weight c (a ξ i) (b η j)) (u ξ i) = e η i j
    rw [hw i j, (hconst ξ hξ ζ hζ).2.2.2.1, (hconst η hη ζ hζ).2.2.2.2]
    exact hM i j

theorem tight_at_zero (hc : RowPattern d c) :
    letI := (rowBasis d c).topology
    ∀ A : Set Rows, (0 : Rows) ∈ closure A →
      ∃ C ⊆ A, C.Countable ∧ (0 : Rows) ∈ closure C := by
  let := (rowBasis d c).topology
  intro A hA
  by_contra h
  have bad (δ : Ω) : ∃ n F, ∀ x ∈ A, (∀ α ∈ x.support, α < δ) → x ∉ basic d c n F := by
    by_contra! hbad
    refine h ⟨A ∩ {x | ∀ α ∈ x.support, α < δ}, inter_subset_left,
      (countable_below δ).mono inter_subset_right, (zero_mem_closure_iff d c _).mpr ?_⟩
    intro n F
    obtain ⟨x, hx, hδ, hmem⟩ := hbad n F
    exact ⟨x, ⟨hx, hδ⟩, hmem⟩
  choose n F hmiss using bad
  choose x hxA hx using fun ξ ↦ (zero_mem_closure_iff d c A).mp hA (max (n ξ) (F ξ).card) (F ξ)
  obtain ⟨ξ, η, -, hξη, hmem⟩ := exists_earlier hc n F x hx
  exact hmiss η _ (hxA ξ) hξη hmem

/-- Translation moves the countable witness from zero to the prescribed closure point. -/
theorem rows_countablyTight (hc : RowPattern d c) :
    @CountablyTightSpace Rows (rowBasis d c).topology := by
  let := (rowBasis d c).topology
  have : IsTopologicalAddGroup Rows := (rowBasis d c).isTopologicalAddGroup
  refine ⟨fun A x hx ↦ ?_⟩
  let e : Rows ≃ₜ Rows := Homeomorph.addLeft (-x)
  have he : e x = 0 := neg_add_cancel x
  have hz : 0 ∈ closure (e '' A) := by
    rw [← e.image_closure, ← he]
    exact mem_image_of_mem e hx
  obtain ⟨C, hC, hcount, hcl⟩ := tight_at_zero hc _ hz
  refine ⟨e.symm '' C, ?_, hcount.image _, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hC hy
    simpa only [e.symm_apply_apply] using hz
  · rw [← e.symm.image_closure]
    exact ⟨_, hcl, he ▸ e.symm_apply_apply x⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326
