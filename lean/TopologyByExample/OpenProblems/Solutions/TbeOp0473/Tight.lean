/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Basic

/-!
# Countable tightness with separate row constraints

This adapts the petal and tightness arguments of TbeOp0326.Group.Petals and
TbeOp0326.Group.Tightness. Earlier tests in the common root are fixed by thinning.
For all remaining tests a single orthogonal color on each row suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- Transfer the constant row property to two different indices, with the row index earlier.
The two families need not have equal sizes or be nonempty at each index. -/
theorem match_rows {d : Ω → ℕ} {c : Ω → Ω → Color} (hc : RowConstant d c)
    {J : Ω → Finset Ω} (hJ : ∀ ξ, ξ ∈ J ξ)
    {R : Finset Ω} {S : Set Ω} (hS : ¬BddAbove S) (hs : SeparatedPetals J R S)
    {k l : ℕ} (a : Ω → Fin k → Ω) (b : Ω → Fin l → Ω)
    (ha : ∀ ξ ∈ S, Function.Injective (a ξ) ∧ ∀ i, a ξ i ∈ J ξ \ R)
    (hb : ∀ ξ ∈ S, Function.Injective (b ξ) ∧ ∀ j, b ξ j ∈ J ξ \ R)
    (hd : ∀ ξ ∈ S, ∀ i, l ≤ d (a ξ i)) (M : Fin k → Color) :
    ∃ ξ ∈ S, ∃ η ∈ S, ξ < η ∧ ∀ i j, weight c (a ξ i) (b η j) = (M i).val := by
  have high {m : ℕ} (f : Ω → Fin m → Ω) (hf : ∀ ξ ∈ S, ∀ i, f ξ i ∈ J ξ \ R)
      {T : Set Ω} (hTS : T ⊆ S) (hT : ¬BddAbove T) (γ : Ω) :
      ∃ t ∈ f '' T, ∀ i, γ < t i := by
    obtain ⟨ξ, hξ, hx⟩ := not_bddAbove_iff.mp hT γ
    obtain ⟨η, hη, hy⟩ := not_bddAbove_iff.mp hT ξ
    exact ⟨_, ⟨η, hη, rfl⟩, fun i ↦ hx.trans
      ((hs ξ (hTS hξ) η (hTS hη) hy ξ (hJ ξ)).2 _ (hf η (hTS hη) i))⟩
  by_cases hkl : 0 < k ∧ 0 < l
  · obtain ⟨U, hUS, V, hVS, huv, hU, hV⟩ := exists_split hS
    obtain ⟨_, ⟨ξ, hξ, rfl⟩, _, ⟨η, hη, rfl⟩, hlt, hval⟩ :=
      hc.2 k l hkl.1 hkl.2 (a '' U) (b '' V)
        (high a (fun ξ hξ ↦ (ha ξ hξ).2) hUS hU)
        (high b (fun ξ hξ ↦ (hb ξ hξ).2) hVS hV)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact (ha ξ (hUS hξ)).1)
        (by rintro _ ⟨η, hη, rfl⟩; exact (hb η (hVS hη)).1)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact hd ξ (hUS hξ)) M
    have hne : ξ ≠ η := fun h ↦ disjoint_left.mp huv hξ (h.symm ▸ hη)
    have hx := hUS hξ
    have hy := hVS hη
    refine ⟨ξ, hx, η, hy, hne.lt_or_gt.resolve_right ?_, fun i j ↦ ?_⟩
    · intro h
      let i : Fin k := ⟨0, hkl.1⟩
      let j : Fin l := ⟨0, hkl.2⟩
      exact (hlt i j).asymm ((hs η hy ξ hx h _ (Finset.sdiff_subset ((hb η hy).2 j))).2
        _ ((ha ξ hx).2 i))
    · rw [weight, ite_eq_left (hlt i j), hval i j]
  · obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp hS ξ
    exact ⟨ξ, hξ, η, hη, hlt, fun i j ↦ (hkl ⟨i.pos, j.pos⟩).elim⟩

