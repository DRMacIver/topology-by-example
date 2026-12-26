/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Set.Countable
public import Mathlib.Logic.Equiv.List
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Finset.Max

/-!
# A doubly transitive action built from involutions

A point consists of a root index and a list of letters. Each generator
interchanges two prescribed pairs of older points and otherwise adds its
letter to the front of the list, cancelling a matching letter. We admit
all lists, leaving unused vertices fixed by that generator. The moving
pairs can be prescribed arbitrarily far along the enumeration.

There is an optional family of fixed vertices. In this version, every
generator with index at most j fixes the vertex with list [j,j] at the
zeroth root. None of these vertices occurs in the free action on a
sufficiently late root.

A reduced word involving a new generator cannot take five old vertices
to five old vertices. Consider the first use of its largest letter. At
least one of the five vertices must then receive this letter. The new
vertex is too high to be exceptional for any of the remaining generators,
and reduction prevents the next step from cancelling its leading letter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.PairAction

/-- Vertices in the forest. -/
abbrev X := ℕ × List ℕ

/-- The root with index n. -/
def root (n : ℕ) : X := (n, [])

/-- Only letters strictly before n have been used. -/
def Low (n : ℕ) (x : X) := ∀ i ∈ x.2, i < n

/-- The root as well as all letters occurs before n. -/
def Old (n : ℕ) (x : X) := x.1 < n ∧ Low n x

/-- Every vertex occurs below some finite level. -/
theorem old_some (x : X) : ∃ n, Old n x := by
  obtain ⟨n, hn⟩ := ((finite_singleton x.1).union (List.finite_toSet x.2)).bddAbove
  exact ⟨n + 1, Nat.lt_succ_of_le (hn (.inl rfl)), fun i hi ↦
    Nat.lt_succ_of_le (hn (.inr hi))⟩

/-- Levels are nested. -/
theorem Low.mono {n m : ℕ} {x : X} (h : Low n x) (hn : n ≤ m) : Low m x :=
  fun i hi ↦ (h i hi).trans_le hn

/-- Old vertices remain old. -/
theorem Old.mono {n m : ℕ} {x : X} (h : Old n x) (hn : n ≤ m) : Old m x :=
  ⟨h.1.trans_le hn, h.2.mono hn⟩

/-- Conditions on a generator's four exceptional vertices. -/
structure Gate (i : ℕ) where
  /-- The first source. -/
  a : X
  /-- The second source. -/
  b : X
  /-- The first target. -/
  c : X
  /-- The second target. -/
  d : X
  /-- All four positions are distinct and old. -/
  valid : a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
    Old i a ∧ Old i b ∧ Old i c ∧ Old i d

