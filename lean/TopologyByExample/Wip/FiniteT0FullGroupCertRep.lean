/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.LinearAlgebra.Matrix.Notation
public import TopologyByExample.Wip.FiniteT0FullGroupCertBasic

/-!
# Certificates from representations: lower bounds, nonabelian, torsion, infinite

A homomorphism from a presented group is given by images of the generators satisfying the
relators (`PresentedGroup.toGroup`); a transitive permutation representation is the action on
the cosets of a point stabiliser (Lyndon–Schupp, *Combinatorial Group Theory*, Ch. III, §12). The
images are checked by Boolean functions:

* `PermRep`: permutations of `Fin deg`, stored as packed numerals (`width` bits per point), with
  their inverses. The relators are checked to fix every point. A spanning tree of the orbit of `0`
  shows that the action is transitive, so a finite group has at least `deg` elements
  (`PermRep.le_card`); a point moved by a word shows that the word is nontrivial
  (`PermRep.elem_ne_one`), and two words not commuting at a point show that the group is not
  abelian (`PermRep.not_commute`). A nontrivial word with a trivial power shows that the group
  has torsion (`PermRep.not_torsionFree`).
* `ZRep`: integer weights of the generators with every relator of total weight zero, a
  homomorphism onto a subgroup of `ℤ`; a word of nonzero weight has infinite order
  (`ZRep.not_isOfFinOrder`), so the group is infinite (`ZRep.infinite`).
* `MatRep`: invertible `2 × 2` integer matrices; a word whose image has all entries positive has
  infinite order (`MatRep.not_isOfFinOrder`), since products of such matrices again have all
  entries positive and so are never the identity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

/-- Torsion-freeness, as stated for fundamental groups in this library. -/
def TorsionFree (G : Type*) [Monoid G] : Prop := ∀ (g : G) (n : ℕ), n ≠ 0 → g ^ n = 1 → g = 1

/-- A word with a trivial power, the word itself being nontrivial, shows torsion. -/
theorem not_torsionFree_of_pow {P : Pres} {D : Derivation} (hD : D.check P = true)
    {w : List ℕ} {e : ℕ} (he : e ≠ 0) {fs : List Factor} (hpow : D.proves P (powWord w e) fs = true)
    (hne : P.elem w ≠ 1) : ¬ TorsionFree P.Group := fun h =>
  hne (h _ e he (by rw [← Pres.elem_powWord]; exact Derivation.elem_eq_one hD hpow))

/-! ### Permutation representations -/

/-- A natural number from its little-endian 64-bit chunks (to keep long numerals on short
lines). -/
def ofChunks : List ℕ → ℕ
  | [] => 0
  | a :: l => a + ofChunks l <<< 64

/-- Entry `i` of a packed list of `w`-bit numbers. -/
def unpack (w p i : ℕ) : ℕ := (p >>> (w * i)) % 2 ^ w

/-- A permutation representation: packed images of the generators and their inverses. -/
structure PermRep where
  /-- The number of points. -/
  deg : ℕ
  /-- The number of bits per point. -/
  width : ℕ
  /-- The images of the generators (left action), packed. -/
  fwd : List ℕ
  /-- The inverses of the images, packed. -/
  bwd : List ℕ

namespace PermRep

variable (R : PermRep)

/-- The action of a letter on a point (letters out of range act trivially). -/
def act (l i : ℕ) : ℕ :=
  bif Nat.blt (l / 2) R.fwd.length then
    unpack R.width (bif Nat.beq (l % 2) 0 then R.fwd.getD (l / 2) 0 else R.bwd.getD (l / 2) 0) i
  else i

/-- The action of a word on a point (the last letter acts first). -/
def trace (w : List ℕ) (i : ℕ) : ℕ := w.foldr R.act i

