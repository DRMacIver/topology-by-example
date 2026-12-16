/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Bounding automorphism orbits by refining colours

Each round assigns a colour based on the old colour and the sum of colours
at comparable points. Any hash function is sound here. A collision can
only make a class too large for the certificate to succeed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code.Colour

/-- Read the colour at a given index. -/
def read (cs i : ℕ) : ℕ := Nat.mod (Nat.shiftRight cs (Nat.mul i 32)) 4294967296

/-- A table mapping residues of powers of two to candidate bit indices. -/
def positions : ℕ := (466 : ℕ).rec 0 fun i acc ↦
  Nat.lor acc (Nat.shiftLeft i (Nat.mul 9 (Nat.mod (Nat.pow 2 i) 467)))

/-- Isolate the lowest bit and try its table entry. Check the result before using it. -/
def pick (m : ℕ) : ℕ :=
  let b := Nat.xor m (Nat.land m (Nat.sub m 1))
  let i := Nat.mod (Nat.shiftRight positions (Nat.mul 9 (Nat.mod b 467))) 512
  bif Nat.beq (Nat.land m (Nat.pow 2 i)) 0 then m.log2 else i

theorem pick_bit {m : ℕ} (h : m ≠ 0) : m.testBit (pick m) = true := by
  suffices ∀ i : ℕ, m.testBit
      (bif Nat.beq (Nat.land m (Nat.pow 2 i)) 0 then m.log2 else i) = true from this _
  intro i
  cases e : Nat.beq (Nat.land m (Nat.pow 2 i)) 0 with
  | true => exact Nat.testBit_log2 h
  | false =>
    change m.testBit i = true
    by_contra! hf
    apply Bool.false_ne_true
    refine e.symm.trans (Nat.beq_eq.mpr ?_)
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    change (m &&& 2 ^ i).testBit j = (0 : ℕ).testBit j
    rw [Nat.testBit_land, Nat.testBit_two_pow, Nat.zero_testBit]
    by_cases eq : i = j
    · subst j; simp [hf]
    · simp [eq]

/-- Sum over the set bits. -/
def total (cs k : ℕ) : ℕ → ℕ :=
  k.rec (fun _ ↦ 0) fun _ ih m ↦ bif Nat.beq m 0 then 0 else
    Nat.add (read cs (pick m)) (ih (Nat.xor m (Nat.pow 2 (pick m))))

/-- Each point and the sum of its neighbours' colours contribute to the next colour. -/
def step (n cs i m : ℕ) : ℕ :=
  let a := Nat.add (read cs i) (Nat.mul 65537 (total cs n m))
  Nat.mod (Nat.add 1 (Nat.mul a a)) 4294967296

/-- Check one round using the order and its checked transpose. -/
def advance (c : Code) (ups : List ℕ) (cs ds : ℕ) : Bool :=
  allIdx (fun i r ↦ Nat.beq (read ds i) (step c.n cs i r)) (c.rows.zipWith Nat.lor ups) 0

/-- For each colour, check membership in a proposed pair of labels. -/
def pairs (c : Code) (cs modulus table : ℕ) : Bool :=
  allIdx (fun i _ ↦
    let t := Nat.shiftRight table (Nat.mul 20 (Nat.mod (read cs i) modulus))
    Nat.beq (Nat.mod t 1024) i || Nat.beq (Nat.mod (Nat.shiftRight t 10) 1024) i) c.rows 0

variable {c : Code} {ups : List ℕ} {cs ds : ℕ}

/-- A colour assignment fixed by every order automorphism. -/
def Stable (c : Code) (cs : ℕ) : Prop :=
  ∀ e : Equiv.Perm c.Space, PreservesOrder e → ∀ x, read cs (e x).val = read cs x.val

theorem start (c : Code) : Stable c 0 := by
  intro e _ x
  simp [read]

private theorem total_eq {s : Finset c.Space} {k m : ℕ} (hk : s.card ≤ k)
    (hs : ∀ i, m.testBit i = true ↔ ∃ x ∈ s, x.val = i) :
    total cs k m = ∑ x ∈ s, read cs x.val := by
  induction k generalizing s m with
  | zero =>
    have := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hk)
    subst s
    simp [total]
  | succ k ih =>
    change (bif Nat.beq m 0 then 0 else read cs (pick m) +
      total cs k (m ^^^ 2 ^ (pick m))) = _
    by_cases h : m = 0
    · have empty : s = ∅ := by
        apply Finset.eq_empty_of_forall_notMem
        intro x hx
        have := (hs x.val).mpr ⟨x, hx, rfl⟩
        simp [h] at this
      simp [empty, h]
    have ht := pick_bit h
    obtain ⟨x, hx, eq⟩ := (hs _).mp ht
    rw [Bool.eq_false_iff.mpr (mt Nat.beq_eq.mp h), Bool.cond_false,
      ← Finset.add_sum_erase _ _ hx, ← eq]
    congr 1
    apply ih
    · have := Finset.card_erase_add_one hx
      omega
    intro i
    by_cases e : x.val = i
    · subst i
      rw [Nat.testBit_xor, eq, ht]
      simp only [Nat.testBit_two_pow, decide_true, Bool.xor_self, Bool.false_eq_true, false_iff]
      rintro ⟨z, hz, he⟩
      exact (Finset.mem_erase.mp hz).1 (Space.ext (he.trans eq.symm))
    rw [Nat.testBit_xor, Nat.testBit_two_pow, decide_eq_false e, Bool.xor_false, hs]
    exact ⟨fun ⟨z, hz, he⟩ ↦ ⟨z, Finset.mem_erase.mpr
      ⟨fun ez ↦ e (ez ▸ he), hz⟩, he⟩,
      fun ⟨z, hz, he⟩ ↦ ⟨z, Finset.mem_of_mem_erase hz, he⟩⟩

