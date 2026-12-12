/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KanHomotopyEilenberg
public import TopologyByExample.Theorems.KanHomotopyAddition

/-!
# The end of the deformation of a pointed simplex

Given a deformation of the simplices of dimension at most `n + 1` of a Kan complex into the
Eilenberg subcomplex (`TopologyByExample.KanHomotopy.IsDeformation`), the end of the homotopy of
a pointed `(n + 1)`-simplex `σ` is a pointed simplex with the same class as `σ` in the homotopy
group (`TopologyByExample.KanHomotopy.mk_eq_mk_end`): the simplices of the prism are
homotopies, in the sense of `RelStruct`, between consecutive faces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {x : X _⦋0⦌}

lemma δ_comp_yonedaEquiv_symm_fc {d : ℕ} (w : X _⦋d + 1⦌) (i : Fin (d + 2)) :
    stdSimplex.δ i ≫ yonedaEquiv.symm w = yonedaEquiv.symm (fc i w) := by
  rw [stdSimplex.δ_comp_yonedaEquiv_symm, fc_eq]

lemma yonedaEquiv_symm_pt (x : X _⦋0⦌) (d : ℕ) :
    yonedaEquiv.symm (pt x d) = (SSet.const x : Δ[d] ⟶ X) := by
  rw [pt, Equiv.symm_apply_apply]

/-- The faces of a pointed simplex are degenerate at the base point. -/
lemma fc_yonedaEquiv_ptSimplex {n : ℕ} (σ : X.PtSimplex (n + 1) x) (i : ℕ) (hi : i ≤ n + 1) :
    fc i (yonedaEquiv σ.map) = pt x n := by
  rw [fc_yonedaEquiv i hi, σ.δ_map]
  rfl

lemma ptSimplexOf_yonedaEquiv {n : ℕ} (σ : X.PtSimplex (n + 1) x) :
    ptSimplexOf x (yonedaEquiv σ.map) (fc_yonedaEquiv_ptSimplex σ) = σ := by
  ext : 1
  simp [ptSimplexOf]

/-- In an `(n + 2)`-simplex whose faces other than `k` and `k + 1` are degenerate at `x`, if
the face `k` is a pointed simplex then so is the face `k + 1`. -/
lemma pointed_succ {n : ℕ} (w : X _⦋n + 1 + 1⦌) (k : ℕ) (hk : k ≤ n + 1)
    (hpt : ∀ i ≤ n + 2, i ≠ k → i ≠ k + 1 → fc i w = pt x (n + 1))
    (ha : ∀ i ≤ n + 1, fc i (fc k w) = pt x n) :
    ∀ i ≤ n + 1, fc i (fc (k + 1) w) = pt x n := by
  intro i hi
  rcases Nat.lt_trichotomy i k with h | rfl | h
  · rw [fc_fc _ (by omega) (by omega), hpt i (by omega) (by omega) (by omega), fc_pt]
  · have := fc_fc w (i := i) (j := i + 1) (by omega) (by omega)
    rw [this, Nat.add_sub_cancel, ha i hi]
  · have := fc_fc w (i := k + 1) (j := i + 1) (by omega) (by omega)
    rw [Nat.add_sub_cancel] at this
    rw [← this, hpt (i + 1) (by omega) (by omega) (by omega), fc_pt]

/-- The `RelStruct` given by an `(n + 2)`-simplex whose faces other than `k` and `k + 1` are
degenerate at `x`. -/
noncomputable def relStructOf {n : ℕ} (w : X _⦋n + 1 + 1⦌) (k : ℕ) (hk : k ≤ n + 1)
    {a b : X _⦋n + 1⦌} (ha : ∀ i ≤ n + 1, fc i a = pt x n) (hb : ∀ i ≤ n + 1, fc i b = pt x n)
    (hwa : fc k w = a) (hwb : fc (k + 1) w = b)
    (hpt : ∀ i ≤ n + 2, i ≠ k → i ≠ k + 1 → fc i w = pt x (n + 1)) :
    (ptSimplexOf x a ha).RelStruct (ptSimplexOf x b hb) ⟨k, by omega⟩ where
  map := yonedaEquiv.symm w
  δ_castSucc_map := by
    rw [δ_comp_yonedaEquiv_symm_fc]
    simp [ptSimplexOf, hwa]
  δ_succ_map := by
    rw [δ_comp_yonedaEquiv_symm_fc]
    simp [ptSimplexOf, hwb]
  δ_map_of_lt j hj := by
    have := Fin.lt_def.1 hj
    simp only [Fin.val_castSucc] at this
    rw [δ_comp_yonedaEquiv_symm_fc, hpt j (by omega) (by omega) (by omega), yonedaEquiv_symm_pt]
  δ_map_of_gt j hj := by
    have := Fin.lt_def.1 hj
    simp only [Fin.val_succ] at this
    rw [δ_comp_yonedaEquiv_symm_fc, hpt j (by omega) (by omega) (by omega), yonedaEquiv_symm_pt]

