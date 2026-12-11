/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullGroupCertRep

/-!
# Integral weights on finite actions of presented groups

A finite permutation action of a presented group admits a lift to an action on the
product of the finite set with `ℤ` if each generator is given a translation weight at
each point and all the relators have weight zero at every point. A word fixing a point
in the finite action and having nonzero translation weight there has infinite order.

This certifies witnesses arising from positive first Betti number of a finite cover of a
presentation complex. The certificate uses an integral cocycle and a closed path on which
it is nonzero. Verifying them uses only the relators and the permutation action.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

/-- An integral weight on each oriented generator edge in a finite permutation action.
The weight on a reversed edge is the negative of the weight on the corresponding edge. -/
structure CoverWeight where
  /-- The permutation action. -/
  rep : PermRep
  /-- The weight of the edge for generator `s` starting at `i` is entry `[s][i]`. -/
  weights : List (List ℤ)

namespace CoverWeight

variable (C : CoverWeight)

/-- The weight of a single step, with the reverse edge read from its other endpoint. -/
def step (l i : ℕ) : ℤ :=
  if l / 2 < C.rep.fwd.length then
    let row := C.weights.getD (l / 2) []
    if l % 2 = 0 then row.getD i 0 else -row.getD (C.rep.act l i) 0
  else 0

/-- The sum of the weights on a lifted word, read right to left as in `PermRep.trace`. -/
def wordWeight (C : CoverWeight) : List ℕ → ℕ → ℤ
  | [], _ => 0
  | l :: w, i => wordWeight C w i + C.step l (C.rep.trace w i)

/-- Each lifted relator has weight zero. -/
def check (P : Pres) : Bool :=
  P.rels.all fun r => (List.range C.rep.deg).all fun i => decide (C.wordWeight r i = 0)

variable {C} {P : Pres}

theorem step_inv (h : C.rep.check P = true) (l : ℕ) {i : ℕ} (hi : i < C.rep.deg) :
    C.step (inv l) (C.rep.act l i) = -C.step l i := by
  unfold step
  rw [inv_div_two, PermRep.act_inv_act h l hi]
  rcases Nat.mod_two_eq_zero_or_one l with he | ho
  · have hi' : inv l % 2 ≠ 0 := by unfold inv; omega
    split <;> simp_all
  · have hi' : inv l % 2 = 0 := by unfold inv; omega
    split <;> simp_all

/-- A letter acts on a point and adds its edge weight to the integer coordinate. -/
def equivOf (h : C.rep.check P = true) (l : ℕ) : Equiv.Perm (Fin C.rep.deg × ℤ) where
  toFun p := (C.rep.permOf h l p.1, p.2 + C.step l p.1.val)
  invFun p := (C.rep.permOf h (inv l) p.1, p.2 + C.step (inv l) p.1.val)
  left_inv p := by
    refine Prod.ext (Fin.ext (PermRep.act_inv_act h l p.1.isLt)) ?_
    change p.2 + C.step l p.1.val + C.step (inv l) (C.rep.act l p.1.val) = p.2
    rw [step_inv h l p.1.isLt]; simp
  right_inv p := by
    refine Prod.ext (Fin.ext ?_) ?_
    · simpa only [PermRep.permOf_apply, inv_inv] using PermRep.act_inv_act h (inv l) p.1.isLt
    · change p.2 + C.step (inv l) p.1.val + C.step l (C.rep.act (inv l) p.1.val) = p.2
      rw [show C.step l (C.rep.act (inv l) p.1.val) = -C.step (inv l) p.1.val by
        simpa only [inv_inv] using step_inv h (inv l) p.1.isLt]
      simp

theorem equivOf_inv (h : C.rep.check P = true) (l : ℕ) :
    (equivOf h l)⁻¹ = equivOf h (inv l) := Equiv.ext fun _ => rfl

theorem lift_letter (h : C.rep.check P = true) (l : ℕ) :
    FreeGroup.lift (fun s : Fin P.gens => equivOf h (2 * s.val)) (letter P.gens l) =
      equivOf h l := by
  obtain ⟨h1, -, -⟩ := PermRep.check_parts h
  unfold letter
  by_cases hl : l / 2 < P.gens
  · rcases Nat.mod_two_eq_zero_or_one l with he | ho
    · simp only [hl, he, dite_true, ite_true, FreeGroup.lift_apply_of]
      congr 1; omega
    · simp only [hl, ho, dite_true, one_ne_zero, ite_false, map_inv, FreeGroup.lift_apply_of,
        equivOf_inv]
      congr 1; unfold inv; omega
  · simp only [hl, dite_false, map_one]
    ext p : 1
    simp [equivOf, PermRep.permOf, PermRep.act, step, show ¬ l / 2 < C.rep.fwd.length by omega]

