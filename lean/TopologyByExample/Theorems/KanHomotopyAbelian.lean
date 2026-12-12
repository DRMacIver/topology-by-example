/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KanHomotopyHorn

/-!
# The homotopy groups of a Kan complex are abelian in degrees at least two

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

/-- Checks that the faces of a simplex obtained with `Adm.fill`, for families defined by cases,
are the expected ones. Extra rewriting lemmas (for the faces of given simplices) may be passed. -/
syntax "adm_face" (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

macro_rules
  | `(tactic| adm_face) => `(tactic| adm_face [Fin.val_mk])
  | `(tactic| adm_face [$ls,*]) => `(tactic|
      (simp only [Adm.fill_face, Fin.val_mk]
       split_ifs <;>
       (try simp only [Adm.deg_face, Adm.ofMulStruct_face, Adm.ofRelStruct_face, Adm.const_face,
         Adm.withFaces_face, Fin.val_mk, $ls,*]) <;>
       (try split_ifs) <;> first | rfl | omega | (congr 1 <;> omega)))

/-- Checks the compatibility condition of `Adm.fill` for families defined by cases. Extra
rewriting lemmas (for the faces of given simplices) may be passed. -/
syntax "adm_compat" (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

macro_rules
  | `(tactic| adm_compat) => `(tactic| adm_compat [Fin.val_mk])
  | `(tactic| adm_compat [$ls,*]) => `(tactic|
      (intro i j hij hj hic hjc
       simp only [Fin.val_mk] at hic hjc
       try dsimp only
       split_ifs <;>
       (try simp only [Adm.deg_face, Adm.ofMulStruct_face, Adm.ofRelStruct_face, Adm.const_face,
         Adm.withFaces_face, Fin.val_mk, $ls,*]) <;>
       (try split_ifs) <;> first | rfl | omega | (congr 1 <;> omega)))

namespace Adm

variable [KanComplex X]

/-- The products at two consecutive indices are opposite to each other: if `y · w = xx` at the
index `k` and `w · t = xx` at the index `k + 1`, then `t` and `y` are related. -/
noncomputable def swap {y w xx t : X.PtSimplex (n + 1) x} (k : ℕ) (hk : k + 1 ≤ n)
    (m₁ : y.MulStruct w xx ⟨k, by omega⟩) (m₂ : w.MulStruct t xx ⟨k + 1, by omega⟩) :
    t.RelStruct y ⟨k + 1, by omega⟩ :=
  (fill ⟨k + 2, by omega⟩ (fun q ↦
    if q = k then deg ⟨k + 2, by omega⟩ w else
    if q = k + 1 then ofMulStruct m₂ else
    if q = k + 3 then ofMulStruct m₁ else
    if q = k + 4 then deg ⟨k, by omega⟩ w else const) (by adm_compat)).toRelStruct _
    (by adm_face) (by adm_face) (fun q hq h₁ h₂ ↦ by
      simp only at h₁ h₂
      adm_face)

/-- A simplex with faces `a, 1, b, z` at the indices `k, …, k + 3` (and `1` elsewhere), together
with a relation `t · a = 1` at the index `k`, gives the relation `z · t = b` at the index
`k + 1`. -/
noncomputable def mulStructOfFour {a b z t : X.PtSimplex (n + 1) x} (k : ℕ) (hk : k + 1 ≤ n)
    (T : Adm X n x) (hT : T.face = fun q ↦ if q = k then a else if q = k + 2 then b else
      if q = k + 3 then z else .const)
    (m : t.MulStruct a .const ⟨k, by omega⟩) :
    z.MulStruct t b ⟨k + 1, by omega⟩ :=
  (fill ⟨k + 3, by omega⟩ (fun q ↦
    if q = k then deg ⟨k, by omega⟩ a else
    if q = k + 1 then ofMulStruct m else
    if q = k + 2 then T else
    if q = k + 4 then deg ⟨k + 2, by omega⟩ z else const) (by adm_compat [hT])).toMulStruct _
    (by adm_face [hT]) (by adm_face [hT]) (by adm_face [hT]) (fun q hq h₁ h₂ h₃ ↦ by
      simp only at h₁ h₂ h₃
      adm_face [hT])

/-- Transport of a `MulStruct` structure along equalities of its factors. -/
def castMulStruct {f f' g g' fg : X.PtSimplex (n + 1) x} {i : Fin (n + 1)} (hf : f = f')
    (hg : g = g') (m : f.MulStruct g fg i) : f'.MulStruct g' fg i := by
  subst hf hg
  exact m

/-- The basic move of the homotopy addition theorem: given a simplex `T` with pointed faces
`σ₀, …, σ_{n+2}` and a product `r = σ_{k+2} · σ_k` at the index `k`, a simplex whose faces are
those of `T` except that the `k`-th one is constant and the `(k + 2)`-th one is `r`. -/
noncomputable def move (k : ℕ) (hk : k ≤ n) (T : Adm X n x) {r : X.PtSimplex (n + 1) x}
    (m : (T.face (k + 2)).MulStruct (T.face k) r ⟨k, by omega⟩) : Adm X n x :=
  (fill ⟨k + 1, by omega⟩ (fun q ↦
    if q < k then deg ⟨k, by omega⟩ (T.face q) else
    if q = k then deg ⟨k + 1, by omega⟩ (T.face k) else
    if q = k + 2 then T else
    if q = k + 3 then ofMulStruct m else
    if k + 3 < q then deg ⟨k + 1, by omega⟩ (T.face (q - 1)) else const) (by adm_compat)).withFaces
    (fun q ↦ if q = k then .const else if q = k + 2 then r else T.face q)
    (fun q hq ↦ by adm_face)

lemma move_face (k : ℕ) (hk : k ≤ n) (T : Adm X n x) {r : X.PtSimplex (n + 1) x}
    (m : (T.face (k + 2)).MulStruct (T.face k) r ⟨k, by omega⟩) (q : ℕ) :
    (move k hk T m).face q = if q = k then .const else if q = k + 2 then r else T.face q :=
  rfl

end Adm


namespace π

variable [KanComplex X]

lemma group_mul_mk (i : Fin (n + 1)) (p q : X.PtSimplex (n + 1) x) :
    group.mul i (mk p) (mk q) = mk (group.mul' p q i) := rfl

/-- The products at two consecutive indices are opposite to each other. -/
lemma mul_swap (k : ℕ) (hk : k + 1 ≤ n) (a b : π (n + 1) X x) :
    group.mul ⟨k, by omega⟩ a b = group.mul ⟨k + 1, by omega⟩ b a := by
  induction a with | mk y
  induction b with | mk w
  let := group' x (⟨k + 1, by omega⟩ : Fin (n + 1))
  obtain ⟨t, ht⟩ := mk_surjective ((mk w)⁻¹ * mk (group.mul' y w ⟨k, by omega⟩))
  have h₁ : group.mul ⟨k + 1, by omega⟩ (mk w) (mk t) = mk (group.mul' y w ⟨k, by omega⟩) := by
    rw [ht]
    exact mul_inv_cancel_left (mk w) _
  obtain ⟨m₂⟩ := group.mul_mk_eq_iff.1 h₁
  have hty : mk t = mk y :=
    (mk_eq_mk_iff' ⟨k + 1, by omega⟩).2 ⟨Adm.swap k hk (group.mulStruct y w _) m₂⟩
  calc group.mul ⟨k, by omega⟩ (mk y) (mk w) = mk (group.mul' y w ⟨k, by omega⟩) := rfl
    _ = group.mul ⟨k + 1, by omega⟩ (mk w) (mk t) := h₁.symm
    _ = group.mul ⟨k + 1, by omega⟩ (mk w) (mk y) := by rw [hty]

/-- The product at a nonzero index is commutative. -/
lemma mul_comm' (k : ℕ) (hk : k + 1 ≤ n) (a b : π (n + 1) X x) :
    group.mul ⟨k + 1, by omega⟩ a b = group.mul ⟨k + 1, by omega⟩ b a := by
  induction a with | mk a'
  induction b with | mk b'
  obtain ⟨w, hw⟩ := Adm.exists_of_faces ⟨k + 3, by omega⟩
    (fun q ↦ if q = k then a' else if q = k + 2 then b' else .const)
  let z := w.face (k + 3)
  let T := w.withFaces (fun q ↦ if q = k then a' else if q = k + 2 then b' else
    if q = k + 3 then z else .const) (fun q hq ↦ by
      by_cases h : q = k + 3
      · subst h; simp [z]
      · rw [hw q hq (by simpa using h)]
        simp [h])
  have hT : T.face = fun q ↦ if q = k then a' else if q = k + 2 then b' else
      if q = k + 3 then z else .const := rfl
  -- the move at the index `k`
  have hT₂ : T.face (k + 2) = b' := by simp [hT]
  have hT₀ : T.face k = a' := by simp [hT]
  let m := group.mulStruct b' a' ⟨k, by omega⟩
  let T' := Adm.move k (by omega) T (Adm.castMulStruct hT₂.symm hT₀.symm m)
  have h₁ : mk (group.mul' b' a' ⟨k, by omega⟩) = mk z :=
    (mk_eq_mk_iff' ⟨k + 2, by omega⟩).2 ⟨T'.toRelStruct _ (by simp [T', Adm.move_face])
      (by simp only [T', Adm.move_face, hT]; split_ifs <;> first | rfl | omega)
      (fun q hq h₁ h₂ ↦ by
        simp only [T', Adm.move_face, hT]
        split_ifs <;> rfl)⟩
  -- the second relation
  obtain ⟨t, ⟨m₀⟩⟩ := PtSimplex.MulStruct.exists_left_inverse a' ⟨k, by omega⟩
  have h₂ : group.mul ⟨k + 1, by omega⟩ (mk z) (mk t) = mk b' :=
    group.mul_eq_of_mulStruct (Adm.mulStructOfFour k hk T hT m₀)
  have h₃ : group.mul ⟨k, by omega⟩ (mk t) (mk a') = 1 :=
    group.mul_eq_of_mulStruct m₀
  rw [← group_mul_mk, mul_swap k hk] at h₁
  rw [mul_swap k hk] at h₃
  let := group' x (⟨k + 1, by omega⟩ : Fin (n + 1))
  change mk a' * mk b' = mk z at h₁
  change mk z * mk t = mk b' at h₂
  change mk a' * mk t = 1 at h₃
  change mk a' * mk b' = mk b' * mk a'
  rw [eq_inv_of_mul_eq_one_right h₃] at h₂
  rw [h₁, ← h₂, inv_mul_cancel_right]

/-- All the products agree with the product at the last index. -/
lemma group_mul_eq_last (i : Fin (n + 1)) (a b : π (n + 1) X x) :
    group.mul i a b = group.mul (Fin.last n) a b := by
  obtain ⟨k, hk⟩ := i
  obtain ⟨d, hd⟩ : ∃ d, k + d = n := ⟨n - k, by omega⟩
  induction d generalizing k with
  | zero => subst hd; rfl
  | succ d ih =>
    rw [mul_swap k (by omega), mul_comm' k (by omega)]
    exact ih (k + 1) (by omega) (by omega)

/-- The homotopy groups of a Kan complex in degrees at least two are commutative. -/
noncomputable instance commGroup : CommGroup (π (n + 2) X x) where
  mul_comm a b := mul_comm' n le_rfl a b

lemma mul_eq_of_mulStruct_of_index {g₁ g₂ g₁₂ : X.PtSimplex (n + 2) x} {i : Fin (n + 2)}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ i) : mk g₁ * mk g₂ = mk g₁₂ := by
  change group.mul _ _ _ = _
  rw [← group_mul_eq_last i]
  exact group.mul_eq_of_mulStruct h

end π

end TopologyByExample.KanHomotopy
