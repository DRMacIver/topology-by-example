/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0461.Unitary
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.Logic.Equiv.Fintype

/-!
# Free groups are maximally almost periodic

Every nontrivial element of a free group acts nontrivially in some finite permutation
representation (`exists_perm_ne_one`), hence in some finite-dimensional unitary representation
(`exists_unitary_ne_one`). For a reduced word `x₀ x₁ ⋯ x_{r-1}` we let the letters act on the
points `0, …, r` so that `x_i` sends `i + 1` to `i`; reducedness says that these partial maps are
injective, and we extend them to permutations. The word then sends `r` to `0`. This is the
classical proof that free groups are residually finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0163

variable (L : List (Fin 2 × Bool))

/-- In a reduced word no letter is followed by its inverse. -/
theorem no_cancel (hL : IsReduced L) {p : ℕ} {s : Fin 2} {b : Bool} (h1 : L[p]? = some (s, b))
    (h2 : L[p + 1]? = some (s, !b)) : False := by
  obtain ⟨hp1, e1⟩ := List.getElem?_eq_some_iff.1 h1
  obtain ⟨hp2, e2⟩ := List.getElem?_eq_some_iff.1 h2
  have := List.IsChain.getElem hL p hp2
  rw [e1, e2] at this
  cases b <;> simp at this

/-- The letter `(s, true)` sits just below the point `p` (so `s` moves `p` down). -/
def Fwd (s : Fin 2) (p : ℕ) : Prop := 1 ≤ p ∧ L[p - 1]? = some (s, true)

/-- The letter `(s, false)` sits just above the point `p` (so `s` moves `p` up). -/
def Bwd (s : Fin 2) (p : ℕ) : Prop := L[p]? = some (s, false)

/-- `Fwd` is decidable. -/
instance (s : Fin 2) (p : ℕ) : Decidable (Fwd L s p) := by unfold Fwd; infer_instance

/-- A point moved up lies below the end of the word. -/
theorem lt_of_bwd {s : Fin 2} {p : ℕ} (h : Bwd L s p) : p < L.length :=
  (List.getElem?_eq_some_iff.1 h).1

