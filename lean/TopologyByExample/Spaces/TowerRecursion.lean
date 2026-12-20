/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TowerFusion
public import TopologyByExample.Spaces.ColouredGuess

/-!
# A tower of supports with simultaneous choices

One kind of request supplies a sequence of omissions and the other asks
for an infinite intersection with either a support or an omission. At each
stage a common upper bound preserves all the choices so far.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TowerFan

open Coloured (I Guess Oracle parts diagonal)

variable {ι : Type} [LinearOrder ι]

/-- The supports increase modulo finite sets and every sequence works against
every support. -/
def Coherent (P : ι → Row) : Prop :=
  (∀ i j, i ≤ j → ((P i).a \ (P j).a).Finite) ∧ ∀ i j, Fits (P i).s (P j).a

/-- Tests for a component of a row, using a common index set on both sides. -/
def test (b : Bool) (r : Row) (n : ℕ) : Set I := if b then r.s n else r.a

/-- No finite union on the given side covers the set modulo finite sets. -/
def Escapes (P : ι → Row) (b : Bool) (B : Set I) : Prop :=
  ∀ F : Finset (ι × ℕ), (B \ parts (fun p ↦ test b (P p.1) p.2) F).Infinite

/-- A sequence that may be recorded at this stage. -/
def Ready (P : ι → Row) (s : ℕ → Set I) : Prop :=
  (∀ n, (s n).Countable) ∧ Fits s ∅ ∧ ∀ i, Fits s (P i).a

/-- An extension preserving previous choices and honouring the current request. -/
structure Step (P : ι → Row) (g : Guess) (r : Row) : Prop where
  /-- The new support is an upper bound modulo finite sets. -/
  above : ∀ i, ((P i).a \ r.a).Finite
  /-- Earlier sequences work against the new support. -/
  old : ∀ i, Fits (P i).s r.a
  /-- The new sequence works against earlier supports. -/
  prior : ∀ i, Fits r.s (P i).a
  /-- The new sequence works against the new support. -/
  current : Fits r.s r.a
  /-- A set escaping finite unions meets some member on the opposite side infinitely. -/
  hit : ∀ (b : Bool) B, g = Guess.ladder b.toNat B → Escapes P b B →
    ∃ n, (B ∩ test (!b) r n).Infinite
  /-- A viable request for omissions has a response. -/
  pick : ∀ V, g = Guess.covers V →
    (∃ s, Ready P s ∧ ∀ n, s n ∈ V n) → ∀ n, r.s n ∈ V n

