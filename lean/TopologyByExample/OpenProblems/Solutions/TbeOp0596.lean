/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# TBE-OP-0596: Fixed-point-free homeomorphisms of compact zero-dimensional homogeneous spaces

We disprove `PearlTopologyProceedings1.PearlH06InfiniteHomogCompactZeroDimHomeoFPP` (van Douwen's
Problem H6 in Pearl, *Problems from Topology Proceedings*, 2003, p. 35): no infinite (in fact, no
nontrivial) compact Hausdorff zero-dimensional homogeneous space has the fixed-point property for
autohomeomorphisms.

## Proof overview

Let `X` be a nontrivial compact Hausdorff zero-dimensional homogeneous space.

1. **Clopen swap involution (`clopenSwap`):** Given a clopen set `C ⊆ X` and an autohomeomorphism
   `h : X ≃ₜ X` with `Disjoint C (h '' C)`, the piecewise map swapping `C` with `h '' C` via `h`
   and `h.symm` and fixing `(C ∪ h '' C)ᶜ` is a homeomorphic involution of `X`.
2. **Finite clopen displacing cover:** For each `x ∈ X`, nontriviality, homogeneity, the Hausdorff
   property, and zero-dimensionality yield a clopen neighborhood `C x` of `x` and `h x : X ≃ₜ X`
   with `Disjoint (C x) (h x '' C x)`. Compactness extracts a finite subcover `{C x | x ∈ s}`.
3. **Induction over the finite cover:** By induction on `t : Finset X`, we build a clopen set
   `A ⊇ ⋃ x ∈ t, C x` and `f : X ≃ₜ X` with `∀ y ∈ A, f y ≠ y` and `∀ y ∉ A, f y = y`. To absorb
   `V := C a` (with displacing homeomorphism `h := h a`), split `D := V \ A` into clopen sets
   `D₁ := D ∩ h ⁻¹' Aᶜ` and `D₂ := D ∩ h ⁻¹' A`. First composing `f` with the clopen swap of `D₁`
   expands the moving set to `A' := A ∪ D₁ ∪ h '' D₁` (disjoint from `D₂`, with `h '' D₂ ⊆ A'`);
   then composing with the clopen swap of `D₂` expands the moving set to `A' ∪ D₂ ⊇ A ∪ V`.
4. Taking `t = s` gives `A = univ` and hence a fixed-point-free autohomeomorphism of `X`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0596

open TopologyByExample TopologyByExample.OpenProblems
open Filter Set Topology

section ClopenSwap

variable {X : Type*} [TopologicalSpace X]

private def clopenSwapFun (h : X ≃ₜ X) (C : Set X) (x : X) : X :=
  open Classical in
  if x ∈ C then h x else if x ∈ h '' C then h.symm x else x

private lemma clopenSwapFun_of_mem {h : X ≃ₜ X} {C : Set X} {x : X} (hx : x ∈ C) :
    clopenSwapFun h C x = h x := by
  classical
  simp [clopenSwapFun, hx]

private lemma clopenSwapFun_of_mem_image {h : X ≃ₜ X} {C : Set X}
    (hdisj : Disjoint C (h '' C)) {x : X} (hx : x ∈ h '' C) :
    clopenSwapFun h C x = h.symm x := by
  classical
  have hxC : x ∉ C := fun hmem => Set.disjoint_left.mp hdisj hmem hx
  simp [clopenSwapFun, hxC, hx]

private lemma clopenSwapFun_of_not_mem {h : X ≃ₜ X} {C : Set X} {x : X}
    (hxC : x ∉ C) (hxhC : x ∉ h '' C) :
    clopenSwapFun h C x = x := by
  classical
  simp [clopenSwapFun, hxC, hxhC]

private lemma clopenSwapFun_involutive {h : X ≃ₜ X} {C : Set X}
    (hdisj : Disjoint C (h '' C)) :
    Function.Involutive (clopenSwapFun h C) := by
  intro x
  by_cases hxC : x ∈ C
  · have hmem : h x ∈ h '' C := ⟨x, hxC, rfl⟩
    rw [clopenSwapFun_of_mem hxC, clopenSwapFun_of_mem_image hdisj hmem, h.symm_apply_apply]
  · by_cases hxhC : x ∈ h '' C
    · rcases hxhC with ⟨y, hyC, rfl⟩
      have hmem : h y ∈ h '' C := ⟨y, hyC, rfl⟩
      rw [clopenSwapFun_of_mem_image hdisj hmem, h.symm_apply_apply, clopenSwapFun_of_mem hyC]
    · rw [clopenSwapFun_of_not_mem hxC hxhC, clopenSwapFun_of_not_mem hxC hxhC]

