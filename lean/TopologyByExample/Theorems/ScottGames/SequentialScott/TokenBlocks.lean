/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.Grid

/-!
# The points and their ranks

A profile contains its own markers and all the requirements of its successors.
Only comparisons at one fixed rank need bookkeeping.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SequentialScott.Tokens

variable {R : Type} [LinearOrder R] {G : Grid R}

/-- External data of one chain. Its own markers will all be at rank `a`. -/
structure Block (G : Grid R) where
  /-- The new rank for the chain. -/
  a : R
  /-- Heights of the approximating profiles. -/
  t : ℕ → ℚ
  /-- The sequence of approximating profiles. -/
  A : ℕ → Board R
  /-- The profile of the endpoint. -/
  last : Board R
  /-- The height of the endpoint. -/
  ht : ℚ
  /-- The rank of the endpoint. -/
  rk : R
  bd : ∀ n, Below (A n) a
  high : ∀ n z, z ∈ A n → t n ≤ z.1.1
  attains : ∀ n, ∃ z ∈ A n, z.1.1 = t n
  room : ∀ n m, n ≤ m → ∀ z ∈ A n, z.1.1 = t m → z.1.2 = 0
  ok : ∀ n, Wide G (t n) (A n)
  tm : Monotone t
  am : Antitone A
  meet : ∀ z, (∀ n, z ∈ A n) ↔ z ∈ last
  tends : ∀ s < ht, ∃ n, s < t n

namespace Block

variable (B : Block G)

/-- Binary code for the sequence of approximating profiles. -/
def bits : Set ℕ := code G (table G B.A fun n ↦ ⟨_, B.ok n⟩)

/-- The token marking stage i with a cell determined by the block code. -/
def mark (i : ℕ) : Token R := ((B.t i, tag B.bits i), B.a)

/-- The approximation at stage n together with the remaining markers. -/
def part (n : ℕ) : Board R := B.A n ∪ B.mark '' Ici n

theorem mem_part {n i : ℕ} (hi : n ≤ i) : B.mark i ∈ B.part n :=
  Or.inr ⟨i, hi, rfl⟩

theorem mono : Antitone B.part := fun _ _ h ↦
  union_subset_union (B.am h) (image_mono (Ici_subset_Ici.mpr h))

theorem below {n : ℕ} {z : Token R} (hz : z ∈ B.part n) : z.2 ≤ B.a := by
  rcases hz with h | ⟨i, _, rfl⟩
  · exact (B.bd n z h).le
  · exact le_rfl

theorem height {n : ℕ} {z : Token R} (hz : z ∈ B.part n) : B.t n ≤ z.1.1 := by
  rcases hz with h | ⟨i, hi, rfl⟩
  · exact B.high n z h
  · exact B.tm hi

theorem wide (n : ℕ) : Wide G (B.t n) (B.part n) := by
  intro c
  by_cases h : ∃ m ≥ n, c = (B.mark m).1
  · obtain ⟨m, hm, rfl⟩ := h
    have he : row (B.part n) (B.mark m).1 = {B.a} := by
      ext r
      constructor
      · rintro (h | ⟨i, _, e⟩)
        · exact (tag_pos B.bits m).ne' (B.room n m hm _ h rfl) |>.elim
        · exact (congrArg Prod.snd e).symm
      · rintro (rfl : r = B.a)
        exact B.mem_part hm
    rw [he]
    exact G.one _ _ _
  have he : row (B.part n) c = row (B.A n) c := by
    ext r
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h' | ⟨m, hm, e⟩)
    · exact h'
    exact (h ⟨m, hm, (congrArg Prod.fst e).symm⟩).elim
  rw [he]
  exact B.ok n c

theorem end_iff (z : Token R) : (∀ n, z ∈ B.part n) ↔ z ∈ B.last := by
  rw [← B.meet]
  refine ⟨fun h n ↦ ?_, fun h n ↦ Or.inl (h n)⟩
  rcases h n with e | ⟨i, _, rfl⟩
  · exact e
  rcases h (i+1) with hb | ⟨j, hj, he⟩
  · exact (lt_irrefl _ (B.bd _ _ hb)).elim
  · have hji : j = i := (tag_eq (congrArg (fun z : Token R ↦ z.1.2) he)).1
    exact (Nat.not_succ_le_self i (hji ▸ hj)).elim

theorem agree {C : Block G} {m n : ℕ} (ha : C.a = B.a)
    (h : C.part m ⊆ B.part n) : C.bits = B.bits := by
  ext j
  let l := max m (j+1)
  rcases h (C.mem_part (le_max_left m (j+1))) with hc | ⟨k, _, he⟩
  · exact (ne_of_lt (B.bd n _ hc) ha).elim
  obtain ⟨hk, ht⟩ := tag_eq (show tag B.bits k = tag C.bits l from
    congrArg (fun z : Token R ↦ z.1.2) he)
  exact (ht j (hk.symm ▸ Nat.lt_of_succ_le (le_max_right m (j+1)))).symm