/-- The partial map by which `s` acts on the points `0, …, r`. -/
def stepFun (s : Fin 2) (p : {p : Fin (L.length + 1) // Fwd L s p ∨ Bwd L s p}) :
    Fin (L.length + 1) :=
  if h : Fwd L s p.val then ⟨p.val.val - 1, by omega⟩
  else ⟨p.val.val + 1, by have := lt_of_bwd L (p.property.resolve_left h); omega⟩

/-- The partial maps are injective, because the word is reduced. -/
theorem stepFun_injective (hL : IsReduced L) (s : Fin 2) : Function.Injective (stepFun L s) := by
  rintro ⟨p, hp⟩ ⟨p', hp'⟩ heq
  apply Subtype.ext
  apply Fin.ext
  change (p : ℕ) = p'
  simp only [stepFun] at heq
  split_ifs at heq with h1 h2 h2
  · have := h1.1; have := h2.1
    have e : (p : ℕ) - 1 = (p' : ℕ) - 1 := by simpa [Fin.ext_iff] using heq
    omega
  · have hb := hp'.resolve_left h2
    have e : (p : ℕ) - 1 = (p' : ℕ) + 1 := by simpa [Fin.ext_iff] using heq
    have h1' := h1.2
    rw [e] at h1'
    exact (no_cancel L hL (b := false) hb h1').elim
  · have hb := hp.resolve_left h1
    have e : (p' : ℕ) - 1 = (p : ℕ) + 1 := by simpa [Fin.ext_iff] using heq.symm
    have h2' := h2.2
    rw [e] at h2'
    exact (no_cancel L hL (b := false) hb h2').elim
  · have e : (p : ℕ) + 1 = (p' : ℕ) + 1 := by simpa [Fin.ext_iff] using heq
    omega

/-- The permutation by which the generator `s` acts. -/
noncomputable def stepPerm (hL : IsReduced L) (s : Fin 2) : Equiv.Perm (Fin (L.length + 1)) := by
  classical
  exact (Equiv.ofInjective _ (stepFun_injective L hL s)).extendSubtype

/-- `s` moves `p` down when `(s, true)` sits just below `p`. -/
theorem stepPerm_of_fwd (hL : IsReduced L) {s : Fin 2} {p : Fin (L.length + 1)} (h : Fwd L s p) :
    stepPerm L hL s p = ⟨p.val - 1, by omega⟩ := by
  classical
  unfold stepPerm
  refine (Equiv.extendSubtype_apply_of_mem _ p (Or.inl h)).trans ?_
  simp [stepFun, h]

/-- `s` moves `p` up when `(s, false)` sits just above `p`. -/
theorem stepPerm_of_bwd (hL : IsReduced L) {s : Fin 2} {p : Fin (L.length + 1)} (h : Bwd L s p) :
    stepPerm L hL s p = ⟨p.val + 1, by have := lt_of_bwd L h; omega⟩ := by
  classical
  have hf : ¬ Fwd L s p := by
    rintro ⟨h1, h2⟩
    have e : p.val - 1 + 1 = p.val := by omega
    exact no_cancel L hL (b := true) h2 (by rw [e]; exact h)
  unfold stepPerm
  refine (Equiv.extendSubtype_apply_of_mem _ p (Or.inr h)).trans ?_
  simp [stepFun, hf]

/-- The action of `F(α)` on the points `0, …, r` determined by the reduced word `L`. -/
noncomputable def wordAction (hL : IsReduced L) :
    FreeGroup (Fin 2) →* Equiv.Perm (Fin (L.length + 1)) :=
  FreeGroup.lift (stepPerm L hL)

/-- The element of a word with a first letter. -/
theorem mk_cons (x : Fin 2 × Bool) (l : List (Fin 2 × Bool)) :
    mk (x :: l) = (if x.2 then of x.1 else (of x.1)⁻¹) * mk l := by
  rcases x with ⟨s, b⟩
  rw [show (s, b) :: l = [(s, b)] ++ l from rfl, ← mul_mk]
  cases b
  · simp [of, inv_mk, invRev]
  · simp [of]

/-- The suffix of `L` from position `i` sends the last point `r` to `i`. -/
theorem wordAction_drop (hL : IsReduced L) : ∀ j i (h : i + j = L.length),
    wordAction L hL (mk (L.drop i)) (Fin.last _) = ⟨i, by omega⟩
  | 0, i, h => by
    have : L.drop i = [] := List.drop_eq_nil_of_le (by omega)
    rw [this, ← one_eq_mk, _root_.map_one, Equiv.Perm.one_apply]
    ext; simp; omega
  | j + 1, i, h => by
    have hi : i < L.length := by omega
    rw [List.drop_eq_getElem_cons hi, mk_cons, _root_.map_mul, Equiv.Perm.mul_apply,
      wordAction_drop hL j (i + 1) (by omega)]
    have hx : L[i]? = some L[i] := List.getElem?_eq_getElem hi
    generalize L[i] = x at hx ⊢
    rcases x with ⟨s, b⟩
    cases b
    · simp only [Bool.false_eq_true, ↓reduceIte, _root_.map_inv, wordAction,
        FreeGroup.lift_apply_of]
      rw [Equiv.Perm.inv_eq_iff_eq, stepPerm_of_bwd L hL (p := ⟨i, by omega⟩) hx]
    · simp only [↓reduceIte, wordAction, FreeGroup.lift_apply_of]
      rw [stepPerm_of_fwd L hL (p := ⟨i + 1, by omega⟩) ⟨by simp, by simpa using hx⟩]
      simp

/-- A nonempty reduced word acts nontrivially. -/
theorem wordAction_ne_one (hL : IsReduced L) (hne : L ≠ []) : wordAction L hL (mk L) ≠ 1 := by
  intro h
  have := wordAction_drop L hL L.length 0 (by simp)
  rw [List.drop_zero, h, Equiv.Perm.one_apply] at this
  have := congrArg Fin.val this
  simp only [Fin.val_last] at this
  exact hne (List.length_eq_zero_iff.1 this)

/-- Every nontrivial element of `F₂` acts nontrivially in a finite permutation representation. -/
theorem exists_perm_ne_one {g : FreeGroup (Fin 2)} (hg : g ≠ 1) :
    ∃ d, ∃ ρ : FreeGroup (Fin 2) →* Equiv.Perm (Fin d), ρ g ≠ 1 := by
  refine ⟨_, wordAction g.toWord isReduced_toWord, ?_⟩
  have := wordAction_ne_one g.toWord isReduced_toWord (by rwa [Ne, toWord_eq_nil_iff])
  rwa [mk_toWord] at this

/-- Permutation matrices as unitary matrices. -/
noncomputable def permUnitary (d : ℕ) : Equiv.Perm (Fin d) →* Matrix.unitaryGroup (Fin d) ℂ where
  toFun σ := ⟨Matrix.permMatrixHom σ, by
    rw [Matrix.mem_unitaryGroup_iff, Matrix.star_eq_conjTranspose, Matrix.permMatrixHom_apply,
      Matrix.conjTranspose_permMatrix, ← Matrix.permMatrix_mul, inv_inv, mul_inv_cancel,
      Matrix.permMatrix_one]⟩
  map_one' := Subtype.ext (_root_.map_one Matrix.permMatrixHom)
  map_mul' σ τ := Subtype.ext (_root_.map_mul Matrix.permMatrixHom σ τ)

/-- The matrix of `permUnitary d σ`. -/
theorem permUnitary_apply {d : ℕ} (σ : Equiv.Perm (Fin d)) :
    ((permUnitary d σ : Matrix.unitaryGroup (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) =
      (σ⁻¹).permMatrix ℂ := by
  simp [permUnitary]

/-- `permUnitary` is injective. -/
theorem permUnitary_ne_one {d : ℕ} {σ : Equiv.Perm (Fin d)} (hσ : σ ≠ 1) :
    permUnitary d σ ≠ 1 := by
  intro h
  apply hσ
  have h1 : ((permUnitary d σ : Matrix.unitaryGroup (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) = 1 := by
    rw [h]; rfl
  rw [permUnitary_apply] at h1
  rw [← Matrix.permMatrix_one (n := Fin d) (R := ℂ)] at h1
  have h2 := PEquiv.toMatrix_injective h1
  have h3 : σ⁻¹ = 1 := by
    refine Equiv.ext fun x => ?_
    have := congrArg (fun f => f x) h2
    simpa using this
  simpa using h3

/-- **`F₂` is maximally almost periodic.** Every nontrivial element acts nontrivially in some
finite-dimensional unitary representation. -/
theorem exists_unitary_ne_one {g : FreeGroup (Fin 2)} (hg : g ≠ 1) :
    ∃ d, ∃ ρ : FreeGroup (Fin 2) →* Matrix.unitaryGroup (Fin d) ℂ, ρ g ≠ 1 := by
  obtain ⟨d, ρ, hρ⟩ := exists_perm_ne_one hg
  exact ⟨d, (permUnitary d).comp ρ, permUnitary_ne_one hρ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0163
