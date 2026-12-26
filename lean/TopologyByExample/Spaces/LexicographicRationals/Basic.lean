/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.NNRat.Encodable
public import Mathlib.Data.NNRat.Lemmas
public import Mathlib.Order.PiLex
public import TopologyByExample.Axioms.Diamond

/-!
# A lexicographic power of the nonnegative rationals

The lexicographic order topology on strings of length ω₁ gives a useful
limit for countable sequences of prefixes. Varying a digit downwards at
strictly increasing coordinates forces convergence to an eventually zero
string.

This is a variant of the binary example of Dias and Tall, *Indestructibility
of compact spaces*, arXiv:1211.1719v2, Theorem 1.9.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.LexicographicRationals

/-- The first uncountable ordinal. -/
abbrev Index := OrdinalCombinatorics.OmegaOne

/-- Strings of nonnegative rationals of length ω₁, ordered lexicographically. -/
def Space := Lex (Index → ℚ≥0)

instance : LinearOrder Space := inferInstanceAs (LinearOrder (Lex (Index → ℚ≥0)))

instance : TopologicalSpace Space := Preorder.topology _

instance : OrderTopology Space := ⟨rfl⟩

instance : T2Space Space := inferInstance

/-- The initial segment below a coordinate determines a cylinder. -/
def cylinder (x : Space) (a : Index) : Set Space := {y | ∀ i < a, y i = x i}

/-- The strings first differing from a given string at coordinate a, to its left. -/
def left (x : Space) (a : Index) : Set Space := {y ∈ cylinder x a | y a < x a}

/-- End a string at a given coordinate by appending zeros. -/
def truncate (x : Space) (a : Index) : Space :=
  toLex fun i ↦ if i < a then x i else 0

/-- Every neighbourhood contains a cylinder with the given centre. -/
theorem exists_cylinder {x : Space} {U : Set Space} (hU : U ∈ 𝓝 x) :
    ∃ a, cylinder x a ⊆ U := by
  by_contra h
  choose f hf hn using fun a ↦ not_subset.mp (not_exists.mp h a)
  have hl : Tendsto f atTop (𝓝 x) := by
    refine tendsto_order.mpr ⟨?_, ?_⟩
    · rintro y ⟨i, hi, hlt⟩
      filter_upwards [eventually_gt_atTop i] with a ha
      exact ⟨i, fun j hj ↦ (hi j hj).trans (hf a j (lt_trans hj ha)).symm,
        hlt.trans_eq (hf a i ha).symm⟩
    · rintro y ⟨i, hi, hlt⟩
      filter_upwards [eventually_gt_atTop i] with a ha
      exact ⟨i, fun j hj ↦ (hf a j (lt_trans hj ha)).trans (hi j hj),
        (hf a i ha).trans_lt hlt⟩
  obtain ⟨a, ha⟩ := (hl.eventually hU).exists
  exact hn a ha

/-- Along strictly increasing coordinates, the sets of strings first differing
to the left converge to one eventually zero string. -/
theorem left_limit (x : Space) {a : ℕ → Index} (ha : StrictMono a) :
    ∃ b, ∀ U ∈ 𝓝 (truncate x b), ∃ n, left x (a n) ⊆ U := by
  classical
  obtain ⟨b, hb⟩ := wellFounded_lt.has_min {b | ∀ n, a n < b} (by
    obtain ⟨c, hc⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range a)
    exact ⟨c, fun n ↦ hc (mem_range_self n)⟩)
  have hab : ∀ n, a n < b := hb.1
  have hco (i : Index) (hi : i < b) : ∃ n, i < a n := by
    by_contra! h
    exact hb.2 i (fun n ↦ (ha (Nat.lt_succ_self n)).trans_le (h _)) hi
  refine ⟨b, fun U hU ↦ ?_⟩
  by_contra h
  choose f hf hn using fun n ↦ not_subset.mp (not_exists.mp h n)
  have hl : Tendsto f atTop (𝓝 (truncate x b)) := by
    refine tendsto_order.mpr ⟨?_, fun y hy ↦ Eventually.of_forall fun n ↦ ?_⟩
    · rintro y ⟨i, hi, hlt⟩
      have hib : i < b := by
        by_contra hn
        simp [truncate, hn] at hlt
      obtain ⟨m, hm⟩ := hco i hib
      filter_upwards [eventually_ge_atTop m] with n hmn
      have hia := hm.trans_le (ha.monotone hmn)
      have he (j : Index) (hj : j ≤ i) : truncate x b j = f n j := by
        simpa [truncate, hj.trans_lt hib] using ((hf n).1 j (hj.trans_lt hia)).symm
      exact ⟨i, fun j hj ↦ (hi _ hj).trans (he j (le_of_lt hj)),
        hlt.trans_eq (he i le_rfl)⟩
    · refine lt_trans ?_ hy
      refine ⟨a n, fun j hj ↦ ?_, ?_⟩
      · simpa [truncate, lt_trans hj (hab n)] using (hf n).1 j hj
      simpa [truncate, hab n] using (hf n).2
  obtain ⟨n, hn'⟩ := (hl.eventually hU).exists
  exact hn n hn'

end TopologyByExample.LexicographicRationals
