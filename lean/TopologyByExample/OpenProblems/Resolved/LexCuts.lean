/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.PiLex
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Regular

/-!
# Cuts in the lexicographic order on sequences of reals

Let `Q` be the set of all sequences of real numbers with the lexicographic order. Every subset of
`Q` has a countable cofinal subset and a countable coinitial subset.

A cut is an initial segment of `Q`, and the cuts form a compact space. To every cut we assign a
sequence, its centre: as long as there is a real number `d` such that the cut splits the set of the
sequences which continue with `d`, this number is the next term, and otherwise the next terms are
`0`. A cut is called good if it contains its centre. Good cuts are preserved by the operation of
putting a term in front, and the reflection of `Q` interchanges good cuts and the other cuts.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.LexCuts

/-! ### The order -/

/-- The sequences of real numbers. -/
def Q : Type := ℕ → ℝ

noncomputable instance : LinearOrder Q := inferInstanceAs (LinearOrder (Lex (ℕ → ℝ)))

namespace Q

theorem lt_iff {x y : Q} : x < y ↔ ∃ i, (∀ j < i, x j = y j) ∧ x i < y i := Iff.rfl

/-- The reflection. -/
def neg (x : Q) : Q := fun n => - x n

@[simp] theorem neg_neg (x : Q) : neg (neg x) = x := funext fun _ => _root_.neg_neg _

theorem neg_lt_neg {x y : Q} : neg x < neg y ↔ y < x := by
  simp only [lt_iff, neg, neg_inj, _root_.neg_lt_neg_iff]
  exact exists_congr fun i => and_congr (forall₂_congr fun _ _ => eq_comm) Iff.rfl

theorem neg_le_neg {x y : Q} : neg x ≤ neg y ↔ y ≤ x := by
  rw [← not_lt, neg_lt_neg, not_lt]

/-- The sequence with a term put in front. -/
def cons (d : ℝ) (x : Q) : Q := fun n => Nat.casesOn n d x

/-- The sequence without its first term. -/
def tail (x : Q) : Q := fun n => x (n + 1)

@[simp] theorem cons_zero (d : ℝ) (x : Q) : cons d x 0 = d := rfl

@[simp] theorem tail_cons (d : ℝ) (x : Q) : tail (cons d x) = x := rfl

theorem cons_tail (x : Q) : cons (x 0) (tail x) = x := by
  funext n
  cases n <;> rfl

theorem cons_lt_of_lt {d d' : ℝ} (h : d < d') (x y : Q) : cons d x < cons d' y :=
  lt_iff.mpr ⟨0, fun _ hj => (Nat.not_lt_zero _ hj).elim, h⟩

theorem cons_lt_cons {d : ℝ} {x y : Q} : cons d x < cons d y ↔ x < y := by
  constructor
  · rintro ⟨i, h1, h2⟩
    rcases i with _ | i
    · exact (lt_irrefl _ h2).elim
    · exact ⟨i, fun j hj => h1 (j + 1) (by lia), h2⟩
  · rintro ⟨i, h1, h2⟩
    refine ⟨i + 1, fun j hj => ?_, h2⟩
    rcases j with _ | j
    · rfl
    · exact h1 j (by lia)

theorem cons_le_cons {d : ℝ} {x y : Q} : cons d x ≤ cons d y ↔ x ≤ y := by
  rw [← not_lt, cons_lt_cons, not_lt]