theorem lift_word (h : C.rep.check P = true) (w : List ℕ) (p : Fin C.rep.deg × ℤ) :
    let v := FreeGroup.lift (fun s : Fin P.gens => equivOf h (2 * s.val)) (evalWord P.gens w) p
    v.1.val = C.rep.trace w p.1.val ∧ v.2 = p.2 + C.wordWeight w p.1.val := by
  induction w with
  | nil => simp [PermRep.trace, wordWeight]
  | cons l w ih =>
    simp only [evalWord_cons, map_mul, Equiv.Perm.mul_apply, lift_letter h]
    change (C.rep.act l _ = C.rep.act l (C.rep.trace w p.1.val)) ∧
      (_ + C.step l _ = p.2 + (C.wordWeight w p.1.val + C.step l (C.rep.trace w p.1.val)))
    exact ⟨by rw [ih.1], by rw [ih.2, ih.1, add_assoc]⟩

/-- The permutation action on fibres with integral weights added to the second coordinate. -/
def hom (h : C.rep.check P = true) (hw : C.check P = true) :
    P.Group →* Equiv.Perm (Fin C.rep.deg × ℤ) :=
  PresentedGroup.toGroup (f := fun s : Fin P.gens => equivOf h (2 * s.val)) (by
    rintro _ ⟨r, hr, rfl⟩
    ext p : 1
    obtain ⟨h₁, h₂⟩ := lift_word h r p
    simp only [check, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hw
    exact Prod.ext (Fin.ext (h₁.trans ((PermRep.check_parts h).2.2.2 r hr _ p.1.isLt)))
      (by rw [h₂, hw r hr _ p.1.isLt, add_zero]; rfl))

theorem hom_elem (h : C.rep.check P = true) (hw : C.check P = true) (w : List ℕ)
    (p : Fin C.rep.deg × ℤ) :
    ((hom h hw (P.elem w)) p).1.val = C.rep.trace w p.1.val ∧
      ((hom h hw (P.elem w)) p).2 = p.2 + C.wordWeight w p.1.val :=
  lift_word h w p

/-- A closed lifted word of nonzero weight has infinite order in the presented group. -/
theorem not_isOfFinOrder (h : C.rep.check P = true) (hw : C.check P = true) {w : List ℕ}
    {i : ℕ} (hi : i < C.rep.deg) (hclose : C.rep.trace w i = i)
    (hn : C.wordWeight w i ≠ 0) : ¬ IsOfFinOrder (P.elem w) := by
  let j : Fin C.rep.deg := ⟨i, hi⟩
  let f := hom h hw
  let v := C.wordWeight w i
  have happly (z : ℤ) : f (P.elem w) (j, z) = (j, z + v) := by
    exact Prod.ext (Fin.ext ((hom_elem h hw w (j, z)).1.trans hclose))
      (hom_elem h hw w (j, z)).2
  have hp (n : ℕ) : (f (P.elem w) ^ n) (j, 0) = (j, (n : ℤ) * v) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', Equiv.Perm.mul_apply, ih, happly, Nat.cast_succ, add_mul, one_mul]
  intro hf
  obtain ⟨n, hn0, hpow⟩ := isOfFinOrder_iff_pow_eq_one.mp (f.isOfFinOrder hf)
  have he := congrArg Prod.snd (hp n)
  rw [hpow] at he
  simp only [Equiv.Perm.coe_one, id_eq] at he
  have : (n : ℤ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hn0)
  exact hn ((mul_eq_zero.mp he.symm).resolve_left this)

/-- A closed lifted word of nonzero weight certifies that the presented group is infinite. -/
theorem infinite (h : C.rep.check P = true) (hw : C.check P = true) {w : List ℕ}
    {i : ℕ} (hi : i < C.rep.deg) (hclose : C.rep.trace w i = i)
    (hn : C.wordWeight w i ≠ 0) : Infinite P.Group :=
  not_finite_iff_infinite.1
    fun _ => not_isOfFinOrder h hw hi hclose hn (isOfFinOrder_of_finite _)

/-- Check the permutation action, the lifted relators and a closed lifted word of
nonzero weight. -/
def checkInfinite (C : CoverWeight) (P : Pres) (i : ℕ) (w : List ℕ) : Bool :=
  C.rep.check P && C.check P && decide (i < C.rep.deg) &&
    decide (C.rep.trace w i = i) && decide (C.wordWeight w i ≠ 0)

/-- The finite certificate implies infinitude of the presented group. -/
theorem infinite_of_checkInfinite {i : ℕ} {w : List ℕ}
    (h : C.checkInfinite P i w = true) : Infinite P.Group := by
  simp only [checkInfinite, Bool.and_eq_true, decide_eq_true_eq] at h
  exact infinite h.1.1.1.1 h.1.1.1.2 h.1.1.2 h.1.2 h.2

end CoverWeight

namespace Examples

/-! ### Presentations from the finite-space reduction search

Each presentation comes from a finite-space sample. The identifier is the initial
segment of its recorded poset digest.
-/

/-- The presentation of sample `29eba37b`. -/
def sample29eba37b : Pres := ⟨2, [[2, 2, 2, 2, 0, 0], [3, 3, 3, 0, 0, 3, 0, 2, 2, 1]]⟩

/-- The group of sample `29eba37b` is infinite. -/
theorem sample29eba37b_infinite : Infinite sample29eba37b.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [1, 1], [1, 1]⟩, [[0, 0], [-1, 1]]⟩) (i := 0) (w := [1, 2])
    (by decide +kernel)

