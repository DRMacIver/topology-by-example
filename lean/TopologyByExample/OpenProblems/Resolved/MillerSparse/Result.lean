/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Selection
public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Failure
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.GammaJordan
import Mathlib.Topology.Instances.CantorSet

/-!
# Simultaneous γₚ without the γ property

In the Miller model a tail of the list of selectors, joined to the finite
subsets of ℕ, satisfies γₚ for every free ultrafilter, while one clopen ω-cover
has no γ-subcover. View this subspace of the Cantor space as a set of reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MillerSparse

open Set Filter Topology SelectionPrinciples OpenProblems

/-- The negative direction of TBE-OP-2635 in the Miller model. -/
theorem op2635 (h : Hypothesis) :
    ¬ SpmAndArxivSurveys.TsabanForAllPGammaPImpliesGammaSet := by
  obtain ⟨M⟩ := matrix h.2
  obtain ⟨j, hj⟩ := M.not_gamma
  let T := towerSet (M.tail j)
  let f : T → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm ∘ Subtype.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp
    (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp IsEmbedding.subtypeVal)
  let e := hf.toHomeomorph
  intro hall
  refine hj ((omegaGamma_iff_isGammaSpace.mpr (hall (range f) ?_)).of_homeomorph e.symm)
  intro p hp 𝒰 h𝒰
  have hpre : ∀ U ∈ 𝒰, e ⁻¹' U ≠ univ := fun U hU h ↦
    h𝒰.1.not_univ (e.surjective.preimage_injective (h.trans preimage_univ.symm) ▸ hU)
  obtain ⟨W, hw, hW⟩ := M.gamma_p j h.1 hp
    (image_preimage_mem_omegaCovers_of_ne_univ e.continuous h𝒰 hpre)
  choose V hv he using hw
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨z, rfl⟩ := e.surjective x
  exact mem_of_superset (hW z) fun n hn ↦ by
    change z ∈ W n at hn
    rw [← he n] at hn
    exact hn

end TopologyByExample.Forcing.MillerSparse