theorem zero_le {x y : Q} (h : x ≤ y) : x 0 ≤ y 0 := by
  by_contra! h'
  refine absurd (cons_lt_of_lt h' (tail y) (tail x)) (not_lt.mpr ?_)
  rwa [cons_tail, cons_tail]

theorem neg_cons (d : ℝ) (x : Q) : neg (cons d x) = cons (-d) (neg x) := by
  funext n
  cases n <;> rfl

/-- Prefixing a finite sequence. -/
def app (t : List ℝ) (x : Q) : Q := t.foldr cons x

/-- Every interval contains all sequences with some finite initial segment. -/
theorem exists_app {u v : Q} (h : u < v) : ∃ t, ∀ x, u < app t x ∧ app t x < v := by
  obtain ⟨i, h1, h2⟩ := lt_iff.mp h
  induction i generalizing u v with
  | zero =>
    obtain ⟨r, h3, h4⟩ := exists_between h2
    refine ⟨[r], fun x => ⟨?_, ?_⟩⟩
    · rw [← cons_tail u]
      exact cons_lt_of_lt h3 _ _
    · rw [← cons_tail v]
      exact cons_lt_of_lt h4 _ _
  | succ i ih =>
    have h3 : u 0 = v 0 := h1 0 (by lia)
    obtain ⟨t, ht⟩ := ih (u := tail u) (v := tail v)
      (lt_iff.mpr ⟨i, fun j hj => h1 (j + 1) (by lia), h2⟩) (fun j hj => h1 (j + 1) (by lia)) h2
    refine ⟨u 0 :: t, fun x => ⟨?_, ?_⟩⟩
    · nth_rw 1 [← cons_tail u]
      exact cons_lt_cons.mpr (ht x).1
    · exact (cons_lt_cons.mpr (ht x).2).trans_eq (by rw [h3, cons_tail])

instance : DenselyOrdered Q :=
  ⟨fun _ _ h => (exists_app h).elim fun t ht => ⟨app t fun _ => 0, ht _⟩⟩

theorem exists_gt' (x : Q) : ∃ y, x < y :=
  ⟨cons (x 0 + 1) x, by
    nth_rw 1 [← cons_tail x]
    exact cons_lt_of_lt (lt_add_one _) _ _⟩

theorem exists_lt' (x : Q) : ∃ y, y < x :=
  ⟨cons (x 0 - 1) x, by
    nth_rw 3 [← cons_tail x]
    exact cons_lt_of_lt (sub_one_lt _) _ _⟩

/-- Every set has a countable cofinal subset. -/
theorem exists_cofinal (S : Set Q) : ∃ C ⊆ S, C.Countable ∧ ∀ x ∈ S, ∃ c ∈ C, x ≤ c := by
  let Top (x : Q) (n : ℕ) : Prop :=
    ∀ y ∈ S, (∀ i < n, y i = x i) ∨ ∃ i < n, (∀ j < i, y j = x j) ∧ y i < x i
  rcases S.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, subset_rfl, countable_empty, by simp⟩
  by_cases h : ∀ n, ∃ x ∈ S, Top x n
  · choose x hx hT using h
    refine ⟨range x ∪ {y ∈ S | ∀ z ∈ S, z ≤ y}, union_subset (range_subset_iff.mpr hx)
      (fun y hy => hy.1), (countable_range x).union (Set.Subsingleton.countable ?_), ?_⟩
    · exact fun a ha b hb => le_antisymm (hb.2 a ha.1) (ha.2 b hb.1)
    · intro y hy
      by_cases h1 : ∀ n, ∀ i < n, y i = x n i
      · refine ⟨y, .inr ⟨hy, fun z hz => ?_⟩, le_rfl⟩
        by_contra! hyz
        obtain ⟨i, h2, h3⟩ := lt_iff.mp hyz
        rcases hT (i + 1) z hz with h4 | ⟨k, h4, h5, h6⟩
        · rw [h4 i (by lia), ← h1 (i + 1) i (by lia)] at h3
          exact lt_irrefl _ h3
        · rw [← h1 (i + 1) k h4] at h6
          rcases (Nat.lt_succ_iff.mp h4).lt_or_eq with h7 | rfl
          · exact h6.ne (h2 k h7).symm
          · exact lt_asymm h3 h6
      · push Not at h1
        obtain ⟨n, i, h2, h3⟩ := h1
        rcases hT n y hy with h4 | ⟨k, -, h5, h6⟩
        · exact (h3 (h4 i h2)).elim
        · exact ⟨x n, .inl ⟨n, rfl⟩, (lt_iff.mpr ⟨k, h5, h6⟩).le⟩
  · classical
    push Not at h
    obtain ⟨m, hm⟩ : ∃ m, Nat.find h = m + 1 := by
      refine Nat.exists_eq_succ_of_ne_zero fun h0 => ?_
      have := Nat.find_spec h x₀ hx₀
      rw [h0] at this
      exact this fun y _ => .inl fun i hi => (Nat.not_lt_zero i hi).elim
    have h1 := Nat.find_spec h
    rw [hm] at h1
    have h2 := Nat.find_min h (m := m) (by lia)
    push Not at h2
    obtain ⟨x, hx, hxT⟩ := h2
    have h3 (y : Q) (hy : y ∈ S) (hyx : ∀ i < m, y i = x i) :
        ∃ z ∈ S, (∀ i < m, z i = x i) ∧ y m < z m := by
      by_contra! h4
      refine h1 y hy fun z hz => ?_
      rcases hxT z hz with h5 | ⟨i, h5, h6, h7⟩
      · rcases (h4 z hz h5).lt_or_eq with h6 | h6
        · exact .inr ⟨m, by lia, fun j hj => (h5 j hj).trans (hyx j hj).symm, h6⟩
        · refine .inl fun i hi => ?_
          rcases (Nat.lt_succ_iff.mp hi).lt_or_eq with h7 | rfl
          · exact (h5 i h7).trans (hyx i h7).symm
          · exact h6
      · refine .inr ⟨i, by lia, fun j hj => (h6 j hj).trans (hyx j (by lia)).symm, ?_⟩
        rwa [hyx i h5]
    have h4 (q : ℚ) : ∃ z ∈ S, (∃ y ∈ S, (∀ i < m, y i = x i) ∧ (q : ℝ) < y m) →
        (∀ i < m, z i = x i) ∧ (q : ℝ) < z m := by
      by_cases hq : ∃ y ∈ S, (∀ i < m, y i = x i) ∧ (q : ℝ) < y m
      · obtain ⟨y, hy, hy'⟩ := hq
        exact ⟨y, hy, fun _ => hy'⟩
      · exact ⟨x₀, hx₀, fun h => (hq h).elim⟩
    choose z hz hz' using h4
    refine ⟨range z, range_subset_iff.mpr hz, countable_range z, fun y hy => ?_⟩
    have h5 (w : Q) (hw : w ∈ S) (hwx : ∀ i < m, w i = x i) :
        ∃ q : ℚ, w m < q ∧ (∀ i < m, z q i = x i) ∧ (q : ℝ) < z q m := by
      obtain ⟨w', h5, h6, h7⟩ := h3 w hw hwx
      obtain ⟨q, h8, h9⟩ := exists_rat_btwn h7
      exact ⟨q, h8, hz' q ⟨w', h5, h6, h9⟩⟩
    rcases hxT y hy with h6 | ⟨i, h6, h7, h8⟩
    · obtain ⟨q, h7, h8, h9⟩ := h5 y hy h6
      exact ⟨_, ⟨q, rfl⟩, (lt_iff.mpr ⟨m, fun j hj => (h6 j hj).trans (h8 j hj).symm,
        h7.trans h9⟩).le⟩
    · obtain ⟨q, -, h9, -⟩ := h5 x hx fun _ _ => rfl
      exact ⟨_, ⟨q, rfl⟩, (lt_iff.mpr ⟨i, fun j hj => (h7 j hj).trans (h9 j (hj.trans h6)).symm,
        by rwa [h9 i h6]⟩).le⟩

/-- A monotone cofinal sequence in a set, which is strictly monotone unless there is a maximum. -/
theorem exists_seq {S : Set Q} {a : Q} (ha : a ∈ S) : ∃ f : ℕ → Q, f 0 = a ∧ (∀ k, f k ∈ S) ∧
    Monotone f ∧ (∀ q ∈ S, ∃ k, q ≤ f k) ∧ (StrictMono f ∨ ∃ m ∈ S, ∀ q ∈ S, q ≤ m) := by
  by_cases h : ∃ m ∈ S, ∀ q ∈ S, q ≤ m
  · obtain ⟨m, hm, hm'⟩ := h
    refine ⟨fun k => Nat.casesOn k a fun _ => m, rfl, fun k => ?_, monotone_nat_of_le_succ
      fun k => ?_, fun q hq => ⟨1, hm' q hq⟩, .inr ⟨m, hm, hm'⟩⟩
    · cases k
      · exact ha
      · exact hm
    · cases k
      · exact hm' a ha
      · exact le_rfl
  · push Not at h
    obtain ⟨C, hC1, hC2, hC3⟩ := exists_cofinal S
    obtain ⟨c₀, hc₀, -⟩ := hC3 a ha
    obtain ⟨c, rfl⟩ := hC2.exists_eq_range ⟨c₀, hc₀⟩
    have h1 (q : S) (k : ℕ) : ∃ q' : S, q < q' ∧ c k ≤ q' := by
      obtain ⟨q', h2, h3⟩ := h (max q (c k)) (by
        rcases max_choice (q : Q) (c k) with h2 | h2 <;> rw [h2]
        · exact q.property
        · exact hC1 ⟨k, rfl⟩)
      exact ⟨⟨q', h2⟩, (le_max_left (q : Q) (c k)).trans_lt h3,
        (le_max_right (q : Q) (c k)).trans h3.le⟩
    choose s hs hs' using h1
    let f : ℕ → S := fun k => Nat.rec ⟨a, ha⟩ (fun k q => s q k) k
    have hf : StrictMono f := strictMono_nat_of_lt_succ fun k => hs _ _
    have hf' : StrictMono fun k => (f k).val := fun _ _ h => hf h
    refine ⟨fun k => (f k).val, rfl, fun k => (f k).property, fun _ _ h => hf.monotone h,
      fun q hq => ?_,
      .inl hf'⟩
    obtain ⟨_, ⟨k, rfl⟩, h2⟩ := hC3 q hq
    exact ⟨k + 1, h2.trans (hs' _ _)⟩

end Q

/-! ### Cuts -/

/-- The cuts: a cut is given by the characteristic function of an initial segment. -/
def Cut : Type := {f : Q → Bool // Antitone f}

namespace Cut

open Q

instance : CoeFun Cut fun _ => Q → Bool := ⟨Subtype.val⟩

instance : TopologicalSpace Cut := inferInstanceAs (TopologicalSpace {f : Q → Bool // Antitone f})

instance : T2Space Cut := inferInstanceAs (T2Space {f : Q → Bool // Antitone f})

instance : CompactSpace Cut := by
  change CompactSpace {f : Q → Bool // Antitone f}
  refine (isCompact_iff_compactSpace (s := {f : Q → Bool | Antitone f})).mp
    (IsClosed.isCompact ?_)
  simp only [Antitone, ofPred_forall]
  exact isClosed_iInter fun a => isClosed_iInter fun b => isClosed_iInter fun _ =>
    have h : IsClosed {p : Bool × Bool | p.1 ≤ p.2} := isClosed_discrete _
    h.preimage ((continuous_apply (A := fun _ : Q => Bool) b).prodMk (continuous_apply a))

@[ext] theorem ext {f g : Cut} (h : ∀ q, f q = g q) : f = g := Subtype.ext (funext h)

theorem continuous_eval (q : Q) : Continuous fun f : Cut => f q :=
  (continuous_apply q).comp continuous_subtypeVal

theorem continuous_of_eval {X : Type} [TopologicalSpace X] {F : X → Cut}
    (h : ∀ q, Continuous fun x => F x q) : Continuous F :=
  Continuous.subtype_mk (continuous_pi h) _

theorem of_le {f : Cut} {p q : Q} (h : p ≤ q) (hq : f q = true) : f p = true := by
  have := f.property h
  rw [hq] at this
  exact Bool.eq_true_of_true_le this

theorem lt_of {f : Cut} {p q : Q} (hp : f p = true) (hq : f q = false) : p < q := by
  by_contra! h
  rw [of_le h hp] at hq
  cases hq

theorem of_ge {f : Cut} {p q : Q} (h : p ≤ q) (hp : f p = false) : f q = false := by
  by_contra hq
  rw [Bool.not_eq_false] at hq
  exact absurd (lt_of hq hp) (not_lt.mpr h)

/-- The cut below which includes `a`. -/
noncomputable def upTo (a : Q) : Cut := ⟨fun q => decide (q ≤ a), fun p q h => by
  by_cases hq : q ≤ a
  · simp [hq, h.trans hq]
  · simp [hq]⟩

/-- The cut which excludes `b`. -/
noncomputable def below (b : Q) : Cut := ⟨fun q => decide (q < b), fun p q h => by
  by_cases hq : q < b
  · simp [hq, h.trans_lt hq]
  · simp [hq]⟩

@[simp] theorem upTo_apply (a q : Q) : upTo a q = decide (q ≤ a) := rfl

@[simp] theorem below_apply (a q : Q) : below a q = decide (q < a) := rfl

/-- The part of a cut after a given first term. -/
def part (d : ℝ) (f : Cut) : Cut := ⟨fun q => f (cons d q), fun _ _ h =>
  f.property (cons_le_cons.mpr h)⟩

@[simp] theorem part_apply (d : ℝ) (f : Cut) (q : Q) : part d f q = f (cons d q) := rfl

open Classical in
/-- The cut inside the sequences with first term `d` that is given by a cut. -/
noncomputable def ins (d : ℝ) (f : Cut) : Cut :=
  ⟨fun q => decide (q 0 < d ∨ q 0 = d ∧ f (tail q) = true), fun p q h => by
    by_cases hq : q 0 < d ∨ q 0 = d ∧ f (tail q) = true
    · have hp : p 0 < d ∨ p 0 = d ∧ f (tail p) = true := by
        have h0 := Q.zero_le h
        rcases hq with hq | ⟨hq, hq'⟩
        · exact .inl (h0.trans_lt hq)
        · rcases h0.lt_or_eq with h1 | h1
          · exact .inl (h1.trans_eq hq)
          · refine .inr ⟨h1.trans hq, of_le ?_ hq'⟩
            rw [← cons_tail p, ← cons_tail q, h1, cons_le_cons] at h
            exact h
      simp [hp]
    · simp [hq]⟩

theorem ins_apply {d : ℝ} {f : Cut} {q : Q} :
    ins d f q = true ↔ q 0 < d ∨ q 0 = d ∧ f (tail q) = true := by
  classical
  exact decide_eq_true_iff

@[simp] theorem ins_cons (d : ℝ) (f : Cut) (q : Q) : ins d f (cons d q) = f q := by
  rw [Bool.eq_iff_iff, ins_apply]
  simp

@[simp] theorem part_ins (d : ℝ) (f : Cut) : part d (ins d f) = f := ext fun q => ins_cons d f q

theorem ins_part {d : ℝ} {f : Cut} {a b : Q} (ha : f (cons d a) = true)
    (hb : f (cons d b) = false) : ins d (part d f) = f := by
  ext q
  rw [Bool.eq_iff_iff, ins_apply, part_apply]
  rcases lt_trichotomy (q 0) d with h | h | h
  · refine iff_of_true (.inl h) (of_le ?_ ha)
    rw [← cons_tail q]
    exact (cons_lt_of_lt h _ _).le
  · simp only [h, lt_self_iff_false, true_and, false_or]
    rw [← h, cons_tail]
  · refine iff_of_false (by simp [h.not_gt, h.ne']) ?_
    rw [Bool.not_eq_true]
    refine of_ge ?_ hb
    rw [← cons_tail q]
    exact (cons_lt_of_lt h _ _).le

theorem continuous_part (d : ℝ) : Continuous (part d) :=
  continuous_of_eval fun q => continuous_eval (cons d q)

theorem continuous_ins (d : ℝ) : Continuous (ins d) := by
  refine continuous_of_eval fun q => ?_
  rcases lt_trichotomy (q 0) d with h | h | h
  · convert continuous_const (y := true) with f
    exact ins_apply.mpr (.inl h)
  · convert continuous_eval (tail q) with f
    rw [Bool.eq_iff_iff, ins_apply]
    simp [h]
  · convert continuous_const (y := false) with f
    rw [← Bool.not_eq_true, ins_apply]
    simp [h.not_gt, h.ne']

/-- The reflected complement of a cut. -/
def refl (f : Cut) : Cut := ⟨fun q => !(f (neg q)), fun p q h => by
  by_cases hp : f (neg p) = true
  · have : f (neg q) = true := of_le (neg_le_neg.mpr h) hp
    simp [hp, this]
  · simp [Bool.eq_false_of_not_eq_true hp]⟩

@[simp] theorem refl_apply (f : Cut) (q : Q) : refl f q = !(f (neg q)) := rfl

@[simp] theorem refl_refl (f : Cut) : refl (refl f) = f := ext fun q => by simp

theorem continuous_refl : Continuous refl :=
  continuous_of_eval fun q => continuous_of_discreteTopology.comp (continuous_eval (neg q))

/-! ### Centres -/

/-- The cut splits the sequences with first term `d`. -/
def Split (f : Cut) (d : ℝ) : Prop := (∃ q, f (cons d q) = true) ∧ ∃ q, f (cons d q) = false

theorem Split.unique {f : Cut} {d d' : ℝ} (h : Split f d) (h' : Split f d') : d = d' := by
  have key {d d' : ℝ} (h : Split f d) (h' : Split f d') : ¬ d < d' := fun hd => by
    obtain ⟨-, q, hq⟩ := h
    obtain ⟨⟨q', hq'⟩, -⟩ := h'
    exact lt_asymm (cons_lt_of_lt hd q q') (lt_of hq' hq)
  exact le_antisymm (not_lt.mp (key h' h)) (not_lt.mp (key h h'))

open Classical in
/-- The first term of the centre. -/
noncomputable def letter (f : Cut) : ℝ := if h : ∃ d, Split f d then h.choose else 0

theorem letter_of_split {f : Cut} {d : ℝ} (h : Split f d) : letter f = d := by
  have h' : ∃ d, Split f d := ⟨d, h⟩
  rw [letter, dite_eq_left h']
  exact h'.choose_spec.unique h

theorem letter_of_not_split {f : Cut} (h : ∀ d, ¬ Split f d) : letter f = 0 := by
  rw [letter, dite_eq_right (by simpa using h)]

/-- The part of the cut after the first term of its centre. -/
noncomputable def next (f : Cut) : Cut := part (letter f) f

/-- The centre of a cut. -/
noncomputable def centre (f : Cut) : Q := fun n => letter (next^[n] f)

theorem centre_eq (f : Cut) : centre f = cons (letter f) (centre (next f)) := by
  funext n
  cases n <;> rfl

/-- A cut is good if it contains its centre. -/
def Good (f : Cut) : Prop := f (centre f) = true

theorem good_ins {f : Cut} {a b : Q} (ha : f a = true) (hb : f b = false) (d : ℝ) :
    Good (ins d f) ↔ Good f := by
  have h1 : letter (ins d f) = d := letter_of_split ⟨⟨a, by simpa⟩, ⟨b, by simpa⟩⟩
  have h2 : next (ins d f) = f := by rw [next, h1, part_ins]
  rw [Good, centre_eq, h1, h2, ins_cons, Good]

theorem split_refl {f : Cut} {d : ℝ} : Split (refl f) d ↔ Split f (-d) := by
  have key {f : Cut} {d : ℝ} (h : Split f (-d)) : Split (refl f) d := by
    obtain ⟨⟨p, hp⟩, q, hq⟩ := h
    exact ⟨⟨neg q, by simp [neg_cons, hq]⟩, ⟨neg p, by simp [neg_cons, hp]⟩⟩
  refine ⟨fun h => ?_, key⟩
  rw [← refl_refl f]
  exact key (by rwa [_root_.neg_neg])

theorem letter_refl (f : Cut) : letter (refl f) = - letter f := by
  by_cases h : ∃ d, Split f d
  · obtain ⟨d, hd⟩ := h
    rw [letter_of_split hd]
    exact letter_of_split (split_refl.mpr (by rwa [_root_.neg_neg]))
  · push Not at h
    rw [letter_of_not_split h, letter_of_not_split fun d => mt split_refl.mp (h _), neg_zero]

theorem next_refl (f : Cut) : next (refl f) = refl (next f) := by
  ext q
  simp [next, letter_refl, neg_cons]

theorem centre_refl (f : Cut) : centre (refl f) = neg (centre f) := by
  funext n
  have h : next^[n] (refl f) = refl (next^[n] f) :=
    (Function.Semiconj.iterate_right (f := refl) (fun f => (next_refl f).symm) n f).symm
  change letter _ = - letter _
  rw [h, letter_refl]

/-- The reflection interchanges good cuts and the other cuts. -/
theorem good_refl {f : Cut} : Good (refl f) ↔ ¬ Good f := by
  rw [Good, centre_refl, refl_apply, Q.neg_neg, Good]
  simp

theorem split_upTo (a : Q) : Split (upTo a) (a 0) := by
  obtain ⟨b, hb⟩ := Q.exists_gt' (tail a)
  refine ⟨⟨tail a, by simp [cons_tail]⟩, ⟨b, ?_⟩⟩
  have : a < cons (a 0) b := by
    nth_rw 1 [← cons_tail a]
    exact cons_lt_cons.mpr hb
  simpa using this

theorem next_upTo (a : Q) : next (upTo a) = upTo (tail a) := by
  ext q
  rw [next, letter_of_split (split_upTo a)]
  simp only [part_apply, upTo_apply, decide_eq_decide]
  nth_rw 2 [← cons_tail a]
  exact cons_le_cons

theorem centre_upTo (a : Q) : centre (upTo a) = a := by
  have h (n : ℕ) (a : Q) : next^[n] (upTo a) = upTo (tail^[n] a) :=
    (Function.Semiconj.iterate_right (f := upTo) (fun a => (next_upTo a).symm) n a).symm
  have h' (n : ℕ) (a : Q) : (tail^[n] a) 0 = a n := by
    induction n generalizing a with
    | zero => rfl
    | succ n ih => exact ih (tail a)
  funext n
  change letter _ = _
  rw [h, letter_of_split (split_upTo _), h']

theorem good_upTo (a : Q) : Good (upTo a) := by
  rw [Good, centre_upTo]
  simp

theorem refl_upTo (a : Q) : refl (upTo (neg a)) = below a := by
  ext q
  simp [neg_le_neg, ← not_lt]

theorem not_good_below (b : Q) : ¬ Good (below b) := by
  rw [← refl_upTo, good_refl, not_not]
  exact good_upTo _

/-- A good cut between two sequences with negative first terms splits the sequences with some first
term. -/
theorem Good.exists_split {f : Cut} (h : Good f) {b : Q} (hb : f b = false) (hb0 : b 0 < 0) :
    ∃ d, Split f d := by
  by_contra! h'
  have h1 : b < centre f := by
    rw [centre_eq, letter_of_not_split h', ← cons_tail b]
    exact cons_lt_of_lt hb0 _ _
  exact absurd (h.symm.trans (of_ge h1.le hb)) (by simp)

end Cut

end TopologyByExample.OpenProblems.Resolved.LexCuts
