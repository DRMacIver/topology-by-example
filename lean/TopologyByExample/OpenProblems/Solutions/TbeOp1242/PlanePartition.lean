/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.Defs
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Partitions between concentric circles contain continua

Charalambous's Proposition 3 (Fund. Math. 192 (2006) 67–76) uses the classical fact that a
partition of the plane between a disc and the complement of a larger concentric disc contains
a nondegenerate continuum (stated there without proof). We prove it as
`exists_continuum_of_partition` by the following route:

* the partition `M` is compact, and if it contained no nondegenerate continuum, then every
  connected subset of `M` would be a singleton (the closure of a connected set with two points
  is such a continuum);
* the preimage `M'` of `M` under an affine embedding `φ` of the square `[0, 1]²` whose left side
  lies in the small disc and whose right side lies outside the large one is then a compact
  Hausdorff totally disconnected space, hence zero-dimensional;
* `M'` is a partition between the left and right sides, and by the separation lemma
  `exists_partitionBetween_disjoint_of_zeroDimensional` there is a partition between the
  bottom and top sides disjoint from `M'`; this contradicts Alexandroff's essentiality theorem
  `cube_partition_nonempty_iInter` for the square.

The route is our own arrangement of standard facts; the paper does not give a proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Complex Metric TopologyByExample TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- The affine map from the square `[0, 1]²` onto the rectangle with lower left corner `c`,
width `L` and height `δ`. -/
def squareMap (c : ℂ) (L δ : ℝ) (x : Fin 2 → unitInterval) : ℂ :=
  c + (((x 0 : ℝ) * L : ℝ) : ℂ) + (((x 1 : ℝ) * δ : ℝ) : ℂ) * I

/-- Real part of `squareMap`. -/
theorem squareMap_re (c : ℂ) (L δ : ℝ) (x : Fin 2 → unitInterval) :
    (squareMap c L δ x).re = c.re + (x 0 : ℝ) * L := by
  simp [squareMap]

/-- Imaginary part of `squareMap`. -/
theorem squareMap_im (c : ℂ) (L δ : ℝ) (x : Fin 2 → unitInterval) :
    (squareMap c L δ x).im = c.im + (x 1 : ℝ) * δ := by
  simp [squareMap]

/-- `squareMap` is continuous. -/
theorem continuous_squareMap (c : ℂ) (L δ : ℝ) : Continuous (squareMap c L δ) := by
  unfold squareMap
  fun_prop

/-- `squareMap` is injective for a nondegenerate rectangle. -/
theorem squareMap_injective (c : ℂ) {L δ : ℝ} (hL : L ≠ 0) (hδ : δ ≠ 0) :
    Function.Injective (squareMap c L δ) := by
  intro x y h
  have h0 : (x 0 : ℝ) = y 0 := by
    have := congrArg Complex.re h
    rw [squareMap_re, squareMap_re] at this
    exact mul_right_cancel₀ hL (by linarith)
  have h1 : (x 1 : ℝ) = y 1 := by
    have := congrArg Complex.im h
    rw [squareMap_im, squareMap_im] at this
    exact mul_right_cancel₀ hδ (by linarith)
  funext i
  fin_cases i
  · exact Subtype.ext h0
  · exact Subtype.ext h1