/-- A generator image and its inverse are mutually inverse permutations of `Fin deg`. -/
def genOk (p q : ℕ) : Bool :=
  (List.range R.deg).all fun i =>
    Nat.blt (unpack R.width p i) R.deg && Nat.blt (unpack R.width q i) R.deg &&
      Nat.beq (unpack R.width q (unpack R.width p i)) i &&
      Nat.beq (unpack R.width p (unpack R.width q i)) i

/-- The representation is valid for `P`. -/
def check (P : Pres) : Bool :=
  Nat.beq R.fwd.length P.gens && Nat.beq R.bwd.length P.gens &&
    (R.fwd.zip R.bwd).all (fun pq => R.genOk pq.1 pq.2) &&
    P.rels.all fun r => (List.range R.deg).all fun i => Nat.beq (R.trace r i) i

variable {R} {P : Pres}

theorem check_parts (h : R.check P = true) :
    R.fwd.length = P.gens ∧ R.bwd.length = P.gens ∧
      (∀ s < P.gens, R.genOk (R.fwd.getD s 0) (R.bwd.getD s 0) = true) ∧
      ∀ r ∈ P.rels, ∀ i < R.deg, R.trace r i = i := by
  simp only [check, Bool.and_eq_true, Nat.beq_eq, List.all_eq_true, List.mem_range] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  refine ⟨h1, h2, fun s hs => ?_, h4⟩
  have hs1 : s < R.fwd.length := by omega
  have hs2 : s < R.bwd.length := by omega
  have := h3 (R.fwd[s], R.bwd[s]) (List.mem_iff_getElem.2 ⟨s, by simp; omega, by simp⟩)
  simpa [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hs1,
    List.getElem?_eq_getElem hs2] using this

theorem act_lt (h : R.check P = true) (l : ℕ) {i : ℕ} (hi : i < R.deg) : R.act l i < R.deg := by
  obtain ⟨h1, -, h3, -⟩ := check_parts h
  unfold act
  by_cases hl : l / 2 < R.fwd.length
  · have := h3 (l / 2) (by omega)
    simp only [genOk, List.all_eq_true, List.mem_range, Bool.and_eq_true, Nat.blt_eq,
      Nat.beq_eq] at this
    have := this i hi
    simp only [blt_true hl, Bool.cond_true]
    cases Nat.beq (l % 2) 0
    · exact this.1.1.2
    · exact this.1.1.1
  · simp only [blt_false hl, Bool.cond_false]
    exact hi

theorem act_inv_act (h : R.check P = true) (l : ℕ) {i : ℕ} (hi : i < R.deg) :
    R.act (inv l) (R.act l i) = i := by
  obtain ⟨h1, -, h3, -⟩ := check_parts h
  unfold act
  rw [inv_div_two]
  by_cases hl : l / 2 < R.fwd.length
  · have := h3 (l / 2) (by omega)
    simp only [genOk, List.all_eq_true, List.mem_range, Bool.and_eq_true, Nat.blt_eq,
      Nat.beq_eq] at this
    have := this i hi
    simp only [blt_true hl, Bool.cond_true]
    rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · have hb1 : Nat.beq (l % 2) 0 = true := beq_true h2
      have hb2 : Nat.beq (inv l % 2) 0 = false := beq_false (by unfold inv; omega)
      simp only [hb1, hb2, Bool.cond_true, Bool.cond_false]
      exact this.1.2
    · have hb1 : Nat.beq (l % 2) 0 = false := beq_false (by omega)
      have hb2 : Nat.beq (inv l % 2) 0 = true := beq_true (by unfold inv; omega)
      simp only [hb1, hb2, Bool.cond_true, Bool.cond_false]
      exact this.2
  · simp [hl]

/-- The permutation of `Fin deg` given by a letter. -/
def permOf (h : R.check P = true) (l : ℕ) : Equiv.Perm (Fin R.deg) where
  toFun i := ⟨R.act l i, act_lt h l i.isLt⟩
  invFun i := ⟨R.act (inv l) i, act_lt h (inv l) i.isLt⟩
  left_inv i := Fin.ext (act_inv_act h l i.isLt)
  right_inv i := Fin.ext (by simpa [inv_inv] using act_inv_act h (inv l) i.isLt)

