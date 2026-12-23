/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilteredReals.CohenFiltration
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Cohen models with a filtration of the reals

In the extension of a model of CH by `ℵ₂` Cohen reals the subsets of `ω` have a filtration of length
`ω₂` with countable traces. We obtain this together with `𝔰 = 𝔟 = non(ℳ) = ℵ₁`,
`𝔡 = cov(ℳ) = 𝔠 = ℵ₂` and a Souslin tree, for both sizes of the power set of `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- The last step preserves `ω₂`. -/
theorem LastStep.aleph2In_eq {W N : CTM.{u}} (h : LastStep W N) :
    aleph2In N.carrier = aleph2In W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact ccc_aleph2In_eq W _ (b3SouslinTreePoset_hasCCC _ hS hT) hG
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).aleph2In_eq

/-- The last step preserves filtrations of the reals with countable traces. -/
theorem LastStep.tracedFiltrationIn {W N : CTM.{u}} (h : LastStep W N)
    (hW : TracedFiltrationIn W.carrier) : TracedFiltrationIn N.carrier :=
  h.sameReals.tracedFiltrationIn h.aleph2In_eq hW

/-- The profile of the Cohen model with a Souslin tree and `𝔠 = ℵ₂`, together with a filtration of
the reals of length `ω₂` with countable traces. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem UniverseProfile.exists_cohen_tree_tracedFiltration (power : Bool) : ∃ N : CTM.{u},
    (withTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ TracedFiltrationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_cohen_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.tracedFiltrationIn (tracedFiltrationIn_cohenAleph2 hM.ch hG)⟩

end TopologyByExample.Forcing