theorem same {C : Block G} (ha : C.a = B.a) (hb : C.bits = B.bits) :
    C.part = B.part := by
  have e : C.A = B.A := code_inj hb
  have et : C.t = B.t := by
    funext n
    obtain ⟨z, hz, he⟩ := C.attains n
    obtain ⟨w, hw, hf⟩ := B.attains n
    rw [e] at hz
    exact le_antisymm ((C.high n w (e.symm ▸ hw)).trans_eq hf)
      ((B.high n z hz).trans_eq he)
  funext n
  have em : C.mark = B.mark := by funext i; simp [mark, ha, hb, et]
  rw [part, part, em, e]

end Block


/-- The profile of a label. -/
def labeled (s : ℚ) (a : R) (E : Board R) := insert ((s, 0), a) E

theorem wide_labeled {E : Board R} {s : ℚ} (a : R) (hh : Above E s)
    (h : Wide G s E) : Wide G s (labeled s a E) := by
  intro c
  by_cases hc : c = (s, 0)
  · subst c
    have e : row (labeled s a E) (s, 0) = {a} := by
      ext b
      refine ⟨?_, fun he ↦ Or.inl (Prod.ext rfl (show b = a from he))⟩
      rintro (he | he)
      · exact congrArg Prod.snd he
      exact (lt_irrefl _ (hh _ he)).elim
    rw [e]
    exact G.one _ _ _
  have e : row (labeled s a E) c = row E c := by
    ext b
    exact ⟨fun he ↦ Or.resolve_left he fun eq ↦ hc (congrArg Prod.fst eq), Or.inr⟩
  rw [e]
  exact h c

/-- Closure under the two chain constructions. -/
inductive Valid (G : Grid R) : ℚ → R → Board R → Prop where
  | label {s a E} (hs : Strict G s E) (hb : Below E a) : Valid G s a (labeled s a E)
  | link (B : Block G) (n : ℕ) (h : Valid G B.ht B.rk B.last) :
      Valid G (B.t n) B.a (B.part n)

/-- A valid point, with its height, rank and membership profile. -/
structure X (G : Grid R) where
  /-- Height of this point. -/
  ht : ℚ
  /-- Rank of this point. -/
  rk : R
  /-- All occupied coordinates of this point. -/
  E : Board R
  ok : Valid G ht rk E

/-- A labelled point obtained by marking the bottom of a strict profile. -/
def label {s : ℚ} {a : R} {E : Board R} (hs : Strict G s E) (hb : Below E a) :
    X G := ⟨s, a, labeled s a E, .label hs hb⟩

/-- A point on the approximating chain of a block with valid endpoint. -/
def Block.link (B : Block G) (h : Valid G B.ht B.rk B.last) (n : ℕ) : X G :=
  ⟨B.t n, B.a, B.part n, .link B n h⟩

namespace X

variable (x : X G)

theorem bounds : Wide G x.ht x.E ∧ (∃ i, ((x.ht, i), x.rk) ∈ x.E) ∧
    ∀ z ∈ x.E, x.ht ≤ z.1.1 ∧ z.2 ≤ x.rk := by
  rcases x with ⟨s, a, E, h⟩
  cases h with
  | label hs hb =>
    refine ⟨wide_labeled _ hs.1 hs.wide, ⟨0, Or.inl rfl⟩, ?_⟩
    rintro z (rfl | hz)
    · exact ⟨le_rfl, le_rfl⟩
    exact ⟨(hs.1 z hz).le, (hb z hz).le⟩
  | link B n h =>
    exact ⟨B.wide n, ⟨_, B.mem_part le_rfl⟩, fun _ hz ↦ ⟨B.height hz, B.below hz⟩⟩

theorem strict {s : ℚ} (hs : s < x.ht) : Strict G s x.E :=
  ⟨fun z hz ↦ hs.trans_le (x.bounds.2.2 z hz).1, fun c ↦ G.lower hs (x.bounds.1 c)⟩

theorem compare {x y : X G} (h : y.E ⊆ x.E) : x.ht ≤ y.ht ∧ y.rk ≤ x.rk := by
  obtain ⟨i, hi⟩ := y.bounds.2.1
  exact x.bounds.2.2 _ (h hi)

@[ext] theorem extE {x y : X G} (h : x.E = y.E) : x = y := by
  obtain ⟨hs, ha⟩ := compare h.subset
  obtain ⟨ht, hb⟩ := compare h.symm.subset
  cases x; cases y
  congr
  · exact le_antisymm ht hs
  · exact le_antisymm ha hb

instance : PartialOrder (X G) where
  le x y := y.E ⊆ x.E
  le_refl _ := Subset.rfl
  le_trans _ _ _ h h' := h'.trans h
  le_antisymm _ _ h h' := extE (Subset.antisymm h' h)

end X

end TopologyByExample.SequentialScott.Tokens
