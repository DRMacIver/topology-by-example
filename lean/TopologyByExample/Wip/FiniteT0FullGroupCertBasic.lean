/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import TopologyByExample.Wip.FiniteT0FullGroupCertWord

/-!
# Certificates from derivations: trivial, abelian, perfect, finite, isomorphic

Each certificate is a list of claims checked against a `Derivation` by a Boolean function, with a
soundness theorem:

* `trivialCheck`: every generator is trivial, so the group is trivial
  (`subsingleton_of_trivialCheck`);
* `abelianCheck`: every commutator of two generators is trivial, so the group is commutative
  (`mul_comm_of_abelianCheck`);
* `trivialCheck` for `Pres.withComm P` (the relators of `P` together with all commutators of
  generators): the group is perfect (`commutator_eq_top_of_trivialCheck_withComm`);
* `CosetTable.check`: a list of words closed under right multiplication by the generators,
  each product being identified with a listed word by a derivation (a coset diagram for the
  trivial subgroup, as produced by Todd–Coxeter coset enumeration or by a complete rewriting
  system; Lyndon–Schupp, *Combinatorial Group Theory*, Ch. III, §12), so the group is finite of
  order at most the number of words (`CosetTable.card_le`);
* `Tietze.check`: maps between the generators of two presentations, each sending relators to
  consequences of relators, whose composites fix the generators, so the groups are isomorphic
  (`Tietze.mulEquiv`; compare Tietze's theorem, Lyndon–Schupp, Ch. II, Proposition 2.1).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

open scoped commutatorElement

/-! ### Indexed checks -/

/-- `p i a` for consecutive indices `i` along a list. -/
def allIdx {α : Type*} (p : ℕ → α → Bool) : ℕ → List α → Bool
  | _, [] => true
  | i, a :: as => p i a && allIdx p (i + 1) as

theorem allIdx_spec {α : Type*} (p : ℕ → α → Bool) :
    ∀ (i : ℕ) (L : List α), allIdx p i L = true → ∀ (j : ℕ) (h : j < L.length),
      p (i + j) L[j] = true
  | _, [], _ => by simp
  | i, a :: as, h => by
    simp only [allIdx, Bool.and_eq_true] at h
    intro j hj
    cases j with
    | zero => simpa using h.1
    | succ j =>
      have := allIdx_spec p (i + 1) as h.2 j (by simpa using hj)
      simpa [Nat.add_assoc, Nat.add_comm 1 j] using this

namespace Pres

variable (P : Pres)

/-- A one-letter word is a generator, its inverse or (out of range) trivial. -/
theorem elem_letter (l : ℕ) :
    (∃ s : Fin P.gens, P.elem [l] = PresentedGroup.of s ∨
      P.elem [l] = (PresentedGroup.of s)⁻¹) ∨ P.elem [l] = 1 := by
  by_cases h : l / 2 < P.gens
  · left
    refine ⟨⟨l / 2, h⟩, ?_⟩
    rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · left
      have : l = 2 * (l / 2) := by omega
      rw [← elem_gen P h]
      exact congrArg (fun m => P.elem [m]) this
    · right
      have : l = 2 * (l / 2) + 1 := by omega
      rw [← elem_gen_inv P h]
      exact congrArg (fun m => P.elem [m]) this
  · right
    simp [elem, evalWord, letter, h]

/-- Induction over words, one letter at a time on the left. -/
theorem elem_induction {Q : P.Group → Prop} (h1 : Q 1)
    (hl : ∀ l w, Q (P.elem w) → Q (P.elem [l] * P.elem w)) (w : List ℕ) : Q (P.elem w) := by
  induction w with
  | nil => simpa using h1
  | cons l w ih => rw [elem_cons]; exact hl l w ih

/-- If every generator is trivial, so is every element. -/
theorem eq_one_of_gens (h : ∀ s : Fin P.gens, PresentedGroup.of (rels := P.relSet) s = 1)
    (g : P.Group) : g = 1 := by
  obtain ⟨w, rfl⟩ := P.elem_surjective g
  refine P.elem_induction (Q := fun x => x = 1) rfl (fun l w hw => ?_) w
  rcases P.elem_letter l with ⟨s, hs | hs⟩ | hs <;> simp [hs, hw, h]

end Pres

/-! ### Trivial groups -/

/-- Each generator `s` (in order) is proved trivial. -/
def trivialCheck (P : Pres) (D : Derivation) (cl : List (List Factor)) : Bool :=
  Nat.beq cl.length P.gens && allIdx (fun s fs => D.proves P [2 * s] fs) 0 cl

theorem mem_of_trivialCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (List Factor)} (h : trivialCheck P D cl = true) (s : Fin P.gens) :
    evalWord P.gens [2 * s.val] ∈ Subgroup.normalClosure P.relSet := by
  simp only [trivialCheck, Bool.and_eq_true, Nat.beq_eq] at h
  have := allIdx_spec _ 0 cl h.2 s.val (by omega)
  exact Derivation.mem_of_proves hD (by simpa using this)

