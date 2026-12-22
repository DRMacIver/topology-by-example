/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Runs
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.List

/-!
# Stages of a fusion

A stage is a tree which decides a sequence of tests, together with a level and, for each string,
nodes and values at this level. Each stage determines the nodes above the level which are kept for a
string. The next stage begins at a later level, with a smaller tree which has the same nodes up to
some level, and which decides further tests. The nodes and values with which it begins are those
which are kept in the previous stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomKept PointKept Encodable
open RandomGuess hiding Le

/-! ### Choices -/

section Pick

variable {β : Type*} [Primcodable β] {Q : β → Prop}

open Classical in
/-- The element with the smallest code which has a property, or `b` if there is none. -/
noncomputable def pick (Q : β → Prop) (b : β) : β :=
  if h : ∃ n : ℕ, ∃ o : β, encode o = n ∧ Q o then (Nat.find_spec h).choose else b

/-- The chosen element has the property. -/
theorem pick_spec (h : ∃ o, Q o) (b : β) : Q (pick Q b) := by
  classical
  have h' : ∃ n : ℕ, ∃ o : β, encode o = n ∧ Q o := h.imp' encode fun o ho ↦ ⟨o, rfl, ho⟩
  rw [pick, dite_eq_left h']
  exact (Nat.find_spec h').choose_spec.2

/-- If no element has the property, then the given element is chosen. -/
theorem pick_eq (h : ¬ ∃ o, Q o) (b : β) : pick Q b = b := by
  rw [pick, dite_eq_right]
  rintro ⟨-, o, -, ho⟩
  exact h ⟨o, ho⟩

/-- The description of the chosen element. -/
theorem pick_eq_iff {b o : β} : pick Q b = o ↔
    (Q o ∧ ∀ c, encode c < encode o → ¬ Q c) ∨ (o = b ∧ ∀ c, ¬ Q c) := by
  classical
  by_cases h : ∃ o, Q o
  · have h' : ∃ n : ℕ, ∃ o : β, encode o = n ∧ Q o := h.imp' encode fun o ho ↦ ⟨o, rfl, ho⟩
    have h1 : encode (pick Q b) = Nat.find h' := by
      rw [pick, dite_eq_left h']
      exact (Nat.find_spec h').choose_spec.1
    have h2 : ∀ c, encode c < encode (pick Q b) → ¬ Q c := fun c hc hQ ↦
      Nat.find_min h' (h1 ▸ hc) ⟨c, rfl, hQ⟩
    constructor
    · rintro rfl
      exact .inl ⟨pick_spec h b, h2⟩
    · rintro (⟨h3, h4⟩ | ⟨-, h3⟩)
      · exact encode_injective (le_antisymm (not_lt.mp fun h5 ↦ h2 _ h5 h3)
          (not_lt.mp fun h5 ↦ h4 _ h5 (pick_spec h b)))
      · exact (h.elim h3).elim
  · rw [pick_eq h]
    refine ⟨fun h2 ↦ .inr ⟨h2.symm, not_exists.mp h⟩, ?_⟩
    rintro (⟨h2, -⟩ | ⟨h2, -⟩)
    exacts [(h ⟨_, h2⟩).elim, h2.symm]

end Pick

/-! ### Stages -/

/-- A tree `S`, the tests which are decided by its nodes, a level `l`, for this level a length `lv₀`
of nodes and a length `ht₀` of strings, and nodes and values given for each string. -/
structure Stage where
  /-- The nodes of the tree. -/
  S : List ℕ → Prop
  /-- The tests which are decided by the nodes. -/
  dec : List ℕ → ℕ → Test → Prop
  /-- The first level. -/
  l : ℕ
  /-- The length of the nodes which are considered at the first level. -/
  lv₀ : ℕ
  /-- The length of the strings which are considered at the first level. -/
  ht₀ : ℕ
  /-- The nodes and values at the first level. -/
  St : Str → List ℕ → List (List ℕ) → Prop

/-- The strings in the first `n` tests which are decided by nodes of length at most `e` have length
at most `k`. -/
def ShortAt (dec : List ℕ → ℕ → Test → Prop) (n e k : ℕ) : Prop :=
  ∀ w : List ℕ, w.length ≤ e → ∀ m < n, ∀ t, dec w m t →
    (∀ s ∈ t.1, s.length ≤ k) ∧ ∀ q s v, (q, s, v) ∈ t.2 → s.length ≤ k

open Classical in
/-- The labels of the immediate successors of `u` in the tree `S`. If there are none we take the
label `0`. -/
noncomputable def lbls (S : List ℕ → Prop) (u : List ℕ) : Finset ℕ :=
  if ((Finset.range (labels u.length)).filter fun d ↦ S (app u d)).Nonempty then
    (Finset.range (labels u.length)).filter fun d ↦ S (app u d) else {0}

/-- The members of the set of labels. -/
theorem mem_lbls {S : List ℕ → Prop} {u : List ℕ} {d : ℕ} : d ∈ lbls S u ↔
    (d < labels u.length ∧ S (app u d)) ∨
      (d = 0 ∧ ¬ ∃ e, e < labels u.length ∧ S (app u e)) := by
  classical
  have h : ((Finset.range (labels u.length)).filter fun d ↦ S (app u d)).Nonempty ↔
      ∃ e, e < labels u.length ∧ S (app u e) := by simp [Finset.Nonempty]
  rw [lbls]
  split_ifs with h' <;> rw [h] at h'
  · simp [h']
  · simp only [Finset.mem_singleton, h', not_false_eq_true, and_true, iff_or_self]
    exact fun h1 ↦ (h' ⟨d, h1⟩).elim

/-- The sets of labels are not empty. -/
theorem lbls_nonempty (S : List ℕ → Prop) (u : List ℕ) : (lbls S u).Nonempty := by
  classical
  rw [lbls]
  split_ifs with h
  · exact h
  · exact Finset.singleton_nonempty 0

/-- The labels are possible labels. -/
theorem lt_of_mem_lbls {S : List ℕ → Prop} {u : List ℕ} {d : ℕ} (h : d ∈ lbls S u) :
    d < labels u.length := by
  rcases mem_lbls.mp h with h | ⟨rfl, -⟩
  · exact h.1
  · exact labels_pos _

/-- The labels depend only on the immediate successors. -/
theorem lbls_congr {S S' : List ℕ → Prop} {u : List ℕ} (h : ∀ d, S' (app u d) ↔ S (app u d)) :
    lbls S' u = lbls S u := by
  ext d
  simp only [mem_lbls, h]

attribute [irreducible] lbls

namespace Stage

variable (σ : Stage)

/-- The tests which are decided by a node. Outside the tree these are empty tests. -/
def rd (u : List ℕ) (m : ℕ) (t : Test) : Prop :=
  (σ.S u ∧ σ.dec u m t) ∨ (¬ σ.S u ∧ t = ([], []))

/-- The levels at which the tests for the level `i` are decided. -/
def lvs (i : ℕ) : Set ℕ := {e | σ.lv₀ ≤ e ∧ i ≤ e ∧ Decided σ.rd (bd i) e}

/-- The length of the nodes which are considered at the level `i`. -/
noncomputable def lv (i : ℕ) : ℕ := if i ≤ σ.l then σ.lv₀ else sInf (σ.lvs i)

/-- The bounds for the lengths of strings at the level `i`. -/
def hts (i : ℕ) : Set ℕ := {k | σ.ht₀ ≤ k ∧ bd i ≤ k ∧ ShortAt σ.rd (bd i) (σ.lv i) k}

/-- The length of the strings which are considered at the level `i`. -/
noncomputable def ht (i : ℕ) : ℕ := if i ≤ σ.l then σ.ht₀ else sInf (σ.hts i)

/-- The data for the choice of the nodes which are kept. -/
noncomputable def run (B : ℕ → ℕ → Finset ℕ → Prop) : Run where
  l := σ.l
  O := lbls σ.S
  dec := σ.rd
  lv := σ.lv
  ht := σ.ht
  St := σ.St
  cf i z u s := pick (IsNext B (lbls σ.S) σ.rd (σ.lv (i + 1)) i z u s) []

/-- The requirements for the tree of a stage and the tests which are decided by its nodes. -/
structure IsTree (κ E : ℕ) (σ : Stage) : Prop where
  down : ∀ {u d}, σ.S (app u d) → σ.S u
  next : ∀ {u}, σ.S u → ∃ d, σ.S (app u d)
  lt : ∀ {u d}, σ.S (app u d) → d < labels u.length
  mono : ∀ {u m t d}, σ.S (app u d) → σ.dec u m t → σ.dec (app u d) m t
  unique : ∀ {u m t t'}, σ.S u → σ.dec u m t → σ.dec u m t' → t = t'
  light : ∀ {u m t}, σ.S u → σ.dec u m t → weight {s | s ∈ t.1} ≤ κ * 2⁻¹ ^ m
  level : ∀ {u m t q s v}, σ.S u → σ.dec u m t → (q, s, v) ∈ t.2 → m ≤ q ∧ v < Num.P q
  width : ∀ {u m t}, σ.S u → σ.dec u m t → ∀ q ≥ E, ∀ w, (fib t q w).encard ≤ width E q
  total : ∀ m, ∃ e, ∀ u, σ.S u → e ≤ u.length → ∃ t, σ.dec u m t

/-- The requirements for a stage. -/
structure Ok (κ E : ℕ) (σ : Stage) : Prop extends IsTree κ E σ where
  one_le : 1 ≤ σ.l
  le_pow : κ ≤ 2 ^ σ.l
  gro_le : ∀ i ≥ σ.l, gro i ≤ Num.C i
  le_lv₀ : σ.l ≤ σ.lv₀
  decided : Decided σ.rd (bd σ.l) σ.lv₀
  bd_le : bd σ.l ≤ σ.ht₀
  short : ShortAt σ.rd (bd σ.l) σ.lv₀ σ.ht₀
  start : ∀ {z u s}, σ.St z u s → σ.S u ∧ Full u ∧ u.length = σ.l ∧ s.length = σ.l
  start_unique : ∀ {z u s s'}, σ.St z u s → σ.St z u s' → s = s'
  start_congr : ∀ {z z' : Str} {u s}, z <+: z' → σ.ht₀ ≤ z.length → (σ.St z u s ↔ σ.St z' u s)

variable {σ} {κ E i j : ℕ} {B : ℕ → ℕ → Finset ℕ → Prop} {u : List ℕ}

/-- The labels of a node in the tree. -/
theorem IsTree.mem_succs (h : σ.IsTree κ E) (hu : σ.S u) {d : ℕ} :
    d ∈ lbls σ.S u ↔ σ.S (app u d) := by
  obtain ⟨e, he⟩ := h.next hu
  exact mem_lbls.trans ⟨fun h' ↦ h'.elim And.right fun h' ↦ (h'.2 ⟨e, h.lt he, he⟩).elim,
    fun hd ↦ .inl ⟨h.lt hd, hd⟩⟩

/-- The tree reads the tests. -/
theorem IsTree.reads (h : σ.IsTree κ E) : ReadsT (lbls σ.S) σ.rd κ E where
  ne := lbls_nonempty σ.S
  mono {u m t d} ht hd := by
    rcases ht with ⟨hu, ht⟩ | ⟨hu, rfl⟩
    · have := (h.mem_succs hu).mp hd
      exact .inl ⟨this, h.mono this ht⟩
    · exact .inr ⟨fun h' ↦ hu (h.down h'), rfl⟩
  unique {u m t t'} ht ht' := by
    rcases ht with ⟨hu, ht⟩ | ⟨hu, rfl⟩ <;> rcases ht' with ⟨hu', ht'⟩ | ⟨hu', rfl⟩
    · exact h.unique hu ht ht'
    · exact (hu' hu).elim
    · exact (hu hu').elim
    · rfl
  light {u m t} ht := by
    rcases ht with ⟨hu, ht⟩ | ⟨hu, rfl⟩
    · exact h.light hu ht
    · simp [weight]
  level {u m t q s v} ht hq := by
    rcases ht with ⟨hu, ht⟩ | ⟨hu, rfl⟩
    · exact h.level hu ht hq
    · simp at hq
  width {u m t} ht q hq w := by
    rcases ht with ⟨hu, ht⟩ | ⟨hu, rfl⟩
    · exact h.width hu ht q hq w
    · simp [fib]
  total m := by
    obtain ⟨e, he⟩ := h.total m
    refine ⟨e, fun u hu ↦ ?_⟩
    by_cases hS : σ.S u
    · exact (he u hS hu).imp fun t ht ↦ .inl ⟨hS, ht⟩
    · exact ⟨_, .inr ⟨hS, rfl⟩⟩

private theorem exists_common {P : ℕ → ℕ → Prop} (hP : ∀ {m e e'}, P m e → e ≤ e' → P m e')
    (h : ∀ m, ∃ e, P m e) (n k : ℕ) : ∃ e ≥ k, ∀ m < n, P m e := by
  induction n with
  | zero => exact ⟨k, le_rfl, fun m hm ↦ absurd hm (Nat.not_lt_zero m)⟩
  | succ n ih =>
    obtain ⟨e, he, h1⟩ := ih
    obtain ⟨e', h2⟩ := h n
    refine ⟨max e e', he.trans (le_max_left _ _), fun m hm ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
    · exact hP (h1 m hm) (le_max_left _ _)
    · exact hP h2 (le_max_right _ _)

/-- Tests are decided at late levels. -/
theorem IsTree.lvs_nonempty (h : σ.IsTree κ E) (i : ℕ) : (σ.lvs i).Nonempty := by
  obtain ⟨e, he, h1⟩ := exists_common (P := fun m e ↦ ∀ u : List ℕ, e ≤ u.length → ∃ t, σ.rd u m t)
    (fun h he u hu ↦ h u (he.trans hu)) h.reads.total (bd i) (max σ.lv₀ i)
  exact ⟨e, (le_max_left _ _).trans he, (le_max_right _ _).trans he, fun u hu m hm ↦ h1 m hm u hu⟩

/-- The levels which are considered. -/
theorem Ok.lv_mem (h : σ.Ok κ E) (hi : σ.l ≤ i) : σ.lv i ∈ σ.lvs i := by
  rw [lv]
  split_ifs with hi'
  · obtain rfl : i = σ.l := le_antisymm hi' hi
    exact ⟨le_rfl, h.le_lv₀, h.decided⟩
  · exact Nat.sInf_mem (h.lvs_nonempty i)

/-- The levels increase. -/
theorem Ok.lv_mono (h : σ.Ok κ E) : Monotone σ.lv := fun i j hij ↦ by
  by_cases hj : j ≤ σ.l
  · rw [lv, lv, ite_eq_left hj, ite_eq_left (hij.trans hj)]
  have h1 := h.lv_mem (not_le.mp hj).le
  by_cases hi : i ≤ σ.l
  · rw [lv, ite_eq_left hi]
    exact h1.1
  · rw [lv, ite_eq_right hi]
    exact Nat.sInf_le ⟨h1.1, hij.trans h1.2.1, h1.2.2.mono (bd_mono hij) le_rfl⟩

private theorem ShortAt.mono {dec : List ℕ → ℕ → Test → Prop} {n n' e e' k k' : ℕ}
    (h : ShortAt dec n e k) (hn : n' ≤ n) (he : e' ≤ e) (hk : k ≤ k') : ShortAt dec n' e' k' :=
  fun w hw m hm t ht ↦ ⟨fun s hs ↦ ((h w (hw.trans he) m (hm.trans_le hn) t ht).1 s hs).trans hk,
    fun q s v hq ↦ ((h w (hw.trans he) m (hm.trans_le hn) t ht).2 q s v hq).trans hk⟩

/-- Nodes consist of possible labels. -/
theorem IsTree.full (h : σ.IsTree κ E) (hu : σ.S u) : Full u := by
  induction u using List.reverseRecOn with
  | nil => exact fun i d hd ↦ by simp at hd
  | append_singleton u d ih =>
    intro i e he
    have hd : σ.S (app u d) := hu
    rcases Nat.lt_or_ge i u.length with hi | hi
    · rw [List.getElem?_append_left hi] at he
      exact ih (h.down hd) i e he
    · have hlt := (List.getElem?_eq_some_iff.mp he).1
      rw [List.length_append, List.length_singleton] at hlt
      obtain rfl : i = u.length := by omega
      rw [List.getElem?_concat_length, Option.some.injEq] at he
      exact he ▸ h.lt hd

/-- The strings in finitely many tests at finitely many levels have bounded lengths. -/
theorem IsTree.exists_short (h : σ.IsTree κ E) (n e k₀ : ℕ) : ∃ k ≥ k₀, ShortAt σ.rd n e k := by
  classical
  have hfin : {u : List ℕ | σ.S u ∧ u.length ≤ e}.Finite := by
    refine ((Finset.range (e + 1)).finite_toSet.biUnion
      (t := fun n ↦ {u : List ℕ | Full u ∧ u.length = n}) fun n _ ↦ Set.encard_ne_top_iff.mp
        (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (encard_full_le n))).subset ?_
    rintro u ⟨hu, hl⟩
    exact Set.mem_biUnion (x := u.length) (Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega)))
      ⟨h.full hu, rfl⟩
  -- one test
  have h1 (u : List ℕ) (m : ℕ) : ∃ k, ∀ t, σ.rd u m t → (∀ s ∈ t.1, s.length ≤ k) ∧
      ∀ q s v, (q, s, v) ∈ t.2 → s.length ≤ k := by
    by_cases ht : ∃ t, σ.rd u m t
    · obtain ⟨t, ht⟩ := ht
      refine ⟨(t.1.map List.length).sum + (t.2.map fun p ↦ p.2.1.length).sum, fun t' ht' ↦ ?_⟩
      obtain rfl := h.reads.unique ht ht'
      exact ⟨fun s hs ↦ (List.single_le_sum (fun _ _ ↦ Nat.zero_le _) _
        (List.mem_map_of_mem hs)).trans (Nat.le_add_right _ _), fun q s v hq ↦
          (List.single_le_sum (fun _ _ ↦ Nat.zero_le _) _ (List.mem_map_of_mem
            (f := fun p : ℕ × Str × ℕ ↦ p.2.1.length) hq)).trans
            (Nat.le_add_left _ _)⟩
    · exact ⟨0, fun t h' ↦ (ht ⟨t, h'⟩).elim⟩
  choose f hf using h1
  refine ⟨k₀ + ∑ u ∈ hfin.toFinset, ∑ m ∈ Finset.range n, f u m, Nat.le_add_right _ _,
    fun w hw m hm t ht ↦ ?_⟩
  by_cases hS : σ.S w
  · have h2 : f w m ≤ k₀ + ∑ u ∈ hfin.toFinset, ∑ m ∈ Finset.range n, f u m := by
      refine le_trans ?_ (Nat.le_add_left _ _)
      refine (Finset.single_le_sum (f := fun m ↦ f w m) (fun _ _ ↦ Nat.zero_le _)
        (Finset.mem_range.mpr hm)).trans ?_
      exact Finset.single_le_sum (f := fun u ↦ ∑ m ∈ Finset.range n, f u m)
        (fun _ _ ↦ Nat.zero_le _) (hfin.mem_toFinset.mpr ⟨hS, hw⟩)
    exact ⟨fun s hs ↦ ((hf w m t ht).1 s hs).trans h2,
      fun q s v hq ↦ ((hf w m t ht).2 q s v hq).trans h2⟩
  · rcases ht with ⟨hS', -⟩ | ⟨-, rfl⟩
    · exact (hS hS').elim
    · simp

/-- The bounds for the lengths. -/
theorem Ok.ht_mem (h : σ.Ok κ E) (hi : σ.l ≤ i) : σ.ht i ∈ σ.hts i := by
  rw [ht]
  split_ifs with hi'
  · obtain rfl : i = σ.l := le_antisymm hi' hi
    exact ⟨le_rfl, h.bd_le, by rw [lv, ite_eq_left le_rfl]; exact h.short⟩
  · obtain ⟨k, hk, h1⟩ := h.exists_short (bd i) (σ.lv i) (max σ.ht₀ (bd i))
    exact Nat.sInf_mem (s := σ.hts i) ⟨k, (le_max_left _ _).trans hk, (le_max_right _ _).trans hk,
      h1⟩

/-- The bounds for the lengths increase. -/
theorem Ok.ht_mono (h : σ.Ok κ E) : Monotone σ.ht := fun i j hij ↦ by
  by_cases hj : j ≤ σ.l
  · rw [ht, ht, ite_eq_left hj, ite_eq_left (hij.trans hj)]
  have h1 := h.ht_mem (not_le.mp hj).le
  by_cases hi : i ≤ σ.l
  · rw [ht, ite_eq_left hi]
    exact h1.1
  · rw [ht, ite_eq_right hi]
    exact Nat.sInf_le ⟨h1.1, (bd_mono hij).trans h1.2.1,
      ShortAt.mono h1.2.2 (bd_mono hij) (h.lv_mono hij) le_rfl⟩

/-- **Stages give valid data.** -/
theorem Ok.valid (h : σ.Ok κ E) : (σ.run B).Valid B κ E where
  reads := h.reads
  one_le := h.one_le
  le_pow := h.le_pow
  gro_le := h.gro_le
  lab _ _ hd := lt_of_mem_lbls hd
  lv_mono := h.lv_mono
  le_lv i hi := (h.lv_mem hi).2.1
  decided i hi := (h.lv_mem hi).2.2
  ht_mono := h.ht_mono
  bd_le i hi := (h.ht_mem hi).2.1
  short i hi w hw := (h.ht_mem hi).2.2 w hw.le
  start hs := (h.start hs).2
  start_unique := h.start_unique
  start_congr hz hl := h.start_congr hz (by
    change σ.ht σ.l ≤ _ at hl
    rwa [ht, ite_eq_left le_rfl] at hl)
  next i _ z u s hc := pick_spec hc []
  next_nil i _ z u s hc := pick_eq hc []

/-- Kept nodes belong to the tree. -/
theorem Ok.mem_of_kept (h : σ.Ok κ E) {z : Str} {s : List (List ℕ)} (hk : (σ.run B).Kept z u s) :
    σ.S u := by
  induction hk with
  | start hs => exact (h.start hs).1
  | @next u s d v hk hd ih =>
    rcases h.valid.succ_cases (z := z) (s := s) (h.valid.kept_full hk).2.1 with hc | hc
    · exact (h.mem_succs ih).mp (hc.sub _ hd)
    · rw [hc] at hd
      exact absurd hd List.not_mem_nil

/-! ### The next stage -/

/-- The stage which begins at the level `L` with the tree `S'`, whose nodes decide further tests as
given by `D'`. -/
noncomputable def step (B : ℕ → ℕ → Finset ℕ → Prop) (σ : Stage) (S' : List ℕ → Prop)
    (D' : List ℕ → ℕ → Test → Prop) (L : ℕ) : Stage where
  S := S'
  dec w m t := (m < bd L ∧ σ.dec w m t) ∨
    (bd L ≤ m ∧ ∃ t₀ t₁, σ.dec w m t₀ ∧ D' w m t₁ ∧ t = (t₀.1 ++ t₁.1, t₀.2 ++ t₁.2))
  l := L
  lv₀ := σ.lv L
  ht₀ := σ.ht L
  St z u s := u.length = L ∧ (σ.run B).Kept z u s

/-- The nodes of the tree `S'` decide tests which are small for the rate `E'`. The tree is contained
in the tree of `σ` and has the same nodes up to the level `e`. -/
structure Extends (E' : ℕ) (σ : Stage) (S' : List ℕ → Prop) (D' : List ℕ → ℕ → Test → Prop)
    (e : ℕ) : Prop where
  sub : ∀ {u}, S' u → σ.S u
  low : ∀ {u}, σ.S u → u.length ≤ e → S' u
  down : ∀ {u d}, S' (app u d) → S' u
  next : ∀ {u}, S' u → ∃ d, S' (app u d)
  mono : ∀ {u m t d}, S' (app u d) → D' u m t → D' (app u d) m t
  unique : ∀ {u m t t'}, S' u → D' u m t → D' u m t' → t = t'
  small : ∀ {u m t}, S' u → D' u m t → Small E' m t
  total : ∀ m, ∃ e, ∀ u, S' u → e ≤ u.length → ∃ t, D' u m t

variable {S' : List ℕ → Prop} {D' : List ℕ → ℕ → Test → Prop} {E' L : ℕ}

/-- The tests at small places are not changed. -/
theorem Extends.rd_iff (h : Extends E' σ S' D' (σ.lv L)) {w : List ℕ} (hw : w.length ≤ σ.lv L)
    {m : ℕ} (hm : m < bd L) {t : Test} : (σ.step B S' D' L).rd w m t ↔ σ.rd w m t := by
  have h1 : (σ.step B S' D' L).S w ↔ σ.S w := ⟨h.sub, fun h' ↦ h.low h' hw⟩
  have h2 : (σ.step B S' D' L).dec w m t ↔ σ.dec w m t :=
    ⟨fun h' ↦ h'.elim And.right fun h' ↦ absurd hm (not_lt.mpr h'.1), fun h' ↦ .inl ⟨hm, h'⟩⟩
  rw [rd, rd, h1, h2]

/-- There is a rate for the tests of the next stage. -/
theorem exists_width (E E' : ℕ) : ∃ E'' ≥ max E E', ∀ q ≥ E'',
    MeasuredQSet.width E q + MeasuredQSet.width E' q ≤ MeasuredQSet.width E'' q :=
  ((narrow_width E).add (narrow_width E')).exists_le_width _

private theorem fib_append (t₀ t₁ : Test) (q : ℕ) (w : Str) :
    fib (t₀.1 ++ t₁.1, t₀.2 ++ t₁.2) q w = fib t₀ q w ∪ fib t₁ q w := by
  ext v
  simp only [fib, List.mem_append, Set.mem_union, Set.mem_ofPred_eq, or_and_right, exists_or]

/-- **The next stage.** -/
theorem Ok.step (h : σ.Ok κ E) (h' : Extends E' σ S' D' (σ.lv L)) (hL : σ.l ≤ L)
    (hκ : κ + 1 ≤ 2 ^ L) {E'' : ℕ} (hE : max E E' ≤ E'')
    (hw : ∀ q ≥ E'', MeasuredQSet.width E q + MeasuredQSet.width E' q ≤ MeasuredQSet.width E'' q) :
    (σ.step B S' D' L).Ok (κ + 1) E'' where
  down := h'.down
  next := h'.next
  lt hu := h.lt (h'.sub hu)
  mono {u m t d} hu ht := by
    rcases ht with ⟨hm, ht⟩ | ⟨hm, t₀, t₁, h0, h1, rfl⟩
    · exact .inl ⟨hm, h.mono (h'.sub hu) ht⟩
    · exact .inr ⟨hm, t₀, t₁, h.mono (h'.sub hu) h0, h'.mono hu h1, rfl⟩
  unique {u m t t'} hu ht ht' := by
    rcases ht with ⟨hm, ht⟩ | ⟨hm, t₀, t₁, h0, h1, rfl⟩ <;>
      rcases ht' with ⟨hm', ht'⟩ | ⟨hm', t₂, t₃, h2, h3, rfl⟩
    · exact h.unique (h'.sub hu) ht ht'
    · omega
    · omega
    · rw [h.unique (h'.sub hu) h0 h2, h'.unique hu h1 h3]
  light {u m t} hu ht := by
    have h3 : (κ : ENNReal) * 2⁻¹ ^ m + 1 * 2⁻¹ ^ m = ((κ + 1 : ℕ) : ENNReal) * 2⁻¹ ^ m := by
      push_cast
      ring
    rw [← h3, one_mul]
    rcases ht with ⟨hm, ht⟩ | ⟨hm, t₀, t₁, h0, h1, rfl⟩
    · exact (h.light (h'.sub hu) ht).trans (le_add_right le_rfl)
    · have h4 : {s | s ∈ t₀.1 ++ t₁.1} = {s | s ∈ t₀.1} ∪ {s | s ∈ t₁.1} := by
        ext s
        simp
      refine (le_of_eq (congrArg weight h4)).trans ((weight_union_le _ _).trans ?_)
      exact add_le_add (h.light (h'.sub hu) h0) (h'.small hu h1).weight
  level {u m t q s v} hu ht hq := by
    rcases ht with ⟨hm, ht⟩ | ⟨hm, t₀, t₁, h0, h1, rfl⟩
    · exact h.level (h'.sub hu) ht hq
    · rcases List.mem_append.mp hq with hq | hq
      · exact h.level (h'.sub hu) h0 hq
      · exact (h'.small hu h1).level _ _ _ hq
  width {u m t} hu ht q hq w := by
    have h1 := hw q hq
    have h2 := (le_max_left _ _).trans (hE.trans hq)
    have h3 := (le_max_right _ _).trans (hE.trans hq)
    rcases ht with ⟨hm, ht⟩ | ⟨hm, t₀, t₁, h4, h5, rfl⟩
    · exact (h.width (h'.sub hu) ht q h2 w).trans (Nat.cast_le.mpr (by omega))
    · rw [fib_append]
      refine (Set.encard_union_le _ _).trans ((add_le_add (h.width (h'.sub hu) h4 q h2 w)
        ((h'.small hu h5).width q h3 w)).trans ?_)
      exact_mod_cast h1
  total m := by
    obtain ⟨e, he⟩ := h.total m
    obtain ⟨e', he'⟩ := h'.total m
    refine ⟨max e e', fun u hu hl ↦ ?_⟩
    obtain ⟨t₀, h0⟩ := he u (h'.sub hu) ((le_max_left _ _).trans hl)
    obtain ⟨t₁, h1⟩ := he' u hu ((le_max_right _ _).trans hl)
    rcases Nat.lt_or_ge m (bd L) with hm | hm
    · exact ⟨t₀, .inl ⟨hm, h0⟩⟩
    · exact ⟨_, .inr ⟨hm, t₀, t₁, h0, h1, rfl⟩⟩
  one_le := h.one_le.trans hL
  le_pow := hκ
  gro_le i hi := h.gro_le i (hL.trans hi)
  le_lv₀ := (h.lv_mem hL).2.1
  decided u hu m hm := by
    change m < bd L at hm
    change σ.lv L ≤ u.length at hu
    obtain ⟨t, ht⟩ := (h.lv_mem hL).2.2 u hu m hm
    by_cases hS : S' u
    · rcases ht with ⟨-, ht⟩ | ⟨h2, -⟩
      · exact ⟨t, .inl ⟨hS, .inl ⟨hm, ht⟩⟩⟩
      · exact (h2 (h'.sub hS)).elim
    · exact ⟨_, .inr ⟨hS, rfl⟩⟩
  bd_le := (h.ht_mem hL).2.1
  short w hw m hm t ht := (h.ht_mem hL).2.2 w hw m hm t ((h'.rd_iff hw hm).mp ht)
  start {z u s} hs := by
    obtain ⟨hl, hk⟩ := hs
    obtain ⟨h1, h2, h3⟩ := h.valid.kept_full hk
    exact ⟨h'.low (h.mem_of_kept hk) (hl.trans_le (h.lv_mem hL).2.1), h1, hl, h3.trans hl⟩
  start_unique hs hs' := h.valid.kept_unique hs.2 hs'.2
  start_congr {z z' u s} hz hl := by
    refine and_congr_right fun hu ↦ h.valid.kept_congr hz (hL.trans_eq hu.symm) ?_
    rw [hu]
    exact hl

variable {a : ℕ → Bool} {s : List (List ℕ)}

/-- The kept nodes at the first level of the next stage. -/
theorem Ok.keptAt_step (h : (σ.step B S' D' L).Ok κ E) (hu : u.length = L) :
    ((σ.step B S' D' L).run B).KeptAt a u s ↔ (σ.run B).KeptAt a u s := by
  have h1 : ((σ.step B S' D' L).run B).ht u.length = (σ.run B).ht u.length := by
    change (σ.step B S' D' L).ht u.length = σ.ht u.length
    rw [ht, ite_eq_left (show u.length ≤ (σ.step B S' D' L).l from hu.le), hu]
    rfl
  rw [Run.KeptAt, h.valid.kept_start (show u.length = ((σ.step B S' D' L).run B).l from hu), h1]
  exact and_iff_right hu

/-- **The measures at the beginning of the next stage** are the same as in the previous one. -/
theorem Ok.pos_step (h : σ.Ok κ E) (h' : Extends E' σ S' D' (σ.lv L)) (hL : σ.l ≤ L) {κ' E'' : ℕ}
    (h'' : (σ.step B S' D' L).Ok κ' E'') (hu : u.length = L) (hs : s.length = L) :
    ((σ.step B S' D' L).run B).Pos a u s ↔ (σ.run B).Pos a u s := by
  classical
  have h1 : (σ.step B S' D' L).ht L = σ.ht L := by
    rw [ht, ite_eq_left (show L ≤ (σ.step B S' D' L).l from le_rfl)]
    rfl
  have h2 : (σ.step B S' D' L).lv L = σ.lv L := by
    rw [lv, ite_eq_left (show L ≤ (σ.step B S' D' L).l from le_rfl)]
    rfl
  have h3 := h.lv_mem hL
  have h4 : Decided (σ.step B S' D' L).rd (bd L) (σ.lv L) := h2 ▸ (h''.lv_mem le_rfl).2.2
  have hsL : s.length ≤ bd L := hs.trans_le (le_bd L)
  subst hu
  change (1 : ℝ) ≤ _ * mass (lbls S') (Fits (σ.step B S' D' u.length).rd _ s
    (seg a ((σ.step B S' D' u.length).ht u.length))) ((σ.step B S' D' u.length).lv u.length) u ↔
      (1 : ℝ) ≤ _ * mass (lbls σ.S) (Fits σ.rd _ s (seg a (σ.ht u.length))) (σ.lv u.length) u
  rw [h1, h2]
  refine iff_of_eq (congrArg (fun x : ℝ ↦ (1 : ℝ) ≤ gro u.length * x) (mass_congr h.reads.ne
    h''.reads.ne (l := σ.lv u.length) (fun t ht ↦ ?_) (h.reads.stable_fits h3.2.2 hsL)
    (h''.reads.stable_fits h4 hsL) le_rfl le_rfl (fun v hv ↦ ?_) h3.2.1))
  · exact lbls_congr fun d ↦ ⟨h'.sub, fun h7 ↦ h'.low h7 (by
      rw [length_app]
      exact ht)⟩
  · refine and_congr (forall₂_congr fun m hm ↦ exists_congr fun t ↦ and_congr_left fun _ ↦
      h'.rd_iff hv.le hm) (forall₂_congr fun j hj ↦ forall_congr' fun x ↦ iff_congr Iff.rfl
        (exists_congr fun m ↦ and_congr_right fun hm ↦ exists_congr fun t ↦ and_congr_left fun _ ↦
          h'.rd_iff hv.le (by omega)))

end Stage

end TopologyByExample.Forcing.MeasuredQSet