/-- Schedule every disjoint pair swap after its four vertices are available. -/
theorem arrangement :
    ∃ gate : ∀ i, Option (Gate i), ∀ a b c d : X, a ≠ b → a ≠ c → a ≠ d →
      b ≠ c → b ≠ d → c ≠ d → ∃ i, ∃ g : Gate i,
        gate i = some g ∧ g.a = a ∧ g.b = b ∧ g.c = c ∧ g.d = d := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (X × X × X × X)
  let pick (i : ℕ) (q : X × X × X × X) : Option (Gate i) :=
    if h : q.1 ≠ q.2.1 ∧ q.1 ≠ q.2.2.1 ∧ q.1 ≠ q.2.2.2 ∧ q.2.1 ≠ q.2.2.1 ∧
        q.2.1 ≠ q.2.2.2 ∧ q.2.2.1 ≠ q.2.2.2 ∧ Old i q.1 ∧ Old i q.2.1 ∧
        Old i q.2.2.1 ∧ Old i q.2.2.2 then
      some ⟨q.1, q.2.1, q.2.2.1, q.2.2.2, h⟩
    else none
  refine ⟨fun i ↦ pick i (e i.unpair.1), fun a b c d hab hac had hbc hbd hcd ↦ ?_⟩
  obtain ⟨k, hk⟩ := he (a, b, c, d)
  obtain ⟨l, hl⟩ := old_some a
  obtain ⟨m, hm⟩ := old_some b
  obtain ⟨n, hn⟩ := old_some c
  obtain ⟨p, hp⟩ := old_some d
  let i := Nat.pair k (l + m + n + p)
  have hb : l + m + n + p ≤ i := Nat.right_le_pair _ _
  let g : Gate i := ⟨a, b, c, d, hab, hac, had, hbc, hbd, hcd, hl.mono (by omega),
    hm.mono (by omega), hn.mono (by omega), hp.mono (by omega)⟩
  refine ⟨i, g, ?_, rfl, rfl, rfl, rfl⟩
  have he' : e i.unpair.1 = (a, b, c, d) := by simp [i, hk]
  change pick i (e i.unpair.1) = some g
  rw [he']
  exact dite_eq_left g.valid

/-- The prescribed exceptional moves. -/
def gate := arrangement.choose

/-- The set of exceptional vertices of generator i. -/
def special (i : ℕ) : Finset X :=
  match gate i with
  | none => ∅
  | some g => {g.a, g.b, g.c, g.d}

/-- A generator has at most four exceptional vertices. -/
theorem card_special (i : ℕ) : (special i).card ≤ 4 := by
  unfold special
  split
  · simp
  · rename_i g _
    exact (Finset.card_insert_le _ _).trans (Nat.succ_le_succ
      ((Finset.card_insert_le _ _).trans (Nat.succ_le_succ (Finset.card_le_two))))

/-- Special vertices are old. -/
theorem special_old {i : ℕ} {x : X} (hx : x ∈ special i) : Old i x := by
  unfold special at hx
  split at hx
  · simp at hx
  · rename_i g _
    obtain ⟨-, -, -, -, -, -, ha, hb, hc, hd⟩ := g.valid
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact ha
    · exact hb
    · exact hc
    · exact hd

/-- Interchange the two pairs. -/
def exchange (i : ℕ) (x : X) :=
  match gate i with
  | none => x
  | some g =>
      if x = g.a then g.c else if x = g.c then g.a else
      if x = g.b then g.d else if x = g.d then g.b else x

private theorem exchange_special {i : ℕ} {x : X} (hx : x ∈ special i) :
    exchange i x ∈ special i ∧ exchange i (exchange i x) = x := by
  unfold special exchange at *
  cases hg : gate i with
  | none => simp [hg] at hx
  | some g =>
    rw [hg] at hx
    obtain ⟨hab, hac, had, hbc, hbd, hcd, -⟩ := g.valid
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl <;>
      simp [hab, hac, had, hbc, hbd, hcd, Ne.symm hab, Ne.symm hac, Ne.symm had,
        Ne.symm hbc, Ne.symm hbd, Ne.symm hcd]

/-- Prepend one letter. -/
def add (i : ℕ) (x : X) : X := (x.1, i :: x.2)

/-- Choose whether every finite family of generators is given a common
fixed vertex. -/
class Config where
  /-- Reserve the repeated-letter vertices. -/
  stationary : Bool

-- The two actions intentionally use different local configurations.
set_option linter.concreteInstances false

variable [c : Config]

/-- Vertices reserved for the optional fixed points. -/
def reserved (i : ℕ) (x : X) :=
  c.stationary = true ∧ ∃ j, i ≤ j ∧ x = (0, [j, j])

/-- True when this vertex can acquire letter i. -/
def free (i : ℕ) (x : X) := x ∉ special i ∧ x.2.head? ≠ some i ∧ ¬ reserved i x

open Classical in
/-- Apply the generator, cancelling exactly the edges that can be added. -/
def step (i : ℕ) (x : X) : X :=
  if x ∈ special i then exchange i x else
  if x.2.head? = some i then
    if free i (x.1, x.2.tail) then (x.1, x.2.tail) else x
  else if reserved i x then x else add i x

/-- The effect at a free vertex. -/
theorem step_free {i : ℕ} {x : X} (h : free i x) : step i x = add i x := by
  simp only [step, ite_eq_right h.1, ite_eq_right h.2.1, ite_eq_right h.2.2]

omit [Config] in
private theorem add_not_special (i : ℕ) (x : X) : add i x ∉ special i :=
  fun h ↦ lt_irrefl i ((special_old h).2 i (by simp [add]))

private theorem cancel {i : ℕ} {x : X} (h : free i x) : step i (add i x) = x := by
  rw [step, ite_eq_right (add_not_special i x)]
  simp [add, h]

/-- Each elementary move is its own inverse. -/
theorem involutive (i : ℕ) : Involutive (step i) := by
  intro x
  by_cases hx : x ∈ special i
  · obtain ⟨h, he⟩ := exchange_special hx
    simp only [step, ite_eq_left hx, ite_eq_left h, he]
  by_cases hc : x.2.head? = some i
  · have he : x = add i (x.1, x.2.tail) := by
      rcases x with ⟨a, _ | ⟨j, l⟩⟩
      · simp at hc
      · simp at hc
        simp [add, hc]
    by_cases h : free i (x.1, x.2.tail)
    · have hu : step i x = (x.1, x.2.tail) := by simp [step, hx, hc, h]
      rw [hu, step_free h]
      exact he.symm
    · have hu : step i x = x := by simp [step, hx, hc, h]
      rw [hu, hu]
  by_cases hr : reserved i x
  · have hu : step i x = x := by simp [step, hx, hc, hr]
    rw [hu, hu]
  rw [step_free ⟨hx, hc, hr⟩, cancel ⟨hx, hc, hr⟩]

/-- The elementary involution. -/
def gen (i : ℕ) : Equiv.Perm X := (involutive i).toPerm

/-- Generators preserve the filtration above their index. -/
theorem low_step {n i : ℕ} {x : X} (hi : i < n) (hx : Low n x) : Low n (step i x) := by
  by_cases hs : x ∈ special i
  · rw [step, ite_eq_left hs]
    exact (special_old (exchange_special hs).1).2.mono hi.le
  unfold step
  rw [ite_eq_right hs]
  split
  · split
    · exact fun j hj ↦ hx j (List.mem_of_mem_tail hj)
    · exact hx
  · split
    · exact hx
    · exact fun j hj ↦ (List.mem_cons.mp hj).elim (fun he ↦ he.symm ▸ hi) (hx j)

/-- Old vertices stay old. -/
theorem old_step {n i : ℕ} {x : X} (hi : i < n) (hx : Old n x) : Old n (step i x) := by
  refine ⟨?_, low_step hi hx.2⟩
  by_cases hs : x ∈ special i
  · rw [step, ite_eq_left hs]
    exact (special_old (exchange_special hs).1).1.trans hi
  simp only [step, ite_eq_right hs]
  split <;> simp [add, hx.1, apply_ite Prod.fst]

/-- Move two points to two disjoint targets. -/
theorem pair_moves (a b c d : X) (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    ∃ i, step i a = c ∧ step i b = d := by
  obtain ⟨i, g, hg, rfl, rfl, rfl, rfl⟩ :=
    arrangement.choose_spec a b c d hab hac had hbc hbd hcd
  change gate i = some g at hg
  refine ⟨i, ?_⟩
  simp [step, special, exchange, hg, Ne.symm hab, hbc]

/-- The action of a word, starting with its rightmost letter. -/
def run : List ℕ → Equiv.Perm X
  | [] => Equiv.refl _
  | i :: l => (run l).trans (gen i)

/-- Application of the last generator. -/
theorem run_cons (i : ℕ) (l : List ℕ) (x : X) :
    run (i :: l) x = step i (run l x) := rfl

/-- Concatenation acts by composition. -/
theorem run_append (l m : List ℕ) (x : X) : run (l ++ m) x = run l (run m x) := by
  induction l with
  | nil => rfl
  | cons i l ih => rw [List.cons_append, run_cons, ih, run_cons]

/-- A word without adjacent equal letters. -/
def Reduced : List ℕ → Prop
  | [] => True
  | i :: l => Reduced l ∧ l.head? ≠ some i

/-- A reduced representative always exists. -/
theorem reduce_word (w : List ℕ) : ∃ l, Reduced l ∧ run l = run w := by
  induction w with
  | nil => exact ⟨[], trivial, rfl⟩
  | cons i w ih =>
    obtain ⟨l, hl, he⟩ := ih
    by_cases hi : l.head? = some i
    · rcases l with _ | ⟨j, m⟩
      · simp at hi
      simp only [List.head?_cons, Option.some.injEq] at hi
      subst j
      refine ⟨m, hl.1, ?_⟩
      apply Equiv.ext
      intro x
      rw [run_cons, ← he, run_cons]
      exact (involutive i _).symm
    exact ⟨i :: l, ⟨hl, hi⟩, by rw [run, run, he]⟩

/-- The group of all permutations given by words. -/
abbrev G := range run

instance : Countable G := (countable_range run).to_subtype

/-- The empty word. -/
def unit : G := ⟨run [], mem_range_self _⟩

/-- Compose two actions. -/
def comp (g h : G) : G := ⟨h.val.trans g.val, by
  obtain ⟨l, hl⟩ := g.prop
  obtain ⟨m, hm⟩ := h.prop
  exact ⟨l ++ m, Equiv.ext fun x ↦ by rw [run_append, hl, hm]; rfl⟩⟩

private theorem reverse_run (w : List ℕ) (x : X) :
    run w.reverse (run w x) = x := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [List.reverse_cons, run_append, run_cons, run_cons]
    exact (congrArg (run w.reverse) (involutive i (run w x))).trans ih

/-- Reverse the word to undo the action. -/
def inv (g : G) : G := ⟨g.val.symm, by
  obtain ⟨l, hl⟩ := g.prop
  refine ⟨l.reverse, Equiv.ext fun x ↦ ?_⟩
  rw [← hl]
  have h := reverse_run l ((run l).symm x)
  rw [Equiv.apply_symm_apply] at h
  exact h⟩

/-- A reduced representative for each action. -/
theorem represented (g : G) : ∃ l, Reduced l ∧ run l = g.val := by
  obtain ⟨l, hl⟩ := g.prop
  rw [← hl]
  exact reduce_word l

/-- The action is doubly transitive. -/
theorem two_transitive {a b c d : X} (hab : a ≠ b) (hcd : c ≠ d) :
    ∃ g : G, g.val a = c ∧ g.val b = d := by
  obtain ⟨p, hp⟩ := (show ({a, b, c, d} : Set X).Finite by simp).exists_notMem
  obtain ⟨q, hq⟩ := (show ({a, b, c, d, p} : Set X).Finite by simp).exists_notMem
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hp hq
  obtain ⟨i, hi, hi'⟩ := pair_moves a b p q hab (Ne.symm hp.1) (Ne.symm hq.1)
    (Ne.symm hp.2.1) (Ne.symm hq.2.1) (Ne.symm hq.2.2.2.2)
  obtain ⟨j, hj, hj'⟩ := pair_moves p q c d (Ne.symm hq.2.2.2.2) hp.2.2.1 hp.2.2.2
    hq.2.2.1 hq.2.2.2.1 hcd
  exact ⟨⟨_, mem_range_self [j, i]⟩, (congrArg (step j) hi).trans hj,
    (congrArg (step j) hi').trans hj'⟩

/-- Words whose letters are below n. -/
def Before (n : ℕ) (l : List ℕ) := ∀ i ∈ l, i < n

/-- A word of old letters preserves the bound on the letters of a vertex. -/
theorem Before.low {n : ℕ} {l : List ℕ} (h : Before n l) {x : X} (hx : Low n x) :
    Low n (run l x) := by
  induction l with
  | nil => exact hx
  | cons i l ih =>
    exact low_step (h _ List.mem_cons_self) (ih fun _ hj ↦ h _ (List.mem_cons_of_mem _ hj))

/-- A word of old letters preserves old vertices. -/
theorem Before.old {n : ℕ} {l : List ℕ} (h : Before n l) {x : X} (hx : Old n x) :
    Old n (run l x) := by
  induction l with
  | nil => exact hx
  | cons i l ih =>
    exact old_step (h _ List.mem_cons_self) (ih fun _ hj ↦ h _ (List.mem_cons_of_mem _ hj))

/-- The action is free on any root beyond its letters. -/
theorem fresh_root {n : ℕ} {l : List ℕ} (hl : Reduced l) (h : Before n l) :
    run l (root n) = (n, l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [run_cons, ih hl.1 fun _ hj ↦ h _ (List.mem_cons_of_mem _ hj)]
    have hi := h i List.mem_cons_self
    refine step_free ⟨fun hs ↦ hi.not_ge (special_old hs).1.le, hl.2, ?_⟩
    rintro ⟨-, j, -, he⟩
    have he' : n = 0 := congrArg Prod.fst he
    omega

private theorem added_not_reserved {i : ℕ} {x : X} (h : free i x) (k : ℕ) :
    ¬ reserved k (add i x) := by
  rintro ⟨-, j, -, he⟩
  have hh : i :: x.2 = [j, j] := congrArg Prod.snd he
  obtain ⟨rfl, ht⟩ := List.cons.inj hh
  exact h.2.1 (by rw [ht]; rfl)

private theorem escape {k : ℕ} {s : Finset X} (hs : 4 < s.card)
    (hx : ∀ x ∈ s, Low k x) {l : List ℕ} (hl : Reduced l) (hk : k ∈ l)
    (hb : ∀ i ∈ l, i ≤ k) :
    ∃ x ∈ s, k ∈ (run l x).2 ∧ (run l x).2.head? = l.head? ∧
      ∀ j, ¬ reserved j (run l x) := by
  induction l with
  | nil => simp at hk
  | cons i l ih =>
    have hi := hb i List.mem_cons_self
    have hb' (j) (hj : j ∈ l) := hb j (List.mem_cons_of_mem _ hj)
    by_cases h : k ∈ l
    · obtain ⟨x, hxs, hmem, hh, ha⟩ := ih hl.1 h hb'
      have hf : free i (run l x) := by
        refine ⟨fun hspec ↦ ?_, fun he ↦ hl.2 (hh.symm.trans he), ha i⟩
        exact hi.not_gt ((special_old hspec).2 _ hmem)
      refine ⟨x, hxs, ?_⟩
      rw [run_cons, step_free hf]
      exact ⟨List.mem_cons_of_mem _ hmem, rfl, added_not_reserved hf⟩
    · have he := (List.mem_cons.mp hk).resolve_right h
      subst i
      have hlow : Before k l := fun j hj ↦ lt_of_le_of_ne (hb' j hj) (fun e ↦ h (e ▸ hj))
      have hex : ∃ x ∈ s, run l x ∉ special k := by
        by_contra! hf
        have hu : s.image (run l) ⊆ special k := Finset.image_subset_iff.mpr hf
        exact hs.not_ge (by
          simpa only [Finset.card_image_of_injective _ (run l).injective] using
            (Finset.card_le_card hu).trans (card_special k))
      obtain ⟨x, hxs, hx'⟩ := hex
      have hf : free k (run l x) := by
        refine ⟨hx', fun hc ↦ lt_irrefl k ((hlow.low (hx x hxs)) _ ?_), ?_⟩
        · exact List.mem_of_mem_head? (by rw [hc]; rfl)
        · rintro ⟨-, j, hj, he⟩
          exact hj.not_gt ((hlow.low (hx x hxs)) j (by rw [he]; simp))
      refine ⟨x, hxs, ?_⟩
      rw [run_cons, step_free hf]
      exact ⟨List.mem_cons_self, rfl, added_not_reserved hf⟩

/-- If five vertices and their images all have letters below n, a reduced
word taking the former to the latter also has every letter below n. -/
theorem before_of_five {n : ℕ} {s : Finset X} (hs : 4 < s.card)
    (hx : ∀ x ∈ s, Low n x) {l : List ℕ} (hl : Reduced l)
    (hy : ∀ x ∈ s, Low n (run l x)) : Before n l := by
  intro i hi
  let k := l.toFinset.max' ⟨i, List.mem_toFinset.mpr hi⟩
  have hk : k ∈ l := List.mem_toFinset.mp (Finset.max'_mem _ _)
  have hb (j) (hj : j ∈ l) : j ≤ k := Finset.le_max' _ _ (List.mem_toFinset.mpr hj)
  by_contra h
  have hn : n ≤ k := (not_lt.mp h).trans (hb _ hi)
  obtain ⟨x, hxs, he, -⟩ := escape hs (fun x hx' ↦ (hx x hx').mono hn) hl hk hb
  exact hn.not_gt (hy x hxs _ he)

omit [Config] in
/-- The letter bound for a finite family of vertices. -/
theorem old_bound (s : Finset X) : ∃ n, ∀ x ∈ s, Old n x := by
  choose r hr using old_some
  obtain ⟨n, hn⟩ := (s.finite_toSet.image r).bddAbove
  exact ⟨n, fun x h ↦ (hr x).mono (hn (Set.mem_image_of_mem r h))⟩

/-- A finite family of words can be read below some level. -/
theorem word_bound (s : Finset G) :
    ∃ n, ∀ g ∈ s, ∃ l, Reduced l ∧ run l = g.val ∧ Before n l := by
  classical
  choose w hw he using represented
  obtain ⟨n, hn⟩ := old_bound (s.image fun g ↦ (0, w g))
  exact ⟨n, fun g hg ↦ ⟨_, hw g, he g,
    (hn _ (Finset.mem_image.mpr ⟨g, hg, rfl⟩)).2⟩⟩

end TopologyByExample.PairAction