private theorem finite_fits {P : ι → Row} (h : Coherent P)
    {s : ℕ → Set I} (hs : Ready P s) (F : Finset ι) :
    Fits s (parts (fun i ↦ (P i).a) F) := by
  rcases F.eq_empty_or_nonempty with rfl | hf
  · simpa [parts] using hs.2.1
  apply (hs.2.2 (F.max' hf)).mono
  refine (F.finite_toSet.biUnion fun i hi ↦ h.1 i (F.max' hf) (Finset.le_max' _ _ hi)).subset ?_
  rintro x ⟨hx, hn⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨i, hi, hi', hn⟩

omit [LinearOrder ι] in
private theorem response {P : ι → Row} (g : Guess) [Countable ι] :
    ∃ s, Ready P s ∧
      (∀ B, g = Guess.ladder 0 B → Escapes P false B → ∃ n, (B ∩ s n).Infinite) ∧
      (∀ B, g = Guess.ladder 1 B → s = fun _ ↦ ∅) ∧
      ∀ V, g = Guess.covers V →
        (∃ t, Ready P t ∧ ∀ n, t n ∈ V n) → ∀ n, s n ∈ V n := by
  classical
  have hz : Ready P (fun _ ↦ ∅) := by simp [Ready, Fits]
  cases g with
  | covers V =>
    by_cases h : ∃ t, Ready P t ∧ ∀ n, t n ∈ V n
    · obtain ⟨s, hs, hm⟩ := h
      exact ⟨s, hs, by simp, by simp, by rintro _ h _; cases h; exact hm⟩
    refine ⟨_, hz, by simp, by simp, ?_⟩
    rintro _ he h'
    cases he
    exact (h h').elim
  | ladder n B =>
    by_cases h : n = 0 ∧ Escapes P false B
    · obtain ⟨rfl, he⟩ := h
      obtain ⟨T, ht, hi, hf⟩ := diagonal he
      let u := hi.natEmbedding
      let U := range fun j ↦ (u j).val
      have hsub : U ⊆ T := range_subset_iff.mpr fun j ↦ (u j).property
      have hc : U.Countable := countable_range _
      have hu : U.Infinite :=
        infinite_range_of_injective (Subtype.val_injective.comp u.injective)
      let C := {E : Set I | E.Finite ∧ E ⊆ U}
      have : Countable C := (countable_ofPred_finite_subset hc).to_subtype
      have : Nonempty C := ⟨⟨∅, finite_empty, empty_subset _⟩⟩
      obtain ⟨e, he⟩ := exists_surjective_nat C
      let s (n : ℕ) := U \ (e n).val
      have fit (A : Set I) (ha : (U ∩ A).Finite) : Fits s A := by
        refine ⟨fun n ↦ ha.subset (fun _ hx ↦ ⟨hx.2.1, hx.1⟩), fun E he' ↦ ?_⟩
        obtain ⟨n, hn⟩ := he ⟨U ∩ (A ∪ E),
          by rw [inter_union_distrib_left]; exact ha.union (he'.subset inter_subset_right),
          inter_subset_left⟩
        refine ⟨n, disjoint_left.mpr fun x hx hx' ↦ hx.2 ?_⟩
        rw [hn]
        exact ⟨hx.1, hx'⟩
      refine ⟨s, ⟨fun _ ↦ hc.mono sdiff_subset, fit _ (by simp), fun i ↦
        fit _ ((hf (i, 0)).subset fun _ hx ↦ ⟨hsub hx.1, hx.2⟩)⟩, ?_, by simp, by simp⟩
      rintro _ he _
      cases he
      exact ⟨0, (hu.sdiff (e 0).property.1).mono fun _ (hx : _ ∈ s 0) ↦
        ⟨ht (hsub hx.1), hx⟩⟩
    refine ⟨_, hz, ?_, by simp, by simp⟩
    rintro _ he hh
    cases he
    exact (h ⟨rfl, hh⟩).elim

omit [LinearOrder ι] in
private theorem reservoir {P : ι → Row} {g : Guess} {s : ℕ → Set I}
    (hs : Ready P s) (hz : ∀ B, g = Guess.ladder 1 B → s = fun _ ↦ ∅)
    [Countable ι] :
    ∃ D : Set I, D.Infinite ∧ (∀ i n, (D ∩ (P i).s n).Finite) ∧
      (∀ n, (D ∩ s n).Finite) ∧
      ∀ B, g = Guess.ladder 1 B → Escapes P true B → D ⊆ B := by
  by_cases h : ∃ B, g = Guess.ladder 1 B ∧ Escapes P true B
  · obtain ⟨B, hg, hb⟩ := h
    obtain ⟨D, hd, hi, hf⟩ := diagonal hb
    refine ⟨D, hi, fun i n ↦ hf (i, n), by simp [hz B hg], fun B' hg' _ ↦ ?_⟩
    exact (Guess.ladder.inj (hg.symm.trans hg')).2 ▸ hd
  let C := (⋃ i, ⋃ n, (P i).s n) ∪ (⋃ n, s n)
  have hc : C.Countable := (countable_iUnion fun i ↦ countable_iUnion (P i).count).union
    (countable_iUnion hs.1)
  refine ⟨Cᶜ, ?_, fun i n ↦ ?_, fun n ↦ ?_, fun B he hh ↦ (h ⟨B, he, hh⟩).elim⟩
  · intro hf
    obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable (hc.union hf.countable)
    exact lt_irrefl b (hb (show b ∈ C ∪ Cᶜ from em _))
  · exact finite_empty.subset fun _ hx ↦ (hx.1 (Or.inl (mem_iUnion₂.mpr ⟨i, n, hx.2⟩))).elim
  · exact finite_empty.subset fun _ hx ↦ (hx.1 (Or.inr (mem_iUnion.mpr ⟨n, hx.2⟩))).elim

private theorem extension {P : ι → Row} [Countable ι] (h : Coherent P) (g : Guess) :
    ∃ r, Step P g r := by
  obtain ⟨s, hs, hh, hz, hp⟩ := response (P := P) g
  obtain ⟨B, hb, hf, hfs, hB⟩ := reservoir hs hz
  let S : Option ι → ℕ → Set I
    | none => s
    | some i => (P i).s
  have hS (k : Option ι) : Ready P (S k) := by
    cases k with
    | none => exact hs
    | some i => exact ⟨(P i).count, (h.2 i i).mono (by simp), h.2 i⟩
  have hR (k : Option ι) : ∀ n, (B ∩ S k n).Finite := by
    cases k with
    | none => exact hfs
    | some i => exact hf i
  obtain ⟨A, ha, hi, hu, hw⟩ := extend (fun i ↦ (P i).a) (fun i ↦ (P i).small)
    S (fun k ↦ (hS k).1) (fun k ↦ finite_fits h (hS k)) hb hR
  refine ⟨⟨A, s, ha, hs.1⟩, hu, fun i ↦ hw (some i), hs.2.2, hw none, ?_, hp⟩
  rintro (_ | _) C he he'
  · exact hh C he he'
  exact ⟨0, hi.mono fun _ (hx : _ ∈ A ∩ B) ↦ ⟨hB C he he' hx.2, hx.1⟩⟩

/-- A total choice of a row, subject to the requirements whenever the inputs agree. -/
theorem next_exists (P : ι → Row) [Countable ι] (g : Guess) :
    ∃ r, Coherent P → Step P g r := by
  by_cases h : Coherent P
  · exact ⟨_, fun _ ↦ (extension h g).choose_spec⟩
  exact ⟨⟨∅, fun _ ↦ ∅, countable_empty, fun _ ↦ countable_empty⟩, fun h' ↦ (h h').elim⟩

/-- The preceding rows of a construction. -/
def before (P : I → Row) (a : I) (i : Iio a) : Row := P i

/-- The rows supplied by transfinite recursion. -/
def rows (o : Oracle) : I → Row :=
  wellFounded_lt.fix fun a f ↦ (next_exists (fun i : Iio a ↦ f i i.property) (o.g a)).choose

private theorem coherent_on {P : I → Row} {o : Oracle} {D : Set I}
    (h : ∀ a ∈ D, Step (before P a) (o.g a) (P a)) :
    Coherent (fun i : D ↦ P i) := by
  constructor
  · intro i j hij
    rcases hij.eq_or_lt with rfl | lt
    · simp
    exact (h j j.property).above ⟨i, lt⟩
  intro i j
  rcases lt_trichotomy i j with lt | rfl | gt
  · exact (h j j.property).old ⟨i, lt⟩
  · exact (h i i.property).current
  exact (h i i.property).prior ⟨j, gt⟩

/-- All the requirements are met at each step. -/
theorem valid (o : Oracle) (a : I) :
    Step (before (rows o) a) (o.g a) (rows o a) := by
  refine wellFounded_lt.induction (C := fun i ↦ Step (before (rows o) i) (o.g i) (rows o i))
    a fun a ih ↦ ?_
  have e : rows o a = (next_exists (before (rows o) a) (o.g a)).choose :=
    WellFounded.fix_eq _ _ _
  rw [e]
  exact (next_exists _ _).choose_spec (coherent_on (D := Iio a) ih)

/-- The full tower increases modulo finite sets and respects every choice. -/
theorem coherent (o : Oracle) : Coherent (rows o) := by
  have h := coherent_on (D := univ) fun a _ ↦ valid o a
  exact ⟨fun i j hij ↦ h.1 ⟨i, trivial⟩ ⟨j, trivial⟩ hij,
    fun i j ↦ h.2 ⟨i, trivial⟩ ⟨j, trivial⟩⟩

end TopologyByExample.TowerFan
