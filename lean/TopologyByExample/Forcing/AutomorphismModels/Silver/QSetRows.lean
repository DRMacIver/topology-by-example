/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.HechlerMix
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Forcing.AutomorphismModels.Reaching.SilverCohen

/-!
# Trivial automorphisms with an uncountable `Q`-set

There are models of `𝔠 = 2^ℵ₁ = ℵ₂` with an uncountable `Q`-set in which each automorphism of the
subsets of `ω` modulo finite sets is induced by a relation with finite rows. In the first models
`𝔡 = ℵ₁ < non(ℳ)`, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. In the
second models `𝔰 = ℵ₁` and `𝔟 = cov(ℳ) = non(ℳ) = ℵ₂`. In both cases there are models with and
without Souslin trees.

* `Prepared.automorphismsInducedIn`: the last model of a prepared iteration.
* `exists_qSet_uniformity_automorphismsInduced`: the models with `𝔡 = ℵ₁`.
* `exists_qSet_hechler_automorphismsInduced`: the models with `𝔰 = ℵ₁ < 𝔟`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing TrivialInPowerRows UniverseProfile

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {hG : IsGeneric (last S) G}

/-- In the last model of a prepared iteration each automorphism of the subsets of `ω` modulo finite
sets is induced by a relation with finite rows. -/
theorem Prepared.automorphismsInducedIn (h : Prepared S hG) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  obtain ⟨U, U', h1, h2, h3, h4⟩ := h.stages
  exact automorphismsInducedIn_of_silver h.pic h.ch h.escape hG h1 h2 h3
    fun ξ hξ hs hb ↦ (h4 ξ hξ hs hb).catching

/-- The last model of a prepared iteration satisfies `𝔠 = ℵ₂` if CH fails there. -/
theorem Prepared.continuumEqAleph2In (h : Prepared S hG)
    (hn : ¬CHIn (M.extend _ hG).carrier) : ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hn,
    h.pic.continuum_le h.ch hG⟩

/-- **Trivial automorphisms with an uncountable `Q`-set and `𝔡 = ℵ₁`.** A model of
`𝔠 = 2^ℵ₁ = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)` and an uncountable `Q`-set, in which Cantor
space is not a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows. The argument says whether there
are no Souslin trees. -/
theorem exists_qSet_uniformity_automorphismsInduced (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
        UnseparatedStepsIn N.carrier := by
  obtain ⟨M, S, G, hG, h, hp⟩ := exists_prepared_qSet_noPartition_uniformity.{u} sh
  exact ⟨M.extend _ hG, hp, h.continuumEqAleph2In
    fun hc ↦ Bool.false_ne_true (hp.ch.mpr hc), h.automorphismsInducedIn,
    FarQSetRows.unseparatedStepsIn_of_escapeStages h.pic h.ch h.escape hG⟩

/-- **Trivial automorphisms with an uncountable `Q`-set and `𝔟 > ℵ₁`.** A model of
`𝔠 = 2^ℵ₁ = ℵ₂` with `𝔰 = ℵ₁`, `𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` and an uncountable `Q`-set, in which each
automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite rows.
The argument says whether there are no Souslin trees. -/
theorem exists_qSet_hechler_automorphismsInduced (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
        UnseparatedStepsIn N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, S, G, hG, h, hc, hh, hp⟩ := exists_prepared_qSet_hechler.{u} sh
  exact ⟨M.extend _ hG, hp, hc, h.automorphismsInducedIn,
    FarQSetRows.unseparatedStepsIn_of_escapeStages h.pic h.ch h.escape hG, hh⟩

assert_standard_axioms exists_qSet_uniformity_automorphismsInduced
assert_standard_axioms exists_qSet_hechler_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
