/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerSpace
public import TopologyByExample.Theorems.EscapingMoreDetection
public import TopologyByExample.Theorems.EscapingMoreDense
public import TopologyByExample.Theorems.EscapingMorePermutations

/-!
# Homeomorphism groups of γℕ-spaces

The isolated integers form a countable dense nonclosed set. A convergent
sequence among them supports all permutations, while the isolated-point
criterion excludes continuous inversion for the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Topology IsolatedSequences


variable (C : Chain)

theorem not_discrete : ¬ DiscreteTopology C.Space := by
  intro h
  obtain ⟨n, hn⟩ := closure_minimal Subset.rfl (isClosed_discrete _)
    (C.marked.dense (C.marked.old ⊥))
  exact C.marked.apart ⊥ n hn.symm

theorem isolated : ∀ x ∈ range C.marked.added, IsOpen {x} :=
  forall_mem_range.mpr C.marked.isolated

theorem no_open_orbits : ¬ OpenOrbitsSpace C.Space :=
  not_open_orbits C.marked.dense C.isolated C.not_discrete

theorem no_cdh : ¬ CountableDenseHomogeneousSpace C.Space :=
  not_cdh C.marked.dense C.isolated (countable_range _) C.not_discrete

theorem full : FullPermutationActions.Realises ℕ C.Space := by
  obtain ⟨a, p, hi, ha, ht⟩ :=
    (Detects.sequential _).for_dense C.marked.dense C.isolated C.not_discrete
  exact realises ht hi (fun n ↦ C.isolated _ (ha n))

theorem homeo_uncountable : ¬ CountableHomeomorphismGroup C.Space :=
  FullPermutationActions.not_countable C.full

theorem homeo_nonabelian : ¬ AbelianHomeomorphismGroup C.Space :=
  FullPermutationActions.not_abelian C.full

theorem homeo_infinite_order : ¬ TorsionHomeomorphismGroup C.Space :=
  FullPermutationActions.not_torsion C.full

theorem not_compact_open : ¬ CompactOpenHomeoGroup C.Space :=
  fun _ ↦ C.system.noncompact
    (compact_of_detection C.marked.dense C.isolated C.not_discrete (Detects.sequential _))

end TopologyByExample.GammaTowers.Chain
