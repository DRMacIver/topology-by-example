/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.TightnessKept.Internal
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CanjarQSet.Model

/-!
# Inseparable steps with a `Q`-set, small `𝔟` and large splitting number

Consider the finite support iteration over a model of `GCH` which makes the reals of the model a
`Q`-set and also uses posets of finite sets with side conditions in ultrafilters that keep a family
of functions unbounded, with or without all Souslin trees. Each iterand is linked, is locally
compatible or is a Souslin tree. So in the final model every increasing `ω₁`-tower has inseparable
steps, while `𝔟 = ℵ₁` and `𝔰 > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- **A `Q`-set and a Souslin tree with `𝔟 = ℵ₁ < 𝔰` and inseparable steps.** In one model `𝔟 = ℵ₁`
and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`, and
increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_largeSplitting_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨N, hI, hc, -, hQ, hcov, hb, hs, hT⟩ :=
    CanjarQSet.exists_ctm_qset_largeSplitting_inseparableSteps.{u} (false = true)
  exact ⟨N, CanjarQSet.holds_largeSplitting hc hQ hcov hb hs hT, hc, hI⟩

/-- **A `Q`-set without Souslin trees with `𝔟 = ℵ₁ < 𝔰` and inseparable steps.** In one model
`𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_largeSplitting_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨N, hI, hc, -, hQ, hcov, hb, hs, hT⟩ :=
    CanjarQSet.exists_ctm_qset_largeSplitting_inseparableSteps.{u} (true = true)
  exact ⟨N, CanjarQSet.holds_largeSplitting hc hQ hcov hb hs hT, hc, hI⟩

assert_standard_axioms realised_qset_largeSplitting_tree_inseparableSteps
assert_standard_axioms realised_qset_largeSplitting_noTree_inseparableSteps

end TopologyByExample.Forcing
