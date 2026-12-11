/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.PresentedGroup

/-!
# Words, presentations and derivations for kernel-checked group certificates

Words in the free group on `Fin k` are encoded as lists of natural numbers: the letter `2 * s`
stands for the generator `s` and `2 * s + 1` for its inverse. A finite presentation `Pres` is a
number of generators together with a list of relator words, and `Pres.Group` is Mathlib's
`PresentedGroup` on the corresponding set of relators.

The words trivial in the presented group (the consequences of the relators) are those in the
normal closure of the relators (Lyndon–Schupp, *Combinatorial Group Theory*, Ch. II, §1), that
is, those freely equal to a product of conjugates of relators and their inverses. A
`Derivation` records such products in a reusable form: a table of words, beginning with the
relators, each later word (a *lemma*) being freely equal to a product of conjugates of earlier
words of the table and their inverses. Free equality is tested by pushing letters onto a stack and
cancelling adjacent inverse letters (`push`); only the soundness direction is needed, so no
normal-form theorem for free reduction is used. The checker `Derivation.check` is a Boolean
function suitable for `decide +kernel`, and `Derivation.elem_eq_one` is its soundness theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

/-! ### Boolean comparisons -/

theorem blt_false {a b : ℕ} (h : ¬ a < b) : Nat.blt a b = false := by
  cases h' : Nat.blt a b
  · rfl
  · simp only [Nat.blt_eq] at h'; omega

theorem blt_true {a b : ℕ} (h : a < b) : Nat.blt a b = true := by simpa [Nat.blt_eq] using h

theorem beq_false {a b : ℕ} (h : a ≠ b) : Nat.beq a b = false := by
  cases h' : Nat.beq a b
  · rfl
  · simp only [Nat.beq_eq] at h'; omega

theorem beq_true {a b : ℕ} (h : a = b) : Nat.beq a b = true := by simpa [Nat.beq_eq] using h

/-! ### Letters and words -/

/-- The inverse of a letter: `2 * s` and `2 * s + 1` are exchanged. -/
def inv (l : ℕ) : ℕ := l + 1 - 2 * (l % 2)

theorem inv_div_two (l : ℕ) : inv l / 2 = l / 2 := by unfold inv; omega

theorem inv_inv (l : ℕ) : inv (inv l) = l := by unfold inv; omega

/-- The element of the free group on `Fin k` named by a letter (`1` for letters out of range). -/
def letter (k l : ℕ) : FreeGroup (Fin k) :=
  if h : l / 2 < k then
    if l % 2 = 0 then FreeGroup.of ⟨l / 2, h⟩ else (FreeGroup.of ⟨l / 2, h⟩)⁻¹
  else 1

theorem letter_inv (k l : ℕ) : letter k (inv l) = (letter k l)⁻¹ := by
  unfold letter
  rw [inv_div_two]
  by_cases h : l / 2 < k
  · rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · have : inv l % 2 = 1 := by unfold inv; omega
      simp [h, h2, this]
    · have : inv l % 2 = 0 := by unfold inv; omega
      simp [h, h2, this]
  · simp [h]

theorem letter_two_mul {k s : ℕ} (hs : s < k) : letter k (2 * s) = FreeGroup.of ⟨s, hs⟩ := by
  unfold letter
  have h1 : 2 * s / 2 = s := by omega
  simp only [h1, hs, dite_true]
  simp

/-- The element of the free group named by a word. -/
def evalWord (k : ℕ) (w : List ℕ) : FreeGroup (Fin k) := (w.map (letter k)).prod

@[simp] theorem evalWord_nil (k : ℕ) : evalWord k [] = 1 := rfl

@[simp] theorem evalWord_cons (k l : ℕ) (w : List ℕ) :
    evalWord k (l :: w) = letter k l * evalWord k w := by
  simp [evalWord]

@[simp] theorem evalWord_append (k : ℕ) (u v : List ℕ) :
    evalWord k (u ++ v) = evalWord k u * evalWord k v := by
  simp [evalWord]

