/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart03`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FullGroupCertRep
section _Consolidated_001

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
  · simp only [List.getD_eq_getElem?_getD, hl, not_false_eq_true, getElem?_neg, Option.getD_none,
      cond_eq_ite, Nat.beq_eq, Nat.blt_eq, ↓reduceIte]

/-- The permutation of `Fin deg` given by a letter. -/
def permOf (h : R.check P = true) (l : ℕ) : Equiv.Perm (Fin R.deg) where
  toFun i := ⟨R.act l i, act_lt h l i.isLt⟩
  invFun i := ⟨R.act (inv l) i, act_lt h (inv l) i.isLt⟩
  left_inv i := Fin.ext (act_inv_act h l i.isLt)
  right_inv i := Fin.ext (by simpa only [inv_inv] using act_inv_act h (inv l) i.isLt)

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
    simp only [List.getD_eq_getElem?_getD, show ¬l / 2 < R.fwd.length by omega, not_false_eq_true,
        getElem?_neg, Option.getD_none, cond_eq_ite, Nat.beq_eq, Nat.blt_eq, ↓reduceIte]

theorem lift_evalWord_apply (h : R.check P = true) (w : List ℕ) (i : Fin R.deg) :
    (FreeGroup.lift (fun s : Fin P.gens => permOf h (2 * s.val)) (evalWord P.gens w) i).val =
      R.trace w i.val := by
  induction w with
  | nil => simp only [evalWord_nil, map_one, Equiv.Perm.coe_one, id_eq, trace, List.foldr_nil]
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
  simp only [← this, Nat.beq_refl, Bool.true_eq_false] at hne

/-- Two words not commuting at a point do not commute. -/
theorem not_commute (h : R.check P = true) {u v : List ℕ} {i : ℕ} (hi : i < R.deg)
    (hne : Nat.beq (R.trace (u ++ v) i) (R.trace (v ++ u) i) = false) :
    P.elem u * P.elem v ≠ P.elem v * P.elem u := by
  intro e
  have h1 := hom_elem_apply h (u ++ v) ⟨i, hi⟩
  have h2 := hom_elem_apply h (v ++ u) ⟨i, hi⟩
  rw [Pres.elem_append] at h1 h2
  rw [e] at h1
  simp only [← h1, map_mul, Equiv.Perm.coe_mul, Function.comp_apply, ← h2, Nat.beq_refl,
      Bool.true_eq_false] at hne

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
  simpa only [ge_iff_le, Nat.card_eq_fintype_card,
      Fintype.card_fin] using Nat.card_le_card_of_surjective f hf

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
  | nil => simp only [List.getD_eq_getElem?_getD, evalWord_nil, map_one, wordWeight, List.map_nil,
      List.sum_nil, ofAdd_zero]
  | cons l w ih =>
    rw [evalWord_cons, map_mul, ih]
    simp only [wordWeight, List.map_cons, List.sum_cons, ofAdd_add]
    congr 1
    unfold letter weight
    by_cases hl : l / 2 < P.gens
    · rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
      · simp only [List.getD_eq_getElem?_getD, h.1, Fin.is_lt, getElem?_pos, Option.getD_some, hl,
          ↓reduceDIte, h2, ↓reduceIte, FreeGroup.lift_apply_of]
      · simp only [List.getD_eq_getElem?_getD, h.1, Fin.is_lt, getElem?_pos, Option.getD_some, hl,
          ↓reduceDIte, h2, one_ne_zero, ↓reduceIte, map_inv, FreeGroup.lift_apply_of, ofAdd_neg]
    · simp only [List.getD_eq_getElem?_getD, h.1, Fin.is_lt, getElem?_pos, Option.getD_some, hl,
        ↓reduceDIte, map_one, ↓reduceIte, ofAdd_zero]

/-- The homomorphism to `Multiplicative ℤ`. -/
def hom (h : R.check P = true) : P.Group →* Multiplicative ℤ :=
  PresentedGroup.toGroup
    (f := fun s : Fin P.gens => Multiplicative.ofAdd (R.weights.getD s.val 0)) (by
      rintro _ ⟨r, hr, rfl⟩
      rw [lift_evalWord h]
      simp only [check, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
      simp only [h.2 r hr, ofAdd_zero])

theorem hom_elem (h : R.check P = true) (w : List ℕ) :
    hom h (P.elem w) = Multiplicative.ofAdd (R.wordWeight w) :=
  lift_evalWord h w

/-- A word of nonzero weight has infinite order. -/
theorem not_isOfFinOrder (h : R.check P = true) {w : List ℕ} (hw : R.wordWeight w ≠ 0) :
    ¬ IsOfFinOrder (P.elem w) := by
  intro hfin
  obtain ⟨n, hn, hpow⟩ := isOfFinOrder_iff_pow_eq_one.1 ((hom h).isOfFinOrder hfin)
  rw [hom_elem, ← ofAdd_nsmul] at hpow
  have : (n : ℤ) * R.wordWeight w = 0 := by simpa only [mul_eq_zero, Int.natCast_eq_zero,
      Int.nsmul_eq_mul, ofAdd_eq_one] using hpow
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
      by simp only [List.getElem_zip]⟩)
    simp only [blt_true hl, Bool.cond_true,
      List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hl, List.getElem?_eq_getElem hl2,
      Option.getD_some]
    rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · have h2' : inv l % 2 = 1 := by unfold inv; omega
      simp only [h2, Nat.beq_refl, cond_eq_ite, ↓reduceIte, h2', Nat.beq_eq, one_ne_zero, this.1]
    · have h2' : inv l % 2 = 0 := by unfold inv; omega
      simp only [h2, cond_eq_ite, Nat.beq_eq, one_ne_zero, ↓reduceIte, h2', Nat.beq_refl, this.2]
  · have hb : Nat.blt (l / 2) R.fwd.length = false :=
      Bool.eq_false_iff.2 (by simpa only [ne_eq, Nat.blt_eq, not_lt] using hl)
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
    simp only [List.getD_eq_getElem?_getD, show ¬l / 2 < R.fwd.length by omega, not_false_eq_true,
        getElem?_neg, Option.getD_none, cond_eq_ite, Nat.beq_eq, Nat.blt_eq, ↓reduceIte,
        M2.toMatrix_one]

theorem lift_evalWord (h : R.check P = true) (w : List ℕ) :
    (FreeGroup.lift (fun s : Fin P.gens => unitOf h (2 * s.val)) (evalWord P.gens w) :
      Matrix (Fin 2) (Fin 2) ℤ) = (R.wordMat w).toMatrix := by
  induction w with
  | nil => simp only [evalWord_nil, map_one, Units.val_one, wordMat, List.foldr_nil,
      M2.toMatrix_one]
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
    · simpa only [zero_add, pow_one, Fin.forall_fin_two, Fin.isValue] using hA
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
  simp only [Fin.isValue, ne_eq, zero_ne_one, not_false_eq_true, Matrix.one_apply_ne,
      lt_self_iff_false] at hp

/-- A word whose matrix has all entries positive shows that the group is infinite. -/
theorem infinite (h : R.check P = true) {w : List ℕ} (hw : (R.wordMat w).pos = true) :
    Infinite P.Group :=
  not_finite_iff_infinite.1 fun _ => not_isOfFinOrder h hw (isOfFinOrder_of_finite _)

end MatRep

end TopologyByExample.GroupCert

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FullGroupCertExamples
section _Consolidated_002

/-!
# Worked examples of kernel-checked group certificates

Generated by `tools/finite_t0_group_certificates.py`; do not edit by hand. Each presentation comes
with a derivation (found by Knuth--Bendix completion with proofs) and certificates of its order,
commutativity, torsion and finiteness, all checked by `decide +kernel`:

* `cyclic2`, `cyclic3`: the cyclic groups of orders 2 and 3;
* `trivialGroup`: `⟨a, b | a⁻¹ b a = b², b⁻¹ a b = a²⟩`, which is trivial;
* `sym3`, `coxeterA2`: the symmetric group `S₃` (order 6, nonabelian) in two presentations, with a
  Tietze isomorphism;
* `freeAbelian2`, `zTimesZ2`: `ℤ²` and `ℤ × ℤ/2` (abelian, infinite);
* `klein`, `kleinXY`: the Klein-bottle group `⟨a, b | b a b⁻¹ a⟩` (nonabelian, infinite) and
  `⟨x, y | x² y²⟩`, with a Tietze isomorphism;
* `free1`, `free2`, `free3`: free groups of ranks 1, 2, 3 (infinite; nonabelian for rank ≥ 2);
* `z2FreeZ3`: `ℤ/2 ∗ ℤ/3 = ⟨a, b | a², b³⟩` (infinite via integer matrices, nonabelian, torsion);
* `binaryIcosahedral`: `⟨s, t | (st)² = s³ = t⁵⟩`, of order 120, perfect and nonabelian, with an
  element of order 6;
* `triangle235`: `⟨s, t | s² = t³ = (st)⁵⟩`, of order 2280 (this presentation does not define the
  binary icosahedral group: its abelianisation is `ℤ/19`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

open TopologyByExample.GroupCert

/-! ### `cyclic2` -/

/-- The cyclic group `⟨a | a^2⟩`. -/
def cyclic2 : Pres := ⟨1, [[0, 0]]⟩

/-- A derivation for `cyclic2`. -/
def cyclic2Deriv : Derivation :=
  ⟨[
    [
      [0, 0]]],
  []⟩

theorem cyclic2Deriv_check : cyclic2Deriv.check cyclic2 = true := by decide +kernel

/-- The normal forms of `cyclic2`, closed under right multiplication. -/
def cyclic2Table : CosetTable :=
  ⟨[
    [], [0]],
  [
    [
      (1, [])], [
      (0, [⟨[], 0, false⟩])]]⟩

/-- The regular representation of `cyclic2`. -/
def cyclic2Regular : PermRep :=
  ⟨2, 1,
  [
    1],
  [
    1]⟩

theorem cyclic2Regular_check : cyclic2Regular.check cyclic2 = true := by decide +kernel

/-- A transitivity tree for `cyclic2Regular`. -/
def cyclic2Tree : List (ℕ × ℕ) :=
  [
    (0, 0)]

theorem cyclic2_card : Finite cyclic2.Group ∧ Nat.card cyclic2.Group = 2 :=
  card_eq_of_cosetTable_permRep cyclic2Deriv_check (T := cyclic2Table) (by decide +kernel)
    cyclic2Regular_check (tree := cyclic2Tree) (by decide +kernel) (by decide +kernel)

theorem cyclic2_mul_comm (x y : cyclic2.Group) : x * y = y * x :=
  mul_comm_of_abelianCheck cyclic2Deriv_check (cl := [])
    (by decide +kernel) x y

theorem cyclic2_not_torsionFree : ¬ TorsionFree cyclic2.Group :=
  PermRep.not_torsionFree cyclic2Regular_check cyclic2Deriv_check (w := [0]) (e := 2)
    (by decide) (fs := [⟨[], 0, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

/-! ### `cyclic3` -/

/-- The cyclic group `⟨a | a^3⟩`. -/
def cyclic3 : Pres := ⟨1, [[0, 0, 0]]⟩

/-- A derivation for `cyclic3`. -/
def cyclic3Deriv : Derivation :=
  ⟨[
    [
      [0, 0, 0]]],
  []⟩

theorem cyclic3Deriv_check : cyclic3Deriv.check cyclic3 = true := by decide +kernel

/-- The normal forms of `cyclic3`, closed under right multiplication. -/
def cyclic3Table : CosetTable :=
  ⟨[
    [], [0], [1]],
  [
    [
      (1, [])], [
      (2, [⟨[], 0, false⟩])], [
      (0, [])]]⟩

/-- The regular representation of `cyclic3`. -/
def cyclic3Regular : PermRep :=
  ⟨3, 2,
  [
    9],
  [
    18]⟩

theorem cyclic3Regular_check : cyclic3Regular.check cyclic3 = true := by decide +kernel

/-- A transitivity tree for `cyclic3Regular`. -/
def cyclic3Tree : List (ℕ × ℕ) :=
  [
    (0, 0), (0, 1)]

theorem cyclic3_card : Finite cyclic3.Group ∧ Nat.card cyclic3.Group = 3 :=
  card_eq_of_cosetTable_permRep cyclic3Deriv_check (T := cyclic3Table) (by decide +kernel)
    cyclic3Regular_check (tree := cyclic3Tree) (by decide +kernel) (by decide +kernel)

theorem cyclic3_mul_comm (x y : cyclic3.Group) : x * y = y * x :=
  mul_comm_of_abelianCheck cyclic3Deriv_check (cl := [])
    (by decide +kernel) x y

theorem cyclic3_not_torsionFree : ¬ TorsionFree cyclic3.Group :=
  PermRep.not_torsionFree cyclic3Regular_check cyclic3Deriv_check (w := [0]) (e := 3)
    (by decide) (fs := [⟨[], 0, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

/-! ### A trivial group -/

/-- `⟨a, b | a⁻¹ b a = b², b⁻¹ a b = a²⟩`, a presentation of the trivial group. -/
def trivialGroup : Pres := ⟨2, [[1, 2, 0, 3, 3], [3, 0, 2, 1, 1]]⟩

/-- A derivation for `trivialGroup`. -/
def trivialGroupDeriv : Derivation :=
  ⟨[
    [
      [1, 2, 0, 3, 3], [3, 0, 2, 1, 1], [2, 0, 3, 3, 1], [0, 3, 3, 1, 2], [3, 0, 2, 2, 1],
      [1, 3, 0, 2, 2], [3, 3, 1, 2, 0], [0, 3, 1, 1], [3, 1], [0, 0, 1], [0], [3], [2]]],
  [
    [⟨[0], 0, false⟩], [⟨[3], 2, false⟩], [⟨[3], 2, true⟩], [⟨[1], 3, true⟩], [⟨[], 5, true⟩],
    [⟨[], 4, true⟩, ⟨[], 1, false⟩], [⟨[1], 7, false⟩],
    [⟨[0], 7, true⟩, ⟨[], 7, true⟩, ⟨[0], 6, false⟩, ⟨[], 8, false⟩], [⟨[], 9, false⟩],
    [⟨[], 8, false⟩, ⟨[], 10, false⟩], [⟨[2], 11, true⟩]]⟩

theorem trivialGroupDeriv_check : trivialGroupDeriv.check trivialGroup = true := by decide +kernel

theorem trivialGroup_subsingleton : Subsingleton trivialGroup.Group :=
  subsingleton_of_trivialCheck trivialGroupDeriv_check (cl := [
    [⟨[], 10, false⟩], [⟨[], 12, false⟩]])
    (by decide +kernel)

/-! ### The symmetric group `S₃` -/

/-- `S₃ = ⟨a, b | a², b³, (ab)²⟩`. -/
def sym3 : Pres := ⟨2, [[0, 0], [2, 2, 2], [0, 2, 0, 2]]⟩

/-- A derivation for `sym3`. -/
def sym3Deriv : Derivation :=
  ⟨[
    [
      [0, 0], [2, 2, 2], [0, 2, 0, 2], [1, 1], [3, 0, 3, 1], [2, 0, 2, 1]]],
  [
    [⟨[], 0, true⟩], [⟨[], 2, true⟩, ⟨[0, 2], 0, false⟩], [⟨[], 0, true⟩, ⟨[0], 2, false⟩]]⟩

theorem sym3Deriv_check : sym3Deriv.check sym3 = true := by decide +kernel

/-- The normal forms of `sym3`, closed under right multiplication. -/
def sym3Table : CosetTable :=
  ⟨[
    [], [0], [2], [3], [0, 2], [0, 3]],
  [
    [
      (1, []), (2, [])], [
      (0, [⟨[], 0, false⟩]), (4, [])],
    [
      (5, [⟨[], 5, false⟩]), (3, [⟨[], 1, false⟩])], [
      (4, [⟨[], 4, false⟩]), (0, [])],
    [
      (3, [⟨[0], 5, false⟩, ⟨[], 0, false⟩]), (5, [⟨[0], 1, false⟩])],
    [
      (2, [⟨[0], 4, false⟩, ⟨[], 0, false⟩]), (1, [])]]⟩

/-- The regular representation of `sym3`. -/
def sym3Regular : PermRep :=
  ⟨6, 3,
  [
    80193, 53474],
  [
    80193, 136235]⟩

theorem sym3Regular_check : sym3Regular.check sym3 = true := by decide +kernel

/-- A transitivity tree for `sym3Regular`. -/
def sym3Tree : List (ℕ × ℕ) :=
  [
    (0, 0), (0, 2), (0, 3), (1, 2), (1, 3)]

theorem sym3_card : Finite sym3.Group ∧ Nat.card sym3.Group = 6 :=
  card_eq_of_cosetTable_permRep sym3Deriv_check (T := sym3Table) (by decide +kernel)
    sym3Regular_check (tree := sym3Tree) (by decide +kernel) (by decide +kernel)

theorem sym3_not_commute :
    sym3.elem [0] * sym3.elem [2] ≠ sym3.elem [2] * sym3.elem [0] :=
  PermRep.not_commute sym3Regular_check (i := 0) (by decide) (by decide +kernel)

theorem sym3_not_torsionFree : ¬ TorsionFree sym3.Group :=
  PermRep.not_torsionFree sym3Regular_check sym3Deriv_check (w := [2]) (e := 3)
    (by decide) (fs := [⟨[], 1, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

/-- `S₃ = ⟨s, t | s², t², (st)³⟩`, the Coxeter presentation. -/
def coxeterA2 : Pres := ⟨2, [[0, 0], [2, 2], [0, 2, 0, 2, 0, 2]]⟩

/-- A derivation for `coxeterA2`. -/
def coxeterA2Deriv : Derivation :=
  ⟨[
    [
      [0, 0], [2, 2], [0, 2, 0, 2, 0, 2], [1, 1], [3, 3], [2, 0, 2, 0, 2, 1], [2, 0, 2, 0, 3, 1],
      [2, 0, 2, 1, 3, 1]]],
  [
    [⟨[], 0, true⟩], [⟨[], 1, true⟩], [⟨[], 0, true⟩, ⟨[0], 2, false⟩],
    [⟨[2, 0, 2, 0], 1, true⟩, ⟨[], 5, false⟩], [⟨[2, 0, 2], 0, true⟩, ⟨[], 6, false⟩]]⟩

theorem coxeterA2Deriv_check : coxeterA2Deriv.check coxeterA2 = true := by decide +kernel

/-- A Tietze isomorphism between `sym3` and `coxeterA2`. -/
def sym3Coxeter : Tietze :=
  ⟨[
    [0], [0, 2]],
  [
    [0], [1, 2]],
  [
    [⟨[], 0, false⟩], [⟨[0], 7, false⟩, ⟨[], 0, false⟩, ⟨[2], 0, false⟩, ⟨[], 1, false⟩],
    [⟨[], 0, false⟩, ⟨[2], 0, false⟩, ⟨[], 1, false⟩]],
  [
    [⟨[], 0, false⟩], [⟨[], 3, false⟩, ⟨[0, 2], 3, false⟩, ⟨[0], 5, false⟩, ⟨[], 0, false⟩],
    [⟨[0], 3, false⟩, ⟨[], 0, false⟩, ⟨[], 5, false⟩, ⟨[0, 3], 3, false⟩, ⟨[0], 4, false⟩, ⟨[], 0,
      false⟩, ⟨[], 1, false⟩, ⟨[], 4, false⟩, ⟨[0, 2], 3, false⟩, ⟨[0], 5, false⟩, ⟨[], 0, false⟩]],
  [
    [⟨[0], 3, false⟩, ⟨[], 0, false⟩], [⟨[0], 3, false⟩, ⟨[], 0, false⟩]],
  [
    [⟨[0], 3, false⟩, ⟨[], 0, false⟩],
    [⟨[], 3, false⟩, ⟨[], 0, false⟩, ⟨[2], 4, false⟩, ⟨[], 1, false⟩]]⟩

theorem sym3Coxeter_check : sym3Coxeter.check sym3 coxeterA2 sym3Deriv coxeterA2Deriv = true := by
  decide +kernel

/-- The isomorphism `sym3.Group ≃* coxeterA2.Group`. -/
def sym3CoxeterEquiv : sym3.Group ≃* coxeterA2.Group :=
  Tietze.mulEquiv sym3Deriv_check coxeterA2Deriv_check sym3Coxeter_check

/-! ### `ℤ²` and `ℤ × ℤ/2` -/

/-- `ℤ² = ⟨a, b | [a, b]⟩`. -/
def freeAbelian2 : Pres := ⟨2, [[0, 2, 1, 3]]⟩

/-- A derivation for `freeAbelian2`. -/
def freeAbelian2Deriv : Derivation :=
  ⟨[
    [
      [0, 2, 1, 3], [2, 1, 3, 0]]],
  [
    [⟨[1], 0, false⟩]]⟩

theorem freeAbelian2Deriv_check : freeAbelian2Deriv.check freeAbelian2 = true := by decide +kernel

theorem freeAbelian2_mul_comm (x y : freeAbelian2.Group) : x * y = y * x :=
  mul_comm_of_abelianCheck freeAbelian2Deriv_check (cl := [
    (0, 1, [⟨[0], 1, false⟩])])
    (by decide +kernel) x y

/-- A homomorphism from `freeAbelian2` onto a subgroup of `ℤ`. -/
def freeAbelian2Z : ZRep := ⟨[1, 0]⟩

theorem freeAbelian2Z_check : freeAbelian2Z.check freeAbelian2 = true := by decide +kernel

theorem freeAbelian2_not_isOfFinOrder : ¬ IsOfFinOrder (freeAbelian2.elem [0]) :=
  ZRep.not_isOfFinOrder freeAbelian2Z_check (by decide +kernel)

theorem freeAbelian2_infinite : Infinite freeAbelian2.Group :=
  ZRep.infinite freeAbelian2Z_check (w := [0]) (by decide +kernel)

/-- `ℤ × ℤ/2 = ⟨a, b | [a, b], b²⟩`. -/
def zTimesZ2 : Pres := ⟨2, [[0, 2, 1, 3], [2, 2]]⟩

/-- A derivation for `zTimesZ2`. -/
def zTimesZ2Deriv : Derivation :=
  ⟨[
    [
      [0, 2, 1, 3], [2, 2], [3, 3], [0, 2, 1, 2], [2, 1, 2, 0], [2, 1, 3, 0]]],
  [
    [⟨[], 1, true⟩], [⟨[0, 2, 1], 2, true⟩, ⟨[], 0, false⟩], [⟨[1], 3, false⟩],
    [⟨[2, 1], 1, true⟩, ⟨[], 4, false⟩]]⟩

theorem zTimesZ2Deriv_check : zTimesZ2Deriv.check zTimesZ2 = true := by decide +kernel

theorem zTimesZ2_mul_comm (x y : zTimesZ2.Group) : x * y = y * x :=
  mul_comm_of_abelianCheck zTimesZ2Deriv_check (cl := [
    (0, 1, [⟨[0], 5, false⟩, ⟨[2], 2, false⟩, ⟨[], 1, false⟩])])
    (by decide +kernel) x y

/-- A homomorphism from `zTimesZ2` onto a subgroup of `ℤ`. -/
def zTimesZ2Z : ZRep := ⟨[1, 0]⟩

theorem zTimesZ2Z_check : zTimesZ2Z.check zTimesZ2 = true := by decide +kernel

theorem zTimesZ2_not_isOfFinOrder : ¬ IsOfFinOrder (zTimesZ2.elem [0]) :=
  ZRep.not_isOfFinOrder zTimesZ2Z_check (by decide +kernel)

theorem zTimesZ2_infinite : Infinite zTimesZ2.Group :=
  ZRep.infinite zTimesZ2Z_check (w := [0]) (by decide +kernel)

/-- `ℤ × ℤ/2 → ℤ/2`, the second factor. -/
def zTimesZ2Sign : PermRep :=
  ⟨2, 1,
  [
    2, 1],
  [
    2, 1]⟩

theorem zTimesZ2Sign_check : zTimesZ2Sign.check zTimesZ2 = true := by decide +kernel

theorem zTimesZ2_not_torsionFree : ¬ TorsionFree zTimesZ2.Group :=
  PermRep.not_torsionFree zTimesZ2Sign_check zTimesZ2Deriv_check (w := [2]) (e := 2)
    (by decide) (fs := [⟨[], 1, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

/-! ### The Klein-bottle group -/

/-- The Klein-bottle group `⟨a, b | b a b⁻¹ a⟩`. -/
def klein : Pres := ⟨2, [[2, 0, 3, 0]]⟩

/-- A derivation for `klein`. -/
def kleinDeriv : Derivation :=
  ⟨[
    [
      [2, 0, 3, 0], [1, 2, 1, 3], [2, 1, 3, 1]]],
  [
    [⟨[], 0, true⟩], [⟨[0], 1, false⟩]]⟩

theorem kleinDeriv_check : kleinDeriv.check klein = true := by decide +kernel

/-- A homomorphism from `klein` onto a subgroup of `ℤ`. -/
def kleinZ : ZRep := ⟨[0, 1]⟩

theorem kleinZ_check : kleinZ.check klein = true := by decide +kernel

theorem klein_not_isOfFinOrder : ¬ IsOfFinOrder (klein.elem [2]) :=
  ZRep.not_isOfFinOrder kleinZ_check (by decide +kernel)

theorem klein_infinite : Infinite klein.Group :=
  ZRep.infinite kleinZ_check (w := [2]) (by decide +kernel)

/-- The Klein-bottle group onto `S₃`. -/
def kleinDihedral : PermRep :=
  ⟨3, 2,
  [
    9, 24],
  [
    18, 24]⟩

theorem kleinDihedral_check : kleinDihedral.check klein = true := by decide +kernel

theorem klein_not_commute :
    klein.elem [0] * klein.elem [2] ≠ klein.elem [2] * klein.elem [0] :=
  PermRep.not_commute kleinDihedral_check (i := 0) (by decide) (by decide +kernel)

/-- The Klein-bottle group as `⟨x, y | x² y²⟩`. -/
def kleinXY : Pres := ⟨2, [[0, 0, 2, 2]]⟩

/-- A derivation for `kleinXY`. -/
def kleinXYDeriv : Derivation :=
  ⟨[
    [
      [0, 0, 2, 2], [0, 2, 2, 0], [2, 2, 0, 0], [3, 3, 1, 1], [3, 1, 1, 3], [2, 0, 0, 2]]],
  [
    [⟨[1], 0, false⟩], [⟨[1], 1, false⟩], [⟨[], 0, true⟩], [⟨[3], 2, true⟩], [⟨[2], 3, true⟩]]⟩

theorem kleinXYDeriv_check : kleinXYDeriv.check kleinXY = true := by decide +kernel

/-- A Tietze isomorphism between `klein` and `kleinXY`. -/
def kleinTietze : Tietze :=
  ⟨[
    [0, 2], [0]],
  [
    [2], [1, 3]],
  [
    [⟨[], 0, false⟩, ⟨[], 4, false⟩, ⟨[], 5, false⟩]],
  [
    [⟨[2], 2, false⟩, ⟨[], 0, false⟩, ⟨[1], 2, false⟩]],
  [
    [⟨[], 2, false⟩], []],
  [
    [], [⟨[], 4, false⟩]]⟩

theorem kleinTietze_check : kleinTietze.check klein kleinXY kleinDeriv kleinXYDeriv = true := by
  decide +kernel

/-- The isomorphism `klein.Group ≃* kleinXY.Group`. -/
def kleinTietzeEquiv : klein.Group ≃* kleinXY.Group :=
  Tietze.mulEquiv kleinDeriv_check kleinXYDeriv_check kleinTietze_check

/-! ### Free groups -/

/-- The free group of rank 1. -/
def free1 : Pres := ⟨1, []⟩

/-- A derivation for `free1`. -/
def free1Deriv : Derivation :=
  ⟨[],
  []⟩

theorem free1Deriv_check : free1Deriv.check free1 = true := by decide +kernel

/-- A homomorphism from `free1` onto a subgroup of `ℤ`. -/
def free1Z : ZRep := ⟨[1]⟩

theorem free1Z_check : free1Z.check free1 = true := by decide +kernel

theorem free1_not_isOfFinOrder : ¬ IsOfFinOrder (free1.elem [0]) :=
  ZRep.not_isOfFinOrder free1Z_check (by decide +kernel)

theorem free1_infinite : Infinite free1.Group :=
  ZRep.infinite free1Z_check (w := [0]) (by decide +kernel)

/-- The free group of rank 2. -/
def free2 : Pres := ⟨2, []⟩

/-- A derivation for `free2`. -/
def free2Deriv : Derivation :=
  ⟨[],
  []⟩

theorem free2Deriv_check : free2Deriv.check free2 = true := by decide +kernel

/-- A homomorphism from `free2` onto a subgroup of `ℤ`. -/
def free2Z : ZRep := ⟨[1, 0]⟩

theorem free2Z_check : free2Z.check free2 = true := by decide +kernel

theorem free2_not_isOfFinOrder : ¬ IsOfFinOrder (free2.elem [0]) :=
  ZRep.not_isOfFinOrder free2Z_check (by decide +kernel)

theorem free2_infinite : Infinite free2.Group :=
  ZRep.infinite free2Z_check (w := [0]) (by decide +kernel)

/-- The free group of rank 2 onto `S₃`. -/
def free2Sym3 : PermRep :=
  ⟨3, 2,
  [
    9, 33],
  [
    18, 33]⟩

theorem free2Sym3_check : free2Sym3.check free2 = true := by decide +kernel

theorem free2_not_commute :
    free2.elem [0] * free2.elem [2] ≠ free2.elem [2] * free2.elem [0] :=
  PermRep.not_commute free2Sym3_check (i := 0) (by decide) (by decide +kernel)

/-- The free group of rank 3. -/
def free3 : Pres := ⟨3, []⟩

/-- A derivation for `free3`. -/
def free3Deriv : Derivation :=
  ⟨[],
  []⟩

theorem free3Deriv_check : free3Deriv.check free3 = true := by decide +kernel

/-- A homomorphism from `free3` onto a subgroup of `ℤ`. -/
def free3Z : ZRep := ⟨[1, 0, 0]⟩

theorem free3Z_check : free3Z.check free3 = true := by decide +kernel

theorem free3_not_isOfFinOrder : ¬ IsOfFinOrder (free3.elem [0]) :=
  ZRep.not_isOfFinOrder free3Z_check (by decide +kernel)

theorem free3_infinite : Infinite free3.Group :=
  ZRep.infinite free3Z_check (w := [0]) (by decide +kernel)

/-- The free group of rank 3 onto `S₃`. -/
def free3Sym3 : PermRep :=
  ⟨3, 2,
  [
    9, 33, 36],
  [
    18, 33, 36]⟩

theorem free3Sym3_check : free3Sym3.check free3 = true := by decide +kernel

theorem free3_not_commute :
    free3.elem [0] * free3.elem [2] ≠ free3.elem [2] * free3.elem [0] :=
  PermRep.not_commute free3Sym3_check (i := 0) (by decide) (by decide +kernel)

/-! ### `ℤ/2 ∗ ℤ/3` -/

/-- `ℤ/2 ∗ ℤ/3 = ⟨a, b | a², b³⟩`. -/
def z2FreeZ3 : Pres := ⟨2, [[0, 0], [2, 2, 2]]⟩

/-- A derivation for `z2FreeZ3`. -/
def z2FreeZ3Deriv : Derivation :=
  ⟨[
    [
      [0, 0], [2, 2, 2]]],
  []⟩

theorem z2FreeZ3Deriv_check : z2FreeZ3Deriv.check z2FreeZ3 = true := by decide +kernel

/-- A representation of `z2FreeZ3` by integer matrices. -/
def z2FreeZ3Mat : MatRep :=
  ⟨[⟨-1, 0, 0, 1⟩, ⟨0, -1, 1, -1⟩],
    [⟨-1, 0, 0, 1⟩, ⟨-1, 1, -1, 0⟩]⟩

theorem z2FreeZ3Mat_check : z2FreeZ3Mat.check z2FreeZ3 = true := by decide +kernel

theorem z2FreeZ3_not_isOfFinOrder : ¬ IsOfFinOrder (z2FreeZ3.elem [2, 0, 2, 0]) :=
  MatRep.not_isOfFinOrder z2FreeZ3Mat_check (by decide +kernel)

theorem z2FreeZ3_infinite : Infinite z2FreeZ3.Group :=
  MatRep.infinite z2FreeZ3Mat_check (w := [2, 0, 2, 0]) (by decide +kernel)

/-- `ℤ/2 ∗ ℤ/3` onto `S₃`. -/
def z2FreeZ3Sym3 : PermRep :=
  ⟨3, 2,
  [
    33, 9],
  [
    33, 18]⟩

theorem z2FreeZ3Sym3_check : z2FreeZ3Sym3.check z2FreeZ3 = true := by decide +kernel

theorem z2FreeZ3_not_commute :
    z2FreeZ3.elem [0] * z2FreeZ3.elem [2] ≠ z2FreeZ3.elem [2] * z2FreeZ3.elem [0] :=
  PermRep.not_commute z2FreeZ3Sym3_check (i := 0) (by decide) (by decide +kernel)

theorem z2FreeZ3_not_torsionFree : ¬ TorsionFree z2FreeZ3.Group :=
  PermRep.not_torsionFree z2FreeZ3Sym3_check z2FreeZ3Deriv_check (w := [0]) (e := 2)
    (by decide) (fs := [⟨[], 0, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

/-! ### The binary icosahedral group -/

/-- The binary icosahedral group `⟨s, t | (st)² = s³ = t⁵⟩`. -/
def binaryIcosahedral : Pres := ⟨2, [[0, 2, 0, 2, 1, 1, 1], [0, 0, 0, 3, 3, 3, 3, 3]]⟩

/-- A derivation for `binaryIcosahedral`. -/
def binaryIcosahedralDeriv : Derivation :=
  ⟨[
    [
      [0, 2, 0, 2, 1, 1, 1], [0, 0, 0, 3, 3, 3, 3, 3], [2, 0, 2, 1, 1], [0, 0, 3, 1, 3],
      [3, 0, 0, 3, 1], [1, 2, 0, 2, 1], [0, 2, 1, 1, 2], [0, 3, 1, 3, 0], [1, 3, 0, 0, 3],
      [1, 1, 2, 0, 2], [2, 1, 1, 2, 0], [3, 1, 3, 0, 0], [2, 0, 0, 0, 3, 1, 1, 1],
      [3, 0, 2, 0, 2, 1, 3, 1], [1, 2, 2, 0, 2, 1, 2, 1], [3, 0, 3, 0, 0, 3, 3, 1]],
    [
      [1, 2, 1, 2, 0, 2, 2, 1], [2, 1, 2, 1, 1, 2, 2, 0], [2, 1, 3, 1, 3, 0, 2, 0],
      [1, 1, 3, 3, 0, 0, 0, 2, 2, 1], [0, 0, 0, 2, 2, 1, 1, 1, 3, 3],
      [0, 3, 0, 3, 3, 1, 3, 0, 3, 3, 0], [0, 3, 3, 1, 1, 3, 1, 3, 0, 2, 2, 0, 0],
      [0, 2, 0, 3, 3, 3, 3], [2, 0, 3, 3, 3, 3, 0], [1, 2, 2, 2, 2, 1, 3], [3, 1, 2, 2, 2, 2, 1],
      [0, 2, 0, 3, 3, 3, 3], [3, 0, 2, 0, 3, 3, 3], [0, 3, 3, 3, 3, 0, 2], [1, 3, 1, 2, 2, 2, 2],
      [2, 1, 3, 1, 2, 2, 2]],
    [
      [2, 2, 2, 2, 1, 3, 1], [2, 2, 2, 1, 3, 1, 2], [3, 3, 3, 0, 2, 0, 3], [2, 2, 1, 3, 1, 2, 2],
      [3, 3, 0, 2, 0, 3, 3], [2, 0, 3, 0, 2, 0, 3, 3, 1, 1], [3, 0, 2, 2, 2, 2, 1, 3, 3, 1],
      [2, 0, 0, 2, 0, 3, 3, 3, 1, 1], [2, 2, 2, 0, 0, 3, 1, 1, 3, 1],
      [3, 3, 3, 1, 2, 0, 2, 2, 0, 3], [2, 1, 3, 3, 3, 3, 0, 2, 2, 0],
      [3, 0, 2, 2, 0, 2, 1, 3, 3, 3], [2, 0, 3, 0, 3, 3, 3, 3, 0, 3, 3, 0],
      [3, 0, 3, 3, 1, 2, 2, 2, 1, 2, 2, 1], [3, 0, 2, 2, 1, 2, 0, 3, 3, 0, 3, 3],
      [3, 3, 0, 3, 3, 0, 2, 1, 2, 2, 0, 3]],
    [
      [2, 1, 3, 3, 1, 2, 2, 2, 1, 2, 2], [2, 0, 0, 2, 2, 1, 0, 3, 0, 2, 2, 0],
      [2, 0, 0, 2, 2, 3, 0, 2, 2, 0], [2, 0, 0, 2, 0, 2, 2, 0], [2, 2, 2, 0, 0, 0, 2, 2],
      [1, 3, 3, 3, 3, 3, 1, 1], [1, 1, 1, 1, 1, 1], [0, 0, 2, 0, 2, 0, 0], [0, 0, 0, 0, 0, 0],
      [0, 2, 0, 0, 0, 0, 2], [0, 0, 0, 2, 0, 2, 0], [2, 0, 0, 0, 0, 2, 0],
      [3, 3, 1, 1, 1, 3, 3, 3], [0, 2, 2, 0, 0, 0, 3, 0, 2], [0, 0, 2, 2, 2, 2, 2, 0],
      [0, 0, 2, 2, 0, 2, 0, 3, 0]],
    [
      [2, 2, 2, 0, 3, 0, 0, 3, 0, 2, 2], [0, 0, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 0],
      [1, 2, 2, 1, 2, 2, 1, 3, 0, 3, 3, 0, 3], [1, 2, 1, 3, 3, 0, 3, 3, 3, 0, 3, 3, 0, 3, 3, 1],
      [2, 2, 1, 2, 2, 1, 2, 2, 2, 1, 2, 1, 3, 3, 1]]],
  [
    [⟨[1], 0, false⟩], [⟨[], 2, true⟩], [⟨[3], 2, true⟩], [⟨[1], 3, true⟩], [⟨[], 4, true⟩],
    [⟨[], 5, true⟩], [⟨[1], 6, true⟩], [⟨[1], 7, true⟩], [⟨[], 8, true⟩], [⟨[], 9, true⟩],
    [⟨[2, 0], 2, true⟩, ⟨[], 2, false⟩], [⟨[3, 0], 3, true⟩, ⟨[], 4, false⟩],
    [⟨[1, 2], 3, true⟩, ⟨[], 5, false⟩], [⟨[3, 0], 6, true⟩, ⟨[], 4, false⟩],
    [⟨[1, 2], 7, true⟩, ⟨[], 5, false⟩], [⟨[], 8, true⟩, ⟨[1, 3], 6, false⟩],
    [⟨[], 8, true⟩, ⟨[1, 3], 7, false⟩], [⟨[1], 17, true⟩, ⟨[], 16, false⟩],
    [⟨[], 12, true⟩, ⟨[2, 0, 0], 6, false⟩, ⟨[2], 3, false⟩],
    [⟨[], 14, true⟩, ⟨[1, 2, 2], 7, false⟩],
    [⟨[], 16, true⟩, ⟨[1, 2, 1], 18, false⟩, ⟨[1], 10, false⟩], [⟨[0], 3, true⟩, ⟨[], 1, false⟩],
    [⟨[], 3, true⟩, ⟨[0], 4, true⟩, ⟨[], 14, true⟩, ⟨[1, 2, 2], 23, false⟩], [⟨[], 24, true⟩],
    [⟨[3], 24, true⟩], [⟨[0], 3, true⟩, ⟨[], 2, true⟩, ⟨[2, 0], 24, false⟩],
    [⟨[], 13, false⟩, ⟨[], 27, false⟩], [⟨[], 5, true⟩, ⟨[1], 24, false⟩, ⟨[], 9, false⟩],
    [⟨[1], 9, true⟩, ⟨[1, 1], 24, true⟩, ⟨[], 9, false⟩], [⟨[], 18, false⟩, ⟨[], 30, false⟩],
    [⟨[], 27, true⟩], [⟨[], 27, true⟩, ⟨[0, 2], 7, false⟩, ⟨[], 6, false⟩],
    [⟨[], 30, true⟩, ⟨[1, 3], 5, false⟩, ⟨[], 8, false⟩],
    [⟨[2], 8, true⟩, ⟨[], 8, true⟩, ⟨[1, 3], 14, true⟩, ⟨[], 30, false⟩], [⟨[3], 33, true⟩],
    [⟨[2, 0, 3], 4, true⟩, ⟨[], 24, false⟩, ⟨[], 14, false⟩, ⟨[0], 15, false⟩],
    [⟨[], 6, true⟩, ⟨[0, 2], 25, false⟩],
    [⟨[2, 0], 4, true⟩, ⟨[], 25, true⟩, ⟨[1, 2, 2], 12, false⟩, ⟨[], 14, false⟩, ⟨[0], 15, false⟩],
    [⟨[], 27, true⟩, ⟨[0, 2, 0], 4, false⟩],
    [⟨[], 6, true⟩, ⟨[0, 2], 22, true⟩, ⟨[], 27, false⟩, ⟨[2], 10, false⟩],
    [⟨[], 8, true⟩, ⟨[1, 3], 29, false⟩], [⟨[], 33, true⟩, ⟨[2, 2, 2], 5, false⟩],
    [⟨[], 25, true⟩, ⟨[1, 2, 2], 24, false⟩],
    [⟨[3], 16, true⟩, ⟨[3, 1, 2], 24, true⟩, ⟨[], 26, false⟩],
    [⟨[], 6, true⟩, ⟨[0, 2], 21, true⟩, ⟨[], 27, false⟩, ⟨[2, 2], 24, false⟩],
    [⟨[3], 6, true⟩, ⟨[], 33, true⟩, ⟨[2, 2, 2], 19, false⟩, ⟨[2, 2], 24, false⟩, ⟨[2, 2, 1, 2],
      10, false⟩, ⟨[2], 17, false⟩],
    [⟨[], 41, true⟩, ⟨[3, 3], 26, false⟩],
    [⟨[2, 0], 15, true⟩, ⟨[], 3, true⟩, ⟨[0, 0], 35, true⟩, ⟨[0, 0, 2, 2, 1], 35, true⟩, ⟨[0], 15,
      true⟩, ⟨[0, 3, 0, 3], 15, true⟩, ⟨[0, 3, 0], 35, true⟩, ⟨[0, 3, 0, 2, 2, 1], 35, true⟩, ⟨[0,
        3], 15, true⟩, ⟨[0, 3, 3, 0, 3], 15, true⟩, ⟨[], 45, true⟩, ⟨[3, 0, 3, 3, 1], 44, false⟩,
          ⟨[3, 0, 3, 3], 9, false⟩, ⟨[3], 29, false⟩, ⟨[3, 3], 16, false⟩, ⟨[3, 3, 0, 3, 3], 9,
            false⟩, ⟨[3, 3], 29, false⟩, ⟨[], 41, false⟩, ⟨[2, 1, 3, 3], 9, false⟩, ⟨[], 42,
              false⟩],
    [⟨[], 49, false⟩], [⟨[], 50, false⟩], [⟨[], 40, false⟩, ⟨[0], 51, false⟩],
    [⟨[1], 30, true⟩, ⟨[], 11, true⟩, ⟨[3], 50, true⟩],
    [⟨[1], 11, true⟩, ⟨[1, 3, 3], 34, true⟩, ⟨[], 53, false⟩],
    [⟨[], 53, true⟩, ⟨[1, 3], 34, false⟩],
    [⟨[0, 0], 2, true⟩, ⟨[], 53, true⟩, ⟨[1, 3, 3], 36, false⟩],
    [⟨[0], 3, true⟩, ⟨[], 54, true⟩, ⟨[1, 1], 8, false⟩, ⟨[], 9, false⟩],
    [⟨[], 54, true⟩, ⟨[1], 9, false⟩], [⟨[], 12, false⟩, ⟨[], 58, false⟩],
    [⟨[1], 19, true⟩, ⟨[], 54, false⟩, ⟨[0], 3, false⟩, ⟨[], 27, false⟩],
    [⟨[0], 20, true⟩, ⟨[], 2, true⟩, ⟨[2, 0], 49, false⟩], [⟨[], 39, true⟩, ⟨[], 51, false⟩],
    [⟨[], 53, true⟩, ⟨[1], 34, false⟩], [⟨[], 60, true⟩, ⟨[3, 3, 1], 8, false⟩],
    [⟨[], 37, true⟩, ⟨[2, 0], 38, false⟩, ⟨[], 51, false⟩, ⟨[1, 3, 3], 5, false⟩],
    [⟨[], 44, true⟩, ⟨[2], 21, false⟩],
    [⟨[1], 47, true⟩, ⟨[], 17, true⟩, ⟨[2, 1], 47, true⟩, ⟨[2], 17, true⟩, ⟨[2, 2, 1, 2], 17,
      true⟩, ⟨[], 46, true⟩, ⟨[3, 0], 46, true⟩, ⟨[], 15, false⟩],
    [⟨[], 46, true⟩, ⟨[3, 0, 2, 2], 25, false⟩, ⟨[], 38, false⟩]]⟩

theorem binaryIcosahedralDeriv_check : binaryIcosahedralDeriv.check binaryIcosahedral = true := by
    decide +kernel

set_option linter.longDeclaration false in
/-- The normal forms of `binaryIcosahedral`, closed under right multiplication. -/
def binaryIcosahedralTable : CosetTable :=
  ⟨[
    [], [0], [1], [2], [3], [0, 0], [0, 2], [0, 3], [1, 1], [1, 2], [1, 3], [2, 0], [2, 1], [2, 2],
    [3, 0], [3, 1], [3, 3], [0, 0, 0], [0, 0, 2], [0, 2, 0], [0, 2, 2], [0, 3, 0], [0, 3, 3],
    [1, 1, 3], [1, 2, 1], [1, 2, 2], [1, 3, 1], [1, 3, 3], [2, 0, 0], [2, 0, 3], [2, 1, 2],
    [2, 1, 3], [2, 2, 0], [2, 2, 1], [2, 2, 2], [3, 0, 2], [3, 0, 3], [3, 1, 1], [3, 1, 2],
    [3, 3, 0], [3, 3, 1], [3, 3, 3], [0, 0, 2, 2], [0, 2, 2, 0], [0, 2, 2, 1], [0, 2, 2, 2],
    [0, 3, 0, 2], [0, 3, 0, 3], [0, 3, 3, 0], [0, 3, 3, 1], [1, 2, 1, 3], [1, 2, 2, 1],
    [1, 3, 3, 0], [1, 3, 3, 1], [2, 0, 3, 0], [2, 1, 2, 2], [2, 1, 3, 3], [2, 2, 0, 0],
    [2, 2, 0, 3], [2, 2, 1, 2], [2, 2, 2, 0], [3, 0, 2, 2], [3, 0, 3, 3], [3, 1, 2, 1],
    [3, 3, 0, 3], [3, 3, 1, 2], [0, 0, 2, 2, 1], [0, 2, 2, 0, 3], [0, 2, 2, 1, 2], [0, 2, 2, 2, 0],
    [0, 3, 0, 2, 2], [0, 3, 0, 3, 3], [0, 3, 3, 0, 3], [0, 3, 3, 1, 2], [1, 2, 1, 3, 3],
    [1, 2, 2, 1, 2], [1, 3, 3, 0, 3], [1, 3, 3, 1, 2], [2, 0, 3, 0, 3], [2, 1, 2, 2, 1],
    [2, 1, 3, 3, 0], [2, 1, 3, 3, 1], [2, 2, 0, 3, 0], [2, 2, 1, 2, 2], [2, 2, 2, 0, 3],
    [3, 0, 2, 2, 1], [3, 0, 3, 3, 0], [3, 0, 3, 3, 1], [3, 3, 0, 3, 3], [3, 3, 1, 2, 1],
    [0, 0, 2, 2, 1, 2], [0, 2, 2, 0, 3, 0], [0, 2, 2, 1, 2, 2], [0, 2, 2, 2, 0, 3],
    [0, 3, 0, 2, 2, 1], [0, 3, 0, 3, 3, 0], [0, 3, 3, 0, 3, 3], [0, 3, 3, 1, 2, 1],
    [1, 2, 1, 3, 3, 0], [1, 2, 2, 1, 2, 2], [1, 3, 3, 0, 3, 3], [1, 3, 3, 1, 2, 1],
    [2, 1, 2, 2, 1, 2], [2, 1, 3, 3, 0, 3], [2, 2, 0, 3, 0, 3], [2, 2, 1, 2, 2, 1],
    [3, 0, 3, 3, 0, 3], [3, 3, 0, 3, 3, 1], [0, 2, 2, 0, 3, 0, 3], [0, 2, 2, 1, 2, 2, 1],
    [0, 3, 0, 3, 3, 0, 3], [0, 3, 3, 0, 3, 3, 1], [1, 2, 1, 3, 3, 0, 3], [1, 3, 3, 0, 3, 3, 1],
    [2, 1, 2, 2, 1, 2, 2], [2, 1, 3, 3, 0, 3, 3], [2, 2, 1, 2, 2, 1, 2], [3, 0, 3, 3, 0, 3, 3],
    [0, 2, 2, 1, 2, 2, 1, 2], [0, 3, 0, 3, 3, 0, 3, 3]],
  [
    [
      (1, []), (3, [])], [
      (5, []), (6, [])], [
      (0, []), (9, [])],
    [
      (11, []), (13, [])], [
      (14, []), (0, [])], [
      (17, []), (18, [])],
    [
      (19, []), (20, [])], [
      (21, []), (1, [])],
    [
      (2, []), (15, [⟨[], 9, false⟩])], [
      (7, [⟨[], 5, false⟩]), (25, [])],
    [
      (12, [⟨[], 8, false⟩]), (2, [])], [
      (28, []), (5, [⟨[], 2, false⟩])],
    [
      (3, []), (30, [])], [
      (32, []), (34, [])],
    [
      (6, [⟨[], 4, false⟩]), (35, [])], [
      (4, []), (38, [])],
    [
      (39, []), (4, [])], [
      (8, [⟨[], 56, false⟩]), (26, [⟨[], 58, false⟩])],
    [
      (23, [⟨[], 55, false⟩]), (42, [])],
    [
      (37, [⟨[], 57, false⟩]), (17, [⟨[0], 2, false⟩])], [
      (43, []), (45, [])],
    [
      (18, [⟨[0], 4, false⟩]), (46, [])], [
      (48, []), (7, [])],
    [
      (24, [⟨[1], 8, false⟩]), (8, [])], [
      (9, []), (49, [⟨[], 16, false⟩])],
    [
      (47, [⟨[], 14, false⟩]), (29, [⟨[], 25, false⟩])],
    [
      (10, []), (41, [⟨[], 30, false⟩])], [
      (52, []), (10, [])],
    [
      (26, [⟨[], 59, false⟩]), (53, [⟨[], 51, false⟩])], [
      (54, []), (11, [])],
    [
      (29, [⟨[2], 5, false⟩]), (55, [])], [
      (33, [⟨[2], 8, false⟩]), (12, [])],
    [
      (57, []), (28, [⟨[2], 2, false⟩])], [
      (13, []), (59, [])],
    [
      (60, []), (19, [⟨[], 32, false⟩])], [
      (34, [⟨[], 28, false⟩]), (61, [])],
    [
      (44, [⟨[], 15, false⟩]), (14, [])], [
      (15, []), (40, [⟨[3], 9, false⟩])],
    [
      (36, [⟨[3], 5, false⟩]), (22, [⟨[], 26, false⟩])],
    [
      (35, [⟨[3], 4, false⟩]), (33, [⟨[], 36, false⟩])], [
      (16, []), (65, [])],
    [
      (31, [⟨[], 34, false⟩]), (16, [])],
    [
      (50, [⟨[], 63, false⟩]), (27, [⟨[], 62, false⟩])],
    [
      (63, [⟨[], 61, false⟩]), (37, [⟨[0, 2], 2, false⟩, ⟨[], 57, false⟩])],
    [
      (20, []), (68, [])], [
      (69, []), (23, [⟨[0], 32, false⟩, ⟨[], 55, false⟩])],
    [
      (45, [⟨[0], 28, false⟩]), (70, [])], [
      (66, [⟨[0], 15, false⟩]), (21, [])],
    [
      (46, [⟨[0, 3], 4, false⟩]), (44, [⟨[0], 36, false⟩])], [
      (22, []), (73, [])],
    [
      (51, [⟨[1, 2], 8, false⟩]), (24, [])], [
      (25, []), (75, [])],
    [
      (30, [⟨[1, 3], 4, false⟩, ⟨[], 8, false⟩]), (51, [⟨[1], 36, false⟩])],
    [
      (27, []), (77, [])],
    [
      (53, [⟨[2, 0], 4, false⟩, ⟨[], 51, false⟩]), (66, [⟨[], 37, false⟩])],
    [
      (78, [⟨[2], 14, false⟩]), (58, [⟨[2], 25, false⟩])], [
      (80, []), (31, [])],
    [
      (41, [⟨[2], 59, false⟩, ⟨[], 31, false⟩]), (81, [⟨[2], 51, false⟩])],
    [
      (82, []), (32, [])], [
      (58, [⟨[2, 2], 5, false⟩]), (83, [])],
    [
      (40, [⟨[], 52, false⟩]), (57, [⟨[2, 2], 2, false⟩])],
    [
      (84, [⟨[], 43, false⟩]), (67, [⟨[], 38, false⟩])], [
      (86, []), (36, [])],
    [
      (38, []), (87, [⟨[3], 16, false⟩])], [
      (85, [⟨[3], 15, false⟩]), (39, [])],
    [
      (64, [⟨[3, 3], 5, false⟩]), (62, [⟨[3], 26, false⟩])], [
      (42, []), (90, [])],
    [
      (91, []), (43, [])], [
      (67, [⟨[0, 2, 2], 5, false⟩]), (92, [])],
    [
      (49, [⟨[0], 52, false⟩]), (63, [⟨[0, 2, 2], 2, false⟩, ⟨[], 61, false⟩])],
    [
      (93, [⟨[0], 43, false⟩]), (74, [⟨[0], 38, false⟩, ⟨[], 63, false⟩])],
    [
      (95, []), (47, [])], [
      (94, [⟨[0, 3], 15, false⟩]), (48, [])],
    [
      (72, [⟨[0, 3, 3], 5, false⟩]), (71, [⟨[0, 3], 26, false⟩])],
    [
      (98, []), (50, [])], [
      (71, [⟨[1, 2, 2], 5, false⟩, ⟨[], 14, false⟩]), (99, [])],
    [
      (79, [⟨[1, 3], 15, false⟩, ⟨[], 8, false⟩]), (52, [])],
    [
      (76, [⟨[1, 3, 3], 5, false⟩]), (56, [⟨[1, 3], 26, false⟩, ⟨[], 8, false⟩])],
    [
      (101, [⟨[2, 0], 15, false⟩, ⟨[], 51, false⟩]), (54, [])], [
      (55, []), (102, [])],
    [
      (59, [⟨[2, 1, 3], 4, false⟩, ⟨[2], 8, false⟩]), (79, [⟨[2, 1], 36, false⟩])],
    [
      (56, []), (88, [⟨[], 48, false⟩])],
    [
      (81, [⟨[2, 2, 0], 4, false⟩, ⟨[2], 51, false⟩]), (101, [⟨[2], 37, false⟩, ⟨[], 51, false⟩])],
    [
      (104, [⟨[2, 2], 14, false⟩]), (84, [⟨[2, 2], 25, false⟩])],
    [
      (89, [⟨[], 64, false⟩]), (60, [])], [
      (61, []), (105, [⟨[], 46, false⟩])],
    [
      (68, [⟨[3, 0, 3], 4, false⟩, ⟨[], 15, false⟩]), (85, [⟨[3, 0], 36, false⟩])],
    [
      (62, []), (96, [⟨[], 45, false⟩])], [
      (103, [⟨[], 47, false⟩]), (64, [])],
    [
      (65, []), (107, [⟨[3, 3], 16, false⟩])],
    [
      (74, [⟨[0, 0, 2, 2], 5, false⟩, ⟨[], 63, false⟩]), (100, [⟨[], 65, false⟩])],
    [
      (87, [⟨[0, 2, 2, 0], 4, false⟩, ⟨[], 61, false⟩, ⟨[3], 16, false⟩]),
      (89, [⟨[0, 2], 37, false⟩, ⟨[], 57, false⟩, ⟨[3], 9, false⟩])],
    [
      (108, [⟨[0, 2, 2], 14, false⟩]), (93, [⟨[0, 2, 2], 25, false⟩])],
    [
      (97, [⟨[0], 64, false⟩]), (69, [])], [
      (70, []), (109, [⟨[0], 46, false⟩])],
    [
      (90, [⟨[0, 3, 0, 3], 4, false⟩, ⟨[0], 15, false⟩]), (94, [⟨[0, 3, 0], 36, false⟩])],
    [
      (106, [⟨[0], 47, false⟩, ⟨[], 6, false⟩]), (72, [])],
    [
      (73, []), (111, [⟨[0, 3, 3], 16, false⟩])],
    [
      (75, [⟨[1, 2, 1, 3], 4, false⟩, ⟨[1, 2], 8, false⟩]),
      (97, [⟨[1, 2, 1], 36, false⟩, ⟨[], 16, false⟩])],
    [
      (110, [⟨[1, 2, 2], 14, false⟩, ⟨[], 14, false⟩]),
      (78, [⟨[1, 2, 2], 25, false⟩, ⟨[], 25, false⟩])],
    [
      (112, [⟨[1], 47, false⟩]), (76, [])],
    [
      (77, []), (113, [⟨[1, 3, 3], 16, false⟩])],
    [
      (99, [⟨[2, 1, 2, 2], 5, false⟩, ⟨[2], 14, false⟩, ⟨[], 44, false⟩]), (114, [])],
    [
      (105, [⟨[2, 1, 3], 15, false⟩, ⟨[2], 8, false⟩]), (80, [])],
    [
      (107, [⟨[2, 2, 0], 15, false⟩, ⟨[2], 51, false⟩, ⟨[], 48, false⟩]), (82, [])],
    [
      (83, []), (116, [])],
    [
      (109, [⟨[3, 0, 3], 15, false⟩, ⟨[], 15, false⟩]), (86, [])],
    [
      (88, []), (117, [⟨[3], 45, false⟩])],
    [
      (111, [⟨[0, 2, 2, 0], 15, false⟩, ⟨[], 61, false⟩, ⟨[3], 16, false⟩, ⟨[], 45, false⟩]),
      (91, [])],
    [
      (92, []), (118, [])],
    [
      (113, [⟨[0, 3, 0, 3], 15, false⟩, ⟨[0], 15, false⟩, ⟨[], 65, false⟩]), (95, [])],
    [
      (96, []), (119, [⟨[0, 3], 45, false⟩])],
    [
      (102, [⟨[1, 2, 1, 3], 15, false⟩, ⟨[1, 2], 8, false⟩, ⟨[], 66, false⟩]), (98, [])],
    [
      (100, []), (115, [⟨[1, 3], 45, false⟩, ⟨[], 8, false⟩])],
    [
      (119, [⟨[2, 1, 2, 2], 14, false⟩, ⟨[2], 14, false⟩, ⟨[], 44, false⟩, ⟨[1, 2, 2], 14, false⟩,
        ⟨[], 14, false⟩]),
      (104, [⟨[2, 1, 2, 2], 25, false⟩, ⟨[2], 25, false⟩])],
    [
      (118, [⟨[2, 1], 47, false⟩, ⟨[], 17, false⟩, ⟨[1], 47, false⟩, ⟨[], 67, false⟩]), (103, [])],
    [
      (114, [⟨[2, 2, 1, 2, 2], 5, false⟩, ⟨[2, 2], 14, false⟩, ⟨[2], 44, false⟩]),
      (108, [⟨[], 68, false⟩])],
    [
      (115, [⟨[3, 0], 47, false⟩, ⟨[3], 6, false⟩, ⟨[], 47, false⟩]), (106, [])],
    [
      (116, [⟨[0, 2, 2, 1, 2, 2], 5, false⟩, ⟨[0, 2, 2], 14, false⟩, ⟨[0, 2], 44, false⟩, ⟨[], 6,
        false⟩, ⟨[], 46, false⟩]),
      (112, [⟨[0], 68, false⟩, ⟨[], 63, false⟩])],
    [
      (117, [⟨[0, 3, 0], 47, false⟩, ⟨[0, 3], 6, false⟩, ⟨[0], 47, false⟩, ⟨[], 6, false⟩]),
      (110, [])]]⟩

/-- The regular representation of `binaryIcosahedral`. -/
def binaryIcosahedralRegular : PermRep :=
  ⟨120, 7,
  [
    ofChunks [
      9379393324732908161, 14134274858996171523, 9410140788896216229, 14145532347347743142,
      2974606180246524026, 15337539787513824438, 5573946190947733660, 6827304805269676117,
      6646028366845114532, 17483228277809978644, 996110164314230474, 16643926989619826287,
      15248958394089259462, 235],
    ofChunks [
      10304887476810040067, 10161330828028715148, 5354411689761755690, 16691709781443631953,
      13566151356565313856, 750756873752029976, 12579147059185622901, 12708922843379179303,
      7804681914912894115, 4122412970553363097, 14544506700653014491, 13096104578294860684,
      14075663060478127999, 221]],
  [
    ofChunks [
      1230107259288289282, 4803170439610263180, 12040821262918533317, 7271289804276428982,
      8233302071632264346, 8480760004986942145, 6295656426724413854, 14526212633919220929,
      12193664075403384496, 8640837268686495022, 2076914722093020888, 6182624474323599991,
      14969805445360048527, 229],
    ofChunks [
      1669714342146376580, 5307791846929573569, 4919252795187029057, 16267938339203631621,
      11747750185378266459, 4099619893535084116, 10017445124820061501, 16182201928630768728,
      2082810982568456600, 10425219058687620986, 12212690542969939021, 17819403880172568213,
      13213172327404454878, 223]]⟩

theorem binaryIcosahedralRegular_check : binaryIcosahedralRegular.check binaryIcosahedral = true :=
    by decide +kernel

/-- A transitivity tree for `binaryIcosahedralRegular`. -/
def binaryIcosahedralTree : List (ℕ × ℕ) :=
  [
    (0, 0), (0, 1), (0, 2), (0, 3), (1, 0), (1, 2), (1, 3), (2, 1), (2, 2), (2, 3), (3, 0), (3, 1),
    (3, 2), (4, 0), (4, 1), (4, 3), (5, 0), (5, 2), (6, 0), (6, 2), (7, 0), (7, 3), (8, 3), (9, 1),
    (9, 2), (10, 1), (10, 3), (11, 0), (11, 3), (12, 2), (12, 3), (13, 0), (13, 1), (13, 2),
    (14, 2), (14, 3), (15, 1), (15, 2), (16, 0), (16, 1), (16, 3), (18, 2), (20, 0), (20, 1),
    (20, 2), (21, 2), (21, 3), (22, 0), (22, 1), (24, 3), (25, 1), (27, 0), (27, 1), (29, 0),
    (30, 2), (31, 3), (32, 0), (32, 3), (33, 2), (34, 0), (35, 2), (36, 3), (38, 1), (39, 3),
    (40, 2), (42, 1), (43, 3), (44, 2), (45, 0), (46, 2), (47, 3), (48, 3), (49, 2), (50, 3),
    (51, 2), (52, 3), (53, 2), (54, 3), (55, 1), (56, 0), (56, 1), (58, 0), (59, 2), (60, 3),
    (61, 1), (62, 0), (62, 1), (64, 3), (65, 1), (66, 2), (67, 0), (68, 2), (69, 3), (70, 1),
    (71, 0), (72, 3), (73, 1), (74, 0), (75, 2), (76, 3), (77, 1), (79, 2), (80, 3), (82, 3),
    (83, 1), (86, 3), (88, 1), (91, 3), (92, 1), (95, 3), (96, 1), (98, 3), (100, 1), (102, 2),
    (103, 3), (105, 2), (106, 3), (109, 2), (110, 3)]

theorem binaryIcosahedral_card : Finite binaryIcosahedral.Group ∧ Nat.card binaryIcosahedral.Group
    = 120 :=
  card_eq_of_cosetTable_permRep binaryIcosahedralDeriv_check (T := binaryIcosahedralTable) (by
    decide +kernel)
    binaryIcosahedralRegular_check (tree := binaryIcosahedralTree) (by decide +kernel) (by
      decide +kernel)

theorem binaryIcosahedral_not_commute :
    binaryIcosahedral.elem [0] * binaryIcosahedral.elem [2] ≠ binaryIcosahedral.elem [2] *
      binaryIcosahedral.elem [0] :=
  PermRep.not_commute binaryIcosahedralRegular_check (i := 0) (by decide) (by decide +kernel)

theorem binaryIcosahedral_not_torsionFree : ¬ TorsionFree binaryIcosahedral.Group :=
  PermRep.not_torsionFree binaryIcosahedralRegular_check binaryIcosahedralDeriv_check (w := [0]) (e
    := 6)
    (by decide) (fs := [⟨[], 56, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

/-- The abelianisation of `binaryIcosahedral`. -/
abbrev binaryIcosahedralAb : Pres := binaryIcosahedral.withComm

/-- A derivation for `binaryIcosahedralAb`. -/
def binaryIcosahedralAbDeriv : Derivation :=
  ⟨[
    [
      [0, 2, 0, 2, 1, 1, 1], [0, 0, 0, 3, 3, 3, 3, 3], [0, 0, 1, 1], [0, 2, 1, 3], [2, 0, 3, 1],
      [2, 2, 3, 3], [2, 1, 3, 0], [1, 2, 0, 3], [2, 0, 3, 1], [1, 2, 2], [2, 2, 1], [0, 3, 3], [2],
      [0]]],
  [
    [⟨[1], 3, false⟩], [⟨[], 6, true⟩], [⟨[0], 7, false⟩],
    [⟨[], 6, true⟩, ⟨[2], 6, true⟩, ⟨[0], 6, true⟩, ⟨[0, 2], 6, true⟩, ⟨[0, 0], 6, true⟩, ⟨[0, 0,
      2], 6, true⟩, ⟨[0], 8, true⟩, ⟨[], 0, false⟩],
    [⟨[0], 9, false⟩], [⟨[], 10, true⟩],
    [⟨[], 11, true⟩, ⟨[0], 11, true⟩, ⟨[0, 0], 11, true⟩, ⟨[], 1, false⟩],
    [⟨[], 10, true⟩, ⟨[], 12, false⟩, ⟨[], 12, false⟩]]⟩

theorem binaryIcosahedral_perfect : commutator binaryIcosahedral.Group = ⊤ :=
  commutator_eq_top_of_trivialCheck_withComm (D := binaryIcosahedralAbDeriv)
    (by decide +kernel) (cl := [
    [⟨[], 13, false⟩], [⟨[], 12, false⟩]])
    (by decide +kernel)


end TopologyByExample.GroupCert.Examples

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FullHurewiczStatement
section _Consolidated_003

/-!
# The Hurewicz input for finite T₀ spaces

By the Hurewicz theorem, if a space is `(n - 1)`-connected with `n ≥ 2`, then its `n`-th homotopy
group is isomorphic to its `n`-th integral homology group. By induction on `n`, a simply connected
space whose reduced integral homology vanishes has trivial homotopy groups in every degree: it
is aspherical, indeed weakly contractible.

The Hurewicz theorem is not yet available here, so this file states the consequence we need as
propositions, to be used as explicit hypotheses, and proves how they relate.

* `TopologyByExample.HurewiczAcyclic`: every acyclic simply connected space is aspherical.
* `TopologyByExample.FiniteHurewiczAcyclic`: the same for finite T₀ spaces.
* `TopologyByExample.PosetHurewiczAcyclic`: the same for finite partial orders on `Type`, with
  the upper-set topology.
* `TopologyByExample.OrderComplexHurewiczAcyclic`: the same for geometric realizations of order
  complexes of finite partial orders on `Type`, that is, for finite simplicial complexes.

## Main results

* `TopologyByExample.HurewiczAcyclic.finite`: the general statement implies the finite one.
* `TopologyByExample.OrderComplexHurewiczAcyclic.poset` and
  `TopologyByExample.PosetHurewiczAcyclic.finite`: through McCord's comparison and the
  specialization order, the statement for order complexes implies the statement for finite T₀
  spaces in every universe.
* `TopologyByExample.FiniteHurewiczAcyclic.subsingleton_homotopyGroup`: under the hypothesis, an
  acyclic simply connected finite T₀ space has trivial homotopy groups in all positive degrees.
* `TopologyByExample.FiniteHurewiczAcyclic.asphericalSpace_iff_acyclicSpace`: under the
  hypothesis, a simply connected finite T₀ space is aspherical exactly when it is acyclic.
* `TopologyByExample.FinitePoset.hurewiczRule`: the exclusion rule "acyclic and simply connected
  imply aspherical", with the hypothesis as its input.

## References

* A. Hatcher, *Algebraic Topology*, Theorem 4.32.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

universe u

namespace TopologyByExample

/-- Every acyclic simply connected space is aspherical: a consequence of the Hurewicz theorem,
stated for spaces in a universe `u`. -/
def HurewiczAcyclic : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], AcyclicSpace X → SimplyConnectedSpace X →
    AsphericalSpace X

/-- Every acyclic simply connected finite T₀ space in a universe `u` is aspherical. -/
def FiniteHurewiczAcyclic : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X], AcyclicSpace X →
    SimplyConnectedSpace X → AsphericalSpace X

/-- Every finite partial order on `Type` whose upper-set topology is acyclic and simply
connected is aspherical. -/
def PosetHurewiczAcyclic : Prop :=
  ∀ (α : Type) [PartialOrder α] [Fintype α], AcyclicSpace (WithUpperSet α) →
    SimplyConnectedSpace (WithUpperSet α) → AsphericalSpace (WithUpperSet α)

/-- Every geometric realization of the order complex of a finite partial order on `Type` that is
acyclic and simply connected is aspherical. -/
def OrderComplexHurewiczAcyclic : Prop :=
  ∀ (α : Type) [PartialOrder α] [Fintype α], AcyclicSpace (McCord.Realization α) →
    SimplyConnectedSpace (McCord.Realization α) → AsphericalSpace (McCord.Realization α)

/-- The general statement implies the statement for finite T₀ spaces. -/
theorem HurewiczAcyclic.finite (h : HurewiczAcyclic.{u}) : FiniteHurewiczAcyclic.{u} :=
  fun X _ _ _ hX hs ↦ h X hX hs

/-- A path-connected space with trivial fundamental groups is simply connected. -/
theorem simplyConnectedSpace_of_subsingleton_fundamentalGroup {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] (h : ∀ x : X, Subsingleton (FundamentalGroup X x)) :
    SimplyConnectedSpace X := by
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  have h1 : FundamentalGroup.fromPath ⟦γ⟧ = (1 : FundamentalGroup X x) := (h x).elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath h1)

namespace McCord.Realization

variable {α : Type u} [PartialOrder α] [Fintype α]

/-- McCord's comparison induces isomorphisms of singular homology with any coefficients. -/
noncomputable def singularHomologyEquiv (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (Realization α) n ≃ₗ[R] SingularHomology R (WithUpperSet α) n :=
  letI : CategoryTheory.IsIso (singularHomologyMap R (comparison (α := α)) n) :=
    isIso_singularHomologyMap_comparison R n
  (CategoryTheory.asIso (singularHomologyMap R (comparison (α := α)) n)).toLinearEquiv

/-- The order complex is acyclic exactly when its finite space is. -/
theorem acyclicSpace_iff : AcyclicSpace (Realization α) ↔ AcyclicSpace (WithUpperSet α) := by
  constructor
  · intro h
    refine ⟨pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦ ?_⟩
    let := h.vanish n hn
    exact (singularHomologyEquiv ℤ n).symm.injective.subsingleton
  · intro h
    refine ⟨pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦ ?_⟩
    let := h.vanish n hn
    exact (singularHomologyEquiv ℤ n).injective.subsingleton

/-- The order complex is simply connected exactly when its finite space is. -/
theorem simplyConnectedSpace_iff :
    SimplyConnectedSpace (Realization α) ↔ SimplyConnectedSpace (WithUpperSet α) := by
  constructor
  · intro h
    let : PathConnectedSpace (WithUpperSet α) := pathConnectedSpace_iff.mp inferInstance
    refine simplyConnectedSpace_of_subsingleton_fundamentalGroup fun a ↦ ?_
    obtain ⟨w, rfl⟩ := comparison_surjective a
    exact (fundamentalGroupMulEquiv w).symm.injective.subsingleton
  · intro h
    let : PathConnectedSpace (Realization α) := pathConnectedSpace_iff.mpr inferInstance
    exact simplyConnectedSpace_of_subsingleton_fundamentalGroup fun w ↦
      (fundamentalGroupMulEquiv w).injective.subsingleton

end McCord.Realization

/-- Through McCord's comparison, the statement for order complexes implies the statement for
finite partial orders. -/
theorem OrderComplexHurewiczAcyclic.poset (h : OrderComplexHurewiczAcyclic) :
    PosetHurewiczAcyclic := fun α _ _ ha hs ↦
  McCord.Realization.asphericalSpace_iff.mp
    (h α (McCord.Realization.acyclicSpace_iff.mpr ha)
      (McCord.Realization.simplyConnectedSpace_iff.mpr hs))

/-- A type synonym of `Fin n` without an order, used to carry a transported order. -/
def FinCarrier (n : ℕ) : Type := Fin n

instance (n : ℕ) : Fintype (FinCarrier n) := inferInstanceAs (Fintype (Fin n))

/-- A finite T₀ space is homeomorphic to a finite partial order on `Type` with the upper-set
topology. -/
theorem exists_homeomorph_withUpperSet (X : Type u) [TopologicalSpace X] [Finite X]
    [T0Space X] : ∃ (n : ℕ) (_ : PartialOrder (FinCarrier n)),
      Nonempty (X ≃ₜ WithUpperSet (FinCarrier n)) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let e : X ≃ FinCarrier (Nat.card X) := Finite.equivFin X
  let o : PartialOrder (FinCarrier (Nat.card X)) := PartialOrder.lift e.symm e.symm.injective
  have he : ∀ x y : X, e x ≤ e y ↔ x ≤ y := fun x y ↦ by
    change e.symm (e x) ≤ e.symm (e y) ↔ x ≤ y
    simp only [Equiv.symm_apply_apply]
  refine ⟨Nat.card X, o, ⟨{
    toFun := fun x ↦ WithUpperSet.toUpperSet (e x)
    invFun := fun a ↦ e.symm (WithUpperSet.ofUpperSet a)
    left_inv := fun x ↦ e.symm_apply_apply x
    right_inv := fun a ↦ e.apply_symm_apply a
    continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp
      fun x y hxy ↦ (he x y).mpr hxy
    continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ hab ↦ hab }⟩⟩

/-- The statement for finite partial orders on `Type` implies the statement for finite T₀ spaces
in every universe. -/
theorem PosetHurewiczAcyclic.finite (h : PosetHurewiczAcyclic) : FiniteHurewiczAcyclic.{u} := by
  intro X _ _ _ ha hs
  obtain ⟨n, o, ⟨e⟩⟩ := exists_homeomorph_withUpperSet X
  exact (Homeomorph.asphericalSpace_iff e).mpr
    (@h (FinCarrier n) o _ ((Homeomorph.acyclicSpace_iff e).mp ha)
      ((Homeomorph.simplyConnectedSpace_iff e).mp hs))

/-- The statement for order complexes implies the statement for finite T₀ spaces in every
universe. -/
theorem OrderComplexHurewiczAcyclic.finite (h : OrderComplexHurewiczAcyclic) :
    FiniteHurewiczAcyclic.{u} :=
  h.poset.finite

namespace FiniteHurewiczAcyclic

variable (h : FiniteHurewiczAcyclic.{u}) {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]

include h

/-- Under the Hurewicz hypothesis, an acyclic simply connected finite T₀ space is aspherical. -/
theorem asphericalSpace [AcyclicSpace X] [SimplyConnectedSpace X] : AsphericalSpace X :=
  h X inferInstance inferInstance

/-- Under the Hurewicz hypothesis, an acyclic simply connected finite T₀ space has trivial
homotopy groups in every positive degree. -/
theorem subsingleton_homotopyGroup [AcyclicSpace X] [SimplyConnectedSpace X] (x : X) (n : ℕ) :
    Subsingleton (HomotopyGroup.Pi (n + 1) X x) := by
  cases n with
  | zero => exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).injective.subsingleton
  | succ n => exact (h.asphericalSpace (X := X)).out x (n + 2) (by omega)

/-- Under the Hurewicz hypothesis, a simply connected finite T₀ space is aspherical exactly when
it is acyclic. -/
theorem asphericalSpace_iff_acyclicSpace [SimplyConnectedSpace X] :
    AsphericalSpace X ↔ AcyclicSpace X :=
  ⟨acyclic_of_simplyConnected_aspherical, fun ha ↦ h X ha inferInstance⟩

end FiniteHurewiczAcyclic

namespace FinitePoset

/-- The exclusion rule "acyclic and simply connected imply aspherical", whose input is the
Hurewicz hypothesis for finite T₀ spaces. -/
def hurewiczRule : ExclusionRule.{u} FiniteHurewiczAcyclic.{u} where
  name := "hurewicz: acyclic and simply connected imply aspherical"
  premises := [(.acyclic, true), (.simplyConnected, true)]
  conclusion := (.aspherical, true)
  sound X _ _ _ h hp := by
    have ha : AcyclicSpace X := by
      simpa [Literal.holds, Property.holds] using hp (.acyclic, true) (by simp)
    have hs : SimplyConnectedSpace X := by
      simpa [Literal.holds, Property.holds] using hp (.simplyConnected, true) (by simp)
    simpa only [Literal.holds, ↓reduceIte, Property.holds] using h X ha hs

end FinitePoset

assert_standard_axioms OrderComplexHurewiczAcyclic.finite
assert_standard_axioms FiniteHurewiczAcyclic.subsingleton_homotopyGroup
assert_standard_axioms FiniteHurewiczAcyclic.asphericalSpace_iff_acyclicSpace

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0FullWedgeComponents
section _Consolidated_004

/-!
# Homology of a space whose path components are weakly contractible

Every singular simplex lies in a single path component, and so do its faces. A singular cycle is
therefore the sum of its parts in finitely many path components, each of which is again a cycle,
and comes from a cycle of that path component. If every path component has trivial homotopy groups,
each part bounds, so the positive-degree singular homology of the whole space vanishes. No
assumption is made on the number of path components or on local path-connectedness.

## Main results

* `TopologyByExample.Wedge.concreteCycle_bounds_of_pathComponents`: the chain-level statement.
* `TopologyByExample.Wedge.singularHomology_isZero_succ_of_subsingleton_homotopyGroup`: if all
  homotopy groups of positive degree vanish at every point, then so does positive-degree singular
  homology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology CategoryTheory Limits Convexity

namespace TopologyByExample.Wedge

universe u

variable {Y : Type u} [TopologicalSpace Y]

/-- The path component containing a singular simplex. -/
def simplexComponent {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), Y)) : ZerothHomotopy Y :=
  ZerothHomotopy.mk (σ (Classical.arbitrary _))

theorem mk_apply_eq_simplexComponent {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), Y))
    (t : StdSimplex ℝ (Fin (m + 1))) : ZerothHomotopy.mk (σ t) = simplexComponent σ :=
  ZerothHomotopy.sound ((PathConnectedSpace.somePath t _).map σ.continuous)

theorem simplexComponent_face {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 2)), Y)) (i : Fin (m + 2)) :
    simplexComponent (σ.comp (stdFaceMap i)) = simplexComponent σ :=
  mk_apply_eq_simplexComponent σ _

open scoped Classical in
/-- The boundary commutes with restricting a chain to the simplices of one path component. -/
theorem concreteBoundary_filter (R : Type) [CommRing R] (m : ℕ) (T : ZerothHomotopy Y)
    (c : ConcreteChain R Y (m + 1)) :
    concreteBoundary R Y m (c.filter fun σ ↦ simplexComponent σ = T) =
      (concreteBoundary R Y m c).filter fun σ ↦ simplexComponent σ = T := by
  induction c using Finsupp.induction_linear with
  | zero => rw [Finsupp.filter_zero, map_zero, Finsupp.filter_zero]
  | add f g hf hg => rw [Finsupp.filter_add, map_add, hf, hg, map_add, Finsupp.filter_add]
  | single σ r =>
    let P : C(StdSimplex ℝ (Fin (m + 2)), Y) → Prop := fun τ ↦ simplexComponent τ = T
    let Q : C(StdSimplex ℝ (Fin (m + 1)), Y) → Prop := fun τ ↦ simplexComponent τ = T
    have hQ (i : Fin (m + 2)) : Q (σ.comp (stdFaceMap i)) ↔ P σ := by
      simp only [P, Q, simplexComponent_face]
    rw [concreteBoundary_single, Finsupp.filter_sum]
    by_cases h : P σ
    · rw [Finsupp.filter_single_of_pos P h, concreteBoundary_single]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [Finsupp.filter_smul, Finsupp.filter_single_of_pos Q ((hQ i).2 h)]
    · rw [Finsupp.filter_single_of_neg P h, map_zero]
      refine (Finset.sum_eq_zero fun i _ ↦ ?_).symm
      rw [Finsupp.filter_smul, Finsupp.filter_single_of_neg Q fun h' ↦ h ((hQ i).1 h'),
        smul_zero]

/-- A cycle all of whose simplices lie in one path component bounds, provided that path
component has the simplex boundary-extension property. -/
theorem concreteCycle_bounds_of_component (R : Type) [CommRing R] (m : ℕ) (y : Y)
    (hS : SimplexBoundaryExtension (pathComponent y))
    (c : ConcreteChain R Y (m + 1)) (hc : concreteBoundary R Y m c = 0)
    (hsupp : ∀ σ ∈ c.support, simplexComponent σ = ZerothHomotopy.mk y) :
    ∃ b : ConcreteChain R Y (m + 2), concreteBoundary R Y (m + 1) b = c := by
  let ι : C(pathComponent y, Y) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hinj (k : ℕ) : Function.Injective
      (fun σ : C(StdSimplex ℝ (Fin (k + 1)), pathComponent y) ↦ ι.comp σ) := by
    intro σ τ hστ
    ext t
    exact congrArg (fun f : C(StdSimplex ℝ (Fin (k + 1)), Y) ↦ f t) hστ
  have hrange : (c.support : Set _) ⊆
      Set.range (fun σ : C(StdSimplex ℝ (Fin (m + 2)), pathComponent y) ↦ ι.comp σ) := by
    intro σ hσ
    have hmem (t : StdSimplex ℝ (Fin (m + 2))) : σ t ∈ pathComponent y := by
      rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent]
      exact (mk_apply_eq_simplexComponent σ t).trans (hsupp σ hσ)
    exact ⟨⟨fun t ↦ ⟨σ t, hmem t⟩, σ.continuous.subtype_mk _⟩, rfl⟩
  let c' : ConcreteChain R (pathComponent y) (m + 1) :=
    Finsupp.comapDomain _ c (hinj (m + 1)).injOn
  have hc' : concreteMapChain R ι (m + 1) c' = c :=
    Finsupp.mapDomain_comapDomain _ (hinj (m + 1)) c hrange
  have hcyc : concreteBoundary R (pathComponent y) m c' = 0 := by
    apply Finsupp.mapDomain_injective (hinj m)
    change concreteMapChain R ι m _ = concreteMapChain R ι m 0
    rw [map_zero, ← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain, LinearMap.comp_apply,
      hc', hc]
  obtain ⟨b', hb'⟩ := concreteCycle_bounds_of_simplexBoundaryExtension R hS
    ⟨y, mem_pathComponent_self y⟩ m c' hcyc
  refine ⟨concreteMapChain R ι (m + 2) b', ?_⟩
  rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply, hb', hc']

/-- Every positive-degree cycle bounds when every path component has the simplex
boundary-extension property. -/
theorem concreteCycle_bounds_of_pathComponents (R : Type) [CommRing R] (m : ℕ)
    (hY : ∀ y : Y, SimplexBoundaryExtension (pathComponent y))
    (c : ConcreteChain R Y (m + 1)) (hc : concreteBoundary R Y m c = 0) :
    ∃ b : ConcreteChain R Y (m + 2), concreteBoundary R Y (m + 1) b = c := by
  classical
  suffices H : ∀ s : Finset (ZerothHomotopy Y), ∀ c : ConcreteChain R Y (m + 1),
      concreteBoundary R Y m c = 0 → (∀ σ ∈ c.support, simplexComponent σ ∈ s) →
      ∃ b : ConcreteChain R Y (m + 2), concreteBoundary R Y (m + 1) b = c from
    H (c.support.image simplexComponent) c hc fun σ hσ ↦ Finset.mem_image_of_mem _ hσ
  intro s
  induction s using Finset.induction_on with
  | empty =>
    intro c _ hs
    refine ⟨0, ?_⟩
    rw [map_zero, eq_comm, ← Finsupp.support_eq_empty]
    exact Finset.eq_empty_of_forall_notMem fun σ hσ ↦ Finset.notMem_empty _ (hs σ hσ)
  | insert T s hT ih =>
    intro c hc hs
    obtain ⟨y, rfl⟩ := ZerothHomotopy.mk_surjective T
    let P : C(StdSimplex ℝ (Fin (m + 2)), Y) → Prop :=
      fun σ ↦ simplexComponent σ = ZerothHomotopy.mk y
    have hsum : c.filter P + c.filter (fun σ ↦ ¬ P σ) = c := Finsupp.filter_add_filter_not c P
    have hc₁ : concreteBoundary R Y m (c.filter P) = 0 := by
      rw [concreteBoundary_filter, hc, Finsupp.filter_zero]
    have hc₂ : concreteBoundary R Y m (c.filter fun σ ↦ ¬ P σ) = 0 := by
      have h := congrArg (concreteBoundary R Y m) hsum
      rwa [map_add, hc₁, zero_add, hc] at h
    obtain ⟨b₁, hb₁⟩ := concreteCycle_bounds_of_component R m y (hY y) _ hc₁ fun σ hσ ↦ by
      rw [Finsupp.support_filter, Finset.mem_filter] at hσ
      exact hσ.2
    obtain ⟨b₂, hb₂⟩ := ih _ hc₂ fun σ hσ ↦ by
      rw [Finsupp.support_filter, Finset.mem_filter] at hσ
      exact (Finset.mem_insert.1 (hs σ hσ.1)).resolve_left hσ.2
    exact ⟨b₁ + b₂, by rw [map_add, hb₁, hb₂, hsum]⟩

/-- Positive-degree singular homology vanishes when every path component has the simplex
boundary-extension property. -/
theorem singularHomology_isZero_succ_of_pathComponents (R : Type) [CommRing R]
    (hY : ∀ y : Y, SimplexBoundaryExtension (pathComponent y)) (n : ℕ) :
    IsZero (SingularHomology R Y (n + 1)) := by
  apply (singularHomologyIsoConcrete R Y (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex R Y
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := concreteCycle_bounds_of_pathComponents R n hY c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

/-- The homotopy groups of a path component at a point are trivial when those of the whole
space are. -/
theorem subsingleton_homotopyGroup_pathComponent (y : Y) (s : pathComponent y) (n : ℕ)
    (h : Subsingleton (HomotopyGroup.Pi n Y s.val)) :
    Subsingleton (HomotopyGroup.Pi n (pathComponent y) s) := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  let ι : C(pathComponent y, Y) := ⟨Subtype.val, continuous_subtypeVal⟩
  let p' : GenLoop (Fin n) Y s.val := ⟨ι.comp p.val, fun t ht ↦ congrArg ι (p.property t ht)⟩
  let q' : GenLoop (Fin n) Y s.val := ⟨ι.comp q.val, fun t ht ↦ congrArg ι (q.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact (h.elim (Quotient.mk _ p') (Quotient.mk _ q'))
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  have hmem (z : unitInterval × (Fin n → unitInterval)) : H z ∈ pathComponent y := by
    have h0 : H (0, z.2) ∈ pathComponent y := by
      rw [ContinuousMap.HomotopyWith.apply_zero]
      exact (p z.2).property
    exact ((PathConnectedSpace.joined (0, z.2) z).map H.continuous).mem_pathComponent h0
  apply Quotient.sound
  exact ⟨{ toContinuousMap := ⟨fun z ↦ ⟨H z, hmem z⟩, H.continuous.subtype_mk _⟩
           map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
           map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
           prop' := fun t x hx ↦ Subtype.ext (H.eq_fst t hx) }⟩

/-- If every homotopy group of positive degree vanishes at every point, then so does every
positive-degree singular homology group. -/
theorem singularHomology_isZero_succ_of_subsingleton_homotopyGroup (R : Type) [CommRing R]
    (h : ∀ (y : Y) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n Y y)) (n : ℕ) :
    IsZero (SingularHomology R Y (n + 1)) := by
  refine singularHomology_isZero_succ_of_pathComponents R (fun y ↦ ?_) n
  have : PathConnectedSpace (pathComponent y) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent)
  exact SimplexGeometry.simplexBoundaryExtension_of_subsingleton_homotopyGroup fun s k hk ↦
    subsingleton_homotopyGroup_pathComponent y s k (h s.val k hk)

end TopologyByExample.Wedge

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.FiniteT0FullWedgeRetract
section _Consolidated_005

/-!
# Wedges along an open point

A space `W` is an *open wedge* of `A` and `B` at `p` when `A` and `B` are open, cover `W` and meet
exactly in `p` (so `p` is an open point). For finite T₀ spaces with the upper-set topology this is
the one-point union of two spaces glued at a maximal point of each.

Collapsing `B` to `p` is a continuous retraction of `W` onto `A`. Hence `A` and `B` are retracts of
`W`: maps into them that become homotopic in `W` are already homotopic in them, and asphericity of
`W` passes to `A` and `B`.

## Main results

* `TopologyByExample.Wedge.IsOpenWedge`: the open wedge decomposition.
* `TopologyByExample.Wedge.IsOpenWedge.retraction`: the retraction of `W` onto `A`.
* `TopologyByExample.Wedge.homotopic_of_mapGenLoop_homotopic`: a map with a left inverse is
  injective on homotopy classes of generalized loops.
* `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace_left`,
  `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace_right`: the pieces of an aspherical open
  wedge are aspherical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Wedge

universe u v

section GenLoop

variable {A : Type u} {X : Type v} [TopologicalSpace A] [TopologicalSpace X]

/-- The image of a generalized loop under a continuous map. -/
def mapGenLoop (f : C(A, X)) {n : ℕ} {a : A} (p : GenLoop (Fin n) A a) :
    GenLoop (Fin n) X (f a) :=
  ⟨f.comp p.val, fun t ht ↦ congrArg f (p.property t ht)⟩

@[simp]
theorem mapGenLoop_apply (f : C(A, X)) {n : ℕ} {a : A} (p : GenLoop (Fin n) A a)
    (t : Fin n → unitInterval) : mapGenLoop f p t = f (p t) :=
  rfl

/-- Homotopic generalized loops have homotopic images. -/
theorem mapGenLoop_homotopic (f : C(A, X)) {n : ℕ} {a : A} {p q : GenLoop (Fin n) A a}
    (h : GenLoop.Homotopic p q) : GenLoop.Homotopic (mapGenLoop f p) (mapGenLoop f q) := by
  obtain ⟨H⟩ := h
  exact ⟨H.compContinuousMap f⟩

/-- A map with a continuous left inverse is injective on homotopy classes of generalized loops. -/
theorem homotopic_of_mapGenLoop_homotopic (s : C(A, X)) (r : C(X, A)) (hrs : ∀ a, r (s a) = a)
    {n : ℕ} {a : A} {p q : GenLoop (Fin n) A a}
    (h : GenLoop.Homotopic (mapGenLoop s p) (mapGenLoop s q)) : GenLoop.Homotopic p q := by
  obtain ⟨H⟩ := h
  have hp : r.comp (mapGenLoop s p).val = p.val := ContinuousMap.ext fun t ↦ hrs (p t)
  have hq : r.comp (mapGenLoop s q).val = q.val := ContinuousMap.ext fun t ↦ hrs (q t)
  exact ⟨(H.compContinuousMap r).cast hp hq⟩

/-- A retract of a space with trivial `n`-th homotopy group has trivial `n`-th homotopy group. -/
theorem subsingleton_homotopyGroup_of_leftInverse (s : C(A, X)) (r : C(X, A))
    (hrs : ∀ a, r (s a) = a) {n : ℕ} {a : A} (h : Subsingleton (HomotopyGroup.Pi n X (s a))) :
    Subsingleton (HomotopyGroup.Pi n A a) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep x
  obtain ⟨q, rfl⟩ := Quotient.exists_rep y
  exact Quotient.sound (homotopic_of_mapGenLoop_homotopic s r hrs
    (Quotient.exact (h.elim (Quotient.mk _ (mapGenLoop s p)) (Quotient.mk _ (mapGenLoop s q)))))

end GenLoop

/-- `W` is the union of the open sets `A` and `B`, which meet exactly in `p`. -/
structure IsOpenWedge {W : Type u} [TopologicalSpace W] (A B : Set W) (p : W) : Prop where
  isOpen_left : IsOpen A
  isOpen_right : IsOpen B
  union_eq : A ∪ B = univ
  inter_eq : A ∩ B = {p}

namespace IsOpenWedge

variable {W : Type u} [TopologicalSpace W] {A B : Set W} {p : W}

theorem symm (h : IsOpenWedge A B p) : IsOpenWedge B A p :=
  ⟨h.isOpen_right, h.isOpen_left, by rw [union_comm, h.union_eq], by rw [inter_comm, h.inter_eq]⟩

theorem mem_inter (h : IsOpenWedge A B p) : p ∈ A ∩ B := by
  rw [h.inter_eq]
  exact mem_singleton p

theorem mem_left (h : IsOpenWedge A B p) : p ∈ A := h.mem_inter.1

theorem mem_right (h : IsOpenWedge A B p) : p ∈ B := h.mem_inter.2

theorem eq_of_mem_of_mem (h : IsOpenWedge A B p) {w : W} (hA : w ∈ A) (hB : w ∈ B) : w = p := by
  have hw : w ∈ A ∩ B := ⟨hA, hB⟩
  rwa [h.inter_eq] at hw

theorem mem_right_of_notMem_left (h : IsOpenWedge A B p) {w : W} (hw : w ∉ A) : w ∈ B := by
  have hw' : w ∈ A ∪ B := by
    rw [h.union_eq]
    exact mem_univ w
  exact hw'.resolve_left hw

/-- The wedge point is open. -/
theorem isOpen_singleton (h : IsOpenWedge A B p) : IsOpen ({p} : Set W) :=
  h.inter_eq ▸ h.isOpen_left.inter h.isOpen_right

open Classical in
/-- The map collapsing `B` to the wedge point, as a self-map of `W`. -/
noncomputable def retractFun (A : Set W) (p : W) (w : W) : W := if w ∈ A then w else p

omit [TopologicalSpace W] in
theorem retractFun_of_mem {w : W} (hw : w ∈ A) : retractFun A p w = w := by
  simp only [retractFun, hw, ↓reduceIte]

omit [TopologicalSpace W] in
theorem retractFun_of_notMem {w : W} (hw : w ∉ A) : retractFun A p w = p := by
  simp only [retractFun, hw, ↓reduceIte]

theorem retractFun_of_mem_right (h : IsOpenWedge A B p) {w : W} (hw : w ∈ B) :
    retractFun A p w = p := by
  by_cases hA : w ∈ A
  · rw [retractFun_of_mem hA]
    exact h.eq_of_mem_of_mem hA hw
  · exact retractFun_of_notMem hA

theorem retractFun_mem (h : IsOpenWedge A B p) (w : W) : retractFun A p w ∈ A := by
  by_cases hA : w ∈ A
  · rw [retractFun_of_mem hA]
    exact hA
  · rw [retractFun_of_notMem hA]
    exact h.mem_left

theorem continuous_retractFun (h : IsOpenWedge A B p) : Continuous (retractFun A p) := by
  rw [← continuousOn_univ, ← h.union_eq]
  refine ContinuousOn.union_of_isOpen ?_ ?_ h.isOpen_left h.isOpen_right
  · exact continuousOn_id.congr fun w hw ↦ retractFun_of_mem hw
  · exact continuousOn_const.congr fun w hw ↦ h.retractFun_of_mem_right hw

/-- The retraction of an open wedge onto its first piece, collapsing the second piece to the
wedge point. -/
noncomputable def retraction (h : IsOpenWedge A B p) : C(W, A) :=
  ⟨fun w ↦ ⟨retractFun A p w, h.retractFun_mem w⟩,
    h.continuous_retractFun.subtype_mk _⟩

/-- The inclusion of a subspace. -/
def incl (A : Set W) : C(A, W) := ⟨Subtype.val, continuous_subtypeVal⟩

theorem retraction_incl (h : IsOpenWedge A B p) (a : A) : h.retraction (incl A a) = a :=
  Subtype.ext (retractFun_of_mem a.property)

theorem retraction_of_mem_right (h : IsOpenWedge A B p) {w : W} (hw : w ∈ B) :
    (h.retraction w : W) = p :=
  h.retractFun_of_mem_right hw

/-- Generalized loops in `A` that become homotopic in `W` are homotopic in `A`. -/
theorem homotopic_of_incl (h : IsOpenWedge A B p) {n : ℕ} {a : A} {f g : GenLoop (Fin n) A a}
    (hfg : GenLoop.Homotopic (mapGenLoop (incl A) f) (mapGenLoop (incl A) g)) :
    GenLoop.Homotopic f g :=
  homotopic_of_mapGenLoop_homotopic (incl A) h.retraction h.retraction_incl hfg

/-- The first piece of an aspherical open wedge is aspherical. -/
theorem asphericalSpace_left (h : IsOpenWedge A B p) [hW : AsphericalSpace W] :
    AsphericalSpace A :=
  ⟨fun a n hn ↦ subsingleton_homotopyGroup_of_leftInverse (incl A) h.retraction h.retraction_incl
    (hW.out a n hn)⟩

/-- The second piece of an aspherical open wedge is aspherical. -/
theorem asphericalSpace_right (h : IsOpenWedge A B p) [AsphericalSpace W] :
    AsphericalSpace B :=
  h.symm.asphericalSpace_left

end IsOpenWedge

end TopologyByExample.Wedge

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.FiniteT0FullWedgeAspherical
section _Consolidated_006

/-!
# Wedges of aspherical spaces along an open point

Let `W` be the union of open sets `A` and `B` meeting exactly in a point `p`, and let `E → W` be a
simply connected covering. Over `A` the covering restricts to a covering of `A`; since `A` is a
retract of `W`, the fundamental group of `A` injects into that of `W`, so every path component of
the preimage of `A` is simply connected, and, as a covering space of `A`, aspherical when `A` is.
The preimages of `A` and `B` therefore have no positive-degree homology, while their intersection
is the fibre over `p`, which is discrete. The Mayer–Vietoris sequence shows that `E` has no
homology in degrees at least two, and in degree one it has none because it is simply connected.

So the universal cover of a wedge of aspherical spaces is acyclic. By the Hurewicz theorem a simply
connected acyclic space is aspherical; with that input the universal cover is aspherical, and then
so is `W`. The classical statement for CW complexes is the case of a graph of groups with trivial
edge groups in Hatcher, *Algebraic Topology*, Theorem 1B.11 (see Example 1B.10): a wedge of
`K(G, 1)` and `K(H, 1)` is a `K(G ∗ H, 1)` (statements checked, proof not checked against the
source). Here the universal cover is shown to be acyclic by Mayer–Vietoris. The Hurewicz theorem is
not yet available in this library, so it enters as an explicit hypothesis `hur` (it is
`TopologyByExample.HurewiczAcyclic` of `Wip/FiniteT0FullHurewiczStatement.lean`, restated here
to avoid depending on another work-in-progress file). The converse direction, that the pieces of
an aspherical wedge are aspherical, needs no hypothesis (`Wip/FiniteT0FullWedgeRetract.lean`).

For a finite T₀ space with the upper-set topology, an open wedge is a one-point union of two
spaces glued at a point that is maximal in each (`isOpenWedge_of_isUpperSet`). Gluing at a
minimal point gives the opposite order, whose weak homotopy type is the same.

## Main results

* `TopologyByExample.Wedge.IsOpenWedge.subsingleton_singularHomology_coveringSpace`: a simply
  connected covering of an open wedge of aspherical spaces has no homology in degrees `≥ 2`.
* `TopologyByExample.Wedge.IsOpenWedge.acyclicSpace_coveringSpace`: it is acyclic.
* `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace`: given the Hurewicz input for the
  covering space, the open wedge of aspherical spaces is aspherical.
* `TopologyByExample.Wedge.IsOpenWedge.asphericalSpace_iff_of_finite`: for a path-connected
  finite T₀ space, given the Hurewicz input, an open wedge is aspherical exactly when both pieces
  are.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology CategoryTheory Limits

namespace TopologyByExample.Wedge

universe u v

section Covering

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X] {π : E → X}

/-- A covering map is injective on homotopy classes of generalized loops of positive dimension. -/
theorem homotopic_of_isCoveringMap (hπ : IsCoveringMap π) {n : ℕ} (hn : 0 < n) {e : E}
    {f g : GenLoop (Fin n) E e}
    (h : GenLoop.Homotopic (mapGenLoop ⟨π, hπ.continuous⟩ f) (mapGenLoop ⟨π, hπ.continuous⟩ g)) :
    GenLoop.Homotopic f g := by
  have h0 : (fun _ : Fin n ↦ (0 : unitInterval)) ∈ Cube.boundary (Fin n) :=
    ⟨⟨0, hn⟩, Or.inl rfl⟩
  exact (hπ.homotopicRel_iff_comp (S := Cube.boundary (Fin n))
    ⟨_, h0, (f.property _ h0).trans (g.property _ h0).symm⟩).mpr h

end Covering

namespace IsOpenWedge

variable {W : Type u} [TopologicalSpace W] {A B : Set W} {p : W}
  {E : Type u} [TopologicalSpace E] {π : E → W}

/-- Over a piece of an open wedge, a simply connected covering has trivial homotopy groups in
every positive degree at every point. -/
theorem subsingleton_homotopyGroup_preimage (h : IsOpenWedge A B p) [hA : AsphericalSpace A]
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (e : π ⁻¹' A) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n (π ⁻¹' A) e) := by
  have hπA : IsCoveringMap (A.restrictPreimage π) := hπ.restrictPreimage A
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · obtain rfl : n = 1 := by omega
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨f, rfl⟩ := Quotient.exists_rep x
    obtain ⟨g, rfl⟩ := Quotient.exists_rep y
    apply Quotient.sound
    apply homotopic_of_isCoveringMap hπA zero_lt_one
    apply h.homotopic_of_incl
    have hE : Subsingleton (HomotopyGroup.Pi 1 E e.val) :=
      (HomotopyGroup.pi1EquivFundamentalGroup (x := e.val)).injective.subsingleton
    exact mapGenLoop_homotopic ⟨π, hπ.continuous⟩ (Quotient.exact
      (hE.elim (Quotient.mk _ (mapGenLoop (incl _) f)) (Quotient.mk _ (mapGenLoop (incl _) g))))
  · exact subsingleton_homotopyGroup_of_isCoveringMap hπA e n (by omega) (hA.out _ n hn2)

/-- Over a piece of an open wedge of aspherical spaces, a simply connected covering has no
positive-degree singular homology. -/
theorem singularHomology_isZero_preimage (h : IsOpenWedge A B p) [AsphericalSpace A]
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (R : Type) [CommRing R] (n : ℕ) :
    IsZero (SingularHomology R (π ⁻¹' A) (n + 1)) :=
  singularHomology_isZero_succ_of_subsingleton_homotopyGroup R
    (fun e k hk ↦ h.subsingleton_homotopyGroup_preimage hπ e k hk) n

/-- A simply connected covering of an open wedge of aspherical spaces has no singular homology in
degrees at least two. -/
theorem subsingleton_singularHomology_coveringSpace (h : IsOpenWedge A B p) [AsphericalSpace A]
    [AsphericalSpace B] (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (R : Type) [CommRing R]
    (n : ℕ) : Subsingleton (SingularHomology R E (n + 2)) := by
  let U : Set E := π ⁻¹' A
  let V : Set E := π ⁻¹' B
  have hU : IsOpen U := h.isOpen_left.preimage hπ.continuous
  have hV : IsOpen V := h.isOpen_right.preimage hπ.continuous
  have hUV : U ∪ V = univ := by rw [← preimage_union, h.union_eq, preimage_univ]
  have hD : Subsingleton (SingularHomology R (U ∩ V : Set E) (n + 1)) := by
    have heq : U ∩ V = π ⁻¹' {p} := by rw [← preimage_inter, h.inter_eq]
    have : DiscreteTopology (U ∩ V : Set E) := by
      rw [heq]
      exact (hπ p).discreteTopology_fiber
    exact totallyDisconnected_singularHomology_subsingleton R (by omega)
  have hA0 := ModuleCat.isZero_iff_subsingleton.mp (h.singularHomology_isZero_preimage hπ R (n + 1))
  have hB0 :=
    ModuleCat.isZero_iff_subsingleton.mp (h.symm.singularHomology_isZero_preimage hπ R (n + 1))
  have hzero (z : SingularHomology R E (n + 2)) : z = 0 := by
    obtain ⟨⟨a, b⟩, hab⟩ := (mayerVietoris_exact_right R hU hV hUV (n + 1) z).1
      (Subsingleton.elim _ _)
    rw [← hab, hA0.elim a 0, hB0.elim b 0]
    exact map_zero _
  exact ⟨fun x y ↦ (hzero x).trans (hzero y).symm⟩

/-- A simply connected covering of an open wedge of aspherical spaces is acyclic. -/
theorem acyclicSpace_coveringSpace (h : IsOpenWedge A B p) [AsphericalSpace A]
    [AsphericalSpace B] (hπ : IsCoveringMap π) [SimplyConnectedSpace E] : AcyclicSpace E where
  pathConnected := inferInstance
  vanish n hn := by
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    cases k with
    | zero => exact (simplyConnected_trivialFirstHomology (X := E)).out
    | succ k => exact h.subsingleton_singularHomology_coveringSpace hπ ℤ k

/-- An open wedge of aspherical spaces is aspherical, given a surjective simply connected covering
and the Hurewicz input that the (acyclic, simply connected) covering space is aspherical. -/
theorem asphericalSpace (h : IsOpenWedge A B p) [AsphericalSpace A] [AsphericalSpace B]
    (hπ : IsCoveringMap π) (hsurj : Function.Surjective π) [SimplyConnectedSpace E]
    (hur : AcyclicSpace E → SimplyConnectedSpace E → AsphericalSpace E) : AsphericalSpace W where
  out w n hn := by
    obtain ⟨e, rfl⟩ := hsurj w
    have := (hur (h.acyclicSpace_coveringSpace hπ) inferInstance).out e n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv hπ e hn).symm.injective.subsingleton

/-- For a path-connected finite T₀ space, given the Hurewicz input (every acyclic simply
connected space is aspherical), an open wedge of aspherical spaces is aspherical. -/
theorem asphericalSpace_of_finite [Finite W] [T0Space W] [PathConnectedSpace W]
    (h : IsOpenWedge A B p) [AsphericalSpace A] [AsphericalSpace B]
    (hur : ∀ (Z : Type u) [TopologicalSpace Z], AcyclicSpace Z → SimplyConnectedSpace Z →
      AsphericalSpace Z) :
    AsphericalSpace W := by
  let D := FinitePoset.regularUniversalCoverOfFiniteT0 p
  have := D.simplyConnectedSpace
  exact h.asphericalSpace D.isQuotientCoveringMap.isCoveringMap
    D.isQuotientCoveringMap.toIsQuotientMap.surjective (hur D.TotalSpace)

/-- For a path-connected finite T₀ space, given the Hurewicz input, an open wedge is aspherical
exactly when both of its pieces are. -/
theorem asphericalSpace_iff_of_finite [Finite W] [T0Space W] [PathConnectedSpace W]
    (h : IsOpenWedge A B p)
    (hur : ∀ (Z : Type u) [TopologicalSpace Z], AcyclicSpace Z → SimplyConnectedSpace Z →
      AsphericalSpace Z) :
    AsphericalSpace W ↔ AsphericalSpace A ∧ AsphericalSpace B := by
  refine ⟨fun _ ↦ ⟨h.asphericalSpace_left, h.asphericalSpace_right⟩, fun ⟨_, _⟩ ↦ ?_⟩
  exact h.asphericalSpace_of_finite hur

end IsOpenWedge

/-- In a partial order with the upper-set topology, two upper sets that cover the space and meet
exactly in `p` form an open wedge: the one-point union of two spaces glued at a point maximal in
each. -/
theorem isOpenWedge_of_isUpperSet {α : Type u} [Preorder α] [TopologicalSpace α]
    [Topology.IsUpperSet α] {A B : Set α} {p : α} (hA : IsUpperSet A) (hB : IsUpperSet B)
    (hAB : A ∪ B = univ) (hp : A ∩ B = {p}) : IsOpenWedge A B p :=
  ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hA,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr hB, hAB, hp⟩

end TopologyByExample.Wedge

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenCone
section _Consolidated_007

/-!
# Retraction of a cone over a contractible compact base

A parametrization by the unit interval times a compact base, collapsing just
the top end, presents a cone. A contraction of its base gives a deformation
retraction of the cone onto the base, fixed on the base throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.McCord

variable {L S : Type*} [TopologicalSpace L] [TopologicalSpace S]

/-- Multiplication of two unit interval parameters, as a continuous map. -/
def intervalMul : C(I × I, I) :=
  ⟨fun t ↦ ⟨(t.1 : ℝ) * (t.2 : ℝ),
    ⟨mul_nonneg t.1.property.1 t.2.property.1,
      (mul_le_mul_of_nonneg_right t.1.property.2 t.2.property.1).trans
        (by simpa only [one_mul] using t.2.property.2)⟩⟩,
    (((continuous_subtypeVal : Continuous (fun x : I ↦ (x : ℝ))).comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _⟩

@[simp]
theorem intervalMul_zero_left (t : I) : intervalMul (0, t) = 0 := by
  apply Subtype.ext
  exact zero_mul _

@[simp]
theorem intervalMul_zero_right (t : I) : intervalMul (t, 0) = 0 := by
  apply Subtype.ext
  exact mul_zero _

@[simp]
theorem intervalMul_one_left (t : I) : intervalMul (1, t) = t := by
  apply Subtype.ext
  exact one_mul _

/-- The inclusion of a cone's base through its cone parametrization. -/
@[expose] def coneBase (P : C(I × L, S)) : C(L, S) :=
  P.comp (⟨fun z ↦ (0, z), continuous_const.prodMk continuous_id⟩ : C(L, I × L))

@[simp]
theorem coneBase_apply (P : C(I × L, S)) (z : L) : coneBase P z = P (0, z) := rfl

/-- A cone on a compact contractible base deformation retracts to its base. The
parametrization has singleton fibres off the top, and one fibre along the top. -/
theorem exists_coneDeformation [CompactSpace L] [T2Space S] [ContractibleSpace L]
    (P : C(I × L, S)) (hP : Function.Surjective P)
    (hker : ∀ a b : I × L, P a = P b ↔ a.1 = b.1 ∧ (a.1 = 1 ∨ a.2 = b.2)) :
    ∃ r : C(S, L), r.comp (coneBase P) = ContinuousMap.id L ∧
      ∃ D : (ContinuousMap.id S).Homotopy ((coneBase P).comp r),
        ∀ (t : I) (z : L), D (t, coneBase P z) = coneBase P z := by
  obtain ⟨c, ⟨K⟩⟩ := id_nullhomotopic L
  let hQ := IsQuotientMap.of_surjective_continuous hP P.continuous
  have hf : Function.FactorsThrough K.toContinuousMap P := by
    intro a b h
    change K a = K b
    obtain ⟨hs, ha | hz⟩ := (hker a b).mp h
    · have hb := hs.symm.trans ha
      rw [show a = (1, a.2) from Prod.ext ha rfl,
        show b = (1, b.2) from Prod.ext hb rfl, K.apply_one, K.apply_one]
      rfl
    · exact congrArg K (Prod.ext hs hz)
  let r := hQ.lift K.toContinuousMap hf
  have hr (t : I) (z : L) : r (P (t, z)) = K (t, z) :=
    DFunLike.congr_fun (hQ.lift_comp K.toContinuousMap hf) (t, z)
  have hr₀ : r.comp (coneBase P) = ContinuousMap.id L := by
    ext z
    exact (hr _ _).trans (K.apply_zero z)
  let q : C(I × (I × L), I × S) :=
    ⟨fun p ↦ (p.1, P p.2), continuous_fst.prodMk (P.continuous.comp continuous_snd)⟩
  have qs : Function.Surjective q := by
    rintro ⟨t, z⟩
    obtain ⟨a, rfl⟩ := hP z
    exact ⟨(t, a), rfl⟩
  let hq := IsQuotientMap.of_surjective_continuous qs q.continuous
  let A : C(I × (I × L), S) := ⟨fun p ↦ P (p.2.1, K (intervalMul (p.1, p.2.1), p.2.2)), by
    have hs : Continuous (fun p : I × (I × L) ↦ p.2.1) :=
      continuous_fst.comp continuous_snd
    exact P.continuous.comp (hs.prodMk (K.continuous.comp
      ((intervalMul.continuous.comp (continuous_fst.prodMk hs)).prodMk
        (continuous_snd.comp continuous_snd))))⟩
  let B : C(I × (I × L), S) := ⟨fun p ↦ P (intervalMul (σ p.1, p.2.1), K p.2), by
    have hs : Continuous (fun p : I × (I × L) ↦ p.2.1) :=
      continuous_fst.comp continuous_snd
    exact P.continuous.comp ((intervalMul.continuous.comp
      ((unitInterval.continuous_symm.comp continuous_fst).prodMk hs)).prodMk
        (K.continuous.comp continuous_snd))⟩
  have hfA : Function.FactorsThrough A q := by
    rintro ⟨t, a⟩ ⟨t', b⟩ he
    have ht : t = t' := congrArg Prod.fst he
    subst t'
    obtain ⟨hs, ha | hz⟩ := (hker a b).mp (congrArg Prod.snd he)
    · exact (hker _ _).mpr ⟨hs, Or.inl ha⟩
    · cases Prod.ext hs hz
      rfl
  have hfB : Function.FactorsThrough B q := by
    rintro ⟨t, a⟩ ⟨t', b⟩ he
    have ht : t = t' := congrArg Prod.fst he
    subst t'
    have h : P a = P b := congrArg Prod.snd he
    obtain ⟨hs, _⟩ := (hker a b).mp h
    change P (intervalMul (σ t, a.1), K a) = P (intervalMul (σ t, b.1), K b)
    exact congrArg P (Prod.ext (congrArg (fun s ↦ intervalMul (σ t, s)) hs) (hf h))
  let A' := hq.lift A hfA
  let B' := hq.lift B hfB
  have hA (t : I) (a : I × L) : A' (t, P a) = A (t, a) :=
    DFunLike.congr_fun (hq.lift_comp A hfA) (t, a)
  have hB (t : I) (a : I × L) : B' (t, P a) = B (t, a) :=
    DFunLike.congr_fun (hq.lift_comp B hfB) (t, a)
  let middle : C(S, S) := A'.comp ⟨fun z ↦ (1, z), continuous_const.prodMk continuous_id⟩
  let D₀ : (ContinuousMap.id S).Homotopy middle := {
    toContinuousMap := A'
    map_zero_left z := by
      obtain ⟨⟨s, x⟩, rfl⟩ := hP z
      change A' (0, P (s, x)) = P (s, x)
      rw [hA]
      change P (s, K (intervalMul (0, s), x)) = P (s, x)
      rw [intervalMul_zero_left, K.apply_zero]
      rfl
    map_one_left _ := rfl }
  let D₁ : middle.Homotopy ((coneBase P).comp r) := {
    toContinuousMap := B'
    map_zero_left z := by
      obtain ⟨⟨s, x⟩, rfl⟩ := hP z
      change B' (0, P (s, x)) = A' (1, P (s, x))
      rw [hB, hA]
      change P (intervalMul (σ 0, s), K (s, x)) = P (s, K (intervalMul (1, s), x))
      rw [unitInterval.symm_zero, intervalMul_one_left]
    map_one_left z := by
      obtain ⟨⟨s, x⟩, rfl⟩ := hP z
      change B' (1, P (s, x)) = ((coneBase P).comp r) (P (s, x))
      rw [hB]
      change P (intervalMul (σ 1, s), K (s, x)) = P (0, r (P (s, x)))
      rw [unitInterval.symm_one, intervalMul_zero_left, hr] }
  refine ⟨r, hr₀, D₀.trans D₁, fun t z ↦ ?_⟩
  have hA₀ (t : I) : A' (t, P (0, z)) = P (0, z) := by
    rw [hA]
    change P (0, K (intervalMul (t, 0), z)) = P (0, z)
    rw [intervalMul_zero_right, K.apply_zero]
    rfl
  have hB₀ (t : I) : B' (t, P (0, z)) = P (0, z) := by
    rw [hB]
    change P (intervalMul (σ t, 0), K (0, z)) = P (0, z)
    rw [intervalMul_zero_right, K.apply_zero]
    rfl
  change (D₀.trans D₁) (t, P (0, z)) = P (0, z)
  rw [ContinuousMap.Homotopy.trans_apply]
  split_ifs
  · exact hA₀ _
  · exact hB₀ _

assert_standard_axioms exists_coneDeformation

variable {X : Type*} [TopologicalSpace X]

open scoped Classical in
/-- A deformation retraction from one closed piece onto its intersection with
another closed piece extends by the identity on the other piece. -/
def homotopyEquivGlueClosedRetraction {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∪ B = univ)
    (r : C(A, ↑(A ∩ B)))
    (D : (ContinuousMap.id A).Homotopy
      ((⟨fun x ↦ ⟨x.val, x.property.1⟩, continuous_subtypeVal.subtype_mk _⟩ :
        C(↑(A ∩ B), A)).comp r))
    (hfix : ∀ (t : I) (a : A), a.val ∈ B → D (t, a) = a) :
    X ≃ₕ B := by
  let H (p : I × X) : X := if h : p.2 ∈ A then (D (p.1, ⟨p.2, h⟩)).val else p.2
  have hHA (p : I × X) (hp : p.2 ∈ A) :
      H p = (D (p.1, ⟨p.2, hp⟩)).val := by simp only [hp, ↓reduceDIte, H]
  have hHB (p : I × X) (hp : p.2 ∈ B) : H p = p.2 := by
    by_cases ha : p.2 ∈ A
    · exact (hHA p ha).trans (congrArg Subtype.val (hfix _ _ hp))
    · simp only [ha, ↓reduceDIte, H]
  let A' : Set (I × X) := Prod.snd ⁻¹' A
  let B' : Set (I × X) := Prod.snd ⁻¹' B
  have hA' : IsClosed A' := hA.preimage continuous_snd
  have hB' : IsClosed B' := hB.preimage continuous_snd
  have hcover : A' ∪ B' = univ := by
    change Prod.snd ⁻¹' A ∪ Prod.snd ⁻¹' B = univ
    rw [← preimage_union, hAB, preimage_univ]
  have hcont : Continuous H := by
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ (continuous_snd.continuousOn.congr hHB) hA' hB'
    apply continuousOn_iff_continuous_domRestrict.2
    let H₁ : C(A', X) :=
      ⟨fun p ↦ (D (p.val.1, ⟨p.val.2, p.property⟩)).val,
        continuous_subtypeVal.comp (D.continuous.comp
          ((continuous_fst.comp continuous_subtypeVal).prodMk
            ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)))⟩
    exact H₁.continuous.congr (fun p ↦ (hHA p.val p.property).symm)
  have h₀ (x : X) : H (0, x) = x := by
    by_cases hx : x ∈ A
    · exact (hHA _ hx).trans (congrArg Subtype.val (D.apply_zero ⟨x, hx⟩))
    · simp only [hx, ↓reduceDIte, H]
  have h₁ (x : X) : H (1, x) ∈ B := by
    by_cases hx : x ∈ B
    · rwa [hHB _ hx]
    · have ha : x ∈ A := ((show x ∈ A ∪ B by simp only [hAB, mem_univ]).resolve_right hx)
      rw [hHA _ ha, D.apply_one]
      exact (r ⟨x, ha⟩).property.2
  let R : C(X, B) :=
    ⟨fun x ↦ ⟨H (1, x), h₁ x⟩,
      (hcont.comp (continuous_const.prodMk continuous_id)).subtype_mk _⟩
  refine {
    toFun := R
    invFun := ⟨Subtype.val, continuous_subtypeVal⟩
    left_inv := Nonempty.intro (ContinuousMap.Homotopy.symm ⟨⟨H, hcont⟩, h₀, fun _ ↦ rfl⟩)
    right_inv := ?_ }
  have heq : R.comp (⟨Subtype.val, continuous_subtypeVal⟩ : C(B, X)) =
      ContinuousMap.id B := by
    ext x
    exact hHB _ x.property
  rw [heq]

assert_standard_axioms homotopyEquivGlueClosedRetraction

end TopologyByExample.McCord

end

end _Consolidated_007

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenCylinder
section _Consolidated_008

/-!
# The finite mapping cylinder and its lower links

The non-Hausdorff mapping cylinder of a monotone map retracts up to homotopy onto
the target finite space. Removing the target vertices in increasing order exposes
inverse principal ideals as the strict lower links. This is the combinatorial
construction in Barmak's proof of the fibre theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset

variable {α β : Type*} [PartialOrder α] [PartialOrder β]

/-- The non-Hausdorff mapping cylinder of a monotone map. -/
def OrderCylinder (_ : α →o β) := α ⊕ β

namespace OrderCylinder

variable (f : α →o β)

instance [Finite α] [Finite β] : Finite (OrderCylinder f) := by
  classical
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  let : Fintype (OrderCylinder f) := inferInstanceAs (Fintype (α ⊕ β))
  infer_instance

/-- The inclusion of the source vertices. -/
def left (a : α) : OrderCylinder f := Sum.inl a

/-- The inclusion of the target vertices. -/
def right (b : β) : OrderCylinder f := Sum.inr b

/-- Eliminator for the vertices in an order cylinder. -/
@[elab_as_elim]
protected def casesOn {motive : OrderCylinder f → Sort*} (x : OrderCylinder f)
    (leftCase : ∀ a, motive (left f a)) (rightCase : ∀ b, motive (right f b)) : motive x :=
  Sum.casesOn x leftCase rightCase

/-- Comparisons inside each side stay the same, while a left vertex lies below a right vertex
when its image lies below that vertex. -/
def rel (x y : OrderCylinder f) : Prop :=
  match x, y with
  | .inl a, .inl a' => a ≤ a'
  | .inl a, .inr b => f a ≤ b
  | .inr _, .inl _ => False
  | .inr b, .inr b' => b ≤ b'

instance : PartialOrder (OrderCylinder f) where
  le := rel f
  le_refl x := by cases x using OrderCylinder.casesOn <;> exact le_rfl
  le_trans x y z hxy hyz := by
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn <;>
      cases z using OrderCylinder.casesOn
    all_goals
      first
      | exact hxy.elim
      | exact hyz.elim
      | exact hxy.trans hyz
      | exact (f.monotone hxy).trans hyz
  le_antisymm x y hxy hyx := by
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn
    · exact congrArg (left f) (le_antisymm hxy hyx)
    · exact hyx.elim
    · exact hxy.elim
    · exact congrArg (right f) (le_antisymm hxy hyx)

@[simp]
theorem left_le_left_iff (a a' : α) : left f a ≤ left f a' ↔ a ≤ a' := Iff.rfl

@[simp]
theorem left_le_right_iff (a : α) (b : β) : left f a ≤ right f b ↔ f a ≤ b := Iff.rfl

@[simp]
theorem right_le_left_iff (b : β) (a : α) : right f b ≤ left f a ↔ False := Iff.rfl

@[simp]
theorem right_le_right_iff (b b' : β) : right f b ≤ right f b' ↔ b ≤ b' := Iff.rfl

@[simp]
theorem left_lt_right_iff (a : α) (b : β) : left f a < right f b ↔ f a ≤ b := by
  rw [lt_iff_le_not_ge, right_le_left_iff, left_le_right_iff, not_false_eq_true, and_true]

@[simp]
theorem right_lt_right_iff (b b' : β) : right f b < right f b' ↔ b < b' := by
  simp only [lt_iff_le_not_ge, right_le_right_iff]

/-- The order-preserving retraction onto the target of the cylinder. -/
def retract : OrderCylinder f →o β where
  toFun x := Sum.elim f id x
  monotone' := by
    intro x y hxy
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn
    · exact f.monotone hxy
    · exact hxy
    · exact hxy.elim
    · exact hxy

theorem le_right_retract (x : OrderCylinder f) : x ≤ right f (retract f x) := by
  cases x using OrderCylinder.casesOn <;> change (_ : β) ≤ _ <;> exact le_rfl

/-- The mapping cylinder retracts onto the target up to homotopy. -/
def homotopyEquivTarget :
    ContinuousMap.HomotopyEquiv (WithUpperSet (OrderCylinder f)) (WithUpperSet β) where
  toFun := ⟨retract f, Topology.IsUpperSet.monotone_iff_continuous.mp (retract f).monotone⟩
  invFun := ⟨right f, Topology.IsUpperSet.monotone_iff_continuous.mp
    (fun _ _ h ↦ (right_le_right_iff f _ _).mpr h)⟩
  left_inv := (homotopicRel_of_le (le_right_retract f)).homotopic
  right_inv := by
    have heq : (⟨retract f, Topology.IsUpperSet.monotone_iff_continuous.mp
        (retract f).monotone⟩ : C(WithUpperSet (OrderCylinder f), WithUpperSet β)).comp
        (⟨right f, Topology.IsUpperSet.monotone_iff_continuous.mp
          (fun _ _ h ↦ (right_le_right_iff f _ _).mpr h)⟩ :
          C(WithUpperSet β, WithUpperSet (OrderCylinder f))) = ContinuousMap.id _ := by
      ext b
      rfl
    rw [heq]

/-- The stage of removing a set of target vertices, while retaining all source vertices. -/
def remaining (s : Set β) : Set (OrderCylinder f) :=
  {x | Sum.elim (fun _ : α ↦ True) (· ∉ s) (show α ⊕ β from x)}

/-- A retained target vertex of the cylinder. -/
def rightRemaining {s : Set β} {b : β} (hb : b ∉ s) : remaining f s :=
  ⟨right f b, hb⟩

/-- If all strict predecessors of a retained target vertex have been removed, its strict
lower set in the remaining cylinder is the inverse principal ideal in the source. -/
def lowerLinkOrderIso {s : Set β} {b : β} (hb : b ∉ s) (hs : Iio b ⊆ s) :
    ↑(f ⁻¹' Iic b) ≃o ↑(Iio (rightRemaining f hb)) where
  toFun a := ⟨⟨left f a.val, trivial⟩, (left_lt_right_iff f _ _).mpr a.property⟩
  invFun x := by
    rcases x with ⟨⟨c, hc⟩, hcb⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => exact ⟨a, (left_lt_right_iff f _ _).mp hcb⟩
    | rightCase c => exact (hc (hs ((right_lt_right_iff f _ _).mp hcb))).elim
  left_inv _ := rfl
  right_inv x := by
    rcases x with ⟨⟨c, hc⟩, hcb⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => rfl
    | rightCase c => exact (hc (hs ((right_lt_right_iff f _ _).mp hcb))).elim
  map_rel_iff' := Iff.rfl

/-- Removing a retained target vertex is the same as inserting its index in
the set of target vertices already removed. -/
def removeRightOrderIso {s : Set β} {b : β} (hb : b ∉ s) :
    ↑(({rightRemaining f hb} : Set (remaining f s))ᶜ) ≃o ↑(remaining f (insert b s)) where
  toFun x := ⟨x.val.val, by
    rcases x with ⟨⟨c, hc⟩, h⟩
    cases c using OrderCylinder.casesOn with
    | leftCase c => exact trivial
    | rightCase c =>
      change c ∉ insert b s
      intro hc'
      rcases hc' with hc' | hc'
      · have he : c = b := hc'
        subst c
        exact h rfl
      · exact hc hc'⟩
  invFun x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a =>
      refine ⟨⟨left f a, trivial⟩, ?_⟩
      intro he
      obtain hh : left f a = right f b := congrArg Subtype.val he
      cases hh
    | rightCase c =>
      change c ∉ insert b s at hc
      refine ⟨⟨right f c, fun h ↦ hc (Or.inr h)⟩, ?_⟩
      intro h
      have he : right f c = right f b := congrArg Subtype.val h
      exact hc (Or.inl (Sum.inr.inj he))
  left_inv x := by
    rcases x with ⟨⟨c, hc⟩, h⟩
    cases c using OrderCylinder.casesOn <;> rfl
  right_inv x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn <;> rfl
  map_rel_iff' := Iff.rfl

/-- The cylinder after removing every target vertex is the source. -/
def allRemovedOrderIso : ↑(remaining f univ) ≃o α where
  toFun x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => exact a
    | rightCase b => exact (hc (mem_univ b)).elim
  invFun a := ⟨left f a, trivial⟩
  left_inv x := by
    rcases x with ⟨c, hc⟩
    cases c using OrderCylinder.casesOn with
    | leftCase a => rfl
    | rightCase b => exact (hc (mem_univ b)).elim
  right_inv _ := rfl
  map_rel_iff' {x y} := by
    rcases x with ⟨x, hx⟩
    rcases y with ⟨y, hy⟩
    cases x using OrderCylinder.casesOn <;> cases y using OrderCylinder.casesOn
    · rfl
    · exact (hy (mem_univ _)).elim
    · exact (hx (mem_univ _)).elim
    · exact (hx (mem_univ _)).elim

/-- The cylinder before removing any target vertices is the full cylinder. -/
def noneRemovedOrderIso : ↑(remaining f ∅) ≃o OrderCylinder f where
  toFun := Subtype.val
  invFun x := ⟨x, by
    cases x using OrderCylinder.casesOn
    · exact trivial
    · exact notMem_empty _⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

assert_standard_axioms homotopyEquivTarget
assert_standard_axioms lowerLinkOrderIso
assert_standard_axioms removeRightOrderIso

end OrderCylinder

end TopologyByExample.FinitePoset

end

end _Consolidated_008

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenFaces
section _Consolidated_009

/-!
# Supported order realizations

The subspace of an order realization supported in a set of vertices is closed and
is naturally homeomorphic to the order realization of that set with its induced
order. These identifications are used for links and vertex deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped BigOperators

namespace TopologyByExample.McCord.Realization

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- Barycentric weights determine the point of the realization. -/
theorem eq_of_forall_weight_eq {w z : Realization α} (h : ∀ a, w.weight a = z.weight a) :
    w = z :=
  Subtype.ext (funext h)

/-- A map to the order realization is continuous if all its weights are continuous. -/
theorem continuous_of_weights {X : Type*} [TopologicalSpace X] {f : X → Realization α}
    (hf : ∀ a, Continuous fun x ↦ (f x).weight a) : Continuous f :=
  (continuous_pi hf).subtype_mk _

/-- The closed subcomplex spanned by a set of vertices, inside the order realization. -/
def supported (s : Set α) : Set (Realization α) :=
  {z | ∀ a ∉ s, z.weight a = 0}

theorem isClosed_supported (s : Set α) : IsClosed (supported s) := by
  rw [show supported s = ⋂ a : ↑sᶜ, {z | z.weight a.val = 0} by ext z; simp [supported]]
  exact isClosed_iInter fun a ↦ isClosed_eq (continuous_weight a.val) continuous_const

theorem isCompact_supported (s : Set α) : IsCompact (supported s) := by
  have := compactSpace_realization (α := α)
  exact (isClosed_supported s).isCompact

/-- A realization is Hausdorff in its barycentric coordinate topology. -/
theorem t2Space_realization : T2Space (Realization α) :=
  Topology.IsEmbedding.subtypeVal.t2Space

omit [PartialOrder α] in
/-- A sum over a vertex subset is the full sum after extending by zero. -/
theorem sum_subtype_weights (s : Set α) [Fintype s] [DecidablePred (· ∈ s)] (g : α → ℝ) :
    ∑ a : s, g a.val = ∑ a : α, if a ∈ s then g a else 0 := by
  classical
  have h : (Finset.subtype (· ∈ s) Finset.univ : Finset s) = Finset.univ := by
    ext a
    simp only [Finset.subtype_univ, Finset.mem_univ]
  rw [← h, Finset.sum_subtype_eq_sum_filter, Finset.sum_filter]

/-- Extend the weights of a face by zero on the other vertices. -/
def ofSupported (s : Set α) [Fintype s] (w : Realization s) : ↑(supported s) := by
  classical
  let g (a : α) : ℝ := if ha : a ∈ s then w.weight ⟨a, ha⟩ else 0
  have hg (a : s) : g a.val = w.weight a := by simp only [a.property, ↓reduceDIte, Subtype.coe_eta,
      g]
  have hg₀ (a : α) (ha : a ∉ s) : g a = 0 := by simp only [ha, ↓reduceDIte, g]
  refine ⟨⟨g, ?_, ?_, ?_⟩, hg₀⟩
  · intro a
    by_cases ha : a ∈ s
    · simp only [g, dite_eq_left ha]
      exact w.weight_nonneg _
    · simpa only [hg₀ _ ha] using le_rfl (a := (0 : ℝ))
  · have hsum := sum_subtype_weights s g
    simp only [hg] at hsum
    rw [w.sum_weight] at hsum
    refine Eq.trans ?_ hsum.symm
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    by_cases ha : a ∈ s <;> simp [ha, hg₀]
  · intro a b ha hb
    have ha' : a ∈ s := by_contra fun h ↦ ha.ne' (hg₀ a h)
    have hb' : b ∈ s := by_contra fun h ↦ hb.ne' (hg₀ b h)
    have ha'' : 0 < w.weight ⟨a, ha'⟩ := hg ⟨a, ha'⟩ ▸ ha
    have hb'' : 0 < w.weight ⟨b, hb'⟩ := hg ⟨b, hb'⟩ ▸ hb
    exact w.weight_comparable ha'' hb''

theorem ofSupported_weight (s : Set α) [Fintype s] (w : Realization s) (a : s) :
    ((ofSupported s w).val).weight a.val = w.weight a := by
  classical
  simp only [weight, ofSupported, a.property, ↓reduceDIte, Subtype.coe_eta]

theorem continuous_ofSupported (s : Set α) [Fintype s] :
    Continuous (ofSupported s : Realization s → ↑(supported s)) := by
  apply Continuous.subtype_mk
  apply continuous_of_weights
  intro a
  by_cases ha : a ∈ s
  · exact (continuous_weight (⟨a, ha⟩ : s)).congr
      (fun w ↦ (ofSupported_weight s w ⟨a, ha⟩).symm)
  · convert (continuous_const : Continuous (fun _ : Realization s ↦ (0 : ℝ))) using 1
    exact funext fun w ↦ (ofSupported s w).property _ ha

/-- Restrict the weights of a point supported in a set to that set. -/
def toSupported (s : Set α) [Fintype s] (w : ↑(supported s)) : Realization s :=
  ⟨fun a ↦ w.val.weight a.val, fun a ↦ w.val.weight_nonneg a.val, by
    classical
    rw [sum_subtype_weights]
    convert w.val.sum_weight using 1
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    by_cases ha : a ∈ s
    · simp only [ha, ↓reduceIte]
    · simp only [ha, ↓reduceIte, w.property a ha], fun _ _ ↦ w.val.weight_comparable⟩

/-- The order realization of an induced subposet is the subspace of the original
realization supported on its vertices. -/
def supportedHomeomorph (s : Set α) [Fintype s] : Realization s ≃ₜ ↑(supported s) where
  toFun := ofSupported s
  invFun := toSupported s
  left_inv w := eq_of_forall_weight_eq (ofSupported_weight s w)
  right_inv w := by
    apply Subtype.ext
    apply eq_of_forall_weight_eq
    intro a
    by_cases h : a ∈ s
    · exact ofSupported_weight s _ ⟨a, h⟩
    · exact ((ofSupported s (toSupported s w)).property _ h).trans (w.property _ h).symm
  continuous_toFun := continuous_ofSupported s
  continuous_invFun := continuous_of_weights fun a ↦
    (continuous_weight a.val).comp continuous_subtypeVal

assert_standard_axioms supportedHomeomorph

end TopologyByExample.McCord.Realization

end

end _Consolidated_009

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenJoin
section _Consolidated_010

/-!
# Barycentric parametrizations of joins in order complexes

When two disjoint sets of vertices are comparable across the two sides,
the subcomplex on their union is parametrized by convex combinations
of points supported on the respective sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval BigOperators

namespace TopologyByExample.McCord.Realization

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- The total barycentric mass on a set of vertices. -/
def vertexMass (s : Set α) (w : Realization α) : ℝ := by
  classical
  exact ∑ a, if a ∈ s then w.weight a else 0

theorem vertexMass_nonneg (s : Set α) (w : Realization α) : 0 ≤ vertexMass s w := by
  classical
  exact Finset.sum_nonneg fun a _ ↦ by simp only [apply_ite, w.weight_nonneg, Std.le_refl, ite_self]

theorem vertexMass_le_one (s : Set α) (w : Realization α) : vertexMass s w ≤ 1 := by
  classical
  rw [← w.sum_weight]
  refine Finset.sum_le_sum fun a _ ↦ ?_
  split_ifs
  · rfl
  · exact w.weight_nonneg a

/-- A positive weight on the chosen subset is bounded by its total mass. -/
theorem weight_le_vertexMass {s : Set α} (w : Realization α) {a : α} (ha : a ∈ s) :
    w.weight a ≤ vertexMass s w := by
  classical
  simpa only [vertexMass, ite_eq_left ha] using
    (Finset.single_le_sum (f := fun b ↦ if b ∈ s then w.weight b else 0)
      (fun b _ ↦ by simp [apply_ite, w.weight_nonneg]) (Finset.mem_univ a))

/-- A set supporting all the mass has total mass one. -/
theorem vertexMass_of_supported {s : Set α} (w : ↑(supported s)) : vertexMass s w.val = 1 := by
  classical
  rw [← w.val.sum_weight]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  by_cases ha : a ∈ s
  · simp only [ha, ↓reduceIte]
  · simp only [ha, ↓reduceIte, w.property _ ha]

/-- Total mass is additive on disjoint vertex sets. -/
theorem vertexMass_union {s t : Set α} (hst : Disjoint s t) (w : Realization α) :
    vertexMass (s ∪ t) w = vertexMass s w + vertexMass t w := by
  classical
  unfold vertexMass
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  by_cases hs : a ∈ s
  · have ht : a ∉ t := fun ht ↦ disjoint_left.mp hst hs ht
    simp only [mem_union, hs, ht, or_false, ↓reduceIte, add_zero]
  · simp only [mem_union, hs, false_or, ↓reduceIte, zero_add]

/-- Normalize the restriction to a vertex set of positive total mass. -/
def normalizeSupported {s : Set α} (w : Realization α) (h : 0 < vertexMass s w) :
    ↑(supported s) := by
  classical
  let g (a : α) := if a ∈ s then w.weight a / vertexMass s w else 0
  refine ⟨⟨g, ?_, ?_, ?_⟩, ?_⟩
  · intro a
    simp only [apply_ite, w.weight_nonneg, h.le, div_nonneg, Std.le_refl, ite_self, g]
  · change (∑ a, (if a ∈ s then w.weight a / vertexMass s w else 0)) = 1
    have heq : ∀ a : α, (if a ∈ s then w.weight a / vertexMass s w else 0) =
        (if a ∈ s then w.weight a else 0) / vertexMass s w := by
      intro a
      split_ifs <;> simp
    simp only [heq, ← Finset.sum_div]
    exact div_self h.ne'
  · intro a b ha hb
    have key (u : α) (hu : 0 < g u) : 0 < w.weight u := by
      by_cases hs : u ∈ s
      · exact (div_pos_iff_of_pos_right h).1 (by simpa only [hs, ↓reduceIte, g] using hu)
      · simp only [hs, ↓reduceIte, lt_self_iff_false, g] at hu
    exact w.weight_comparable (key _ ha) (key _ hb)
  · intro a ha
    change g a = 0
    simp only [ha, ↓reduceIte, g]

theorem normalizeSupported_weight {s : Set α} (w : Realization α) (h : 0 < vertexMass s w)
    {a : α} (ha : a ∈ s) :
    (normalizeSupported w h).val.weight a = w.weight a / vertexMass s w := by
  classical
  simp only [weight, normalizeSupported, ha, ↓reduceIte]

/-- Join two supported points from vertex sets comparable across the two sides. -/
def joinMap {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a) :
    C(I × ↑(supported s) × ↑(supported t), ↑(supported (s ∪ t))) := by
  let g (p : I × ↑(supported s) × ↑(supported t)) (a : α) :=
    (1 - (p.1 : ℝ)) * p.2.1.val.weight a + (p.1 : ℝ) * p.2.2.val.weight a
  have hl (p : I × ↑(supported s) × ↑(supported t)) (a : α) :
      0 ≤ (1 - (p.1 : ℝ)) * p.2.1.val.weight a :=
    mul_nonneg (sub_nonneg.mpr p.1.property.2) (p.2.1.val.weight_nonneg a)
  have hr (p : I × ↑(supported s) × ↑(supported t)) (a : α) :
      0 ≤ (p.1 : ℝ) * p.2.2.val.weight a :=
    mul_nonneg p.1.property.1 (p.2.2.val.weight_nonneg a)
  refine ⟨fun p ↦ ⟨⟨g p, fun a ↦ add_nonneg (hl p a) (hr p a), ?_, ?_⟩, ?_⟩, ?_⟩
  · unfold g
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum, sum_weight, mul_one, sub_add_cancel]
  · intro a b ha hb
    have key (a : α) (ha : 0 < g p a) :
        0 < p.2.1.val.weight a ∨ 0 < p.2.2.val.weight a := by
      contrapose! ha
      simp only [g, le_antisymm ha.1 (p.2.1.val.weight_nonneg a),
        le_antisymm ha.2 (p.2.2.val.weight_nonneg a), mul_zero, zero_add, le_rfl]
    have hls {c : α} (hc : 0 < p.2.1.val.weight c) : c ∈ s :=
      by_contra fun hh ↦ hc.ne' (p.2.1.property _ hh)
    have hrt {c : α} (hc : 0 < p.2.2.val.weight c) : c ∈ t :=
      by_contra fun hh ↦ hc.ne' (p.2.2.property _ hh)
    rcases key a ha with ha | ha <;> rcases key b hb with hb | hb
    · exact p.2.1.val.weight_comparable ha hb
    · exact hcomp a (hls ha) b (hrt hb)
    · exact (hcomp b (hls hb) a (hrt ha)).symm
    · exact p.2.2.val.weight_comparable ha hb
  · intro a ha
    have hs (h : a ∈ s) : False := ha (Or.inl h)
    have ht (h : a ∈ t) : False := ha (Or.inr h)
    change g p a = 0
    simp only [p.2.1.property _ hs, mul_zero, p.2.2.property _ ht, add_zero, g]
  · apply Continuous.subtype_mk
    apply continuous_of_weights
    intro a
    change Continuous (fun p ↦ g p a)
    have hs : Continuous (fun p : I × ↑(supported s) × ↑(supported t) ↦ (p.1 : ℝ)) :=
      continuous_subtypeVal.comp continuous_fst
    have hL : Continuous (fun p : I × ↑(supported s) × ↑(supported t) ↦ p.2.1.val.weight a) :=
      (continuous_weight a).comp
      (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))
    have hR : Continuous (fun p : I × ↑(supported s) × ↑(supported t) ↦ p.2.2.val.weight a) :=
      (continuous_weight a).comp
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))
    exact ((continuous_const.sub hs).mul hL).add (hs.mul hR)

theorem joinMap_weight {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a)
    (r : I) (w : ↑(supported s)) (z : ↑(supported t)) (a : α) :
    (joinMap hcomp (r, w, z)).val.weight a =
      (1 - (r : ℝ)) * w.val.weight a + (r : ℝ) * z.val.weight a := rfl

/-- The total mass on the right component recovers the join parameter for
disjoint vertex sets. -/
theorem vertexMass_joinMap_right {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a)
    (hst : Disjoint s t) (r : I) (w : ↑(supported s)) (z : ↑(supported t)) :
    vertexMass t (joinMap hcomp (r, w, z)).val = (r : ℝ) := by
  classical
  unfold vertexMass
  have heq (a : α) :
      (if a ∈ t then (joinMap hcomp (r, w, z)).val.weight a else 0) =
        (r : ℝ) * (if a ∈ t then z.val.weight a else 0) := by
    by_cases ha : a ∈ t
    · simp only [ha, ↓reduceIte, joinMap_weight, w.property a (fun h ↦ disjoint_left.mp hst h ha),
        mul_zero, zero_add]
    · simp only [ha, ↓reduceIte, mul_zero]
  simp only [heq, ← Finset.mul_sum]
  exact congrArg ((r : ℝ) * ·) (vertexMass_of_supported z) |>.trans (mul_one _)

open scoped Classical in
/-- A restricted weight vector is a scalar multiple of a point of the face if
the face is nonempty. When the mass is zero, any point of the face works. -/
theorem exists_scaled_supported (s : Set α) [Nonempty ↑(supported s)] (w : Realization α) :
    ∃ z : ↑(supported s), ∀ a,
      vertexMass s w * z.val.weight a = if a ∈ s then w.weight a else 0 := by
  by_cases h : 0 < vertexMass s w
  · refine ⟨normalizeSupported w h, fun a ↦ ?_⟩
    by_cases ha : a ∈ s
    · rw [ite_eq_left ha, normalizeSupported_weight w h ha]
      field_simp
    · simp only [(normalizeSupported w h).property a ha, mul_zero, ha, ↓reduceIte]
  · obtain ⟨z⟩ := ‹Nonempty ↑(supported s)›
    have hs : vertexMass s w = 0 := (le_of_not_gt h).antisymm (vertexMass_nonneg s w)
    refine ⟨z, fun a ↦ ?_⟩
    by_cases ha : a ∈ s
    · have hw := (weight_le_vertexMass w ha).trans (le_of_eq hs)
      simp only [hs, zero_mul, ha, ↓reduceIte, hw.antisymm (w.weight_nonneg a)]
    · simp only [hs, zero_mul, ha, ↓reduceIte]

/-- The convex parametrization covers the span of two nonempty faces when
they are comparable across the two sides. -/
theorem joinMap_surjective {s t : Set α} [Nonempty ↑(supported s)] [Nonempty ↑(supported t)]
    (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a) (hst : Disjoint s t) :
    Function.Surjective (joinMap hcomp) := by
  classical
  intro w
  obtain ⟨l, hl⟩ := exists_scaled_supported s w.val
  obtain ⟨r, hr⟩ := exists_scaled_supported t w.val
  let u : I := ⟨vertexMass t w.val, vertexMass_nonneg t w.val, vertexMass_le_one t w.val⟩
  have hsum := (vertexMass_union hst w.val).symm.trans (vertexMass_of_supported w)
  have heq : 1 - (u : ℝ) = vertexMass s w.val := by
    change 1 - vertexMass t w.val = vertexMass s w.val
    linarith
  refine ⟨(u, l, r), ?_⟩
  apply Subtype.ext
  apply eq_of_forall_weight_eq
  intro a
  rw [joinMap_weight, heq, hl, show (u : ℝ) = vertexMass t w.val from rfl, hr]
  by_cases hs : a ∈ s
  · have ht : a ∉ t := fun ht ↦ disjoint_left.mp hst hs ht
    simp only [hs, ↓reduceIte, ht, add_zero]
  by_cases ht : a ∈ t
  · simp only [hs, ↓reduceIte, ht, zero_add]
  · simp only [hs, ↓reduceIte, ht, add_zero, w.property a (fun h ↦ h.elim hs ht)]

/-- The only identifications in the parametrization of disjoint faces occur
where one of the two masses vanishes. -/
theorem joinMap_eq_iff {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a)
    (hst : Disjoint s t) (p q : I × ↑(supported s) × ↑(supported t)) :
    joinMap hcomp p = joinMap hcomp q ↔
      p.1 = q.1 ∧ (p.1 = 1 ∨ p.2.1 = q.2.1) ∧ (p.1 = 0 ∨ p.2.2 = q.2.2) := by
  classical
  obtain ⟨u, l, r⟩ := p
  obtain ⟨v, l', r'⟩ := q
  constructor
  · intro h
    have huv : u = v := by
      apply Subtype.ext
      rw [← vertexMass_joinMap_right hcomp hst u l r,
        ← vertexMass_joinMap_right hcomp hst v l' r', h]
    subst v
    refine ⟨rfl, ?_, ?_⟩
    · by_cases hu : u = 1
      · exact Or.inl hu
      refine Or.inr ?_
      apply Subtype.ext
      apply eq_of_forall_weight_eq
      intro a
      by_cases ha : a ∈ s
      · have hnt : a ∉ t := fun hb ↦ disjoint_left.mp hst ha hb
        have hw := congrArg (fun w : ↑(supported (s ∪ t)) ↦ w.val.weight a) h
        simp only [joinMap_weight, r.property _ hnt, r'.property _ hnt, mul_zero, add_zero] at hw
        apply mul_left_cancel₀ _ hw
        intro hzero
        apply hu
        apply Subtype.ext
        change (u : ℝ) = 1
        linarith
      · exact (l.property _ ha).trans (l'.property _ ha).symm
    · by_cases hu : u = 0
      · exact Or.inl hu
      refine Or.inr ?_
      apply Subtype.ext
      apply eq_of_forall_weight_eq
      intro a
      by_cases ha : a ∈ t
      · have hns : a ∉ s := fun hb ↦ disjoint_left.mp hst hb ha
        have hw := congrArg (fun w : ↑(supported (s ∪ t)) ↦ w.val.weight a) h
        simp only [joinMap_weight, l.property _ hns, l'.property _ hns, mul_zero, zero_add] at hw
        exact mul_left_cancel₀ (fun hh ↦ hu (Subtype.ext hh)) hw
      · exact (r.property _ ha).trans (r'.property _ ha).symm
  · rintro ⟨hu, hl, hr⟩
    change u = v at hu
    subst v
    apply Subtype.ext
    apply eq_of_forall_weight_eq
    intro a
    simp only [joinMap_weight]
    apply congrArg₂ (· + ·)
    · rcases hl with h | h
      · change u = 1 at h
        subst u
        simp only [Icc.coe_one, sub_self, zero_mul]
      · rw [show l = l' from h]
    · rcases hr with h | h
      · change u = 0 at h
        subst u
        simp only [Icc.coe_zero, zero_mul]
      · rw [show r = r' from h]

assert_standard_axioms joinMap
assert_standard_axioms vertexMass_joinMap_right
assert_standard_axioms joinMap_surjective
assert_standard_axioms joinMap_eq_iff

end TopologyByExample.McCord.Realization

end

end _Consolidated_010

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenOrder
section _Consolidated_011

/-!
# The order of a cover contraction

Identifying the two endpoints of a cover adds exactly the comparisons from the
lower ideal of the upper endpoint to the upper filter of the lower endpoint.
This gives a formula for every inverse principal ideal of the quotient map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset

variable {α : Type*} [PartialOrder α] {a b : α}

/-- The underlying type of the quotient by identifying a lower endpoint with
the upper endpoint that covers it. The lower endpoint is retained. -/
def CoverContraction (_ : a ⋖ b) := {x : α // x ≠ b}

namespace CoverContraction

variable (h : a ⋖ b)

/-- The original vertex represented by a vertex of the contraction. -/
def vertex (x : CoverContraction h) : α := x.val

theorem vertex_ne (x : CoverContraction h) : x.vertex ≠ b := x.property

theorem vertex_injective : Function.Injective (vertex (h := h)) := fun _ _ e ↦ Subtype.ext e

instance : PartialOrder (CoverContraction h) where
  le x y := x.vertex ≤ y.vertex ∨ x.vertex ≤ b ∧ a ≤ y.vertex
  le_refl x := Or.inl le_rfl
  le_trans x y z hxy hyz := by
    rcases hxy with hxy | ⟨hxb, hay⟩ <;> rcases hyz with hyz | ⟨hyb, haz⟩
    · exact Or.inl (hxy.trans hyz)
    · exact Or.inr ⟨hxy.trans hyb, haz⟩
    · exact Or.inr ⟨hxb, hay.trans hyz⟩
    · exact Or.inr ⟨hxb, haz⟩
  le_antisymm x y hxy hyx := by
    apply vertex_injective h
    have low (z : CoverContraction h) (hz : a ≤ z.vertex) (hzb : z.vertex ≤ b) :
        z.vertex = a := by
      by_contra hne
      exact h.2 (lt_of_le_of_ne hz (Ne.symm hne)) (lt_of_le_of_ne hzb (vertex_ne h z))
    rcases hxy with hxy | ⟨hxb, hay⟩ <;> rcases hyx with hyx | ⟨hyb, hax⟩
    · exact hxy.antisymm hyx
    · exact (low x hax (hxy.trans hyb)).trans (low y (hax.trans hxy) hyb).symm
    · exact (low x (hay.trans hyx) hxb).trans (low y hay (hyx.trans hxb)).symm
    · exact (low x hax hxb).trans (low y hay hyb).symm

/-- The underlying relation of the cover contraction. -/
theorem le_iff (x y : CoverContraction h) :
    x ≤ y ↔ x.vertex ≤ y.vertex ∨ x.vertex ≤ b ∧ a ≤ y.vertex := Iff.rfl

/-- The quotient map of a cover contraction sends the upper endpoint to the lower endpoint. -/
noncomputable def project (x : α) : CoverContraction h := by
  classical
  exact if hx : x = b then ⟨a, h.lt.ne⟩ else ⟨x, hx⟩

@[simp]
theorem vertex_project_upper : (project h b).vertex = a := by
  classical
  simp only [vertex, ne_eq, project, ↓reduceDIte]

@[simp]
theorem vertex_project_of_ne {x : α} (hx : x ≠ b) : (project h x).vertex = x := by
  classical
  simp only [vertex, ne_eq, project, hx, ↓reduceDIte]

theorem project_surjective : Function.Surjective (project h) := by
  intro x
  exact ⟨x.vertex, vertex_injective h (vertex_project_of_ne h (vertex_ne h x))⟩

/-- Membership in an inverse lower ideal of the quotient map, written in the
order of the original poset. -/
theorem project_le_iff (x : α) (y : CoverContraction h) :
    project h x ≤ y ↔ x ≤ y.vertex ∨ x ≤ b ∧ a ≤ y.vertex := by
  rw [le_iff]
  by_cases hx : x = b
  · subst x
    rw [vertex_project_upper]
    constructor
    · exact fun hy ↦ Or.inr ⟨le_rfl, hy.elim id And.right⟩
    · exact fun hy ↦ Or.inl (hy.elim (fun hby ↦ h.le.trans hby) And.right)
  · rw [vertex_project_of_ne h hx]

theorem monotone_project : Monotone (project h) := by
  intro x y hxy
  rw [project_le_iff]
  by_cases hy : y = b
  · exact Or.inr ⟨hy ▸ hxy, by simp [hy]⟩
  · exact Or.inl (by simpa [hy] using hxy)

/-- The inverse lower ideal of the merged point is the principal lower ideal of the
upper endpoint. -/
theorem preimage_Iic_project_upper :
    project h ⁻¹' Iic (project h b) = Iic b := by
  ext x
  simp only [mem_preimage, mem_Iic, project_le_iff, vertex_project_upper]
  exact ⟨fun hx ↦ hx.elim (fun hxa ↦ hxa.trans h.le) And.left,
    fun hxb ↦ Or.inr ⟨hxb, le_rfl⟩⟩

/-- If the lower endpoint does not lie below a retained vertex, the inverse ideal
is the original principal lower ideal of that vertex. -/
theorem preimage_Iic_of_not_le {y : CoverContraction h} (hy : ¬ a ≤ y.vertex) :
    project h ⁻¹' Iic y = Iic y.vertex := by
  ext x
  simp only [mem_preimage, mem_Iic, project_le_iff, hy, and_false, or_false]

/-- For a retained vertex above the lower endpoint, the inverse ideal is a union
of two principal lower ideals in the original order. -/
theorem preimage_Iic_of_le {y : CoverContraction h} (hy : a ≤ y.vertex) :
    project h ⁻¹' Iic y = Iic y.vertex ∪ Iic b := by
  ext x
  simp only [mem_preimage, mem_Iic, project_le_iff, hy, and_true, mem_union]

/-- If the upper endpoint already lies below a retained vertex, its inverse ideal
is unchanged. -/
theorem preimage_Iic_of_upper_le {y : CoverContraction h} (hy : b ≤ y.vertex) :
    project h ⁻¹' Iic y = Iic y.vertex := by
  rw [preimage_Iic_of_le h (h.le.trans hy), union_eq_left.mpr (Iic_subset_Iic.mpr hy)]

/-- Membership in an inverse upper filter of the quotient map. -/
theorem le_project_iff (x : α) (y : CoverContraction h) :
    y ≤ project h x ↔ y.vertex ≤ x ∨ y.vertex ≤ b ∧ a ≤ x := by
  rw [le_iff]
  by_cases hx : x = b
  · subst x
    rw [vertex_project_upper]
    constructor
    · exact fun hy ↦ Or.inl (hy.elim (fun hya ↦ hya.trans h.le) And.left)
    · exact fun hy ↦ Or.inr ⟨hy.elim id And.left, le_rfl⟩
  · rw [vertex_project_of_ne h hx]

/-- The inverse upper filter of the merged point is principal. -/
theorem preimage_Ici_project_upper :
    project h ⁻¹' Ici (project h b) = Ici a := by
  ext x
  simp only [mem_preimage, mem_Ici, le_project_iff, vertex_project_upper, or_iff_left_iff_imp,
      and_imp, imp_self, implies_true]

/-- A retained vertex outside the lower ideal of the upper endpoint has
its original inverse upper filter. -/
theorem preimage_Ici_of_not_le {y : CoverContraction h} (hy : ¬ y.vertex ≤ b) :
    project h ⁻¹' Ici y = Ici y.vertex := by
  ext x
  simp only [mem_preimage, mem_Ici, le_project_iff, hy, false_and, or_false]

/-- A retained vertex below the upper endpoint has an inverse upper filter
given by a union of two principal filters. -/
theorem preimage_Ici_of_le {y : CoverContraction h} (hy : y.vertex ≤ b) :
    project h ⁻¹' Ici y = Ici y.vertex ∪ Ici a := by
  ext x
  simp only [mem_preimage, mem_Ici, le_project_iff, hy, true_and, mem_union]

/-- If a retained vertex already lies below the lower endpoint, its
inverse upper filter is unchanged. -/
theorem preimage_Ici_of_le_lower {y : CoverContraction h} (hy : y.vertex ≤ a) :
    project h ⁻¹' Ici y = Ici y.vertex := by
  rw [preimage_Ici_of_le h (hy.trans h.le), union_eq_left.mpr (Ici_subset_Ici.mpr hy)]

assert_standard_axioms project_le_iff
assert_standard_axioms preimage_Iic_project_upper
assert_standard_axioms preimage_Iic_of_le
assert_standard_axioms le_project_iff
assert_standard_axioms preimage_Ici_of_le

end CoverContraction

end TopologyByExample.FinitePoset

end

end _Consolidated_011

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenRealization
section _Consolidated_012

/-!
# Homotopies on finite order realizations

The relative lift through McCord's comparison lifts finite-space homotopies between
specified maps on order realizations. This lifts homotopy equivalences and
contractibility from finite spaces to their order realizations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.McCord.Realization

universe u v

variable {α : Type u} {β : Type v} [PartialOrder α] [Fintype α] [PartialOrder β] [Fintype β]

/-- The metric induced by the ambient space of barycentric coordinates. -/
abbrev coordinateMetric : MetricSpace (Realization α) :=
  (MetricSpace.induced Subtype.val Subtype.val_injective inferInstance).replaceTopology rfl

/-- Homotopies of maps to the finite space lift between any given lifts of their
endpoints, provided the domain is metrizable. -/
theorem homotopic_of_comparison {X : Type v} [MetricSpace X] {p q : C(X, Realization α)}
    (h : (comparison.comp p).Homotopic (comparison.comp q)) : p.Homotopic q := by
  classical
  obtain ⟨H⟩ := h
  let A₀ : Set (I × X) := Prod.fst ⁻¹' {0}
  let A₁ : Set (I × X) := Prod.fst ⁻¹' {1}
  have hc₀ : IsClosed A₀ := isClosed_singleton.preimage continuous_fst
  have hc₁ : IsClosed A₁ := isClosed_singleton.preimage continuous_fst
  let L (t : I × X) : Realization α := if t.1 = 0 then p t.2 else q t.2
  have h₀ (t : I × X) (ht : t ∈ A₀) : L t = p t.2 := by simp only [show t.1 = 0 from ht,
      ↓reduceIte, L]
  have h₁ (t : I × X) (ht : t ∈ A₁) : L t = q t.2 :=
    by simp only [show t.1 = 1 from ht, one_ne_zero, ↓reduceIte, L]
  have hL : ContinuousOn L (A₀ ∪ A₁) :=
    ((p.continuous.comp continuous_snd).continuousOn.congr h₀).union_of_isClosed
      ((q.continuous.comp continuous_snd).continuousOn.congr h₁) hc₀ hc₁
  let g : C((A₀ ∪ A₁ : Set (I × X)), Realization α) :=
    ⟨fun t ↦ L t.val, continuousOn_iff_continuous_domRestrict.mp hL⟩
  have hg : comparison.comp g = H.toContinuousMap.restrict (A₀ ∪ A₁) := by
    ext t
    obtain ⟨t, ht⟩ := t
    change comparison (L t) = H t
    rcases ht with ht | ht
    · rw [h₀ _ ht]
      exact (H.apply_zero t.2).symm.trans (congrArg H (Prod.ext (Eq.symm ht) rfl))
    · rw [h₁ _ ht]
      exact (H.apply_one t.2).symm.trans (congrArg H (Prod.ext (Eq.symm ht) rfl))
  obtain ⟨K, _, hK⟩ := exists_lift_metric_relative (hc₀.union hc₁) H.toContinuousMap g hg
  have hK' (t : I × X) (ht : t ∈ A₀ ∪ A₁) : K t = L t :=
    DFunLike.congr_fun hK ⟨t, ht⟩
  exact ⟨{
    toContinuousMap := K
    map_zero_left := fun t ↦ (hK' _ (Or.inl rfl)).trans (h₀ _ rfl)
    map_one_left := fun t ↦ (hK' _ (Or.inr rfl)).trans (h₁ _ rfl) }⟩

open ContinuousMap in
/-- A homotopy equivalence of finite posets with their upper-set topologies
gives a homotopy equivalence of the order realizations. -/
def homotopyEquivOfUpperSet (e : WithUpperSet α ≃ₕ WithUpperSet β) :
    Realization α ≃ₕ Realization β := by
  let : MetricSpace (Realization α) := coordinateMetric
  let : MetricSpace (Realization β) := coordinateMetric
  let F := (exists_lift_metric (e.toFun.comp comparison)).choose
  let G := (exists_lift_metric (e.invFun.comp comparison)).choose
  have hF : comparison.comp F = e.toFun.comp comparison :=
    (exists_lift_metric (e.toFun.comp comparison)).choose_spec
  have hG : comparison.comp G = e.invFun.comp comparison :=
    (exists_lift_metric (e.invFun.comp comparison)).choose_spec
  refine ⟨F, G, homotopic_of_comparison ?_, homotopic_of_comparison ?_⟩
  · have hL := e.left_inv.comp (.refl (comparison (α := α)))
    have hEq : comparison.comp (G.comp F) = (e.invFun.comp e.toFun).comp comparison := by
      ext x
      exact (DFunLike.congr_fun hG (F x)).trans
        (congrArg e.invFun (DFunLike.congr_fun hF x))
    have hId : comparison.comp (ContinuousMap.id (Realization α)) = comparison := by
      ext x
      rfl
    exact (congrArg₂ ContinuousMap.Homotopic hEq hId).mpr hL
  · have hR := e.right_inv.comp (.refl (comparison (α := β)))
    have hEq : comparison.comp (F.comp G) = (e.toFun.comp e.invFun).comp comparison := by
      ext x
      exact (DFunLike.congr_fun hF (G x)).trans
        (congrArg e.toFun (DFunLike.congr_fun hG x))
    have hId : comparison.comp (ContinuousMap.id (Realization β)) = comparison := by
      ext x
      rfl
    exact (congrArg₂ ContinuousMap.Homotopic hEq hId).mpr hR

/-- A contractible finite upper-set space has contractible order realization. -/
theorem contractibleSpace_of_upperSet [ContractibleSpace (WithUpperSet α)] :
    ContractibleSpace (Realization α) := by
  let : MetricSpace (Realization α) := coordinateMetric
  obtain ⟨b, hb⟩ := id_nullhomotopic (WithUpperSet α)
  let w : Realization α := vertex (WithUpperSet.ofUpperSet b)
  refine (contractible_iff_id_nullhomotopic _).2 ⟨w, homotopic_of_comparison ?_⟩
  have hcomp : comparison.comp (ContinuousMap.const (Realization α) w) =
      (ContinuousMap.const (WithUpperSet α) b).comp comparison := by
    ext z
    exact comparison_vertex _
  have hId : comparison.comp (ContinuousMap.id (Realization α)) = comparison := by
    ext x
    rfl
  exact (congrArg₂ ContinuousMap.Homotopic hId hcomp).mpr
    (by simpa only [ContinuousMap.id_comp] using hb.comp (.refl (comparison (α := α))))

assert_standard_axioms homotopic_of_comparison
assert_standard_axioms homotopyEquivOfUpperSet
assert_standard_axioms contractibleSpace_of_upperSet

end TopologyByExample.McCord.Realization

end

end _Consolidated_012

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillenVertex
section _Consolidated_013

/-!
# Deletion of a vertex with a contractible link

A vertex link in an order complex is the join of its strict lower and upper
realizations. A contractible strict lower realization makes the link
contractible. Its cone, the closed star, deformation retracts onto the link,
so deleting the vertex preserves the homotopy type of the realization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.McCord.Realization

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- The join of two comparable disjoint faces is contractible if the first face
is contractible and the second is nonempty. -/
theorem contractibleSpace_supported_union_of_contractible_left {s t : Set α}
    [ContractibleSpace ↑(supported s)] [Nonempty ↑(supported t)]
    (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a) (hst : Disjoint s t) :
    ContractibleSpace ↑(supported (s ∪ t)) := by
  let L := ↑(supported s)
  let U := ↑(supported t)
  let J := ↑(supported (s ∪ t))
  let : CompactSpace L := isCompact_iff_compactSpace.mp (isCompact_supported s)
  let : CompactSpace U := isCompact_iff_compactSpace.mp (isCompact_supported t)
  let : T2Space (Realization α) := t2Space_realization
  let P : C(I × L × U, J) := joinMap hcomp
  have hP : Function.Surjective P := joinMap_surjective hcomp hst
  have hk (a b : I × L × U) : P a = P b ↔
      a.1 = b.1 ∧ (a.1 = 1 ∨ a.2.1 = b.2.1) ∧ (a.1 = 0 ∨ a.2.2 = b.2.2) :=
    joinMap_eq_iff hcomp hst a b
  obtain ⟨c, ⟨K⟩⟩ := id_nullhomotopic L
  let q : C(I × I × L × U, I × J) :=
    ⟨fun p ↦ (p.1, P p.2), continuous_fst.prodMk (P.continuous.comp continuous_snd)⟩
  have qs : Function.Surjective q := by
    rintro ⟨i, x⟩
    obtain ⟨w, rfl⟩ := hP x
    exact ⟨(i, w), rfl⟩
  let hq := IsQuotientMap.of_surjective_continuous qs q.continuous
  let A : C(I × I × L × U, J) :=
    ⟨fun p ↦ P (p.2.1, K (p.1, p.2.2.1), p.2.2.2), by
      exact P.continuous.comp ((continuous_fst.comp continuous_snd).prodMk
        ((K.continuous.comp (continuous_fst.prodMk
          (continuous_fst.comp (continuous_snd.comp continuous_snd)))).prodMk
          (continuous_snd.comp (continuous_snd.comp continuous_snd))))⟩
  let B : C(I × I × L × U, J) :=
    ⟨fun p ↦ P (intervalMul (σ p.1, p.2.1), c, p.2.2.2), by
      exact P.continuous.comp ((intervalMul.continuous.comp
        ((unitInterval.continuous_symm.comp continuous_fst).prodMk
          (continuous_fst.comp continuous_snd))).prodMk
            (continuous_const.prodMk
              (continuous_snd.comp (continuous_snd.comp continuous_snd))))⟩
  have hfA : Function.FactorsThrough A q := by
    rintro ⟨u, a⟩ ⟨v, b⟩ he
    have huv : u = v := congrArg Prod.fst he
    subst v
    obtain ⟨h₁, h₂, h₃⟩ := (hk a b).mp (congrArg Prod.snd he)
    exact (hk _ _).mpr ⟨h₁, h₂.imp_right (congrArg (fun z ↦ K (u, z))), h₃⟩
  have hfB : Function.FactorsThrough B q := by
    rintro ⟨u, a⟩ ⟨v, b⟩ he
    have huv : u = v := congrArg Prod.fst he
    subst v
    obtain ⟨h₁, _, h₃⟩ := (hk a b).mp (congrArg Prod.snd he)
    exact (hk _ _).mpr ⟨congrArg (fun t ↦ intervalMul (σ u, t)) h₁, Or.inr rfl,
      h₃.imp_left fun h ↦ by rw [h, intervalMul_zero_right]⟩
  let A' := hq.lift A hfA
  let B' := hq.lift B hfB
  have hA (i : I) (x : I × L × U) : A' (i, P x) = A (i, x) :=
    DFunLike.congr_fun (hq.lift_comp A hfA) (i, x)
  have hB (i : I) (x : I × L × U) : B' (i, P x) = B (i, x) :=
    DFunLike.congr_fun (hq.lift_comp B hfB) (i, x)
  let middle : C(J, J) := A'.comp ⟨fun z ↦ (1, z), continuous_const.prodMk continuous_id⟩
  let default : U := Classical.choice ‹Nonempty ↑(supported t)›
  let D₀ : (ContinuousMap.id J).Homotopy middle := {
    toContinuousMap := A'
    map_zero_left z := by
      obtain ⟨⟨u, l, r⟩, rfl⟩ := hP z
      change A' (0, P (u, l, r)) = P (u, l, r)
      rw [hA]
      change P (u, K (0, l), r) = P (u, l, r)
      rw [K.apply_zero]
      rfl
    map_one_left _ := rfl }
  let D₁ : middle.Homotopy (ContinuousMap.const J (P (0, c, default))) := {
    toContinuousMap := B'
    map_zero_left z := by
      obtain ⟨⟨u, l, r⟩, rfl⟩ := hP z
      change B' (0, P (u, l, r)) = A' (1, P (u, l, r))
      rw [hB, hA]
      change P (intervalMul (σ 0, u), c, r) = P (u, K (1, l), r)
      rw [unitInterval.symm_zero, intervalMul_one_left, K.apply_one]
      rfl
    map_one_left z := by
      obtain ⟨⟨u, l, r⟩, rfl⟩ := hP z
      change B' (1, P (u, l, r)) = P (0, c, default)
      rw [hB]
      change P (intervalMul (σ 1, u), c, r) = P (0, c, default)
      rw [unitInterval.symm_one, intervalMul_zero_left]
      exact (hk _ _).mpr ⟨rfl, Or.inr rfl, Or.inl rfl⟩ }
  exact (contractible_iff_id_nullhomotopic J).2 ⟨P (0, c, default), ⟨D₀.trans D₁⟩⟩

assert_standard_axioms contractibleSpace_supported_union_of_contractible_left

open scoped Classical in
/-- A vertex gives a supported point whenever it belongs to the support set. -/
def supportedVertex {s : Set α} {a : α} (ha : a ∈ s) : ↑(supported s) :=
  ⟨vertex a, fun b hb ↦ by
    have hne : b ≠ a := fun e ↦ hb (e.symm ▸ ha)
    simp only [vertex_weight, hne, ↓reduceIte]⟩

open scoped Classical in
/-- A point supported on a singleton is its vertex. -/
theorem eq_supportedVertex_singleton (a : α) (w : ↑(supported ({a} : Set α))) :
    w = supportedVertex (mem_singleton a) := by
  apply Subtype.ext
  apply eq_of_forall_weight_eq
  intro b
  by_cases hb : b = a
  · subst b
    have hsum := w.val.sum_weight
    rw [← Finset.sum_eq_single a (fun b _ hb ↦ w.property b hb)
      (fun hh ↦ (hh (Finset.mem_univ a)).elim)]
    simpa only [supportedVertex, vertex_weight, ↓reduceIte] using hsum
  · simp only [w.property b hb, supportedVertex, vertex_weight, hb, ↓reduceIte]

/-- The vertex link is contractible if the strict lower realization is. -/
theorem contractibleSpace_supported_link_of_lower (a : α) [Fintype (Iio a)]
    (h : ContractibleSpace (Realization (Iio a))) :
    ContractibleSpace ↑(supported (Iio a ∪ Ioi a)) := by
  have := (Homeomorph.contractibleSpace_iff (supportedHomeomorph (Iio a))).mp h
  by_cases hu : (Ioi a).Nonempty
  · obtain ⟨b, hb⟩ := hu
    have : Nonempty ↑(supported (Ioi a)) := ⟨supportedVertex hb⟩
    exact contractibleSpace_supported_union_of_contractible_left
      (fun _ ha _ hb ↦ Or.inl (ha.le.trans hb.le))
      (disjoint_left.mpr fun _ ha hb ↦ ha.not_ge hb.le)
  · rwa [not_nonempty_iff_eq_empty.mp hu, union_empty]

open scoped Classical in
/-- Deleting a vertex with contractible link preserves the homotopy type of the
order realization. -/
def homotopyEquivDeleteOfContractibleLink (a : α) [Fintype ↑(({a} : Set α)ᶜ)]
    (h : ContractibleSpace ↑(supported (Iio a ∪ Ioi a))) :
    Realization α ≃ₕ Realization ↑(({a} : Set α)ᶜ) := by
  let l : Set α := Iio a ∪ Ioi a
  let s : Set α := l ∪ {a}
  let A := supported s
  let B := supported (({a} : Set α)ᶜ)
  have hlink : A ∩ B = supported l := by
    ext w
    constructor
    · rintro ⟨hw, hw'⟩ b hb
      by_cases hba : b = a
      · exact hw' b (by simpa only [mem_compl_iff, mem_singleton_iff, Decidable.not_not] using hba)
      · exact hw b (by simp [s, hb, hba])
    · intro hw
      refine ⟨fun b hb ↦ hw b (fun hbl ↦ hb (Or.inl hbl)), fun b hb ↦ ?_⟩
      have hba : b = a := by simpa only [mem_compl_iff, mem_singleton_iff,
          Decidable.not_not] using hb
      subst b
      exact hw a (by simp [l])
  have hcov : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro w
    by_cases hwa : w.weight a = 0
    · exact Or.inr fun b hb ↦ (show b = a by simpa using hb) ▸ hwa
    · apply Or.inl
      intro b hb
      by_contra hwb
      have hc := w.weight_comparable (lt_of_le_of_ne (w.weight_nonneg a) (Ne.symm hwa))
        (lt_of_le_of_ne (w.weight_nonneg b) (Ne.symm hwb))
      rcases hc with hab | hba
      · rcases hab.eq_or_lt with hab | hab
        · exact hb (Or.inr hab.symm)
        · exact hb (Or.inl (Or.inr hab))
      · rcases hba.eq_or_lt with hba | hba
        · exact hb (Or.inr hba)
        · exact hb (Or.inl (Or.inl hba))
  let e : ↑(A ∩ B) ≃ₜ ↑(supported l) := Homeomorph.setCongr hlink
  let : ContractibleSpace ↑(supported l) := h
  let : ContractibleSpace ↑(A ∩ B) := (Homeomorph.contractibleSpace_iff e).mpr inferInstance
  let : CompactSpace (Realization α) := compactSpace_realization
  let : CompactSpace ↑(A ∩ B) := isCompact_iff_compactSpace.mp
    ((isClosed_supported s).inter (isClosed_supported _)).isCompact
  let : T2Space (Realization α) := t2Space_realization
  let z := supportedVertex (mem_singleton a)
  let : Nonempty ↑(supported ({a} : Set α)) := ⟨z⟩
  have hc (b : α) (hb : b ∈ l) (d : α) (hd : d ∈ ({a} : Set α)) : b ≤ d ∨ d ≤ b := by
    obtain rfl := hd
    exact hb.elim (fun h ↦ Or.inl h.le) (fun h ↦ Or.inr h.le)
  have hd : Disjoint l ({a} : Set α) := disjoint_left.mpr fun b hb hba ↦ by
    obtain rfl := hba
    simp only [mem_union, mem_Iio, lt_self_iff_false, mem_Ioi, or_self, l] at hb
  let P : C(I × ↑(A ∩ B), A) :=
    (joinMap hc).comp ⟨fun p ↦ (p.1, e p.2, z),
      continuous_fst.prodMk ((e.continuous.comp continuous_snd).prodMk continuous_const)⟩
  have hs : Function.Surjective P := by
    intro x
    obtain ⟨⟨r, v, w⟩, h⟩ := joinMap_surjective hc hd x
    rw [eq_supportedVertex_singleton a w] at h
    exact ⟨(r, e.symm v), by simpa [P] using h⟩
  have hk (p q : I × ↑(A ∩ B)) :
      P p = P q ↔ p.1 = q.1 ∧ (p.1 = 1 ∨ p.2 = q.2) := by
    change joinMap hc (p.1, e p.2, z) = joinMap hc (q.1, e q.2, z) ↔ _
    simp only [joinMap_eq_iff hc hd, e.injective.eq_iff, or_true, and_true]
  let inclusion : C(↑(A ∩ B), A) :=
    ⟨fun w ↦ ⟨w.val, w.property.1⟩, continuous_subtypeVal.subtype_mk _⟩
  have hbase : coneBase P = inclusion := by
    apply ContinuousMap.ext
    intro x
    apply Subtype.ext
    apply eq_of_forall_weight_eq
    intro b
    rw [coneBase_apply]
    change (joinMap hc (0, e x, z)).val.weight b = x.val.weight b
    simp only [Homeomorph.setCongr, Homeomorph.homeomorph_mk_coe, equivOfEq_apply, joinMap_weight,
        Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, e]
  let certificate := exists_coneDeformation P hs hk
  let r := certificate.choose
  let hD := certificate.choose_spec.2
  let D := hD.choose.cast rfl (congrArg (fun p ↦ p.comp r) hbase)
  let E : Realization α ≃ₕ B :=
    homotopyEquivGlueClosedRetraction (isClosed_supported s) (isClosed_supported _) hcov
      r D (fun t x hx ↦ by
        change hD.choose (t, x) = x
        have heq : coneBase P ⟨x.val, x.property, hx⟩ = x := by rw [hbase]; rfl
        have he := hD.choose_spec t ⟨x.val, x.property, hx⟩
        simpa only [heq] using he)
  exact E.trans (supportedHomeomorph (({a} : Set α)ᶜ)).symm.toHomotopyEquiv

/-- Deleting a vertex with contractible strict lower realization preserves
the homotopy type of the order realization. -/
def homotopyEquivDeleteOfContractibleLower (a : α)
    [Fintype (Iio a)] [Fintype ↑(({a} : Set α)ᶜ)]
    (h : ContractibleSpace (Realization (Iio a))) :
    Realization α ≃ₕ Realization ↑(({a} : Set α)ᶜ) :=
  homotopyEquivDeleteOfContractibleLink a (contractibleSpace_supported_link_of_lower a h)

assert_standard_axioms homotopyEquivDeleteOfContractibleLink
assert_standard_axioms homotopyEquivDeleteOfContractibleLower

end TopologyByExample.McCord.Realization

end

end _Consolidated_013

-- Source: TopologyByExample.Wip.FiniteT0ReductionQuillen
section _Consolidated_014

/-!
# The fibre theorem for finite posets

Contractible realizations of the inverse principal lower ideals of a monotone map
imply that the source and target have homotopy-equivalent order realizations.
This follows by deleting the target vertices of the non-Hausdorff mapping cylinder
in increasing order, following Barmak's proof of the McCord–Quillen fibre theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap

namespace TopologyByExample.McCord.Realization

/-- The order realization of a finite partial order using its classical finite enumeration. -/
abbrev OfFinite (α : Type*) [PartialOrder α] [Finite α] :=
  @Realization α _ (Fintype.ofFinite α)

/-- An order isomorphism gives a homeomorphism of finite realizations. -/
def ofFiniteCongr {α β : Type*} [PartialOrder α] [PartialOrder β] [Finite α] [Finite β]
    (e : α ≃o β) : OfFinite α ≃ₜ OfFinite β := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  exact congr e.toEquiv (fun a b ↦ or_congr e.le_iff_le e.le_iff_le)

namespace FibreTheorem

open TopologyByExample.FinitePoset

variable {α β : Type*} [PartialOrder α] [PartialOrder β] [Finite α] [Finite β]
  (f : α →o β)

/-- If the inverse principal lower ideals have contractible realizations, the
remaining cylinder at each stage is homotopy equivalent to the source realization. -/
theorem remaining_homotopyEquiv (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Iic b)))
    (s : Set β) : Nonempty (OfFinite ↑(OrderCylinder.remaining f s) ≃ₕ
      OfFinite α) := by
  classical
  induction s using (measure (fun s : Set β ↦ sᶜ.ncard)).wf.induction with
  | h s ih =>
    by_cases he : sᶜ.Nonempty
    · obtain ⟨b, hb⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ sᶜ) he
      have hpred : Iio b ⊆ s := by
        intro c hc
        by_contra hcs
        exact hc.not_ge (hb.2 hcs hc.le)
      have hlt : (insert b s)ᶜ ⊂ sᶜ :=
        ⟨compl_subset_compl.mpr (subset_insert b s),
          fun hsub ↦ (hsub hb.1) (mem_insert b s)⟩
      obtain ⟨E⟩ := ih (insert b s) (ncard_lt_ncard hlt)
      let z := OrderCylinder.rightRemaining f hb.1
      let C := ↑(OrderCylinder.remaining f s)
      let T := ↑(({z} : Set C)ᶜ)
      let : Fintype C := Fintype.ofFinite C
      let : Fintype ↑(Iio z) := Fintype.ofFinite ↑(Iio z)
      let : Fintype T := Fintype.ofFinite T
      let leftLink := ofFiniteCongr (OrderCylinder.lowerLinkOrderIso f hb.1 hpred)
      have hl : ContractibleSpace (OfFinite (Iio z)) :=
        (Homeomorph.contractibleSpace_iff leftLink).mp (hf b)
      let del : OfFinite C ≃ₕ OfFinite T :=
        homotopyEquivDeleteOfContractibleLower z hl
      let changeStage := ofFiniteCongr (OrderCylinder.removeRightOrderIso f hb.1)
      exact ⟨del.trans (changeStage.toHomotopyEquiv.trans E)⟩
    · have hu : s = univ := by
        simpa only [compl_empty_iff] using (not_nonempty_iff_eq_empty.mp he)
      subst s
      exact ⟨(ofFiniteCongr (OrderCylinder.allRemovedOrderIso f)).toHomotopyEquiv⟩

/-- The McCord–Quillen fibre theorem for the order realizations of finite posets. -/
def homotopyEquiv (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Iic b))) :
    OfFinite α ≃ₕ OfFinite β := by
  let : Fintype (OrderCylinder f) := Fintype.ofFinite (OrderCylinder f)
  let : Fintype β := Fintype.ofFinite β
  let cylinderToTarget : OfFinite (OrderCylinder f) ≃ₕ OfFinite β :=
    homotopyEquivOfUpperSet (OrderCylinder.homotopyEquivTarget f)
  let start := ofFiniteCongr (OrderCylinder.noneRemovedOrderIso f)
  exact ((remaining_homotopyEquiv f hf ∅).some.symm.trans start.toHomotopyEquiv).trans
    cylinderToTarget

/-- Under the fibre hypothesis, asphericity agrees between the two finite posets. -/
theorem asphericalSpace_iff (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Iic b))) :
    AsphericalSpace (WithUpperSet α) ↔ AsphericalSpace (WithUpperSet β) := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  exact Realization.asphericalSpace_iff.symm.trans
    ((CWComplexes.asphericalSpace_iff_of_homotopyEquiv (homotopyEquiv f hf)).trans
      Realization.asphericalSpace_iff)

assert_standard_axioms homotopyEquiv
assert_standard_axioms asphericalSpace_iff

end FibreTheorem

end TopologyByExample.McCord.Realization

end

end _Consolidated_014