/-- **A partition of the plane between a disc and the complement of a larger concentric disc
contains a nondegenerate continuum.** If `V₁ ⊇ ball c r₁` and `V₂ ⊇ (closedBall c r₂)ᶜ` are
disjoint open sets with `V₁ ∪ V₂ = Mᶜ`, then `M` contains a compact connected set with at least
two points. -/
theorem exists_continuum_of_partition {c : ℂ} {r₁ r₂ : ℝ} (hr₁ : 0 < r₁) (hr : r₁ < r₂)
    {M V₁ V₂ : Set ℂ} (hV₁ : IsOpen V₁) (hV₂ : IsOpen V₂) (hV : Disjoint V₁ V₂)
    (h₁ : ball c r₁ ⊆ V₁) (h₂ : (closedBall c r₂)ᶜ ⊆ V₂) (hM : V₁ ∪ V₂ = Mᶜ) :
    ∃ K ⊆ M, IsCompact K ∧ IsConnected K ∧ K.Nontrivial := by
  have hMc : IsClosed M := by
    rw [← compl_compl M, ← hM]
    exact (hV₁.union hV₂).isClosed_compl
  have hMsub : M ⊆ closedBall c r₂ := by
    intro z hz
    by_contra h
    have : z ∈ Mᶜ := hM ▸ Or.inr (h₂ h)
    exact this hz
  have hMk : IsCompact M := (isCompact_closedBall c r₂).of_isClosed_subset hMc hMsub
  by_contra hno
  -- every preconnected subset of `M` is a subsingleton
  have hsub : ∀ S ⊆ M, IsPreconnected S → S.Subsingleton := by
    intro S hSM hS
    by_contra hns
    rw [Set.not_subsingleton_iff] at hns
    have hcl : closure S ⊆ M := closure_minimal hSM hMc
    exact hno ⟨closure S, hcl, hMk.of_isClosed_subset isClosed_closure hcl,
      (IsConnected.closure ⟨hns.nonempty, hS⟩), hns.mono subset_closure⟩
  -- the square
  set L : ℝ := r₂ + 1
  set δ : ℝ := r₁ / 2
  have hL : 0 < L := by simp only [L]; linarith
  have hδ : 0 < δ := by simp only [δ]; linarith
  set φ := squareMap c L δ
  have hφc : Continuous φ := continuous_squareMap c L δ
  have hφi : Function.Injective φ := squareMap_injective c hL.ne' hδ.ne'
  set M' : Set (Fin 2 → unitInterval) := φ ⁻¹' M
  have hM'c : IsClosed M' := hMc.preimage hφc
  -- `M'` is a partition between the left and right sides
  have hpart₀ : IsPartitionBetween M' {x | x 0 = 0} {x | x 0 = 1} := by
    refine ⟨hM'c, φ ⁻¹' V₁, φ ⁻¹' V₂, hV₁.preimage hφc, hV₂.preimage hφc, hV.preimage φ,
      ?_, ?_, by rw [← preimage_union, hM, preimage_compl]⟩
    · intro x hx
      apply h₁
      have hx : (x 0 : ℝ) = 0 := congrArg Subtype.val hx
      rw [mem_ball, dist_eq_norm]
      refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
      rw [sub_re, sub_im, squareMap_re, squareMap_im, hx]
      have h1 : (x 1 : ℝ) ≤ 1 := (x 1).property.2
      have h0 : 0 ≤ (x 1 : ℝ) := (x 1).property.1
      simp only [zero_mul, add_zero, sub_self, add_sub_cancel_left]
      rw [abs_zero, zero_add, abs_of_nonneg (mul_nonneg h0 hδ.le)]
      simp only [δ] at hδ ⊢
      nlinarith
    · intro x hx
      apply h₂
      have hx : (x 0 : ℝ) = 1 := congrArg Subtype.val hx
      rw [mem_compl_iff, mem_closedBall, not_le, dist_eq_norm]
      refine lt_of_lt_of_le ?_ (abs_re_le_norm _)
      rw [sub_re, squareMap_re, hx, one_mul, add_sub_cancel_left, abs_of_pos hL]
      simp only [L]
      linarith
  -- `M'` is zero-dimensional
  have hM'zd : ZeroDimensionalSpace M' := by
    have : CompactSpace M' := isCompact_iff_compactSpace.1 hM'c.isCompact
    have : TotallyDisconnectedSpace M' := by
      refine ⟨fun t _ ht => ?_⟩
      have him : ((fun y : M' => φ y) '' t).Subsingleton := by
        refine hsub _ ?_ (ht.image _ (hφc.comp continuous_subtypeVal).continuousOn)
        rintro _ ⟨y, -, rfl⟩
        exact y.property
      exact subsingleton_of_image (hφi.comp Subtype.val_injective) t him
    infer_instance
  -- a partition between bottom and top missing `M'`
  obtain ⟨L₂, hL₂, hL₂M'⟩ := exists_partitionBetween_disjoint_of_zeroDimensional
    (X := Fin 2 → unitInterval) (Z := M') (A := {x | x 1 = 0}) (B := {x | x 1 = 1}) hM'zd
    (isClosed_eq (continuous_apply 1) continuous_const)
    (isClosed_eq (continuous_apply 1) continuous_const)
    (by
      rw [Set.disjoint_left]
      intro x h0 h1
      have h0 : (x 1 : ℝ) = 0 := congrArg Subtype.val h0
      have h1 : (x 1 : ℝ) = 1 := congrArg Subtype.val h1
      linarith)
  obtain ⟨x, hx⟩ := cube_partition_nonempty_iInter 2 ![M', L₂] (by
    intro i
    fin_cases i
    · exact hpart₀
    · exact hL₂)
  rw [mem_iInter] at hx
  have hx0 : x ∈ M' := hx 0
  have hx1 : x ∈ L₂ := hx 1
  exact Set.disjoint_left.1 hL₂M' hx1 hx0

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