theorem of_eq_one_of_trivialCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (List Factor)} (h : trivialCheck P D cl = true) (s : Fin P.gens) :
    PresentedGroup.of (rels := P.relSet) s = 1 := by
  simp only [trivialCheck, Bool.and_eq_true, Nat.beq_eq] at h
  have := allIdx_spec _ 0 cl h.2 s.val (by omega)
  rw [Pres.of_eq_elem]
  exact Derivation.elem_eq_one hD (by simpa using this)

theorem subsingleton_of_trivialCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (List Factor)} (h : trivialCheck P D cl = true) : Subsingleton P.Group :=
  ⟨fun a b => by
    rw [P.eq_one_of_gens (of_eq_one_of_trivialCheck hD h) a,
      P.eq_one_of_gens (of_eq_one_of_trivialCheck hD h) b]⟩

/-! ### Abelian groups -/

/-- The commutator word `a b a⁻¹ b⁻¹` of two generators. -/
def commWord (a b : ℕ) : List ℕ := [2 * a, 2 * b, 2 * a + 1, 2 * b + 1]

theorem Pres.elem_commWord (P : Pres) {a b : ℕ} (ha : a < P.gens) (hb : b < P.gens) :
    P.elem (commWord a b) =
      ⁅PresentedGroup.of (rels := P.relSet) ⟨a, ha⟩, PresentedGroup.of ⟨b, hb⟩⁆ := by
  rw [show commWord a b = [2 * a] ++ [2 * b] ++ [2 * a + 1] ++ [2 * b + 1] from rfl]
  simp only [Pres.elem_append, Pres.elem_gen P ha, Pres.elem_gen P hb, Pres.elem_gen_inv P ha,
    Pres.elem_gen_inv P hb]
  rfl

/-- Each claim `(a, b, fs)` proves the commutator of `a` and `b` trivial, and every pair `a < b`
of generators has a claim. -/
def abelianCheck (P : Pres) (D : Derivation) (cl : List (ℕ × ℕ × List Factor)) : Bool :=
  cl.all (fun c => D.proves P (commWord c.1 c.2.1) c.2.2) &&
    (List.range P.gens).all fun a => (List.range P.gens).all fun b =>
      Nat.ble b a || cl.any fun c => Nat.beq c.1 a && Nat.beq c.2.1 b

theorem commute_gens_of_abelianCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (ℕ × ℕ × List Factor)} (h : abelianCheck P D cl = true) (a b : Fin P.gens) :
    Commute (PresentedGroup.of (rels := P.relSet) a) (PresentedGroup.of b) := by
  simp only [abelianCheck, Bool.and_eq_true, List.all_eq_true, List.mem_range, Bool.or_eq_true,
    Nat.ble_eq, List.any_eq_true, Nat.beq_eq] at h
  have key : ∀ x y : Fin P.gens, x.val < y.val →
      Commute (PresentedGroup.of (rels := P.relSet) x) (PresentedGroup.of y) := by
    intro x y hxy
    obtain ⟨c, hc, hcx, hcy⟩ := (h.2 x x.isLt y y.isLt).resolve_left (by omega)
    have := Derivation.elem_eq_one hD (h.1 c hc)
    rw [hcx, hcy, Pres.elem_commWord P x.isLt y.isLt] at this
    exact commutatorElement_eq_one_iff_commute.1 this
  rcases lt_trichotomy a.val b.val with hab | hab | hab
  · exact key a b hab
  · rw [Fin.ext hab]
  · exact (key b a hab).symm

