/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphJobs
public import Mathlib.Data.Nat.Pairing

/-!
# Diagonal scheduling along an increasing graph

At stage n use the pair (i,j) coded by n to match the j-th point
in the graph at stage i on both sides. Since i ≤ n the graph is
already available.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Move

variable {a : Frame} {J : Jobs}

private theorem enum_exists (u : Move a) : ∃ f : ℕ → Plane, u.r.graph = range f :=
  u.r.countable.exists_eq_range (a.D.property.2.nonempty.mono u.r.source)

/-- A sequence of moves covering the final graph in both directions. -/
structure Run (J : Jobs) (s : ℕ → Move a) : Prop where
  mono : Monotone s
  covers : ∀ i, ∀ p ∈ (s i).r.graph, ∃ n, p.1 ∈ (s n).r.marks ∧ (s n).r.Reached p
  shrinks : ∀ n, (s n).U ⊆ control.sets n (s n).r.d
  protects : ∀ n, ∀ e ∈ (s (n + 1)).U, Draft.Frozen (s (n + 1)).r.marks (s (n + 1)).r.d e →
    J n (s (n + 1)).r.marks e

theorem run_exists (h : Available a J) (r : Room a) :
    ∃ s : ℕ → Move a, (s 0).r = r ∧ Run J s := by
  obtain ⟨U, hu, hc, ht⟩ := exists_mem_nhds_isClosed_subset (control.near 0 r.d)
  let start : Move a := ⟨r, U, hc, hu⟩
  choose f hf using fun u : Move a ↦ enum_exists u
  choose nextMove spec using next_exists h
  let step : ∀ n : ℕ, (∀ i, i < n → Move a) → Move a
    | 0, _ => start
    | n + 1, b =>
      let i := (Nat.unpair n).1
      let j := (Nat.unpair n).2
      nextMove n (f (b i (Nat.lt_succ_of_le (Nat.unpair_left_le n))) j) (b n (Nat.lt_succ_self n))
  let s := wellFounded_lt.fix (C := fun _ : ℕ ↦ Move a) step
  have he (n) : s n = step n (fun i _ ↦ s i) :=
    WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ Move a) step n
  have h0 : s 0 = start := he _
  have hn (n) : Next J n (f (s (Nat.unpair n).1) (Nat.unpair n).2) (s n) (s (n + 1)) := by
    rw [he (n + 1)]
    exact spec _ _ _
  have hm : Monotone s := monotone_nat_of_le_succ fun n ↦ (hn n).grows
  refine ⟨s, congrArg Move.r h0, hm, ?_, ?_, fun n ↦ (hn n).secures⟩
  · intro i p hp
    rw [hf] at hp
    obtain ⟨j, rfl⟩ := hp
    let n := Nat.pair i j
    refine ⟨n + 1, ?_⟩
    have hz := (hn n).meets
    rw [show Nat.unpair n = (i, j) from Nat.unpair_pair i j] at hz
    apply hz
    apply (hm (show i ≤ n from Nat.left_le_pair i j)).1.1
    rw [hf]
    exact mem_range_self j
  rintro (_ | n)
  · rw [h0]; exact ht
  exact (hn n).small

end Move

end TopologyByExample.JonesGraph
