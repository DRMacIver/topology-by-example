/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Pseudo-contractibility of curves

The initial map of a pseudo-contraction can be normalized to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.KuperbergPseudoContraction

/-- The inverse of the initial homeomorphism transports the terminal constant
and turns the starting map into the identity. -/
theorem kuperberg :
    PearlTopologyProceedings2.Lewis118KuperbergCurvePseudoContractibleNotContractible ↔
      HoustonAndNadlerContinua.KuperbergOneDimPseudoContractibleNotContractible := by
  constructor
  · rintro ⟨X, t, hc, h1, h0, ⟨-, Y, u, a, b, H, hy, hh, ⟨e, he⟩, z, hz⟩, hn⟩
    refine ⟨X, t, ⟨hc, h1, h0⟩, ⟨Y, u, a, b, e.symm z, e.symm ∘ H, hy,
      e.symm.continuous.comp hh, ?_, fun x => congrArg e.symm (hz x)⟩, hn⟩
    intro x
    exact (congrArg e.symm (he x)).trans (e.symm_apply_apply _)
  · rintro ⟨X, t, ⟨hc, h1, h0⟩, ⟨Y, u, a, b, z, H, hy, hh, he, hz⟩, hn⟩
    exact ⟨X, t, hc, h1, h0, ⟨hc, Y, u, a, b, H, hy, hh,
      ⟨Homeomorph.refl X, he⟩, z, hz⟩, hn⟩

end TopologyByExample.OpenProblems.Resolved.KuperbergPseudoContraction