private lemma continuous_clopenSwapFun {h : X ≃ₜ X} {C : Set X}
    (hC : IsClopen C) (hdisj : Disjoint C (h '' C)) :
    Continuous (clopenSwapFun h C) := by
  have hhC : IsClopen (h '' C) := by
    rw [Homeomorph.image_eq_preimage_symm]
    exact hC.preimage h.symm.continuous
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hxC : x ∈ C
  · refine (h.continuous.continuousAt (x := x)).congr ?_
    filter_upwards [hC.isOpen.mem_nhds hxC] with y hy
    exact (clopenSwapFun_of_mem hy).symm
  · by_cases hxhC : x ∈ h '' C
    · refine (h.symm.continuous.continuousAt (x := x)).congr ?_
      filter_upwards [hhC.isOpen.mem_nhds hxhC] with y hy
      exact (clopenSwapFun_of_mem_image hdisj hy).symm
    · have hU : IsOpen (C ∪ h '' C)ᶜ := (hC.isClosed.union hhC.isClosed).isOpen_compl
      have hxU : x ∈ (C ∪ h '' C)ᶜ := by
        simp [hxC, hxhC]
      refine (continuous_id.continuousAt (x := x)).congr ?_
      filter_upwards [hU.mem_nhds hxU] with y hy
      simp only [mem_compl_iff, mem_union, not_or] at hy
      exact (clopenSwapFun_of_not_mem hy.1 hy.2).symm

private def clopenSwap (h : X ≃ₜ X) (C : Set X) (hC : IsClopen C)
    (hdisj : Disjoint C (h '' C)) : X ≃ₜ X where
  toFun := clopenSwapFun h C
  invFun := clopenSwapFun h C
  left_inv := clopenSwapFun_involutive hdisj
  right_inv := clopenSwapFun_involutive hdisj
  continuous_toFun := continuous_clopenSwapFun hC hdisj
  continuous_invFun := continuous_clopenSwapFun hC hdisj

private lemma map_mem_iff_of_eq_outside {A : Set X} {f : X ≃ₜ X}
    (hmove : ∀ y ∈ A, f y ≠ y) (hfix : ∀ y ∉ A, f y = y) (y : X) :
    f y ∈ A ↔ y ∈ A := by
  constructor
  · intro hfy
    by_contra hy
    rw [hfix y hy] at hfy
    exact hy hfy
  · intro hy
    by_contra hfy
    have hff : f (f y) = f y := hfix (f y) hfy
    exact hmove y hy (f.injective hff)

