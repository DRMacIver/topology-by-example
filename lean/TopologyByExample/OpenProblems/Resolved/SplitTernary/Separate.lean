/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitTernary.Split

/-!
# A separately continuous weak selection on the split space

Orient distinct branches according to the ternary tournament, and on each branch put the
minus copy before the plus copy. Both strict rays at each point are open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SplitTernary

open TopologicalSpace

open RecentProgress3Part2

/-- The comparison extended across each split. -/
def Before (p q : Point) : Prop :=
  Ahead p.path q.path ∨ ∃ x : Branch, p = ⟨x, false⟩ ∧ q = ⟨x, true⟩

variable {p q : Point}

/-- The extended comparison is asymmetric. -/
theorem Before.asymm (h : Before p q) : ¬ Before q p := by
  rcases h with h | ⟨x, rfl, rfl⟩
  · rintro (g | ⟨x, rfl, rfl⟩)
    · exact h.asymm g
    · exact h.ne rfl
  · rintro (g | ⟨y, he, _⟩)
    · exact g.ne rfl
    · cases he

/-- The extended comparison decides each pair of distinct points. -/
theorem before_or (h : p ≠ q) : Before p q ∨ Before q p := by
  rcases p with ⟨x, b⟩
  rcases q with ⟨y, c⟩
  by_cases h' : x = y
  · subst y
    cases b <;> cases c
    · contradiction
    · exact Or.inl (Or.inr ⟨_, rfl, rfl⟩)
    · exact Or.inr (Or.inr ⟨_, rfl, rfl⟩)
    · contradiction
  exact (ahead_or h').imp Or.inl Or.inl

/-- Lower rays are open. -/
theorem lower (p : Point) : IsOpen {q | Before q p} := by
  rintro q (h | ⟨x, rfl, rfl⟩)
  · obtain ⟨n, hn⟩ := h.stable
    exact ⟨n, fun t ht _ => Or.inl (hn _ _ ht (fun _ _ => rfl))⟩
  · refine ⟨0, ?_⟩
    rintro t _ (rfl | ⟨_, ht⟩ | ⟨h, _⟩)
    · exact Or.inr ⟨x, rfl, rfl⟩
    · exact Or.inl ht
    · contradiction

/-- Upper rays are open. -/
theorem upper (p : Point) : IsOpen {q | Before p q} := by
  rintro q (h | ⟨x, rfl, rfl⟩)
  · obtain ⟨n, hn⟩ := h.stable
    exact ⟨n, fun t ht _ => Or.inl (hn _ _ (fun _ _ => rfl) ht)⟩
  · refine ⟨0, ?_⟩
    rintro t _ (rfl | ⟨h, _⟩ | ⟨_, ht⟩)
    · exact Or.inr ⟨x, rfl, rfl⟩
    · contradiction
    · exact Or.inl ht

open Classical in
/-- Select the earlier point in the tournament. -/
def pick (z : Point × Point) := if Before z.1 z.2 then z.1 else z.2

/-- Reversing the pair leaves the selected point unchanged. -/
theorem symmetric (p q : Point) : pick (p, q) = pick (q, p) := by
  by_cases h : p = q
  · rw [h]
  rcases before_or h with h | h <;> simp [pick, h, h.asymm]

/-- Continuity with one argument fixed follows from openness of strict rays. -/
theorem separate (p : Point) : Continuous (fun q => pick (p, q)) := by
  refine continuous_def.mpr fun U hU => isOpen_iff_mem_nhds.mpr fun q hq => ?_
  change pick (p, q) ∈ U at hq
  by_cases h : p = q
  · subst q
    have hp : p ∈ U := by simpa [pick] using hq
    filter_upwards [hU.mem_nhds hp] with t ht
    change pick (p, t) ∈ U
    unfold pick
    split <;> assumption
  rcases before_or h with h | h
  · have hp : p ∈ U := by simpa [pick, h] using hq
    filter_upwards [(upper p).mem_nhds h] with t ht
    change pick (p, t) ∈ U
    exact (show pick (p, t) = p from ite_eq_left ht).symm ▸ hp
  · have hq' : q ∈ U := by simpa [pick, h.asymm] using hq
    filter_upwards [(lower p).mem_nhds h, hU.mem_nhds hq'] with t ht hu
    change pick (p, t) ∈ U
    exact (show pick (p, t) = t from ite_eq_right (Before.asymm ht)).symm ▸ hu

/-- Existence of a separately continuous weak selection. -/
theorem selection : HasSeparatelyContWeakSelection Point := by
  refine ⟨pick, ⟨symmetric, ?_⟩, separate, ?_⟩
  · intro p q
    unfold pick
    split
    · exact Or.inl rfl
    · exact Or.inr rfl
  · intro q
    have h : (fun p => pick (p, q)) = (fun p => pick (q, p)) := funext fun p => symmetric p q
    rw [h]
    exact separate q

end TopologyByExample.OpenProblems.Resolved.SplitTernary
