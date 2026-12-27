/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchTransfers
public import TopologyByExample.Spaces.TwinPatchEscape
public import TopologyByExample.Spaces.TwinPatchConstruction
public import TopologyByExample.Spaces.TwinPatchCounterexample

/-!
# Two pairs of closed patch carriers

For each choice of child labels take either the entire space or
the closure of the reserved sample. Both choices of carrier give
the same answers on the countable covering conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Topology TopologicalSpace Filter Cardinal Forest

/-- The whole scheduled space. -/
def paired : Carrier := Carrier.full scheduled.system

/-- The separable closed carrier in the scheduled space. -/
def pairedSample : Carrier := scheduled_marked.carrier

/-- The whole space after matching child and parent labels. -/
def separated : Carrier := Carrier.full splitForest.system

/-- The separable closed carrier after matching labels. -/
def separatedSample : Carrier := split_marked.carrier

theorem paired_separable : SeparableSpace pairedSample.Space := scheduled.core_separable

theorem separated_separable : SeparableSpace separatedSample.Space := splitForest.core_separable

/-- Even the separable ultranormal carrier is a counterexample. -/
theorem separable_counterexample :
    ∃ D : Carrier, T35Space D.Space ∧ SeparableSpace D.Space ∧
      FirstCountableTopology D.Space ∧ LocallyCompactSpace D.Space ∧
      LocallyCountableSpace D.Space ∧ HereditarilyRealcompactSpace D.Space ∧
      UltranormalSpace D.Space ∧
      CountablyParacompactSpace D.Space ∧
      (∀ A : Set D.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A)) ∧
      IsGδ (diagonal D.Space) ∧ ¬SubmetrizableSpace D.Space := by
  have := pairedSample.clopen_basis
  exact ⟨pairedSample, inferInstance, paired_separable, inferInstance,
    pairedSample.locally_compact, pairedSample.locally_countable,
    pairedSample.hereditary_realcompact, pairedSample.ultranormal scheduled_exact,
    pairedSample.countably_paracompact scheduled_rich,
    pairedSample.extent scheduled_rich, pairedSample.diagonal,
    pairedSample.not_submetrizable scheduled_rich⟩

end TopologyByExample.TwinPatches