private lemma exists_clopen_disjoint_image [Nontrivial X] [T2Space X] [ZeroDimensionalSpace X]
    (hHom : IsHomogeneousSpace X) (x : X) :
    ∃ (C : Set X) (h : X ≃ₜ X), IsClopen C ∧ x ∈ C ∧ Disjoint C (h '' C) := by
  obtain ⟨y, hyx⟩ := exists_ne x
  obtain ⟨h, hxy⟩ := hHom x y
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation (Ne.symm hyx)
  have hW_open : IsOpen (U ∩ h ⁻¹' V) := hU.inter (hV.preimage h.continuous)
  have hxW : x ∈ U ∩ h ⁻¹' V := ⟨hxU, by simpa [hxy] using hyV⟩
  obtain ⟨C, hC_clopen, hxC, hCW⟩ := exists_isClopen_mem_of_isOpen hW_open hxW
  refine ⟨C, h, hC_clopen, hxC, ?_⟩
  rw [Set.disjoint_left]
  intro z hzC hzhC
  rcases hzhC with ⟨w, hwC, rfl⟩
  exact Set.disjoint_left.mp hUV (hCW hzC).1 (hCW hwC).2

private lemma exists_clopen_moving_cover
    (C : X → Set X) (h : X → (X ≃ₜ X))
    (hC : ∀ x, IsClopen (C x)) (hdisj : ∀ x, Disjoint (C x) (h x '' C x)) :
    ∀ t : Finset X,
      ∃ (A : Set X) (f : X ≃ₜ X),
        IsClopen A ∧ (⋃ x ∈ t, C x) ⊆ A ∧
        (∀ y ∈ A, f y ≠ y) ∧ (∀ y ∉ A, f y = y) := by
  classical
  intro t
  induction t using Finset.induction_on with
  | empty =>
    refine ⟨∅, Homeomorph.refl X, isClopen_empty, by simp, ?_, ?_⟩
    · intro y hy; exact False.elim hy
    · intro y _; rfl
  | @insert a s _ ih =>
    rcases ih with ⟨A, f, hA, hsA, hf_move, hf_fix⟩
    have hf_mem : ∀ y, f y ∈ A ↔ y ∈ A := map_mem_iff_of_eq_outside hf_move hf_fix
    set V := C a
    set ha := h a
    have hV : IsClopen V := hC a
    have hV_disj : Disjoint V (ha '' V) := hdisj a
    set D := V \ A
    set D₁ := D ∩ ha ⁻¹' Aᶜ
    set D₂ := D ∩ ha ⁻¹' A
    have hD : IsClopen D := hV.diff hA
    have hD₁ : IsClopen D₁ := hD.inter (hA.compl.preimage ha.continuous)
    have hD₂ : IsClopen D₂ := hD.inter (hA.preimage ha.continuous)
    have hD₁_sub_V : D₁ ⊆ V := fun y hy => hy.1.1
    have hD₂_sub_V : D₂ ⊆ V := fun y hy => hy.1.1
    have hdisj₁ : Disjoint D₁ (ha '' D₁) :=
      hV_disj.mono hD₁_sub_V (image_mono hD₁_sub_V)
    have hdisj₂ : Disjoint D₂ (ha '' D₂) :=
      hV_disj.mono hD₂_sub_V (image_mono hD₂_sub_V)
    have hhD₁_clopen : IsClopen (ha '' D₁) := by
      rw [Homeomorph.image_eq_preimage_symm]
      exact hD₁.preimage ha.symm.continuous
    -- Step 1: compose `f` with the clopen swap of `D₁` to cover `A' := A ∪ D₁ ∪ ha '' D₁`.
    set σ₁ := clopenSwap ha D₁ hD₁ hdisj₁
    set g := f.trans σ₁
    set A' := A ∪ D₁ ∪ ha '' D₁
    have hA' : IsClopen A' := (hA.union hD₁).union hhD₁_clopen
    have hg_move : ∀ y ∈ A', g y ≠ y := by
      intro y hy
      rcases hy with (hyA | hyD₁) | hyhD₁
      · have hfyA : f y ∈ A := (hf_mem y).mpr hyA
        have hfy_not_D₁ : f y ∉ D₁ := fun hmem => hmem.1.2 hfyA
        have hfy_not_hD₁ : f y ∉ ha '' D₁ := by
          rintro ⟨z, hz, hzeq⟩
          exact hz.2 (hzeq ▸ hfyA)
        change clopenSwapFun ha D₁ (f y) ≠ y
        rw [clopenSwapFun_of_not_mem hfy_not_D₁ hfy_not_hD₁]
        exact hf_move y hyA
      · have hy_not_A : y ∉ A := hyD₁.1.2
        change clopenSwapFun ha D₁ (f y) ≠ y
        rw [hf_fix y hy_not_A, clopenSwapFun_of_mem hyD₁]
        intro heq
        exact Set.disjoint_left.mp hdisj₁ hyD₁ ⟨y, hyD₁, heq⟩
      · have hy_not_A : y ∉ A := by
          rcases hyhD₁ with ⟨z, hz, rfl⟩
          exact hz.2
        change clopenSwapFun ha D₁ (f y) ≠ y
        rw [hf_fix y hy_not_A, clopenSwapFun_of_mem_image hdisj₁ hyhD₁]
        intro heq
        rcases hyhD₁ with ⟨z, hz, rfl⟩
        rw [ha.symm_apply_apply] at heq
        exact Set.disjoint_left.mp hdisj₁ hz ⟨z, hz, heq.symm⟩
    have hg_fix : ∀ y ∉ A', g y = y := by
      intro y hy
      have hyA : y ∉ A := fun hmem => hy (Or.inl (Or.inl hmem))
      have hyD₁ : y ∉ D₁ := fun hmem => hy (Or.inl (Or.inr hmem))
      have hyhD₁ : y ∉ ha '' D₁ := fun hmem => hy (Or.inr hmem)
      change clopenSwapFun ha D₁ (f y) = y
      rw [hf_fix y hyA, clopenSwapFun_of_not_mem hyD₁ hyhD₁]
    have hg_mem : ∀ y, g y ∈ A' ↔ y ∈ A' := map_mem_iff_of_eq_outside hg_move hg_fix
    -- `D₂` is disjoint from `A'`, and `ha '' D₂ ⊆ A ⊆ A'`.
    have hD₂_disj_A' : Disjoint D₂ A' := by
      rw [Set.disjoint_left]
      intro y hyD₂ hyA'
      rcases hyA' with (hyA | hyD₁) | hyhD₁
      · exact hyD₂.1.2 hyA
      · exact hyD₁.2 hyD₂.2
      · exact Set.disjoint_left.mp hV_disj (hD₂_sub_V hyD₂) (image_mono hD₁_sub_V hyhD₁)
    have hhD₂_sub_A' : ha '' D₂ ⊆ A' := by
      rintro _ ⟨z, hz, rfl⟩
      exact Or.inl (Or.inl hz.2)
    -- Step 2: compose `g` with the clopen swap of `D₂` to cover `A'' := A' ∪ D₂`.
    set σ₂ := clopenSwap ha D₂ hD₂ hdisj₂
    set f' := g.trans σ₂
    set A'' := A' ∪ D₂
    refine ⟨A'', f', hA'.union hD₂, ?_, ?_, ?_⟩
    · intro y hy
      simp only [mem_iUnion, Finset.mem_insert] at hy
      rcases hy with ⟨x, rfl | hxs, hyx⟩
      · by_cases hyA : y ∈ A
        · exact Or.inl (Or.inl (Or.inl hyA))
        · by_cases hhayA : ha y ∈ A
          · exact Or.inr ⟨⟨hyx, hyA⟩, hhayA⟩
          · exact Or.inl (Or.inl (Or.inr ⟨⟨hyx, hyA⟩, hhayA⟩))
      · exact Or.inl (Or.inl (Or.inl (hsA (mem_biUnion hxs hyx))))
    · intro y hy
      rcases hy with hyA' | hyD₂
      · have hgyA' : g y ∈ A' := (hg_mem y).mpr hyA'
        have hgy_not_D₂ : g y ∉ D₂ := fun hmem => Set.disjoint_left.mp hD₂_disj_A' hmem hgyA'
        change clopenSwapFun ha D₂ (g y) ≠ y
        by_cases hgy_hD₂ : g y ∈ ha '' D₂
        · rw [clopenSwapFun_of_mem_image hdisj₂ hgy_hD₂]
          rcases hgy_hD₂ with ⟨z, hz, hzeq⟩
          rw [← hzeq, ha.symm_apply_apply]
          intro heq
          exact Set.disjoint_left.mp hD₂_disj_A' (heq ▸ hz) hyA'
        · rw [clopenSwapFun_of_not_mem hgy_not_D₂ hgy_hD₂]
          exact hg_move y hyA'
      · have hy_not_A' : y ∉ A' := fun hmem => Set.disjoint_left.mp hD₂_disj_A' hyD₂ hmem
        change clopenSwapFun ha D₂ (g y) ≠ y
        rw [hg_fix y hy_not_A', clopenSwapFun_of_mem hyD₂]
        intro heq
        exact Set.disjoint_left.mp hdisj₂ hyD₂ ⟨y, hyD₂, heq⟩
    · intro y hy
      have hyA' : y ∉ A' := fun hmem => hy (Or.inl hmem)
      have hyD₂ : y ∉ D₂ := fun hmem => hy (Or.inr hmem)
      have hyhD₂ : y ∉ ha '' D₂ := fun hmem => hyA' (hhD₂_sub_A' hmem)
      change clopenSwapFun ha D₂ (g y) = y
      rw [hg_fix y hyA', clopenSwapFun_of_not_mem hyD₂ hyhD₂]

private theorem exists_fixed_point_free_homeo [Nontrivial X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X] (hHom : IsHomogeneousSpace X) :
    ∃ f : X ≃ₜ X, ∀ x : X, f x ≠ x := by
  choose C h hC hxC hdisj using exists_clopen_disjoint_image hHom
  have hcov : (univ : Set X) ⊆ ⋃ x, C x := fun x _ => mem_iUnion.mpr ⟨x, hxC x⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover C (fun x => (hC x).isOpen) hcov
  obtain ⟨A, f, _, hsA, hf_move, _⟩ := exists_clopen_moving_cover C h hC hdisj s
  exact ⟨f, fun x => hf_move x (hsA (hs (mem_univ x)))⟩

end ClopenSwap

/-- **TBE-OP-0596** is false: every infinite (indeed, every nontrivial) compact Hausdorff
zero-dimensional homogeneous space admits a fixed-point-free autohomeomorphism. -/
theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH06InfiniteHomogCompactZeroDimHomeoFPP := by
  rintro ⟨X, tX, hInf, hComp, hT2, hZD, hHom, hFPP⟩
  let _ : TopologicalSpace X := tX
  have _ : Infinite X := hInf
  have _ : CompactSpace X := hComp
  have _ : T2Space X := hT2
  have _ : ZeroDimensionalSpace X := hZD
  obtain ⟨f, hf⟩ := exists_fixed_point_free_homeo hHom
  obtain ⟨x, hx⟩ := hFPP f
  exact hf x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0596