/-- The presentation of sample `5be7b4b2`. -/
def sample5be7b4b2 : Pres := ⟨2, [[3, 0, 2, 0, 2, 2, 1, 1], [3, 1, 1, 2, 1, 3, 1, 3]]⟩

/-- The group of sample `5be7b4b2` is infinite. -/
theorem sample5be7b4b2_infinite : Infinite sample5be7b4b2.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [1, 2], [1, 2]⟩, [[0, 0], [-1, 1]]⟩) (i := 0) (w := [2])
    (by decide +kernel)

/-- The presentation of sample `703c3ded`. -/
def sample703c3ded : Pres := ⟨2, [[0, 3, 0, 3, 3, 0, 3, 1, 3, 3, 3], [2, 0, 3, 3, 0]]⟩

/-- The group of sample `703c3ded` is infinite. -/
theorem sample703c3ded_infinite : Infinite sample703c3ded.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [24, 9], [24, 18]⟩, [[-1, 1, 0], [0, 0, 0]]⟩) (i := 0) (w := [0])
    (by decide +kernel)

/-- The presentation of sample `756f39e1`. -/
def sample756f39e1 : Pres := ⟨2, [[2, 1, 1, 1, 2], [3, 3, 1, 3, 1, 2, 2, 1, 1, 2, 0]]⟩

/-- The group of sample `756f39e1` is infinite. -/
theorem sample756f39e1_infinite : Infinite sample756f39e1.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [9, 24], [18, 24]⟩, [[0, 0, 0], [0, -1, 1]]⟩) (i := 0) (w := [0, 2, 0])
    (by decide +kernel)

/-- The presentation of sample `95fc0523`. -/
def sample95fc0523 : Pres := ⟨2, [[1, 1, 1, 2, 2, 2, 1], [3, 1, 1, 3, 3]]⟩

/-- The group of sample `95fc0523` is infinite. -/
theorem sample95fc0523_infinite : Infinite sample95fc0523.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [24, 9], [24, 18]⟩, [[0, -1, 1], [0, 0, 0]]⟩) (i := 0) (w := [2, 0, 2])
    (by decide +kernel)

/-- The presentation of sample `c1dac3dc`. -/
def samplec1dac3dc : Pres := ⟨2, [[2, 1, 1, 1, 1, 1, 1, 2], [0, 0, 0, 2, 2, 0]]⟩

/-- The group of sample `c1dac3dc` is infinite. -/
theorem samplec1dac3dc_infinite : Infinite samplec1dac3dc.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [1, 1], [1, 1]⟩, [[0, 0], [-1, 1]]⟩) (i := 0) (w := [1, 2])
    (by decide +kernel)

/-- The presentation of sample `d5d91854`. -/
def sampled5d91854 : Pres := ⟨2, [[2, 2, 2, 2, 0, 3, 3, 1], [3, 0, 0, 2, 0, 0]]⟩

/-- The group of sample `d5d91854` is infinite. -/
theorem sampled5d91854_infinite : Infinite sampled5d91854.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [2, 1], [2, 1]⟩, [[-1, 1], [0, 0]]⟩) (i := 0) (w := [0])
    (by decide +kernel)

/-- The presentation of sample `f2d984f8`. -/
def samplef2d984f8 : Pres := ⟨2, [[2, 0, 0, 3, 0, 0], [3, 0, 0, 0, 3, 1, 3, 1]]⟩

/-- The group of sample `f2d984f8` is infinite. -/
theorem samplef2d984f8_infinite : Infinite samplef2d984f8.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [24, 33], [24, 33]⟩, [[0, 0, 0], [0, -1, 1]]⟩) (i := 0) (w := [2, 2])
    (by decide +kernel)

end Examples

end TopologyByExample.GroupCert
