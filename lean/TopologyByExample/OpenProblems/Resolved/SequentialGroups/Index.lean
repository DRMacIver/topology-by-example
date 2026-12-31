/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Trimming
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Set.Finite.Lattice

/-!
# Tests indexed by a cover in a sequential space

A point in the closure of a countable union either belongs to the closure
of one member or admits countably many infinite sets of indices testing
closure at the point. This is the index-set argument of Shibakov,
*No interesting sequential groups*, Lemma 13.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {X : Type} [TopologicalSpace X] {S : ℕ → Set X} {x : X}

/-- Infinite sets of indices testing closure at a point. -/
def TestedAt (S : ℕ → Set X) (x : X) : Prop :=
  ∃ Z : ℕ → Set ℕ, (∀ i, (Z i).Infinite) ∧ ∀ Y : Set X,
    (∀ i, (Z i ∩ {j | S j ⊆ Y}).Infinite) → x ∈ closure Y

private theorem tested_of_tendsto {u : ℕ → X} (ht : Tendsto u atTop (𝓝 x))
    (hu : ∀ n, TestedAt S (u n)) : TestedAt S x := by
  choose Z hi hz using hu
  refine ⟨fun n ↦ Z n.unpair.1 n.unpair.2, fun _ ↦ hi _ _, fun Y hy ↦ ?_⟩
  refine isClosed_closure.mem_of_tendsto ht (.of_forall fun n ↦ hz n Y fun i ↦ ?_)
  simpa only [Nat.unpair_pair] using hy (Nat.pair n i)

private theorem tested_of_indices {u : ℕ → X} (ht : Tendsto u atTop (𝓝 x))
    (j : ℕ → ℕ) (hj : Tendsto j atTop atTop) (hu : ∀ n, u n ∈ closure (S (j n))) :
    TestedAt S x := by
  refine ⟨fun _ ↦ range j, fun _ h ↦ ?_, fun Y hy ↦ ?_⟩
  · obtain ⟨b, hb⟩ := h.bddAbove
    obtain ⟨n, hn⟩ := (hj.eventually (eventually_gt_atTop b)).exists
    exact hn.not_ge (hb (mem_range_self n))
  · refine isClosed_closure.mem_of_frequently_of_tendsto ?_ ht
    intro hn
    obtain ⟨k, hk⟩ := eventually_atTop.mp hn
    refine hy 0 (((finite_lt_nat k).image j).subset ?_)
    rintro _ ⟨⟨n, rfl⟩, hsub⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hk n h (closure_mono hsub (hu n)), rfl⟩

/-- The only obstruction to testing a limit is a single piece of the cover
whose closure contains infinitely many terms. -/
theorem tested_or_recurring {u : ℕ → X} (ht : Tendsto u atTop (𝓝 x))
    (hu : ∀ᶠ n in atTop, TestedAt S (u n) ∨ ∃ j, u n ∈ closure (S j)) :
    TestedAt S x ∨ ∃ j, ∃ᶠ n in atTop, u n ∈ closure (S j) := by
  by_cases h : ∃ᶠ n in atTop, TestedAt S (u n)
  · obtain ⟨φ, hφ, hp⟩ := extraction_of_frequently_atTop h
    exact .inl (tested_of_tendsto (ht.comp hφ.tendsto_atTop) hp)
  have hf : ∀ᶠ n in atTop, ∃ j, u n ∈ closure (S j) := by
    filter_upwards [hu, not_frequently.mp h] with n hn h'
    exact hn.resolve_left h'
  obtain ⟨φ, hφ, hp⟩ := extraction_of_frequently_atTop hf.frequently
  choose j hj using hp
  rcases recurring_or_tendsto j with ⟨i, hi⟩ | htj
  · refine .inr ⟨i, fun hn ↦ hi ?_⟩
    filter_upwards [hφ.tendsto_atTop.eventually hn] with k hk e
    exact hk (e ▸ hj k)
  · exact .inl (tested_of_indices (ht.comp hφ.tendsto_atTop) j htj hj)

/-- The alternative holds on the whole closure of the union. -/
theorem tested_or_piece [SequentialSpace X] (hx : x ∈ closure (⋃ j, S j)) :
    TestedAt S x ∨ ∃ j, x ∈ closure (S j) := by
  let B := {y | TestedAt S y ∨ ∃ j, y ∈ closure (S j)}
  have hb : IsSeqClosed B := by
    intro u y hu ht
    rcases tested_or_recurring (S := S) ht (.of_forall hu) with h | ⟨j, hj⟩
    · exact .inl h
    · exact .inr ⟨j, isClosed_closure.mem_of_frequently_of_tendsto hj ht⟩
  refine closure_minimal (t := B) ?_ hb.isClosed hx
  intro y hy
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  exact .inr ⟨j, subset_closure hj⟩

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
