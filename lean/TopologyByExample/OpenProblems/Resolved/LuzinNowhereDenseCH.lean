/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.GenericLuzinSelection

/-!
# Closed nowhere dense subsets of a Luzin space

The generic Luzin space witnesses the negative direction of TBE-OP-4278 under CH.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LuzinNowhereDenseCH

open PearlTopologyProceedings2
open scoped Cardinal

/-- Every nowhere dense subset of the Luzin space is countable and thus σ-compact. -/
theorem counterexample (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ RudinA14SeparableMetricNowhereDenseClosedSigmaCompact := by
  intro h
  apply GenericLuzinSpace.not_sigmaCompactSpace hc
  apply h GenericLuzinSpace inferInstance GenericLuzinSpace.metrizableSpace
  intro F _ hF
  have : Countable F :=
    ((GenericLuzinSpace.isLuzinSet hc).countable_of_isMeagre hF.isMeagre).to_subtype
  constructor
  rw [show (Set.univ : Set F) = ⋃ x : F, {x} by
    exact (Set.eq_univ_iff_forall.mpr fun x => Set.mem_iUnion.mpr ⟨x, rfl⟩).symm]
  exact isSigmaCompact_iUnion_of_isCompact _ fun _ => isCompact_singleton

end TopologyByExample.OpenProblems.Resolved.LuzinNowhereDenseCH
