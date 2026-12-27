/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreIntegers
public import TopologyByExample.Theorems.EscapingMorePermutations
public import TopologyByExample.Theorems.EscapingMoreDense
public import TopologyByExample.Theorems.EscapingMoreInversion

/-!
# Homeomorphisms of an escaping trace extension

Use the dense set of isolated integers for the orbit obstructions.
One sequence suffices for the permutation properties, and sequences
chosen in arbitrary infinite subsets give the compact-open test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology IsolatedSequences

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem no_open_orbits : ¬ OpenOrbitsSpace M.Space :=
  not_open_orbits M.integers_dense M.isolated_integers M.nondiscrete

theorem no_cdh : ¬ CountableDenseHomogeneousSpace M.Space :=
  not_cdh M.integers_dense M.isolated_integers (countable_range _) M.nondiscrete

variable [T2Space X]

theorem full : FullPermutationActions.Realises ℕ M.Space := by
  obtain ⟨a, p, hi, ho, ht⟩ := M.isolated_sequence
  exact realises ht hi ho

theorem homeo_uncountable : ¬ CountableHomeomorphismGroup M.Space :=
  FullPermutationActions.not_countable M.full

theorem homeo_nonabelian : ¬ AbelianHomeomorphismGroup M.Space :=
  FullPermutationActions.not_abelian M.full

theorem homeo_infinite_order : ¬ TorsionHomeomorphismGroup M.Space :=
  FullPermutationActions.not_torsion M.full

theorem nontrivial_stabilizers :
    ∀ x : M.Space, ∃ h : M.Space ≃ₜ M.Space, h x = x ∧ h ≠ Homeomorph.refl M.Space := by
  obtain ⟨a, p, hi, ho, ht⟩ := M.isolated_sequence
  exact stabilizers ht hi ho

theorem compact_open : CompactOpenHomeoGroup M.Space ↔ CompactSpace X :=
  (compact_open_iff M.integers_dense M.isolated_integers M.integer_sequences).trans M.compact_iff

theorem not_compact_open (h : ¬ CountablyCompactSpace X) : ¬ CompactOpenHomeoGroup M.Space :=
  fun he ↦ M.not_countably_compact h (by
    have := M.compact_iff.mpr (M.compact_open.mp he)
    infer_instance)

end TopologyByExample.EscapingTraces.Data