theorem permOf_apply (h : R.check P = true) (l : ℕ) (i : Fin R.deg) :
    (permOf h l i).val = R.act l i.val := rfl

theorem permOf_inv (h : R.check P = true) (l : ℕ) : (permOf h l)⁻¹ = permOf h (inv l) :=
  Equiv.ext fun _ => rfl

theorem lift_letter (h : R.check P = true) (l : ℕ) :
    FreeGroup.lift (fun s : Fin P.gens => permOf h (2 * s.val)) (letter P.gens l) =
      permOf h l := by
  obtain ⟨h1, -, -, -⟩ := check_parts h
  unfold letter
  by_cases hl : l / 2 < P.gens
  · rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · simp only [hl, h2, dite_true, ite_true, FreeGroup.lift_apply_of]
      congr 1; omega
    · simp only [hl, h2, dite_true, one_ne_zero, ite_false, map_inv, FreeGroup.lift_apply_of,
        permOf_inv]
      congr 1; unfold inv; omega
  · simp only [hl, dite_false, map_one]
    ext i
    simp only [Equiv.Perm.coe_one, id_eq, permOf_apply, act]
    simp [show ¬ l / 2 < R.fwd.length by omega]

theorem lift_evalWord_apply (h : R.check P = true) (w : List ℕ) (i : Fin R.deg) :
    (FreeGroup.lift (fun s : Fin P.gens => permOf h (2 * s.val)) (evalWord P.gens w) i).val =
      R.trace w i.val := by
  induction w with
  | nil => simp [trace]
  | cons l w ih =>
    rw [evalWord_cons, map_mul, Equiv.Perm.mul_apply, lift_letter, permOf_apply, ih]
    rfl

/-- The homomorphism to the symmetric group of `Fin deg`. -/
def hom (h : R.check P = true) : P.Group →* Equiv.Perm (Fin R.deg) :=
  PresentedGroup.toGroup (f := fun s : Fin P.gens => permOf h (2 * s.val)) (by
    rintro _ ⟨r, hr, rfl⟩
    ext i
    rw [lift_evalWord_apply]
    exact (check_parts h).2.2.2 r hr i.val i.isLt)

theorem hom_elem_apply (h : R.check P = true) (w : List ℕ) (i : Fin R.deg) :
    (hom h (P.elem w) i).val = R.trace w i.val :=
  lift_evalWord_apply h w i

/-- A word moving a point is nontrivial. -/
theorem elem_ne_one (h : R.check P = true) {w : List ℕ} {i : ℕ} (hi : i < R.deg)
    (hne : Nat.beq (R.trace w i) i = false) : P.elem w ≠ 1 := by
  intro e
  have := hom_elem_apply h w ⟨i, hi⟩
  rw [e, map_one] at this
  simp only [Equiv.Perm.coe_one, id_eq] at this
  simp [← this] at hne

/-- Two words not commuting at a point do not commute. -/
theorem not_commute (h : R.check P = true) {u v : List ℕ} {i : ℕ} (hi : i < R.deg)
    (hne : Nat.beq (R.trace (u ++ v) i) (R.trace (v ++ u) i) = false) :
    P.elem u * P.elem v ≠ P.elem v * P.elem u := by
  intro e
  have h1 := hom_elem_apply h (u ++ v) ⟨i, hi⟩
  have h2 := hom_elem_apply h (v ++ u) ⟨i, hi⟩
  rw [Pres.elem_append] at h1 h2
  rw [e] at h1
  simp [← h1, ← h2] at hne

/-- A transitivity tree: for each point `j ≥ 1`, a parent below `j` and a letter moving the
parent to `j`. -/
def treeCheck (tree : List (ℕ × ℕ)) : Bool :=
  Nat.beq (tree.length + 1) R.deg &&
    allIdx (fun j e => Nat.blt e.1 j && Nat.beq (R.act e.2 e.1) j) 1 tree

