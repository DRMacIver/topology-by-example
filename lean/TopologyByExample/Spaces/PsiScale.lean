/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiEnumerations
public import TopologyByExample.Spaces.PsiProfiles
public import TopologyByExample.Theorems.TinyBundle047

/-!
# Pseudonormal Ψ-spaces of size 𝔟

Use the graphs of an unbounded increasing scale. A countable collection
of graphs has a strict upper index. Cutting the graphs below the next
function handles all higher indices. There are fewer than 𝔟 earlier
outsiders, so a common eventual bound handles them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Function

namespace TopologyByExample.PsiPartitions

open CardinalCharacteristics

/-- A scale of length the bounding number. -/
structure Scale where
  /-- The increasing functions of the scale. -/
  f : BoundingIndex → ℕ → ℕ
  /-- Each function is strictly increasing. -/
  strict : ∀ i, StrictMono (f i)
  /-- Distinct levels are eventually strictly ordered. -/
  lt : ∀ ⦃i j⦄, i < j → ∀ᶠ n in atTop, f i n < f j n
  /-- No function eventually dominates the entire scale. -/
  unbounded : IsUnbounded (range f)

namespace Scale

/-- A fixed scale witnessing existence. -/
def exampleScale : Scale := by
  choose f hf hi hu using exists_bounding_scale
  exact ⟨f, hf, fun {_ _} h ↦ hi _ _ h, hu⟩

variable (s : Scale)

/-- The coded graph at a level of the scale. -/
def pair (i : BoundingIndex) (n : ℕ) : ℕ := Nat.pair n (s.f i n)

/-- Distinct functions take different values at all sufficiently large inputs. -/
theorem eventually_ne {i j : BoundingIndex} (h : i ≠ j) :
    ∀ᶠ n in atTop, s.f i n ≠ s.f j n := by
  rcases h.lt_or_gt with h | h
  · exact (s.lt h).mono fun _ hn ↦ hn.ne
  exact (s.lt h).mono fun _ hn ↦ hn.ne'

/-- The graphs form an almost disjoint family. -/
def graphs : Data BoundingIndex where
  trace i := range (s.pair i)
  infinite _ := infinite_range_of_injective fun _ _ h ↦ (Nat.pair_eq_pair.mp h).1
  finite i j h := by
    obtain ⟨k, hk⟩ := eventually_atTop.1 (s.eventually_ne h)
    apply ((finite_Iio k).image (s.pair i)).subset
    rintro _ ⟨⟨n, rfl⟩, m, he⟩
    obtain ⟨rfl, e⟩ := Nat.pair_eq_pair.mp he
    exact ⟨m, lt_of_not_ge fun h ↦ hk m h e.symm, rfl⟩

/-- Every countable list of indices is bounded strictly in the index order. -/
theorem strict_bound (e : ℕ → BoundingIndex) : ∃ b, ∀ i, e i < b := by
  let s := exampleScale
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range (s.f ∘ e)) (mk_range_le.trans_lt (mk_nat.trans_lt aleph0_lt_boundingNumber))
  by_contra hn
  apply s.unbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨a, rfl⟩
  obtain ⟨i, hi⟩ := not_forall.mp (not_exists.mp hn a)
  have h : s.f (e i) ≤ᶠ[atTop] g := hg _ (mem_range_self i)
  rcases (le_of_not_gt hi).eq_or_lt with ha | ha
  · rwa [ha]
  exact EventuallyLE.trans ((s.lt ha).mono fun _ h ↦ h.le) h

