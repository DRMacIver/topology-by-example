/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.EfimovTree.Principle
import TopologyByExample.Theorems.Separation
import TopologyByExample.Forcing.EfimovTree.Compactum

/-!
# Topological properties of universes: the tree splitting principle

The compact space given by the tree splitting principle is hereditarily separable and completely
normal and has no nontrivial convergent sequences. So it is countably tight and not sequential, it
is not sequentially compact, and it is not perfectly normal. Hence the principle refutes the
statements `A`, `B` and `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open EfimovTree UniverseProperty CompactHausdorff

namespace UniverseRules

private theorem not_seqCompactSpace {X : Type} [TopologicalSpace X] [Infinite X]
    (h : ¬ HasNontrivialConvergentSequence X) : ¬ SeqCompactSpace X := fun _ ↦
  h (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr ‹_›))

/-- The tree splitting principle refutes `A`: some compact Hausdorff space of countable tightness
is not sequential. -/
theorem treeSplitting_imp_not_A (h : TreeSplitting) : ¬ A := fun hA ↦ by
  obtain ⟨X, _, _, _, _, _, _, hX⟩ := h.exists_compactum
  have := hA X inferInstance inferInstance hereditarilySeparable_countablyTight
  exact not_seqCompactSpace hX inferInstance

/-- The tree splitting principle refutes `B`: some completely normal compact Hausdorff space is not
sequentially compact. -/
theorem treeSplitting_imp_not_B (h : TreeSplitting) : ¬ B := fun hB ↦ by
  obtain ⟨X, _, _, _, _, _, _, hX⟩ := h.exists_compactum
  exact not_seqCompactSpace hX (hB X inferInstance inferInstance inferInstance)

/-- The tree splitting principle refutes `K`: some hereditarily separable compact Hausdorff space
is not perfectly normal. -/
theorem treeSplitting_imp_not_K (h : TreeSplitting) : ¬ K := fun hK ↦ by
  obtain ⟨X, _, _, _, _, _, _, hX⟩ := h.exists_compactum
  have := hK X
  have := firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace (X := X)
  exact not_seqCompactSpace hX inferInstance

end UniverseRules

end TopologyByExample
