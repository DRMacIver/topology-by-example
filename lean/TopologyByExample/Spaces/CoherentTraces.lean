/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# A topology from traces of coherent functions

Represent each countable ordinal by the graph of a finite-to-one function
on its predecessors, with positive values, and give the ordinal itself the
value zero. A basic neighbourhood of a graph asks that below a fixed ordinal
and a fixed value, another graph have no additional entries.

A point is Gδ by looking at all values up to and including its own ordinal.
On a fixed countable initial segment there are only countably many traces,
since the functions agree there up to finite modifications.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CoherentTraces

open OmegaOne

/-- A countable ordinal represented by its marked graph. -/
structure Point where
  /-- The underlying ordinal. -/
  ord : OmegaOne

/-- The space has one point for each countable ordinal. -/
instance : Uncountable Point :=
  Function.Injective.uncountable (show Function.Injective Point.mk from fun _ _ h ↦
    congrArg Point.ord h)

/-- An input and a value of a marked function. -/
abbrev Entry := OmegaOne × ℕ

/-- The graph of the coherent function with a zero at the endpoint. -/
def graph (x : Point) : Set Entry :=
  {t | (t.1 = x.ord ∧ t.2 = 0) ∨
    (t.1 < x.ord ∧ t.2 = coherentSeq x.ord t.1 + 1)}

/-- Entries whose input lies in a prescribed initial segment. -/
def below (b : OmegaOne) : Set Entry := {t | t.1 < b}

/-- The entries up to a fixed value. -/
def low (n : ℕ) (x : Point) : Set Entry := {t | t ∈ graph x ∧ t.2 ≤ n}

/-- Finite-to-one functions have only finitely many entries up to a fixed value. -/
theorem finite_low (n : ℕ) (x : Point) : (low n x).Finite := by
  refine (((finite_coherentSeq_le x.ord n).image
    (fun a ↦ (a, coherentSeq x.ord a + 1))).insert (x.ord, 0)).subset ?_
  rintro ⟨a, k⟩ ⟨⟨h, e⟩ | ⟨h, e⟩, hk⟩
  · exact Or.inl (Prod.ext h e)
  · exact Or.inr ⟨a, ⟨h, (Nat.le_succ _).trans (e.ge.trans hk)⟩, Prod.ext rfl e.symm⟩

/-- A neighbourhood excludes additional low entries below a chosen bound. -/
def basic (x : Point) (b : OmegaOne) (n : ℕ) : Set Point :=
  {y | low n y ∩ below b ⊆ graph x}

/-- A graph satisfies its own restrictions. -/
theorem mem_basic (x : Point) (b : OmegaOne) (n : ℕ) : x ∈ basic x b n :=
  fun _ h ↦ h.1.1

/-- Increasing either bound gives a smaller neighbourhood. -/
theorem basic_anti {x : Point} {b c : OmegaOne} {m n : ℕ} (hb : b ≤ c) (hm : m ≤ n) :
    basic x c n ⊆ basic x b m :=
  fun _ hy _ h ↦ hy ⟨⟨h.1.1, h.1.2.trans hm⟩, lt_of_lt_of_le h.2 hb⟩

/-- The topology of upper bounds on the finite low traces. -/
instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ b n, basic x b n ⊆ U
  isOpen_univ x _ := ⟨⊥, 0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨b, m, h⟩ := hu x hx.1
    obtain ⟨c, n, g⟩ := hv x hx.2
    exact ⟨max b c, max m n, subset_inter
      ((basic_anti (le_max_left _ _) (le_max_left _ _)).trans h)
      ((basic_anti (le_max_right _ _) (le_max_right _ _)).trans g)⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨b, m, h⟩ := hu U hU x hxU
    exact ⟨b, m, h.trans (subset_sUnion_of_mem hU)⟩

/-- The defining neighbourhoods are open. -/
theorem isOpen_basic (x : Point) (b : OmegaOne) (n : ℕ) : IsOpen (basic x b n) := by
  intro y hy
  exact ⟨b, n, fun _ hz _ h ↦ hy ⟨⟨hz h, h.1.2⟩, h.2⟩⟩

/-- A graph with no additional entry through the marked coordinate must be
the original graph. -/
theorem gdelta_points (x : Point) : IsGδ ({x} : Set Point) := by
  obtain ⟨b, hb⟩ := exists_gt x.ord
  refine isGδ_iff_eq_iInter_nat.mpr ⟨basic x b, isOpen_basic x b, ?_⟩
  ext y
  constructor
  · rintro rfl
    exact mem_iInter.mpr (mem_basic _ _)
  · intro hy
    have hs : graph y ∩ below b ⊆ graph x :=
      fun t ht ↦ mem_iInter.mp hy t.2 ⟨⟨ht.1, le_rfl⟩, ht.2⟩
    rcases le_or_gt y.ord x.ord with h | h
    · have hm : (y.ord, 0) ∈ graph x :=
        hs ⟨Or.inl ⟨rfl, rfl⟩, h.trans_lt hb⟩
      have he : y.ord = x.ord := hm.elim And.left fun h ↦ (Nat.succ_ne_zero _ h.2.symm).elim
      exact mem_singleton_iff.mpr (by cases x; cases y; exact congrArg Point.mk he)
    · have hm : (x.ord, coherentSeq y.ord x.ord + 1) ∈ graph x :=
        hs ⟨Or.inr ⟨h, rfl⟩, hb⟩
      exact hm.elim (fun h ↦ (Nat.succ_ne_zero _ h.2).elim)
        fun h ↦ (lt_irrefl _ h.1).elim

