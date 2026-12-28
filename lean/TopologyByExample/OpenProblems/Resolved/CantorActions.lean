/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.SparseTwin007

/-!
# Restricting Cantor group actions to the diagonal

The countable power of any nontrivial compact metrizable zero-dimensional
group is a Cantor group. Restricting an effective action to its diagonal
subgroup preserves effectiveness. This identifies the two questions about
compact group actions on the pseudo-arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CantorActions

open Solutions.TbeOp1242

/-- TBE-OP-1656 and TBE-OP-0341 have the same answer, including for finite groups
in the latter statement. -/
public theorem op1656_iff_op0341 :
    PearlTopologyProceedings2.Lewis3EveryCantorGroupActsEffectivelyOnPseudoArc ↔
      Opit2Ch18To37.LewisCompactZeroDimGroupActsEffectivelyOnPseudoArc := by
  constructor
  · intro h G _ _ hG hc hm hz
    rcases subsingleton_or_nontrivial G with hs | hn
    · exact ⟨Prod.snd, continuous_snd, fun _ ↦ rfl, fun _ _ _ ↦ rfl,
        fun _ _ ↦ Subsingleton.elim _ _⟩
    have : ZeroDimensionalSpace G := smallInductiveDimLe_zero_iff.mp hz
    have hCantor : Nonempty ((ℕ → G) ≃ₜ (ℕ → Bool)) :=
      PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
        (fun hi ↦ (hasIsolatedPoint_iff_not_perfectSpace.mp hi) perfectSpace_pi_of_infinite)
    obtain ⟨a, ha, ha1, ham, hfaithful⟩ := h (ℕ → G) inferInstance hCantor
    refine ⟨fun p ↦ a (fun _ ↦ p.1, p.2), ha.comp ?_, ha1,
      fun g k ↦ ham (fun _ ↦ g) (fun _ ↦ k), ?_⟩
    · exact (continuous_pi fun _ ↦ continuous_fst).prodMk continuous_snd
    · intro g hg
      exact congrFun (hfaithful (fun _ ↦ g) hg) 0
  · rintro h G _ _ hG ⟨e⟩
    exact h G hG e.symm.compactSpace e.isEmbedding.metrizableSpace
      (smallInductiveDimLe_of_homeomorph e.symm smallInductiveDimLe_zero)

end TopologyByExample.OpenProblems.Resolved.CantorActions