/-- Among any such choices an earlier element lies in the later neighborhood and is
supported strictly below the later index. -/
theorem exists_earlier (hc : RowConstant d c) (n : Ω → ℕ) (F : Ω → Finset Ω) (x : Ω → Rows)
    (hx : ∀ ξ, x ξ ∈ rowKernel d c (max (n ξ) (F ξ).card) (F ξ)) :
    ∃ ξ η, ξ < η ∧ (∀ α ∈ (x ξ).support, α < η) ∧ x ξ ∈ rowKernel d c (n η) (F η) := by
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
  -- Fix the root, the row values, and the tests belonging to the root.
  let u := fun ξ i ↦ x ξ (a ξ i)
  obtain ⟨S, hs, hS, hconst⟩ := thin_constant hS₂ fun ξ ↦
    (n ξ, (fun r : R ↦ x ξ r), (fun r : R ↦ decide (r.val ∈ F ξ)), u ξ)
  simp only [Prod.mk.injEq] at hconst
  have ha' (ξ) (hξ : ξ ∈ S) := ha ξ (hs₂ (hs hξ))
  have hb' (ξ) (hξ : ξ ∈ S) := hb ξ (hs hξ)
  have hsep' := hsep.mono (hs.trans (hs₂.trans hs₁))
  -- Choose a color killing the row, uniformly over all later non-root tests.
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove hS
  have hu (i) : u ζ i ≠ 0 :=
    Finsupp.mem_support_iff.mp (Finset.sdiff_subset ((ha' ζ hζ).mem i))
  choose M hM using fun i ↦ exists_color (u ζ i) (hu i) 0
  have hd (ξ) (hξ : ξ ∈ S) (i) : l ≤ d (a ξ i) := by
    have hl : l ≤ (F ξ).card := by
      rw [← (hb' ξ hξ).card]
      exact Finset.card_le_card Finset.sdiff_subset
    exact hl.trans ((le_max_right (n ξ) _).trans
      ((hx ξ).1 _ (Finset.sdiff_subset ((ha' ξ hξ).mem i))))
  obtain ⟨ξ, hξ, η, hη, hlt, hw⟩ := match_rows hc hJ hS hsep' a b
    (fun ξ hξ ↦ ⟨(ha' ξ hξ).inj, fun i ↦
      Finset.sdiff_subset_sdiff (hsup ξ) (Finset.Subset.refl _) ((ha' ξ hξ).mem i)⟩)
    (fun ξ hξ ↦ ⟨(hb' ξ hξ).inj, fun j ↦
      Finset.sdiff_subset_sdiff (htest ξ) (Finset.Subset.refl _) ((hb' ξ hξ).mem j)⟩) hd M
  obtain ⟨hn, hr, hf, -⟩ := hconst ξ hξ η hη
  refine ⟨ξ, η, hlt, fun α hα ↦ (hsep' ξ hξ η hη hlt α (hsup ξ hα)).1, ?_, ?_⟩
  · intro α hα
    rw [← hn]
    exact (le_max_left _ _).trans ((hx ξ).1 α hα)
  intro β hβ
  by_cases hroot : β ∈ R
  · have heq := congrFun hf ⟨β, hroot⟩
    apply (hx ξ).2 β
    simpa only [decide_eq_true_eq] using heq.trans (decide_eq_true hβ)
  intro α
  by_cases hα : α ∈ R
  · rw [show x ξ α = x η α from congrFun hr ⟨α, hα⟩]
    exact (hx η).2 β hβ α
  by_cases hxα : α ∈ (x ξ).support
  · have hm : β ∈ Finset.univ.image (b η) := by
      rw [(hb' η hη).image_eq]
      exact Finset.mem_sdiff.mpr ⟨hβ, hroot⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hm
    have hm' : α ∈ Finset.univ.image (a ξ) := by
      rw [(ha' ξ hξ).image_eq]
      exact Finset.mem_sdiff.mpr ⟨hxα, hα⟩
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hm'
    change dot (weight c (a ξ i) (b η j)) (u ξ i) = 0
    rw [hw i j, (hconst ξ hξ ζ hζ).2.2.2]
    exact hM i
  rw [Finsupp.notMem_support_iff.mp hxα, map_zero]

theorem tight_at_zero (hc : RowConstant d c) :
    letI := (kernelBasis d c).topology
    ∀ A : Set Rows, (0 : Rows) ∈ closure A →
      ∃ C ⊆ A, C.Countable ∧ (0 : Rows) ∈ closure C := by
  let := (kernelBasis d c).topology
  intro A hA
  by_contra h
  have bad (δ : Ω) : ∃ n F, ∀ x ∈ A, (∀ α ∈ x.support, α < δ) → x ∉ rowKernel d c n F := by
    by_contra! hbad
    refine h ⟨A ∩ {x | ∀ α ∈ x.support, α < δ}, inter_subset_left,
      (countable_below δ).mono inter_subset_right, (zero_mem_closure_kernel d c _).mpr ?_⟩
    intro n F
    obtain ⟨x, hx, hδ, hmem⟩ := hbad n F
    exact ⟨x, ⟨hx, hδ⟩, hmem⟩
  choose n F hmiss using bad
  choose x hxA hx using fun ξ ↦ (zero_mem_closure_kernel d c A).mp hA (max (n ξ) (F ξ).card) (F ξ)
  obtain ⟨ξ, η, -, hξη, hmem⟩ := exists_earlier hc n F x hx
  exact hmiss η _ (hxA ξ) hξη hmem

/-- Translation moves the countable witness from zero to the prescribed closure point. -/
theorem countablyTight_kernel (hc : RowConstant d c) :
    @CountablyTightSpace Rows (kernelBasis d c).topology := by
  let := (kernelBasis d c).topology
  have : IsTopologicalAddGroup Rows := (kernelBasis d c).isTopologicalAddGroup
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

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