theorem mul_comm_of_abelianCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (ℕ × ℕ × List Factor)} (h : abelianCheck P D cl = true) (x y : P.Group) :
    x * y = y * x := by
  have hl : ∀ l m : ℕ, Commute (P.elem [l]) (P.elem [m]) := by
    intro l m
    rcases P.elem_letter l with ⟨s, hs | hs⟩ | hs <;>
      rcases P.elem_letter m with ⟨t, ht | ht⟩ | ht <;>
      simp only [hs, ht, Commute.one_left, Commute.one_right, Commute.inv_left_iff,
        Commute.inv_right_iff] <;>
      exact commute_gens_of_abelianCheck hD h s t
  have hw : ∀ l w, Commute (P.elem [l]) (P.elem w) := by
    intro l w
    refine P.elem_induction (Q := fun g => Commute (P.elem [l]) g) (Commute.one_right _)
      (fun m w hw => (hl l m).mul_right hw) w
  have hww : ∀ u w, Commute (P.elem u) (P.elem w) := by
    intro u w
    refine P.elem_induction (Q := fun g => Commute g (P.elem w)) (Commute.one_left _)
      (fun m u hu => (hw m w).mul_left hu) u
  obtain ⟨u, rfl⟩ := P.elem_surjective x
  obtain ⟨w, rfl⟩ := P.elem_surjective y
  exact hww u w

/-! ### Perfect groups -/

/-- The commutators of all pairs of generators. -/
def commWords (k : ℕ) : List (List ℕ) :=
  (List.range k).flatMap fun a => (List.range k).map fun b => commWord a b

/-- The presentation of the abelianisation: the relators together with all commutators. -/
def Pres.withComm (P : Pres) : Pres := ⟨P.gens, P.rels ++ commWords P.gens⟩

theorem commutator_eq_top_of_trivialCheck_withComm {P : Pres} {D : Derivation}
    (hD : D.check P.withComm = true) {cl : List (List Factor)}
    (h : trivialCheck P.withComm D cl = true) : commutator P.Group = ⊤ := by
  have hN : ((commutator P.Group).comap (PresentedGroup.mk P.relSet)).Normal :=
    Subgroup.Normal.comap inferInstance _
  have hle : Subgroup.normalClosure (G := FreeGroup (Fin P.gens)) P.withComm.relSet ≤
      (commutator P.Group).comap (PresentedGroup.mk P.relSet) := by
    refine Subgroup.normalClosure_le_normal (N := (commutator P.Group).comap _) ?_
    rintro x ⟨r, hr, rfl⟩
    simp only [Pres.withComm, List.mem_append] at hr
    change PresentedGroup.mk P.relSet (evalWord P.gens r) ∈ commutator P.Group
    rcases hr with hr | hr
    · rw [PresentedGroup.one_of_mem (rels := P.relSet) ⟨r, hr, rfl⟩]
      exact Subgroup.one_mem _
    · simp only [commWords, List.mem_flatMap, List.mem_range, List.mem_map] at hr
      obtain ⟨a, ha, b, hb, rfl⟩ := hr
      rw [show PresentedGroup.mk P.relSet (evalWord P.gens (commWord a b)) =
        P.elem (commWord a b) from rfl, P.elem_commWord ha hb]
      exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  rw [eq_top_iff]
  intro g _
  refine PresentedGroup.generated_by P.relSet _ (fun s => ?_) g
  have : evalWord P.gens [2 * s.val] ∈
      (commutator P.Group).comap (PresentedGroup.mk P.relSet) :=
    hle (mem_of_trivialCheck hD h s)
  rw [Subgroup.mem_comap] at this
  rwa [show PresentedGroup.mk P.relSet (evalWord P.gens [2 * s.val]) = PresentedGroup.of s from
    Pres.elem_gen P s.isLt] at this

/-! ### Finite groups: coset tables -/

/-- The union of the bits `1 <<< j` over a list. -/
def orMask (L : List ℕ) : ℕ := L.foldl (fun m j => m ||| (1 <<< j)) 0

