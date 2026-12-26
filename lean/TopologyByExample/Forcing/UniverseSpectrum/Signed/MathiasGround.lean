/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# A ground for the short Mathias iteration

The first iteration forces Martin's axiom for σ-centred posets while
preserving the tree coding a Souslin pair. Keep the decoding rule so
the second iteration needs only to preserve one tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

/-- The first extension retains a persistent tree code and has large bounding number. -/
def MathiasGround (N : CTM.{u}) : Prop :=
  (∃ W ∈ N.carrier, IsBinarySouslinTreeIn N.carrier W ∧
    ∀ (K : Set ZFSet.{u}) [TransitiveModel K], N.carrier ⊆ K →
      aleph1In K = aleph1In N.carrier → IsBinarySouslinTreeIn K W → SouslinPairIn K) ∧
  ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
  MartinAxiomSigmaCentredIn N.carrier ∧ ¬ CHIn N.carrier ∧
  ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier

theorem builds_mathiasGround : CTM.Builds Ground.{u} MathiasGround := by
  refine CTM.Builds.single fun M hg ↦ ?_
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hg.2
  obtain ⟨P, hccc, hP⟩ := exists_forces_sigmaCentred M hg.1
  refine CTM.Next.of_change M P (fun h ↦ h.2.2.2.2.1 (gchIn_implies_chIn hg.1)) fun G hG ↦ ?_
  obtain ⟨hT, h⟩ := hP G hG
  have hs := subset_genericExtension P hG.one_mem
  exact ⟨⟨W, hs hW, hT W hW hWT, fun K _ hK h1 ↦
    hN K (hs.trans hK) (h1.trans (ccc_aleph1In_eq M P hccc hG))⟩, h⟩

end TopologyByExample.Forcing.Signed