/-- The class of a pointed simplex is that of the end of its homotopy in a deformation into
the Eilenberg subcomplex. -/
theorem mk_eq_mk_end [KanComplex X] {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (σ : X.PtSimplex (n + 1) x) :
    ∃ hφ : ∀ i ≤ n + 1, fc i (fc (n + 2) (H (n + 1) (yonedaEquiv σ.map) (n + 1))) = pt x n,
      π.mk σ = π.mk (ptSimplexOf x _ hφ) := by
  set s := yonedaEquiv σ.map
  set h := H (n + 1) s
  have hE : Ext (H n) s (n + 1) h := hH.level n le_rfl s
  have hs (i : ℕ) (hi : i ≤ n + 1) : fc i s = pt x n := fc_yonedaEquiv_ptSimplex σ i hi
  have hpt (j : ℕ) (hj : j ≤ n + 1) :
      ∀ i ≤ n + 2, i ≠ j → i ≠ j + 1 → fc i (h j) = pt x (n + 1) := by
    intro i hi h₁ h₂
    rcases Nat.lt_or_ge i j with h₃ | h₃
    · rw [hE.g3 i j h₃ hj, hs i (by omega), hH.const]
    · rw [hE.g4 i j (by omega) hi hj, hs (i - 1) (by omega), hH.const]
  have step (j : ℕ) (hj : j ≤ n + 1) (ha : ∀ i ≤ n + 1, fc i (fc j (h j)) = pt x n) :
      ∃ hb : ∀ i ≤ n + 1, fc i (fc (j + 1) (h j)) = pt x n,
        π.mk (ptSimplexOf x _ ha) = π.mk (ptSimplexOf x _ hb) :=
    ⟨pointed_succ _ j hj (hpt j hj) ha, (π.mk_eq_mk_iff' _).2
      ⟨relStructOf (h j) j hj ha _ rfl rfl (hpt j hj)⟩⟩
  have claim (j : ℕ) (hj : j ≤ n + 1) :
      ∃ ha : ∀ i ≤ n + 1, fc i (fc j (h j)) = pt x n, π.mk σ = π.mk (ptSimplexOf x _ ha) := by
    induction j with
    | zero =>
      have e : fc 0 (h 0) = s := hE.g1
      refine ⟨by rw [e]; exact hs, ?_⟩
      conv_lhs => rw [← ptSimplexOf_yonedaEquiv σ]
      congr 1
      ext : 1
      simp [ptSimplexOf, e, s]
    | succ j ih =>
      obtain ⟨ha, e₁⟩ := ih (by omega)
      obtain ⟨hb, e₂⟩ := step j (by omega) ha
      have e : fc (j + 1) (h (j + 1)) = fc (j + 1) (h j) := by
        simpa using hE.g2 (j + 1) (by omega) hj
      refine ⟨by rw [e]; exact hb, e₁.trans (e₂.trans ?_)⟩
      congr 1
      ext : 1
      simp [ptSimplexOf, e]
  obtain ⟨ha, e₁⟩ := claim (n + 1) le_rfl
  obtain ⟨hb, e₂⟩ := step (n + 1) le_rfl ha
  exact ⟨hb, e₁.trans e₂⟩

/-- The end of the homotopy of an `(n + 1)`-simplex in a deformation, as a pointed simplex. -/
noncomputable def endPt {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (τ : X _⦋n + 1⦌) : X.PtSimplex (n + 1) x :=
  ptSimplexOf x (fc (n + 2) (H (n + 1) τ (n + 1))) (fun i hi ↦ by
    rw [(hH.level n le_rfl τ).fc_end i hi, hH.end_ n (by omega)])

lemma endPt_map {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (τ : X _⦋n + 1⦌) :
    (endPt hH τ).map = yonedaEquiv.symm (fc (n + 2) (H (n + 1) τ (n + 1))) := rfl

/-- The class of a pointed simplex is that of the end of its homotopy. -/
theorem mk_eq_mk_endPt [KanComplex X] {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 1) H) (σ : X.PtSimplex (n + 1) x) :
    π.mk σ = π.mk (endPt hH (yonedaEquiv σ.map)) := by
  obtain ⟨_, h⟩ := mk_eq_mk_end hH σ
  exact h

/-- **The ends of the homotopies of the faces of an `(n + 3)`-simplex satisfy the homotopy
addition relation.** -/
theorem altProd_endPt [KanComplex X] {n : ℕ} {H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌}
    (hH : IsDeformation x (n + 2) H) (y : X _⦋n + 1 + 1 + 1⦌) :
    ∏ q ∈ Finset.range (n + 4), (π.mk (endPt hH (fc q y))) ^ ((-1 : ℤ) ^ q) = 1 := by
  obtain ⟨h, hh⟩ := exists_ext (hH.level (n + 1) le_rfl) y
  let T : Adm X (n + 1) x :=
    { map := yonedaEquiv.symm (fc (n + 4) (h (n + 3)))
      face := fun q ↦ endPt hH (fc q y)
      δ_map := fun j ↦ by
        rw [δ_comp_yonedaEquiv_symm_fc, hh.fc_end j (by omega), endPt_map] }
  exact T.homotopy_addition

end TopologyByExample.KanHomotopy