theorem mem_of_testBit_orMask_aux :
    ∀ (L : List ℕ) (m j : ℕ), (L.foldl (fun m j => m ||| (1 <<< j)) m).testBit j = true →
      m.testBit j = true ∨ j ∈ L
  | [], _, _, h => Or.inl h
  | a :: L, m, j, h => by
    rcases mem_of_testBit_orMask_aux L _ j h with h | h
    · simp only [Nat.testBit_or, Bool.or_eq_true, Nat.one_shiftLeft, Nat.testBit_two_pow,
        decide_eq_true_eq] at h
      rcases h with h | rfl
      · exact Or.inl h
      · exact Or.inr List.mem_cons_self
    · exact Or.inr (List.mem_cons_of_mem _ h)

theorem mem_of_orMask {L : List ℕ} {n : ℕ} (h : orMask L = 2 ^ n - 1) {j : ℕ} (hj : j < n) :
    j ∈ L := by
  have : (orMask L).testBit j = true := by rw [h]; simpa using hj
  rcases mem_of_testBit_orMask_aux L 0 j this with h | h
  · simp at h
  · exact h

/-- A coset table for the trivial subgroup: words `reps` (the first empty) and for each word and
generator the index of the listed word equal to their product, with its derivation. -/
structure CosetTable where
  /-- The representative words. -/
  reps : List (List ℕ)
  /-- `edges[i][s] = (j, fs)`: `reps[i] * s = reps[j]`, proved by the factors `fs`. -/
  edges : List (List (ℕ × List Factor))

namespace CosetTable

/-- Check one row of the table. -/
def rowCheck (P : Pres) (D : Derivation) (reps : List (List ℕ)) (w : List ℕ)
    (row : List (ℕ × List Factor)) : Bool :=
  Nat.beq row.length P.gens && allIdx (fun s e => Nat.blt e.1 reps.length &&
    D.proves P (w ++ 2 * s :: invWord (reps.getD e.1 [])) e.2) 0 row

/-- Check the rows of the table. -/
def rowsCheck (P : Pres) (D : Derivation) (reps : List (List ℕ)) :
    List (List ℕ) → List (List (ℕ × List Factor)) → Bool
  | w :: ws, row :: rows => rowCheck P D reps w row && rowsCheck P D reps ws rows
  | _, _ => true

/-- The column of a generator. -/
def column (T : CosetTable) (s : ℕ) : List ℕ := T.edges.map fun row => (row.getD s (0, [])).1

/-- The table is valid: the first word is empty, every entry is proved, and every column is
surjective. -/
def check (P : Pres) (D : Derivation) (T : CosetTable) : Bool :=
  (T.reps.headD [0]).isEmpty && Nat.beq T.edges.length T.reps.length &&
    rowsCheck P D T.reps T.reps T.edges &&
    (List.range P.gens).all fun s => Nat.beq (orMask (T.column s)) (2 ^ T.reps.length - 1)

theorem rowsCheck_spec {P : Pres} {D : Derivation} (hD : D.check P = true)
    (reps : List (List ℕ)) :
    ∀ (ws : List (List ℕ)) (rows : List (List (ℕ × List Factor))),
      rowsCheck P D reps ws rows = true → ∀ i (hi : i < ws.length) (hr : i < rows.length)
        (s : ℕ), s < P.gens → ∃ j, j < reps.length ∧ (rows[i].getD s (0, [])).1 = j ∧
          P.elem ws[i] * P.elem [2 * s] = P.elem (reps.getD j [])
  | [], _, _ => by simp
  | _ :: _, [], _ => by simp
  | w :: ws, row :: rows, h => by
    simp only [rowsCheck, Bool.and_eq_true] at h
    intro i hi hr s hs
    cases i with
    | zero =>
      simp only [rowCheck, Bool.and_eq_true, Nat.beq_eq] at h
      have := allIdx_spec _ 0 row h.1.2 s (by omega)
      simp only [Bool.and_eq_true, Nat.blt_eq, Nat.zero_add] at this
      refine ⟨row[s].1, this.1, by simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem
        (show s < row.length by omega)], ?_⟩
      have e := Derivation.elem_eq_one hD this.2
      rw [show w ++ 2 * s :: invWord (reps.getD row[s].1 []) =
        (w ++ [2 * s]) ++ invWord (reps.getD row[s].1 []) by simp,
        Pres.elem_append, Pres.elem_invWord, mul_inv_eq_one, Pres.elem_append] at e
      simpa using e
    | succ i =>
      exact rowsCheck_spec hD reps ws rows h.2 i (by simpa using hi) (by simpa using hr) s hs

