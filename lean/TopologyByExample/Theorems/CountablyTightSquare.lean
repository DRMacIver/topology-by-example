/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableProduct
import TopologyByExample.Theorems.Separation

/-!
# Squaring a countably tight compactum without convergent sequences

An infinite compactum without injective convergent sequences cannot be
perfectly normal, as this would give first countability. Katětov's product
obstruction applies when a countable set in the second factor has a point
in its closure outside the set. Countable tightness provides such a set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Topology TopologicalSpace

namespace TopologyByExample

open CompactHausdorff

/-- The square retains countable tightness and the absence of injective
convergent sequences, but fails complete normality. -/
public theorem countablyTight_square_without_convergent_sequences {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] [Infinite X]
    (hn : ¬ HasNontrivialConvergentSequence X) :
    CountablyTightSpace (X × X) ∧ ¬ HasNontrivialConvergentSequence (X × X) ∧
      ¬ CompletelyNormalSpace (X × X) := by
  have hp : ¬ PerfectlyNormalSpace X := by
    intro _
    have := firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
      (X := X)
    have := finite_of_seqCompact_not_hasNontrivialConvergentSequence hn
    exact _root_.not_finite X
  have hd : ¬ DiscreteTopology X := by
    intro _
    have : Finite X := finite_of_compact_of_discrete
    exact _root_.not_finite X
  exact ⟨product_countablyTight_of_compact_t2,
    fun h ↦ (hasNontrivialConvergentSequence_prod_iff.mp h).elim hn hn,
    not_completelyNormal_prod_countablyTight hp hd⟩

end TopologyByExample