/-- The trace of a marked graph on a fixed initial segment. -/
def trace (b : OmegaOne) (x : Point) := graph x ∩ below b

private theorem trace_mem {b : OmegaOne} {x : Point} {t : Entry} (hb : b ≤ x.ord)
    (ht : t.1 < b) : t ∈ trace b x ↔ t.2 = coherentSeq x.ord t.1 + 1 := by
  have h := ht.trans_le hb
  simp only [trace, graph, below, mem_inter_iff, mem_ofPred_eq, h.ne, h, ht,
    false_and, false_or, true_and, and_true]

/-- On any countable initial segment there are only countably many traces. -/
theorem countable_trace (b : OmegaOne) : (range (trace b)).Countable := by
  let ref := trace b ⟨b⟩
  let D := {s : Set Entry | s.Finite ∧ s ⊆ below b}
  have hb : (below b).Countable := by
    refine ((countable_Iio b).prod (countable_univ (α := ℕ))).mono ?_
    intro t ht
    exact ⟨ht, mem_univ _⟩
  have hd : D.Countable := countable_ofPred_finite_subset hb
  let restore (p : Set Entry × Set Entry) := (ref \ p.1) ∪ p.2
  refine (((countable_Iic b).image (fun a ↦ trace b ⟨a⟩)).union
    ((hd.prod hd).image restore)).mono ?_
  rintro _ ⟨x, rfl⟩
  rcases le_or_gt x.ord b with h | h
  · exact Or.inl ⟨x.ord, h, rfl⟩
  have hf := finite_coherentSeq_ne h
  refine Or.inr ⟨(ref \ trace b x, trace b x \ ref), ⟨⟨?_, fun _ ht ↦ ht.1.2⟩,
    ⟨?_, fun _ ht ↦ ht.1.2⟩⟩, ?_⟩
  · refine (hf.image (fun a ↦ (a, coherentSeq b a + 1))).subset ?_
    intro t ht
    have e := (trace_mem (x := ⟨b⟩) le_rfl ht.1.2).mp ht.1
    exact ⟨t.1, ⟨ht.1.2, fun he ↦ ht.2 ((trace_mem h.le ht.1.2).mpr
      (e.trans (congrArg Nat.succ he.symm)))⟩, Prod.ext rfl e.symm⟩
  · refine (hf.image (fun a ↦ (a, coherentSeq x.ord a + 1))).subset ?_
    intro t ht
    have e := (trace_mem h.le ht.1.2).mp ht.1
    exact ⟨t.1, ⟨ht.1.2, fun he ↦ ht.2 ((trace_mem (x := ⟨b⟩) le_rfl ht.1.2).mpr
      (e.trans (congrArg Nat.succ he)))⟩, Prod.ext rfl e.symm⟩
  · change (ref \ (ref \ trace b x)) ∪ (trace b x \ ref) = trace b x
    ext t
    simp only [mem_union, mem_sdiff]
    tauto

/-- Repeatedly enlarge an initial segment. For each finite set of entries
one enlargement below the common bound introduces none of those entries. -/
theorem stable_bound (step : OmegaOne → OmegaOne) (hstep : ∀ a, a ≤ step a) :
    ∃ d, ∀ S : Set Entry, S.Finite → ∃ a, step a ≤ d ∧ S ∩ below (step a) ⊆ below a := by
  let a (k : ℕ) := step^[k] ⊥
  have ea (k : ℕ) : a (k + 1) = step (a k) := Function.iterate_succ_apply' _ _ _
  have ha : Monotone a := monotone_nat_of_le_succ fun k ↦ (ea k).symm ▸ hstep (a k)
  obtain ⟨d, hd⟩ := bddAbove_of_countable (countable_range a)
  refine ⟨d, fun S hs ↦ ?_⟩
  obtain ⟨I, hi, hI⟩ :=
    finite_subset_iUnion (hs.inter_of_left (⋃ k, below (a k))) inter_subset_right
  obtain ⟨k, hk⟩ := hi.bddAbove
  refine ⟨a k, ?_⟩
  rw [← ea]
  refine ⟨hd (mem_range_self _), fun t ht ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hI ⟨ht.1, mem_iUnion.mpr ⟨k + 1, ht.2⟩⟩)
  exact lt_of_lt_of_le h (ha (hk hj))

end TopologyByExample.CoherentTraces