/-- A common threshold for all earlier outsiders. -/
private theorem thresholds (e : ℕ → BoundingIndex) (b : BoundingIndex) :
    ∃ g : ℕ → ℕ, ∀ a < b, a ∉ range e →
      ∀ᶠ n in atTop, ∀ i, g i ≤ n → s.f (e i) n ≠ s.f a n := by
  have he (a : Iio b) (i : ℕ) :
      ∃ k : ℕ, a.val ∉ range e → ∀ n ≥ k, s.f (e i) n ≠ s.f a.val n := by
    by_cases h : a.val ∈ range e
    · exact ⟨0, fun hn ↦ (hn h).elim⟩
    obtain ⟨k, hk⟩ := eventually_atTop.1 (s.eventually_ne (show e i ≠ a.val from
      fun h' ↦ h ⟨i, h'⟩))
    exact ⟨k, fun _ ↦ hk⟩
  choose k hk using he
  obtain ⟨g, hg⟩ := BoundingScale.bounded_history b k
  refine ⟨g, fun a ha han ↦ ?_⟩
  let t : Iio b := ⟨a, ha⟩
  obtain ⟨l, hl⟩ := eventually_atTop.1 (hg _ (mem_range_self t))
  have hf : ∀ᶠ n in atTop, ∀ i ∈ Iio l, s.f (e i) n ≠ s.f a n :=
    (finite_Iio l).eventually_all.mpr fun i _ ↦ s.eventually_ne fun h ↦ han ⟨i, h⟩
  filter_upwards [hf] with n hn i hi
  rcases lt_or_ge i l with h | h
  · exact hn i h
  exact hk t i han n ((hl i h).trans hi)

/-- Every countable set of tips has a partitioner. -/
theorem countablySeparated : s.graphs.CountablySeparated := by
  intro S hc
  rcases S.eq_empty_or_nonempty with rfl | hs
  · exact ⟨∅, fun _ h ↦ (notMem_empty _ h).elim, fun _ _ ↦ by simp⟩
  obtain ⟨e, rfl⟩ := hc.exists_eq_range hs
  obtain ⟨b, hb⟩ := strict_bound e
  obtain ⟨g, hg⟩ := s.thresholds e b
  let Z := {m | ∃ i n, g i ≤ n ∧ s.f (e i) n < s.f b n ∧ s.pair (e i) n = m}
  refine ⟨Z, s.graphs.partitions_of_eventually (u := s.pair) (fun _ ↦ rfl) ?_⟩
  intro a
  by_cases h : a ∈ range e
  · obtain ⟨i, rfl⟩ := h
    filter_upwards [s.lt (hb i), eventually_ge_atTop (g i)] with n hn hi
    exact iff_of_true ⟨i, n, hi, hn, rfl⟩ (mem_range_self i)
  have hn : ∀ᶠ n in atTop, s.pair a n ∉ Z := by
    rcases lt_or_ge a b with ha | ha
    · filter_upwards [hg a ha h] with n hn
      rintro ⟨i, m, hi, _, he⟩
      obtain ⟨rfl, h'⟩ := Nat.pair_eq_pair.mp he
      exact hn i hi h'
    have he : ∀ᶠ n in atTop, s.f b n ≤ s.f a n := by
      rcases ha.eq_or_lt with rfl | h'
      · exact Eventually.of_forall fun _ ↦ le_rfl
      exact (s.lt h').mono fun _ hh ↦ hh.le
    filter_upwards [he] with n hn
    rintro ⟨i, m, _, hi, he'⟩
    obtain ⟨rfl, h'⟩ := Nat.pair_eq_pair.mp he'
    exact (hi.trans_le hn).ne h'
  exact hn.mono fun _ h' ↦ iff_of_false h' h

/-- The scale graph space is pseudonormal. -/
theorem pseudonormalSpace : PseudonormalSpace s.graphs.Space :=
  s.graphs.pseudonormalSpace_iff.mpr s.countablySeparated

/-- The graph space has cardinality precisely the bounding number. -/
theorem cardinality : #s.graphs.Space = boundingNumber := by
  rw [s.graphs.cardinality, cardinal_boundingIndex]
  exact Cardinal.add_eq_right aleph0_lt_boundingNumber.le aleph0_lt_boundingNumber.le

/-- The tips are uncountable. -/
theorem uncountable : Uncountable BoundingIndex :=
  aleph0_lt_mk_iff.mp (aleph0_lt_boundingNumber.trans_eq cardinal_boundingIndex.symm)

end Scale

end TopologyByExample.PsiPartitions
