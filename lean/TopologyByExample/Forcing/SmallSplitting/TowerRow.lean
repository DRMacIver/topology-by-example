/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeMASplitting.Splitting
public import TopologyByExample.Forcing.Principles.SmallSplitting
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.SmallSplitting.Model
import TopologyByExample.Forcing.SmallSplitting.PairRow

/-!
# A large tower number, a Souslin tree and a small splitting number

Start with the model of Martin's axiom at `ℵ₁` in which `𝔰 = ℵ₂` and `ℵ_ω ≤ 𝔠`, and add one Cohen
real. The tower number and the covering number of the meagre ideal stay greater than `ℵ₁`, and the
splitting number stays at most `ℵ₂`, but the Cohen real adds a Souslin tree. So Martin's axiom at
`ℵ₁` fails.

* `exists_ctm_largeTowerNumber_splitting`: the model, with `ℵ_ω ≤ 𝔠`.
* `exists_holds_largeTowerNumber_splittingNumberSmall`: the profile `largeTowerNumber false` holds
  in a countable transitive model in which the splitting number is smaller than the continuum and
  than `ℵ_ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Some countable transitive model of ZFC with a Souslin tree satisfies `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁`,
`𝔰 ≤ ℵ₂` and `ℵ_ω ≤ 𝔠`. -/
theorem exists_ctm_largeTowerNumber_splitting : ∃ N : CTM.{u},
    ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
        ContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨N, ⟨S, _, hS, _, hSS, _⟩, h1, h2, h3, h4⟩ := exists_ctm_souslinPair_splitting.{u}
  exact ⟨N, h1, h2, ⟨S, hS, hSS⟩, h3, h4⟩

/-- **The profile of a large tower number and a Souslin tree is consistent with a small splitting
number.** -/
theorem exists_holds_largeTowerNumber_splittingNumberSmall : ∃ N : CTM.{u},
    (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      SplittingNumberSmallIn N.carrier := by
  obtain ⟨N, ht, hm, hT, hs, hc⟩ := exists_ctm_largeTowerNumber_splitting.{u}
  exact ⟨N, UniverseProfile.holds_largeTowerNumber ht hm
    (fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hT) false (by simp [hT]),
    hs.splittingNumberSmallIn (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hc)⟩

end TopologyByExample.Forcing
