/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCover
public import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Separation.Hausdorff

/-!
# The topology of unordered pairs in the Hilbert cube

Ordered pairs of distinct points form an open subspace of a compact Hausdorff
space with a countable base. The orbit relation is closed, so the unordered
pairs form a locally compact Hausdorff space with a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.HilbertPairs

/-- The orbit relation is the union of the diagonal and the graph of the swap. -/
theorem hausdorff : T2Space Space := by
  apply (t2Space_iff_of_isOpenQuotientMap quotient_covering.isOpenQuotientMap).mpr
  simp only [project_eq_iff]
  exact (isClosed_eq continuous_fst continuous_snd).union
    (isClosed_eq continuous_fst (continuous_opposite.comp continuous_snd))

/-- Removing the diagonal and then taking the open quotient preserves local compactness. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  have ho : IsOpen {p : Cube × Cube | p.1 ≠ p.2} :=
    isOpen_ne_fun continuous_fst continuous_snd
  have : LocallyCompactSpace Total := ho.locallyCompactSpace
  exact quotient_covering.isOpenQuotientMap.locallyCompactSpace

/-- The images of a countable base for the ordered pairs form a base for the quotient. -/
theorem secondCountable : SecondCountableTopology Space := by
  have : SecondCountableTopology Total :=
    secondCountableTopology_induced Total (Cube × Cube) Subtype.val
  exact quotient_covering.isOpenQuotientMap.secondCountableTopology

end TopologyByExample.HilbertPairs