theorem exists_trace_of_treeCheck {tree : List (ℕ × ℕ)} (ht : R.treeCheck tree = true) :
    ∀ j < R.deg, ∃ w, R.trace w 0 = j := by
  simp only [treeCheck, Bool.and_eq_true, Nat.beq_eq] at ht
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    intro hj
    cases j with
    | zero => exact ⟨[], rfl⟩
    | succ j =>
      have := allIdx_spec _ 1 tree ht.2 j (by omega)
      simp only [Bool.and_eq_true, Nat.blt_eq, Nat.beq_eq] at this
      obtain ⟨w, hw⟩ := ih tree[j].1 (by omega) (by omega)
      refine ⟨tree[j].2 :: w, ?_⟩
      simp only [trace, List.foldr_cons] at hw ⊢
      rw [hw, this.2]
      omega

/-- A transitive permutation representation of degree `deg` bounds a finite group below. -/
theorem le_card (h : R.check P = true) {tree : List (ℕ × ℕ)} (ht : R.treeCheck tree = true)
    [Finite P.Group] : R.deg ≤ Nat.card P.Group := by
  have hpos : 0 < R.deg := by
    simp only [treeCheck, Bool.and_eq_true, Nat.beq_eq] at ht; omega
  let f : P.Group → Fin R.deg := fun g => hom h g ⟨0, hpos⟩
  have hf : Function.Surjective f := by
    intro j
    obtain ⟨w, hw⟩ := exists_trace_of_treeCheck ht j.val j.isLt
    exact ⟨P.elem w, Fin.ext (by simp only [f]; rw [hom_elem_apply]; exact hw)⟩
  simpa using Nat.card_le_card_of_surjective f hf

/-- A nontrivial word (moving a point) with a trivial power shows torsion. -/
theorem not_torsionFree (h : R.check P = true) {D : Derivation} (hD : D.check P = true)
    {w : List ℕ} {e : ℕ} (he : e ≠ 0) {fs : List Factor}
    (hpow : D.proves P (powWord w e) fs = true) {i : ℕ} (hi : i < R.deg)
    (hne : Nat.beq (R.trace w i) i = false) : ¬ TorsionFree P.Group :=
  not_torsionFree_of_pow hD he hpow (elem_ne_one h hi hne)

end PermRep

/-- Exact order from a coset table and a transitive permutation representation. -/
theorem card_eq_of_cosetTable_permRep {P : Pres} {D : Derivation} (hD : D.check P = true)
    {T : CosetTable} (hT : T.check P D = true) {R : PermRep} (hR : R.check P = true)
    {tree : List (ℕ × ℕ)} (ht : R.treeCheck tree = true) (hn : T.reps.length = R.deg) :
    Finite P.Group ∧ Nat.card P.Group = R.deg := by
  obtain ⟨hfin, hle⟩ := CosetTable.card_le hD hT
  exact ⟨hfin, le_antisymm (hn ▸ hle) (PermRep.le_card hR ht)⟩

/-! ### Homomorphisms to the integers -/

/-- Integer weights of the generators. -/
structure ZRep where
  /-- The weight of each generator. -/
  weights : List ℤ

namespace ZRep

variable (R : ZRep)

/-- The weight of a letter. -/
def weight (l : ℕ) : ℤ :=
  if l / 2 < R.weights.length then
    (if l % 2 = 0 then R.weights.getD (l / 2) 0 else -R.weights.getD (l / 2) 0)
  else 0

/-- The weight of a word. -/
def wordWeight (w : List ℕ) : ℤ := (w.map R.weight).sum

/-- Every relator has weight zero. -/
def check (P : Pres) : Bool :=
  Nat.beq R.weights.length P.gens && P.rels.all fun r => decide (R.wordWeight r = 0)

variable {R} {P : Pres}

