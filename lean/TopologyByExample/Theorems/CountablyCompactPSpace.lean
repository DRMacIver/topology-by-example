/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences

/-!
# Countably compact P-spaces are sequentially compact

Let `u` be a sequence in a countably compact P-space and let `y` be a cluster point of `u`. For
each index `n` such that some neighbourhood of `y` omits `u n`, choose an open such
neighbourhood. These countably many open sets intersect in an open neighbourhood of `y`, which
contains `u n` for infinitely many `n`; every such `u n` lies in every neighbourhood of `y`, so
the corresponding subsequence converges to `y`. No separation axiom is used.

Main result: `TopologyByExample.seqCompactSpace_of_countablyCompact_pSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably compact P-space is sequentially compact. -/
theorem seqCompactSpace_of_countablyCompact_pSpace [CountablyCompactSpace X] [PSpace X] :
    SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨y, -, hy⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt u
    (Eventually.of_forall fun _ ↦ mem_univ _)
  classical
  let S : Set ℕ := {n | ∀ U ∈ 𝓝 y, u n ∈ U}
  have hW : ∀ n, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ (n ∉ S → u n ∉ W) := by
    intro n
    by_cases hn : n ∈ S
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (h hn).elim⟩
    · simp only [S, mem_ofPred_eq, not_forall] at hn
      obtain ⟨U, hU, hnU⟩ := hn
      obtain ⟨W, hWU, hWo, hyW⟩ := mem_nhds_iff.1 hU
      exact ⟨W, hWo, hyW, fun _ h ↦ hnU (hWU h)⟩
  choose W hWo hyW hWn using hW
  have hV : IsOpen (⋂ n, W n) := PSpace.isOpen_iInter W hWo
  have hfreq : ∃ᶠ n in atTop, u n ∈ ⋂ n, W n :=
    hy.frequently (hV.mem_nhds (mem_iInter.2 hyW))
  have hS : ∃ᶠ n in atTop, n ∈ S := by
    refine hfreq.mono fun n hn ↦ ?_
    by_contra h
    exact hWn n h (mem_iInter.1 hn n)
  obtain ⟨φ, hφ, hφS⟩ := extraction_of_frequently_atTop hS
  exact ⟨y, mem_univ _, φ, hφ, tendsto_nhds.2 fun U hU hyU ↦
    Eventually.of_forall fun k ↦ hφS k U (hU.mem_nhds hyU)⟩

end TopologyByExample
