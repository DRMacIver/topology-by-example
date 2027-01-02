/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Hard.Paths
public import Mathlib.Topology.Constructions
import Mathlib.Topology.Clopen
import Mathlib.Topology.Separation.Hausdorff

/-!
# Testing membership in a continuous image of Baire space by a tree

A candidate preimage determines a branch precisely when it passes all
the finite tests coming from the graph of the map. At each fixed node
the test depends on only finitely many coordinates of the input.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation.Direct.Hard

private abbrev Code := ℕ → ℕ

private theorem agree {p q : Code} {n : ℕ} (h : node p n = node q n) :
    ∀ i < n, p i = q i := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [node, node, List.cons.injEq] at h
    intro i hi
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h' | rfl
    · exact ih h.2 _ h'
    exact h.1

private theorem converges {a : ℕ → Code} {u : Code}
    (h : ∀ n, ∀ i < n, a n i = u i) : Tendsto a atTop (𝓝 u) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  exact (eventually_gt_atTop i).mono fun n hn ↦ (h n i hn).symm

private def trace (h : Code → Code) (u : Code) : Set (List ℕ) :=
  {s | ∃ p, node p s.length = s ∧ ∀ i < s.length, h p i = u i}

private theorem clopen_trace (h : Code → Code) (s : List ℕ) :
    IsClopen {u | s ∈ trace h u} := by
  let cut (u : Code) (i : Fin s.length) := u i
  have hc : Continuous cut := continuous_pi fun i ↦ continuous_apply i.val
  let V := {v : Fin s.length → ℕ | ∃ p, node p s.length = s ∧ cut (h p) = v}
  have he : {u | s ∈ trace h u} = cut ⁻¹' V := by
    ext u
    constructor
    · rintro ⟨p, hp, ha⟩
      exact ⟨p, hp, funext fun i ↦ ha i i.isLt⟩
    rintro ⟨p, hp, ha⟩
    exact ⟨p, hp, fun i hi ↦ congrFun ha ⟨i, hi⟩⟩
  rw [he]
  exact (isClopen_discrete V).preimage hc

private theorem trace_branch {h : Code → Code} (hc : Continuous h) (u : Code) :
    u ∈ range h ↔ ∃ p, ∀ n, node p n ∈ trace h u := by
  constructor
  · rintro ⟨p, rfl⟩
    exact ⟨p, fun n ↦ ⟨p, by rw [length_node], fun _ _ ↦ rfl⟩⟩
  rintro ⟨p, hp⟩
  have hw (n : ℕ) : ∃ q, node q n = node p n ∧ ∀ i < n, h q i = u i := by
    simpa only [trace, mem_ofPred_eq, length_node] using hp n
  choose q hq ha using hw
  have ht : Tendsto q atTop (𝓝 p) := converges fun n ↦ agree (hq n)
  exact ⟨p, tendsto_nhds_unique ((hc.tendsto p).comp ht) (converges ha)⟩

/-- The range of a continuous map of Baire space is tested by the
existence of a branch in a tree with clopen node tests. -/
public theorem trees_of_continuous {h : (ℕ → ℕ) → ℕ → ℕ} (hc : Continuous h) :
    ∃ T : (ℕ → ℕ) → Set (List ℕ), (∀ s, IsClopen {u | s ∈ T u}) ∧
      (∀ u s m, m :: s ∈ T u → s ∈ T u) ∧
      ∀ u, u ∈ range h ↔ ∃ p, ∀ n, node p n ∈ T u := by
  refine ⟨trace h, clopen_trace h, ?_, trace_branch hc⟩
  rintro u s m ⟨p, hp, ha⟩
  rw [List.length_cons, node, List.cons.injEq] at hp
  exact ⟨p, hp.2, fun i hi ↦ ha i (Nat.lt_succ_of_lt hi)⟩

end TopologyByExample.Alpha.Transversal.Separation.Direct.Hard