private def neighbours (x : c.Space) := Finset.univ.filter fun y ↦ y ≤ x ∨ x ≤ y

private theorem sum_eq (hu : c.upsOK ups = true) (x : c.Space) :
    total cs c.n (c.row x.val ||| ups.getD x.val 0) =
      ∑ y ∈ neighbours x, read cs y.val := by
  apply total_eq
  · exact (Finset.card_le_univ _).trans (by simp [Fintype.card_congr (equivFin (c := c))])
  intro i
  rw [Nat.testBit_lor, Bool.or_eq_true, testBit_getD_of_upsOK hu]
  simp only [neighbours, Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · rintro (hi | ⟨hi, h⟩)
    · exact ⟨⟨i, c.lt_of_testBit_row hi⟩, Or.inl hi, rfl⟩
    · exact ⟨⟨i, hi⟩, Or.inr h, rfl⟩
  · rintro ⟨y, h, rfl⟩
    exact h.imp id (fun hxy ↦ ⟨y.lt, hxy⟩)

theorem Stable.next (h : Stable c cs) (hu : c.upsOK ups = true)
    (hd : advance c ups cs ds = true) : Stable c ds := by
  have eq (x : c.Space) :
      read ds x.val = step c.n cs x.val (c.row x.val ||| ups.getD x.val 0) := by
    have hx : x.val < ups.length := (length_of_upsOK hu).symm ▸ x.lt
    have lt : x.val < (c.rows.zipWith Nat.lor ups).length := by
      rw [List.length_zipWith]
      exact lt_min x.lt hx
    have val := allIdx_eq_true.mp hd x.val lt
    rw [Nat.zero_add, List.getElem_zipWith, Nat.beq_eq] at val
    rw [c.row_eq_getElem x.lt,
      List.getD_eq_getElem _ 0 hx]
    exact val
  intro e he x
  have sum : (∑ y ∈ neighbours (e x), read cs y.val) =
      ∑ y ∈ neighbours x, read cs y.val := by
    symm
    apply Finset.sum_equiv e
    · intro y
      simp only [neighbours, Finset.mem_filter, Finset.mem_univ, true_and]
      rw [he, he]
    · exact fun y _ ↦ (h e he y).symm
  rw [eq, eq]
  unfold step
  rw [sum_eq hu, sum_eq hu, sum, h e he x]

theorem Stable.commutes (h : Stable c cs) {modulus table : ℕ}
    (hp : pairs c cs modulus table = true) : OrderAutomorphismsCommute c.Space := by
  let index (x : c.Space) := Nat.shiftRight table (Nat.mul 20 (Nat.mod (read cs x.val) modulus))
  have two := (allIdx_points (P := fun x : c.Space ↦
    Nat.mod (index x) 1024 = x.val ∨ Nat.mod (Nat.shiftRight (index x) 10) 1024 = x.val)
    (fun _ ↦ by simp only [Bool.or_eq_true, Nat.beq_eq]; rfl)).mp hp
  have twice (e : Equiv.Perm c.Space) (he : PreservesOrder e) (x : c.Space) : e (e x) = x := by
    have hi (y) : index (e y) = index y := by simp only [index, h e he]
    have a := two x
    have b := two (e x)
    have d := two (e (e x))
    rw [hi] at b
    rw [hi, hi] at d
    by_cases hx : e x = x
    · rw [hx, hx]
    have h1 : (e x).val ≠ x.val := fun h ↦ hx (Space.ext h)
    have h2 : (e (e x)).val ≠ (e x).val := fun h ↦ hx (e.injective (Space.ext h))
    apply Space.ext
    rcases a with a | a <;> rcases b with b | b <;> rcases d with d | d <;>
      first | exact d.symm.trans a | exact (h1 (b.symm.trans a)).elim |
        exact (h2 (d.symm.trans b)).elim
  intro e f he hf x
  have eq := twice (f.trans e) (fun a b ↦ (he _ _).trans (hf a b)) (f x)
  change e (f (e (f (f x)))) = f x at eq
  rw [twice f hf] at eq
  exact e.injective (by rw [twice e he, eq])

assert_standard_axioms Stable.commutes

end TopologyByExample.FinitePoset.Code.Colour
