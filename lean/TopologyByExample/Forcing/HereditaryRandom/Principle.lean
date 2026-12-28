/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRandom.Bounded
public import TopologyByExample.Forcing.RandomSampling.Coins
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Random.ChainCondition

/-!
# Free or bounded after adding random reals

For a name for a relation on `ω₁`, consider the finite sets that have a large chance
of being free at each of their points. If their order satisfies the countable chain
condition, Martin's axiom yields a free set. Otherwise there are unboundedly many
points with a uniformly positive chance of being related to a later point. Sample
the limiting distribution of these relations on fresh coordinates to get an
uncountable set all of whose finite subsets have a strict bound.

The criterion asks for fresh thresholds over any `ℵ₁` antichains and one condition.
The random poset on more than `ℵ₁` coordinates satisfies it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {κ : ZFSet.{u}}

/-- The sampling criterion for the free or bounded principle over Martin's axiom. -/
theorem MeasureRep.HasFreshThresholds.freeOrBoundedIn {m : MeasureRep.{u, v} M.carrier P}
    (ht : m.HasFreshThresholds) (hc : HasCCC M.carrier P)
    (hMA : MartinAxiomAleph1In M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    FreeOrBoundedIn (M.extend P hG).carrier := by
  by_contra h
  obtain ⟨p, hp, E, he, hno, hn⟩ := m.exists_not_acceptableCCC hc hMA hG h
  obtain ⟨f, g, U, J, R, hh⟩ := he.exists_isHeavy m hn
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨ctx⟩ := ht.support (hG.subset hp) (prod_mem hW hW)
    (smallIn_prod hW hW (hasInjectionIn_refl hW) (hasInjectionIn_refl hW)) he.mem
  exact hh.not_forcesNoLarge he hc ctx hno

/-- Adding at least `ℵ₂` random reals over a model of Martin's axiom for `ℵ₁`
gives the free or bounded principle. -/
theorem randomPoset_freeOrBoundedIn (hκ : κ ∈ M.carrier) (hw : ZFSet.omega ⊆ κ)
    (hu : ¬ SmallIn M.carrier κ) (hMA : MartinAxiomAleph1In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hw) G) :
    FreeOrBoundedIn (M.extend _ hG).carrier :=
  (randomPoset_hasFreshThresholds hκ hw hu).freeOrBoundedIn (randomPoset_hasCCC hκ hw) hMA hG

assert_standard_axioms randomPoset_freeOrBoundedIn

end TopologyByExample.Forcing