theorem lift_evalWord (h : R.check P = true) (w : List ℕ) :
    FreeGroup.lift (fun s : Fin P.gens => Multiplicative.ofAdd (R.weights.getD s.val 0))
      (evalWord P.gens w) = Multiplicative.ofAdd (R.wordWeight w) := by
  simp only [check, Bool.and_eq_true, Nat.beq_eq] at h
  induction w with
  | nil => simp [wordWeight]
  | cons l w ih =>
    rw [evalWord_cons, map_mul, ih]
    simp only [wordWeight, List.map_cons, List.sum_cons, ofAdd_add]
    congr 1
    unfold letter weight
    by_cases hl : l / 2 < P.gens
    · rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
      · simp [hl, h2, h.1, FreeGroup.lift_apply_of]
      · simp [hl, h2, h.1, FreeGroup.lift_apply_of]
    · simp [hl, h.1]

/-- The homomorphism to `Multiplicative ℤ`. -/
def hom (h : R.check P = true) : P.Group →* Multiplicative ℤ :=
  PresentedGroup.toGroup
    (f := fun s : Fin P.gens => Multiplicative.ofAdd (R.weights.getD s.val 0)) (by
      rintro _ ⟨r, hr, rfl⟩
      rw [lift_evalWord h]
      simp only [check, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
      simp [h.2 r hr])

theorem hom_elem (h : R.check P = true) (w : List ℕ) :
    hom h (P.elem w) = Multiplicative.ofAdd (R.wordWeight w) :=
  lift_evalWord h w

/-- A word of nonzero weight has infinite order. -/
theorem not_isOfFinOrder (h : R.check P = true) {w : List ℕ} (hw : R.wordWeight w ≠ 0) :
    ¬ IsOfFinOrder (P.elem w) := by
  intro hfin
  obtain ⟨n, hn, hpow⟩ := isOfFinOrder_iff_pow_eq_one.1 ((hom h).isOfFinOrder hfin)
  rw [hom_elem, ← ofAdd_nsmul] at hpow
  have : (n : ℤ) * R.wordWeight w = 0 := by simpa using hpow
  rcases mul_eq_zero.1 this with h0 | h0
  · omega
  · exact hw h0

/-- A word of nonzero weight shows that the group is infinite. -/
theorem infinite (h : R.check P = true) {w : List ℕ} (hw : R.wordWeight w ≠ 0) :
    Infinite P.Group :=
  not_finite_iff_infinite.1 fun _ => not_isOfFinOrder h hw (isOfFinOrder_of_finite _)

end ZRep

/-! ### Representations by `2 × 2` integer matrices -/

/-- A `2 × 2` integer matrix `!![a, b; c, d]`. -/
structure M2 where
  /-- Entry `(0, 0)`. -/
  a : ℤ
  /-- Entry `(0, 1)`. -/
  b : ℤ
  /-- Entry `(1, 0)`. -/
  c : ℤ
  /-- Entry `(1, 1)`. -/
  d : ℤ
deriving DecidableEq

namespace M2

/-- The identity. -/
def one : M2 := ⟨1, 0, 0, 1⟩

/-- The product. -/
def mul (x y : M2) : M2 :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

/-- The matrix. -/
def toMatrix (x : M2) : Matrix (Fin 2) (Fin 2) ℤ := !![x.a, x.b; x.c, x.d]

theorem toMatrix_one : one.toMatrix = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

theorem toMatrix_mul (x y : M2) : (x.mul y).toMatrix = x.toMatrix * y.toMatrix := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [toMatrix, mul, Matrix.mul_apply, Fin.sum_univ_two]

/-- All entries are positive. -/
def pos (x : M2) : Bool := decide (0 < x.a) && decide (0 < x.b) && decide (0 < x.c) &&
  decide (0 < x.d)

end M2

/-- A representation by invertible `2 × 2` integer matrices. -/
structure MatRep where
  /-- The images of the generators. -/
  fwd : List M2
  /-- Their inverses. -/
  bwd : List M2

namespace MatRep

variable (R : MatRep)

/-- The matrix of a letter (`1` out of range). -/
def letterMat (l : ℕ) : M2 :=
  bif Nat.blt (l / 2) R.fwd.length then
    (bif Nat.beq (l % 2) 0 then R.fwd.getD (l / 2) M2.one else R.bwd.getD (l / 2) M2.one)
  else M2.one

/-- The matrix of a word. -/
def wordMat (w : List ℕ) : M2 := w.foldr (fun l m => (R.letterMat l).mul m) M2.one

/-- The representation is valid for `P`. -/
def check (P : Pres) : Bool :=
  Nat.beq R.fwd.length P.gens && Nat.beq R.bwd.length P.gens &&
    (R.fwd.zip R.bwd).all (fun pq => decide (pq.1.mul pq.2 = M2.one) &&
      decide (pq.2.mul pq.1 = M2.one)) &&
    P.rels.all fun r => decide (R.wordMat r = M2.one)

variable {R} {P : Pres}

theorem letterMat_mul_inv (h : R.check P = true) (l : ℕ) :
    (R.letterMat l).mul (R.letterMat (inv l)) = M2.one := by
  simp only [check, Bool.and_eq_true, Nat.beq_eq, List.all_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, -⟩ := h
  unfold letterMat
  rw [inv_div_two]
  by_cases hl : l / 2 < R.fwd.length
  · have hl2 : l / 2 < R.bwd.length := by omega
    have := h3 (R.fwd[l / 2], R.bwd[l / 2]) (List.mem_iff_getElem.2 ⟨l / 2, by simp; omega,
      by simp⟩)
    simp only [blt_true hl, Bool.cond_true,
      List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hl, List.getElem?_eq_getElem hl2,
      Option.getD_some]
    rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · have h2' : inv l % 2 = 1 := by unfold inv; omega
      simp [h2, h2', this.1]
    · have h2' : inv l % 2 = 0 := by unfold inv; omega
      simp [h2, h2', this.2]
  · have hb : Nat.blt (l / 2) R.fwd.length = false :=
      Bool.eq_false_iff.2 (by simpa [Nat.blt_eq] using hl)
    simp only [hb, Bool.cond_false]
    rfl

/-- The unit given by a letter. -/
def unitOf (h : R.check P = true) (l : ℕ) : (Matrix (Fin 2) (Fin 2) ℤ)ˣ where
  val := (R.letterMat l).toMatrix
  inv := (R.letterMat (inv l)).toMatrix
  val_inv := by rw [← M2.toMatrix_mul, letterMat_mul_inv h, M2.toMatrix_one]
  inv_val := by
    rw [← M2.toMatrix_mul]
    have := letterMat_mul_inv h (inv l)
    rw [inv_inv] at this
    rw [this, M2.toMatrix_one]

theorem unitOf_inv (h : R.check P = true) (l : ℕ) : (unitOf h l)⁻¹ = unitOf h (inv l) :=
  inv_eq_of_mul_eq_one_right (Units.ext (by
    simp only [unitOf, Units.val_mul, Units.val_one]
    rw [← M2.toMatrix_mul, letterMat_mul_inv h, M2.toMatrix_one]))

theorem lift_letter (h : R.check P = true) (l : ℕ) :
    FreeGroup.lift (fun s : Fin P.gens => unitOf h (2 * s.val)) (letter P.gens l) =
      unitOf h l := by
  have h1 : R.fwd.length = P.gens := by
    simp only [check, Bool.and_eq_true, Nat.beq_eq] at h; exact h.1.1.1
  unfold letter
  by_cases hl : l / 2 < P.gens
  · rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · simp only [hl, h2, dite_true, ite_true, FreeGroup.lift_apply_of]
      congr 1; omega
    · simp only [hl, h2, dite_true, one_ne_zero, ite_false, map_inv, FreeGroup.lift_apply_of,
        unitOf_inv]
      congr 1; unfold inv; omega
  · simp only [hl, dite_false, map_one]
    ext : 1
    simp only [Units.val_one, unitOf, letterMat]
    simp [show ¬ l / 2 < R.fwd.length by omega, M2.toMatrix_one]

theorem lift_evalWord (h : R.check P = true) (w : List ℕ) :
    (FreeGroup.lift (fun s : Fin P.gens => unitOf h (2 * s.val)) (evalWord P.gens w) :
      Matrix (Fin 2) (Fin 2) ℤ) = (R.wordMat w).toMatrix := by
  induction w with
  | nil => simp [wordMat, M2.toMatrix_one]
  | cons l w ih =>
    rw [evalWord_cons, map_mul, Units.val_mul, lift_letter, ih]
    simp only [wordMat, List.foldr_cons, M2.toMatrix_mul]
    rfl

/-- The homomorphism to the units of `2 × 2` integer matrices. -/
def hom (h : R.check P = true) : P.Group →* (Matrix (Fin 2) (Fin 2) ℤ)ˣ :=
  PresentedGroup.toGroup (f := fun s : Fin P.gens => unitOf h (2 * s.val)) (by
    rintro _ ⟨r, hr, rfl⟩
    ext : 1
    rw [lift_evalWord h]
    simp only [check, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
    rw [h.2 r hr, M2.toMatrix_one, Units.val_one])

theorem hom_elem (h : R.check P = true) (w : List ℕ) :
    (hom h (P.elem w) : Matrix (Fin 2) (Fin 2) ℤ) = (R.wordMat w).toMatrix :=
  lift_evalWord h w

theorem pos_mul {A B : Matrix (Fin 2) (Fin 2) ℤ} (hA : ∀ i j, 0 < A i j)
    (hB : ∀ i j, 0 < B i j) : ∀ i j, 0 < (A * B) i j := by
  intro i j
  simp only [Matrix.mul_apply, Fin.sum_univ_two]
  have := mul_pos (hA i 0) (hB 0 j)
  have := mul_pos (hA i 1) (hB 1 j)
  omega

theorem pos_pow {A : Matrix (Fin 2) (Fin 2) ℤ} (hA : ∀ i j, 0 < A i j) :
    ∀ n, 0 < n → ∀ i j, 0 < (A ^ n) i j := by
  intro n hn
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.eq_zero_or_pos n with rfl | hn'
    · simpa using hA
    · rw [pow_succ]; exact pos_mul (ih hn') hA

/-- A word whose matrix has all entries positive has infinite order. -/
theorem not_isOfFinOrder (h : R.check P = true) {w : List ℕ} (hw : (R.wordMat w).pos = true) :
    ¬ IsOfFinOrder (P.elem w) := by
  intro hfin
  obtain ⟨n, hn, hpow⟩ := isOfFinOrder_iff_pow_eq_one.1 ((hom h).isOfFinOrder hfin)
  have hA : ∀ i j, 0 < (R.wordMat w).toMatrix i j := by
    simp only [M2.pos, Bool.and_eq_true, decide_eq_true_eq] at hw
    intro i j; fin_cases i <;> fin_cases j <;> simp [M2.toMatrix] <;> omega
  have := congrArg (fun u : (Matrix (Fin 2) (Fin 2) ℤ)ˣ => (u : Matrix (Fin 2) (Fin 2) ℤ) 0 1)
    hpow
  simp only [Units.val_pow_eq_pow_val, hom_elem, Units.val_one] at this
  have hp := pos_pow hA n hn 0 1
  rw [this] at hp
  simp at hp

/-- A word whose matrix has all entries positive shows that the group is infinite. -/
theorem infinite (h : R.check P = true) {w : List ℕ} (hw : (R.wordMat w).pos = true) :
    Infinite P.Group :=
  not_finite_iff_infinite.1 fun _ => not_isOfFinOrder h hw (isOfFinOrder_of_finite _)

end MatRep

end TopologyByExample.GroupCert