/-- The inverse of a word. -/
def invWord (w : List ℕ) : List ℕ := (w.map inv).reverse

@[simp] theorem evalWord_invWord (k : ℕ) (w : List ℕ) :
    evalWord k (invWord w) = (evalWord k w)⁻¹ := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [invWord, List.map_cons, List.reverse_cons, evalWord_append] at ih ⊢
    rw [ih]
    simp [letter_inv]

/-- The word `w` repeated `n` times. -/
def powWord (w : List ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => w ++ powWord w n

@[simp] theorem evalWord_powWord (k : ℕ) (w : List ℕ) (n : ℕ) :
    evalWord k (powWord w n) = evalWord k w ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [powWord, ih, pow_succ', ]

/-- Equality of words, as a Boolean. -/
def wordBeq : List ℕ → List ℕ → Bool
  | [], [] => true
  | a :: u, b :: v => Nat.beq a b && wordBeq u v
  | _, _ => false

theorem eq_of_wordBeq : ∀ {u v : List ℕ}, wordBeq u v = true → u = v
  | [], [], _ => rfl
  | a :: u, b :: v, h => by
    simp only [wordBeq, Bool.and_eq_true, Nat.beq_eq] at h
    rw [h.1, eq_of_wordBeq h.2]
  | [], _ :: _, h => by simp [wordBeq] at h
  | _ :: _, [], h => by simp [wordBeq] at h

/-! ### Free reduction on a stack -/

/-- Push a letter onto a stack (the stack holds a word in reverse), cancelling against the top. -/
def push (s : List ℕ) (l : ℕ) : List ℕ :=
  match s with
  | [] => [l]
  | a :: t => bif Nat.beq (inv a) l then t else l :: a :: t

/-- The element represented by a stack. -/
def evalStack (k : ℕ) (s : List ℕ) : FreeGroup (Fin k) := evalWord k s.reverse

@[simp] theorem evalStack_nil (k : ℕ) : evalStack k [] = 1 := rfl

theorem evalStack_cons (k a : ℕ) (t : List ℕ) :
    evalStack k (a :: t) = evalStack k t * letter k a := by
  simp [evalStack]

theorem evalStack_push (k : ℕ) (s : List ℕ) (l : ℕ) :
    evalStack k (push s l) = evalStack k s * letter k l := by
  cases s with
  | nil => simp [push, evalStack]
  | cons a t =>
    simp only [push]
    cases h : Nat.beq (inv a) l
    · simp [evalStack_cons]
    · simp only [Nat.beq_eq] at h
      subst h
      simp [evalStack_cons, letter_inv, mul_assoc]

/-- Push every letter of a word. -/
def pushWord (s w : List ℕ) : List ℕ := w.foldl push s

theorem evalStack_pushWord (k : ℕ) (s w : List ℕ) :
    evalStack k (pushWord s w) = evalStack k s * evalWord k w := by
  induction w generalizing s with
  | nil => simp [pushWord]
  | cons a w ih =>
    simp only [pushWord, List.foldl_cons] at ih ⊢
    rw [ih, evalStack_push]
    simp [mul_assoc]

/-- Push the inverse of a word. -/
def pushInvWord (s w : List ℕ) : List ℕ := w.foldr (fun l t => push t (inv l)) s

theorem evalStack_pushInvWord (k : ℕ) (s w : List ℕ) :
    evalStack k (pushInvWord s w) = evalStack k s * (evalWord k w)⁻¹ := by
  induction w with
  | nil => simp [pushInvWord]
  | cons a w ih =>
    simp only [pushInvWord, List.foldr_cons] at ih ⊢
    rw [evalStack_push, ih, letter_inv]
    simp [mul_assoc]

/-! ### Products of conjugates -/

/-- A factor `conj * look src ^ (±1) * conj⁻¹` of a product of conjugates. -/
structure Factor where
  /-- The conjugating word. -/
  conj : List ℕ
  /-- The index of the conjugated word in the table. -/
  src : ℕ
  /-- Whether the conjugated word is inverted. -/
  neg : Bool

/-- Push a factor onto a stack. -/
def pushFactor (look : ℕ → List ℕ) (s : List ℕ) (f : Factor) : List ℕ :=
  pushInvWord
    (bif f.neg then pushInvWord (pushWord s f.conj) (look f.src)
      else pushWord (pushWord s f.conj) (look f.src)) f.conj

/-- The value of a factor in the free group. -/
def factorValue (k : ℕ) (look : ℕ → List ℕ) (f : Factor) : FreeGroup (Fin k) :=
  evalWord k f.conj * (if f.neg then (evalWord k (look f.src))⁻¹ else evalWord k (look f.src)) *
    (evalWord k f.conj)⁻¹

theorem evalStack_pushFactor (k : ℕ) (look : ℕ → List ℕ) (s : List ℕ) (f : Factor) :
    evalStack k (pushFactor look s f) = evalStack k s * factorValue k look f := by
  unfold pushFactor factorValue
  cases f.neg <;>
    simp [evalStack_pushInvWord, evalStack_pushWord, mul_assoc]

theorem factorValue_mem (k : ℕ) (look : ℕ → List ℕ) (N : Subgroup (FreeGroup (Fin k)))
    [N.Normal] (f : Factor) (h : evalWord k (look f.src) ∈ N) : factorValue k look f ∈ N := by
  unfold factorValue
  refine ‹N.Normal›.conj_mem _ ?_ _
  split
  · exact N.inv_mem h
  · exact h

/-- All factors refer to table entries below `b`. -/
def srcBelow (b : ℕ) (fs : List Factor) : Bool := fs.all fun f => Nat.blt f.src b

/-- `w` is freely equal to the product of the factors, all of which refer below `b`. -/
def derives (look : ℕ → List ℕ) (b : ℕ) (fs : List Factor) (w : List ℕ) : Bool :=
  srcBelow b fs && (pushInvWord (fs.foldl (pushFactor look) []) w).isEmpty

theorem evalStack_foldl_pushFactor_mem (k : ℕ) (look : ℕ → List ℕ)
    (N : Subgroup (FreeGroup (Fin k))) [N.Normal] (fs : List Factor)
    (hfs : ∀ f ∈ fs, evalWord k (look f.src) ∈ N) :
    ∀ s : List ℕ, evalStack k s ∈ N → evalStack k (fs.foldl (pushFactor look) s) ∈ N := by
  induction fs with
  | nil => simp
  | cons f fs ih =>
    intro s hs
    simp only [List.foldl_cons]
    apply ih (fun g hg => hfs g (List.mem_cons_of_mem _ hg))
    rw [evalStack_pushFactor]
    exact N.mul_mem hs (factorValue_mem k look N f (hfs f List.mem_cons_self))

/-- Soundness of `derives`. -/
theorem mem_of_derives (k : ℕ) (look : ℕ → List ℕ) (N : Subgroup (FreeGroup (Fin k)))
    [N.Normal] {b : ℕ} {fs : List Factor} {w : List ℕ} (h : derives look b fs w = true)
    (hN : ∀ i < b, evalWord k (look i) ∈ N) : evalWord k w ∈ N := by
  simp only [derives, srcBelow, Bool.and_eq_true, List.all_eq_true, Nat.blt_eq,
    List.isEmpty_iff] at h
  obtain ⟨hb, he⟩ := h
  have hp := evalStack_foldl_pushFactor_mem k look N fs (fun f hf => hN _ (hb f hf)) []
    (by simp [N.one_mem])
  have := congrArg (evalStack k) he
  rw [evalStack_pushInvWord, evalStack_nil, mul_inv_eq_one] at this
  rwa [this] at hp

/-- Check that each lemma, from index `i` on, derives from earlier entries. -/
def checkFrom (look : ℕ → List ℕ) : ℕ → List (List Factor) → Bool
  | _, [] => true
  | i, fs :: rest => derives look i fs (look i) && checkFrom look (i + 1) rest

theorem mem_of_checkFrom (k : ℕ) (look : ℕ → List ℕ) (N : Subgroup (FreeGroup (Fin k)))
    [N.Normal] : ∀ (i : ℕ) (L : List (List Factor)), checkFrom look i L = true →
      (∀ j < i, evalWord k (look j) ∈ N) → ∀ j < i + L.length, evalWord k (look j) ∈ N
  | i, [], _, hi => by simpa using hi
  | i, fs :: rest, h, hi => by
    simp only [checkFrom, Bool.and_eq_true] at h
    have hi' : ∀ j < i + 1, evalWord k (look j) ∈ N := by
      intro j hj
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · exact hi j hj
      · exact mem_of_derives k look N h.1 hi
    have := mem_of_checkFrom k look N (i + 1) rest h.2 hi'
    intro j hj
    exact this j (by simp at hj; omega)

/-- Check that the table starts with the given words, from index `i` on. -/
def matchFrom (look : ℕ → List ℕ) : ℕ → List (List ℕ) → Bool
  | _, [] => true
  | i, r :: rs => wordBeq (look i) r && matchFrom look (i + 1) rs

theorem look_eq_of_matchFrom (look : ℕ → List ℕ) :
    ∀ (i : ℕ) (rs : List (List ℕ)), matchFrom look i rs = true →
      ∀ j < rs.length, look (i + j) = rs.getD j []
  | _, [], _ => by simp
  | i, r :: rs, h => by
    simp only [matchFrom, Bool.and_eq_true] at h
    intro j hj
    cases j with
    | zero => simpa using eq_of_wordBeq h.1
    | succ j =>
      have := look_eq_of_matchFrom look (i + 1) rs h.2 j (by simpa using hj)
      simpa [Nat.add_assoc, Nat.add_comm 1 j] using this

/-! ### Presentations -/

/-- A finite presentation: a number of generators and a list of relator words. -/
structure Pres where
  /-- The number of generators. -/
  gens : ℕ
  /-- The relators. -/
  rels : List (List ℕ)

namespace Pres

/-- The set of relators, in the free group. -/
def relSet (P : Pres) : Set (FreeGroup (Fin P.gens)) :=
  {x | ∃ r ∈ P.rels, evalWord P.gens r = x}

/-- The group presented by `P`. -/
abbrev Group (P : Pres) : Type := PresentedGroup P.relSet

/-- The element of the presented group named by a word. -/
def elem (P : Pres) (w : List ℕ) : P.Group := PresentedGroup.mk P.relSet (evalWord P.gens w)

@[simp] theorem elem_nil (P : Pres) : P.elem [] = 1 := by simp [elem]

theorem elem_append (P : Pres) (u v : List ℕ) : P.elem (u ++ v) = P.elem u * P.elem v := by
  simp [elem]

theorem elem_cons (P : Pres) (l : ℕ) (w : List ℕ) :
    P.elem (l :: w) = P.elem [l] * P.elem w := by
  rw [← elem_append]; rfl

theorem elem_invWord (P : Pres) (w : List ℕ) : P.elem (invWord w) = (P.elem w)⁻¹ := by
  simp [elem]

theorem elem_powWord (P : Pres) (w : List ℕ) (n : ℕ) : P.elem (powWord w n) = P.elem w ^ n := by
  simp [elem]

theorem elem_gen (P : Pres) {s : ℕ} (hs : s < P.gens) :
    P.elem [2 * s] = PresentedGroup.of ⟨s, hs⟩ := by
  simp [elem, letter_two_mul hs, PresentedGroup.of]

theorem elem_gen_inv (P : Pres) {s : ℕ} (hs : s < P.gens) :
    P.elem [2 * s + 1] = (PresentedGroup.of ⟨s, hs⟩)⁻¹ := by
  have : (2 * s + 1) = inv (2 * s) := by unfold inv; omega
  rw [this, ← elem_gen P hs, ← elem_invWord]
  rfl

theorem of_eq_elem (P : Pres) (s : Fin P.gens) : PresentedGroup.of s = P.elem [2 * s.val] :=
  (elem_gen P s.isLt).symm

theorem elem_surjective (P : Pres) (g : P.Group) : ∃ w, P.elem w = g := by
  induction g using PresentedGroup.induction_on with
  | H z =>
    induction z using FreeGroup.induction_on with
    | one => exact ⟨[], by simp⟩
    | of s => exact ⟨[2 * s.val], by rw [elem_gen P s.isLt]; rfl⟩
    | inv_of s _ =>
      exact ⟨[2 * s.val + 1], by rw [elem_gen_inv P s.isLt]; rfl⟩
    | mul x y hx hy =>
      obtain ⟨u, hu⟩ := hx
      obtain ⟨v, hv⟩ := hy
      exact ⟨u ++ v, by rw [elem_append, hu, hv, map_mul]⟩

end Pres

/-! ### Derivations -/

/-- A derivation: a table of words split into chunks of sixteen (the relators first, then the
lemmas), and for each lemma the factors of which it is the product. -/
structure Derivation where
  /-- The table of words, in chunks of sixteen. -/
  table : List (List (List ℕ))
  /-- The factors of each lemma, in order. -/
  lemmas : List (List Factor)

namespace Derivation

/-- The `j`-th word of the table. -/
def look (D : Derivation) (j : ℕ) : List ℕ := (D.table.getD (j / 16) []).getD (j % 16) []

/-- The number of table entries available to claims. -/
def bound (P : Pres) (D : Derivation) : ℕ := P.rels.length + D.lemmas.length

/-- The derivation is valid for `P`: the table starts with the relators and every lemma
derives from earlier entries. -/
def check (P : Pres) (D : Derivation) : Bool :=
  matchFrom D.look 0 P.rels && checkFrom D.look P.rels.length D.lemmas

/-- `w` is the product of the given factors over the derivation's table. -/
def proves (P : Pres) (D : Derivation) (w : List ℕ) (fs : List Factor) : Bool :=
  derives D.look (D.bound P) fs w

theorem mem_of_check {P : Pres} {D : Derivation} (hD : D.check P = true) :
    ∀ j < D.bound P, evalWord P.gens (D.look j) ∈ Subgroup.normalClosure P.relSet := by
  simp only [check, Bool.and_eq_true] at hD
  have hrel : ∀ j < P.rels.length,
      evalWord P.gens (D.look j) ∈ Subgroup.normalClosure P.relSet := by
    intro j hj
    have := look_eq_of_matchFrom D.look 0 P.rels hD.1 j hj
    simp only [Nat.zero_add] at this
    apply Subgroup.subset_normalClosure
    refine ⟨P.rels.getD j [], ?_, by rw [this]⟩
    simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj]
  exact mem_of_checkFrom P.gens D.look _ _ _ hD.2 hrel

theorem mem_of_proves {P : Pres} {D : Derivation} (hD : D.check P = true) {w : List ℕ}
    {fs : List Factor} (h : D.proves P w fs = true) :
    evalWord P.gens w ∈ Subgroup.normalClosure P.relSet :=
  mem_of_derives P.gens D.look _ h (mem_of_check hD)

/-- Soundness: a proved word is trivial in the presented group. -/
theorem elem_eq_one {P : Pres} {D : Derivation} (hD : D.check P = true) {w : List ℕ}
    {fs : List Factor} (h : D.proves P w fs = true) : P.elem w = 1 :=
  PresentedGroup.mk_eq_one_iff.2 (mem_of_proves hD h)

theorem elem_eq_of_proves {P : Pres} {D : Derivation} (hD : D.check P = true)
    {u v : List ℕ} {fs : List Factor} (h : D.proves P (u ++ invWord v) fs = true) :
    P.elem u = P.elem v := by
  have := elem_eq_one hD h
  rwa [Pres.elem_append, Pres.elem_invWord, mul_inv_eq_one] at this

end Derivation

end TopologyByExample.GroupCert
