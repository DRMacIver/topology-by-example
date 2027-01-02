/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.Grid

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

namespace TopologyByExample.PacketScott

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

/-- The tagged cell reserved for a marker packet at step i. -/
def slot (i : ℕ) : Cell := (B.t i, tag B.bits i)

/-- The approximation at stage n together with the remaining markers. -/
def part (n : ℕ) : Board R := B.A n ∪ {z | ∃ i ≥ n, z ∈ stamp (B.slot i) B.a}

theorem mem_part {n i : ℕ} (hi : n ≤ i) : Full (B.part n) (B.slot i) B.a :=
  fun _ ↦ Or.inr ⟨i, hi, rfl, rfl⟩

theorem mono : Antitone B.part := by
  rintro n m h z (hz | ⟨i, hi, hz⟩)
  · exact Or.inl (B.am h hz)
  exact Or.inr ⟨i, h.trans hi, hz⟩

theorem full_part {n : ℕ} {c : Cell} {a : R} (h : Full (B.part n) c a) :
    Full (B.A n) c a ∨ ∃ i ≥ n, c = B.slot i ∧ a = B.a := by
  by_cases he : ∃ i ≥ n, c = B.slot i ∧ a = B.a
  · exact Or.inr he
  exact Or.inl fun k ↦ Or.resolve_right (h k) he

theorem below {n : ℕ} {c : Cell} {a : R} (h : Full (B.part n) c a) : a ≤ B.a := by
  rcases B.full_part h with h | ⟨_, _, _, rfl⟩
  · exact (B.bd n _ _ h).le
  exact le_rfl

theorem height {n : ℕ} {z : Token R} (hz : z ∈ B.part n) : B.t n ≤ z.1.1 := by
  rcases hz with h | ⟨i, hi, e, _⟩
  · exact B.high n z h
  exact (B.tm hi).trans_eq (congrArg Prod.fst e.symm)

theorem wide (n : ℕ) : Wide G (B.t n) (B.part n) := by
  intro c
  by_cases h : ∃ m ≥ n, c = B.slot m
  · obtain ⟨m, hm, rfl⟩ := h
    have he : row (B.part n) (B.slot m) = packet B.a := by
      ext r
      refine ⟨?_, fun h ↦ Or.inr ⟨m, hm, rfl, h⟩⟩
      rintro (h | ⟨i, _, _, e⟩)
      · exact ((tag_pos B.bits m).ne' (B.room n m hm _ h rfl)).elim
      exact e
    rw [he]
    exact G.one _ _ _
  have he : row (B.part n) c = row (B.A n) c := by
    ext r
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h' | ⟨m, hm, e, _⟩)
    · exact h'
    exact (h ⟨m, hm, e⟩).elim
  rw [he]
  exact B.ok n c

theorem end_iff (z : Token R) : (∀ n, z ∈ B.part n) ↔ z ∈ B.last := by
  rw [← B.meet]
  refine ⟨fun h n ↦ ?_, fun h n ↦ Or.inl (h n)⟩
  rcases h n with e | ⟨i, hi, ei, _⟩
  · exact e
  rcases h (i+1) with hb | ⟨j, hj, ej, _⟩
  · exact B.am (Nat.le_succ_of_le hi) hb
  have hij : i = j := (tag_eq (congrArg Prod.snd (ei.symm.trans ej))).1
  exact (Nat.not_succ_le_self i (hij.symm ▸ hj)).elim

theorem agree {C : Block G} {m n : ℕ} (ha : C.a = B.a)
    (h : C.part m ⊆ B.part n) : C.bits = B.bits := by
  ext j
  let l := max m (j+1)
  rcases B.full_part ((C.mem_part (le_max_left m (j+1))).mono h) with hc | ⟨k, _, he, _⟩
  · exact (ne_of_lt (B.bd n _ _ hc) ha).elim
  obtain ⟨hk, ht⟩ := tag_eq (show tag C.bits l = tag B.bits k from congrArg Prod.snd he)
  exact ht j (Nat.lt_of_succ_le (le_max_right m (j+1)))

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
  have em : C.slot = B.slot := by funext i; simp [slot, hb, et]
  rw [part, part, em, e, ha]

end Block


/-- The profile of a label. -/
def labeled (s : ℚ) (a : R) (E : Board R) := stamp (s, 0) a ∪ E

omit [LinearOrder R] in
theorem label_full {s : ℚ} {a : R} {E : Board R} :
    Full (labeled s a E) (s, 0) a :=
  fun _ ↦ Or.inl ⟨rfl, rfl⟩

omit [LinearOrder R] in
theorem full_labeled {s : ℚ} {a b : R} {E : Board R} {c : Cell}
    (h : Full (labeled s a E) c b) : (c = (s, 0) ∧ b = a) ∨ Full E c b := by
  by_cases he : c = (s, 0) ∧ b = a
  · exact Or.inl he
  exact Or.inr fun k ↦ Or.resolve_left (h k) he

theorem wide_labeled {E : Board R} {s : ℚ} (a : R) (hh : Above E s)
    (h : Wide G s E) : Wide G s (labeled s a E) := by
  intro c
  by_cases hc : c = (s, 0)
  · subst c
    have e : row (labeled s a E) (s, 0) = packet a := by
      ext b
      refine ⟨?_, fun he ↦ Or.inl ⟨rfl, he⟩⟩
      rintro (he | he)
      · exact he.2
      exact (lt_irrefl _ (hh _ he)).elim
    rw [e]
    exact G.one _ _ _
  have e : row (labeled s a E) c = row E c := by
    ext b
    exact ⟨fun he ↦ Or.resolve_left he fun eq ↦ hc eq.1, Or.inr⟩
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

theorem bounds : Wide G x.ht x.E ∧ (∃ i, Full x.E (x.ht, i) x.rk) ∧
    (∀ z ∈ x.E, x.ht ≤ z.1.1) ∧ ∀ c a, Full x.E c a → a ≤ x.rk := by
  rcases x with ⟨s, a, E, h⟩
  cases h with
  | label hs hb =>
    refine ⟨wide_labeled _ hs.1 hs.wide, ⟨0, label_full⟩, ?_, ?_⟩
    · rintro z (⟨e, _⟩ | hz)
      · exact (congrArg Prod.fst e.symm).le
      exact (hs.1 z hz).le
    intro c b h
    rcases full_labeled h with ⟨_, he⟩ | h'
    · exact he.le
    exact (hb _ _ h').le
  | link B n h =>
    exact ⟨B.wide n, ⟨_, B.mem_part le_rfl⟩, fun _ hz ↦ B.height hz,
      fun _ _ hz ↦ B.below hz⟩

theorem strict {s : ℚ} (hs : s < x.ht) : Strict G s x.E :=
  ⟨fun z hz ↦ hs.trans_le (x.bounds.2.2.1 z hz), fun c ↦ G.lower hs (x.bounds.1 c)⟩

theorem compare {x y : X G} (h : y.E ⊆ x.E) : x.ht ≤ y.ht ∧ y.rk ≤ x.rk := by
  obtain ⟨i, hi⟩ := y.bounds.2.1
  exact ⟨x.bounds.2.2.1 _ (h (hi (0, 0))), x.bounds.2.2.2 _ _ (hi.mono h)⟩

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

end TopologyByExample.PacketScott