/-- The set of represented elements is closed under right multiplication by letters. -/
theorem closed {P : Pres} {D : Derivation} (hD : D.check P = true) {T : CosetTable}
    (hT : T.check P D = true) (i : ℕ) (hi : i < T.reps.length) (l : ℕ) :
    ∃ j < T.reps.length, P.elem (T.reps.getD i []) * P.elem [l] = P.elem (T.reps.getD j []) := by
  simp only [check, Bool.and_eq_true, List.isEmpty_iff, Nat.beq_eq, List.all_eq_true,
    List.mem_range] at hT
  obtain ⟨⟨⟨_, hlen⟩, hrows⟩, hcols⟩ := hT
  have hrow := rowsCheck_spec hD T.reps T.reps T.edges hrows
  have hrep : ∀ i (hi : i < T.reps.length), T.reps.getD i [] = T.reps[i] := by
    intro i hi; simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]
  rcases P.elem_letter l with ⟨s, hs | hs⟩ | hs
  · obtain ⟨j, hj, -, e⟩ := hrow i hi (by omega) s s.isLt
    refine ⟨j, hj, ?_⟩
    rw [hs, ← Pres.elem_gen P s.isLt, hrep i hi, e]
  · -- the column of `s` is surjective: find the row mapping to `i`
    have hm := mem_of_orMask (hcols s s.isLt) hi
    simp only [column, List.mem_map] at hm
    obtain ⟨row, hrow_mem, hrow_eq⟩ := hm
    obtain ⟨i', hi', rfl⟩ := List.getElem_of_mem hrow_mem
    obtain ⟨j, hj, hj_eq, e⟩ := hrow i' (by omega) hi' s s.isLt
    refine ⟨i', by omega, ?_⟩
    rw [hrow_eq] at hj_eq
    subst hj_eq
    rw [hs, ← Pres.elem_gen P s.isLt, hrep i' (by omega), ← e]
    simp [mul_assoc]
  · exact ⟨i, hi, by rw [hs, mul_one]⟩

/-- Every element of the group is represented. -/
theorem exists_rep {P : Pres} {D : Derivation} (hD : D.check P = true) {T : CosetTable}
    (hT : T.check P D = true) (g : P.Group) :
    ∃ i < T.reps.length, P.elem (T.reps.getD i []) = g := by
  have h0 : (T.reps.headD [0]).isEmpty = true := by
    simp only [check, Bool.and_eq_true] at hT; exact hT.1.1.1
  have hpos : 0 < T.reps.length := by
    cases h : T.reps with
    | nil => rw [h] at h0; simp at h0
    | cons _ _ => simp
  have hr0 : T.reps.getD 0 [] = [] := by
    cases h : T.reps with
    | nil => rfl
    | cons a _ => rw [h] at h0; simpa using h0
  have key : ∀ w i, i < T.reps.length →
      ∃ j < T.reps.length, P.elem (T.reps.getD i []) * P.elem w = P.elem (T.reps.getD j []) := by
    intro w
    induction w with
    | nil => intro i hi; exact ⟨i, hi, by simp⟩
    | cons l w ih =>
      intro i hi
      obtain ⟨j, hj, e⟩ := closed hD hT i hi l
      obtain ⟨m, hm, e'⟩ := ih j hj
      exact ⟨m, hm, by rw [Pres.elem_cons, ← mul_assoc, e, e']⟩
  obtain ⟨w, rfl⟩ := P.elem_surjective g
  obtain ⟨j, hj, e⟩ := key w 0 hpos
  exact ⟨j, hj, by rw [← e, hr0]; simp⟩

/-- Soundness: the group is finite, of order at most the number of words. -/
theorem card_le {P : Pres} {D : Derivation} (hD : D.check P = true) {T : CosetTable}
    (hT : T.check P D = true) : Finite P.Group ∧ Nat.card P.Group ≤ T.reps.length := by
  let f : Fin T.reps.length → P.Group := fun i => P.elem (T.reps.getD i [])
  have hf : Function.Surjective f := by
    intro g
    obtain ⟨i, hi, e⟩ := exists_rep hD hT g
    exact ⟨⟨i, hi⟩, e⟩
  exact ⟨Finite.of_surjective f hf, by simpa using Nat.card_le_card_of_surjective f hf⟩

end CosetTable

/-! ### Tietze isomorphisms -/

/-- Substitute words for the generators. -/
def subst (imgs : List (List ℕ)) (w : List ℕ) : List ℕ :=
  w.flatMap fun l =>
    bif Nat.blt (l / 2) imgs.length then
      (bif Nat.beq (l % 2) 0 then imgs.getD (l / 2) [] else invWord (imgs.getD (l / 2) []))
    else []

theorem lift_evalWord (P Q : Pres) (imgs : List (List ℕ)) (hlen : imgs.length = P.gens)
    (w : List ℕ) :
    FreeGroup.lift (fun s : Fin P.gens => Q.elem (imgs.getD s.val [])) (evalWord P.gens w) =
      Q.elem (subst imgs w) := by
  induction w with
  | nil => simp [subst]
  | cons l w ih =>
    rw [evalWord_cons, map_mul, ih, show subst imgs (l :: w) = subst imgs [l] ++ subst imgs w by
      simp [subst], Pres.elem_append]
    congr 1
    unfold letter subst
    by_cases h : l / 2 < P.gens
    · have h' : l / 2 < imgs.length := by omega
      rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
      · simp [h, h2, h', FreeGroup.lift_apply_of]
      · simp [h, h2, h', FreeGroup.lift_apply_of, Pres.elem_invWord]
    · have h' : ¬ l / 2 < imgs.length := by omega
      simp [h, h']

/-- The homomorphism determined by images of the generators of `P` as words of `Q`, given that
the images of the relators of `P` are trivial. -/
def homOfImgs (P Q : Pres) (imgs : List (List ℕ)) (hlen : imgs.length = P.gens)
    (hrel : ∀ r ∈ P.rels, Q.elem (subst imgs r) = 1) : P.Group →* Q.Group :=
  PresentedGroup.toGroup (f := fun s : Fin P.gens => Q.elem (imgs.getD s.val [])) (by
    rintro _ ⟨r, hr, rfl⟩
    rw [lift_evalWord P Q imgs hlen]
    exact hrel r hr)

theorem homOfImgs_elem (P Q : Pres) (imgs : List (List ℕ)) (hlen : imgs.length = P.gens)
    (hrel : ∀ r ∈ P.rels, Q.elem (subst imgs r) = 1) (w : List ℕ) :
    homOfImgs P Q imgs hlen hrel (P.elem w) = Q.elem (subst imgs w) := by
  rw [← lift_evalWord P Q imgs hlen]
  rfl

/-- Check that the images of the relators of `P` are trivial in `Q`. -/
def relsCheck (P Q : Pres) (DQ : Derivation) (imgs : List (List ℕ))
    (cl : List (List Factor)) : Bool :=
  Nat.beq imgs.length P.gens && Nat.beq cl.length P.rels.length &&
    (P.rels.zip cl).all fun rc => DQ.proves Q (subst imgs rc.1) rc.2

theorem relsCheck_spec {P Q : Pres} {DQ : Derivation} (hD : DQ.check Q = true)
    {imgs : List (List ℕ)} {cl : List (List Factor)} (h : relsCheck P Q DQ imgs cl = true) :
    imgs.length = P.gens ∧ ∀ r ∈ P.rels, Q.elem (subst imgs r) = 1 := by
  simp only [relsCheck, Bool.and_eq_true, Nat.beq_eq, List.all_eq_true] at h
  refine ⟨h.1.1, fun r hr => ?_⟩
  obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hr
  have := h.2 (P.rels[i], cl[i]'(by omega)) (List.mem_iff_getElem.2
    ⟨i, by simp; omega, by simp⟩)
  exact Derivation.elem_eq_one hD this

/-- Check that substituting `bwd` into the images `fwd` of the generators of `P` gives back the
generators, in `P`. -/
def backCheck (P : Pres) (DP : Derivation) (fwd bwd : List (List ℕ))
    (cl : List (List Factor)) : Bool :=
  Nat.beq cl.length P.gens &&
    allIdx (fun s fs => DP.proves P (subst bwd (fwd.getD s []) ++ [2 * s + 1]) fs) 0 cl

/-- A Tietze isomorphism certificate between presentations `P` and `Q`. -/
structure Tietze where
  /-- Images of the generators of `P`, as words of `Q`. -/
  fwd : List (List ℕ)
  /-- Images of the generators of `Q`, as words of `P`. -/
  bwd : List (List ℕ)
  /-- Derivations (in `Q`) of the images of the relators of `P`. -/
  fwdRels : List (List Factor)
  /-- Derivations (in `P`) of the images of the relators of `Q`. -/
  bwdRels : List (List Factor)
  /-- Derivations (in `P`) of `bwd (fwd s) = s`. -/
  fwdBack : List (List Factor)
  /-- Derivations (in `Q`) of `fwd (bwd s) = s`. -/
  bwdBack : List (List Factor)

namespace Tietze

/-- The Boolean check of a Tietze certificate. -/
def check (P Q : Pres) (DP DQ : Derivation) (T : Tietze) : Bool :=
  relsCheck P Q DQ T.fwd T.fwdRels && relsCheck Q P DP T.bwd T.bwdRels &&
    backCheck P DP T.fwd T.bwd T.fwdBack && backCheck Q DQ T.bwd T.fwd T.bwdBack

theorem back_spec {P : Pres} {DP : Derivation} (hD : DP.check P = true)
    {fwd bwd : List (List ℕ)} {cl : List (List Factor)} (h : backCheck P DP fwd bwd cl = true)
    (s : Fin P.gens) : P.elem (subst bwd (fwd.getD s.val [])) = PresentedGroup.of s := by
  simp only [backCheck, Bool.and_eq_true, Nat.beq_eq] at h
  have := allIdx_spec _ 0 cl h.2 s.val (by omega)
  simp only [Nat.zero_add] at this
  have e := Derivation.elem_eq_one hD this
  rw [Pres.elem_append, Pres.elem_gen_inv P s.isLt, mul_inv_eq_one] at e
  exact e

variable {P Q : Pres} {DP DQ : Derivation} {T : Tietze}

theorem check_parts (h : T.check P Q DP DQ = true) :
    relsCheck P Q DQ T.fwd T.fwdRels = true ∧ relsCheck Q P DP T.bwd T.bwdRels = true ∧
      backCheck P DP T.fwd T.bwd T.fwdBack = true ∧
      backCheck Q DQ T.bwd T.fwd T.bwdBack = true := by
  simpa only [check, Bool.and_eq_true, and_assoc] using h

/-- The isomorphism given by a valid Tietze certificate. -/
def mulEquiv (hP : DP.check P = true) (hQ : DQ.check Q = true) (h : T.check P Q DP DQ = true) :
    P.Group ≃* Q.Group :=
  have hf := relsCheck_spec hQ (check_parts h).1
  have hb := relsCheck_spec hP (check_parts h).2.1
  MonoidHom.toMulEquiv (homOfImgs P Q T.fwd hf.1 hf.2) (homOfImgs Q P T.bwd hb.1 hb.2)
    (PresentedGroup.ext fun s => by
      simp only [MonoidHom.comp_apply, MonoidHom.id_apply]
      rw [Pres.of_eq_elem, homOfImgs_elem, ← lift_evalWord P Q T.fwd hf.1]
      simp only [evalWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
        letter_two_mul s.isLt, FreeGroup.lift_apply_of]
      rw [homOfImgs_elem, back_spec hP (check_parts h).2.2.1 s, Pres.of_eq_elem])
    (PresentedGroup.ext fun s => by
      simp only [MonoidHom.comp_apply, MonoidHom.id_apply]
      rw [Pres.of_eq_elem, homOfImgs_elem, ← lift_evalWord Q P T.bwd hb.1]
      simp only [evalWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
        letter_two_mul s.isLt, FreeGroup.lift_apply_of]
      rw [homOfImgs_elem, back_spec hQ (check_parts h).2.2.2 s, Pres.of_eq_elem])

theorem mulEquiv_elem (hP : DP.check P = true) (hQ : DQ.check Q = true)
    (h : T.check P Q DP DQ = true) (w : List ℕ) :
    mulEquiv hP hQ h (P.elem w) = Q.elem (subst T.fwd w) :=
  homOfImgs_elem P Q T.fwd (relsCheck_spec hQ (check_parts h).1).1
    (relsCheck_spec hQ (check_parts h).1).2 w

end Tietze

end TopologyByExample.GroupCert
