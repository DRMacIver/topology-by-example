/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Preserving
import TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.RandomSouslin.Bounding.Models
import all TopologyByExample.Forcing.RandomSouslin.Models
import TopologyByExample.Forcing.RandomSouslin.StrongLimit
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.UniverseSpectrum.Rows.Special

/-!
# Changing the covering number by random forcing

Add at least `ℵ₂` random reals to a model of `cov(ℳ) > ℵ₁`. The resulting cell depends
only on which side of `ℵ₁` the bounding number lies. This makes the construction
independent of the particular ground model. A tree survives, while the full or
restricted Martin axiom suffices to get a model without a tree.

With a tree we can use the usual power collapse after adding the reals. Without
a tree we have two cardinal choices for the random forcing. A cardinal of
cofinality `ω₁` with `κ^ω = κ` gives a continuum with larger `ℵ₁`-power.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.RandomSouslin.Models`, `Forcing.RandomSouslin.Bounding.Models` and
`Forcing.RandomExtension.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- The cell after adding random reals to a model of large covering. -/
@[expose] def randomResult (b : Bool) : Pattern := ⟨true, b, true, false, true, false, false⟩

variable {b power sh : Bool}

/-- Common computation for random forcing, given the resulting power and tree entries. -/
theorem holds_random (M : CTM.{u}) (hb : b ↔ ¬ BoundingNumberEqAleph1In M.carrier)
    (hc : ¬ MeagreCoveringEqAleph1In M.carrier) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) (hω : ZFSet.omega ⊆ κ) (h2 : aleph2In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)
    (hp : power ↔ ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier)
    (ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    ((randomResult b).ordinary power sh).Holds (M.extend _ hG).carrier := by
  have h1 : aleph1In M.carrier ⊆ κ := fun _ h ↦
    h2 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h)
  have hprod := hasInjectionIn_infinite_ord_prod_omega (M := M.carrier) hκ ho hω
  have hs := randomPoset_existsSierpinskiSetIn M hκ hω h1 hprod hG
  have hd := mt (randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mp
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc)
  have hC := existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hs
  have hn := randomPoset_not_meagreUniformityEqAleph1In M hκ hω h2 hprod hG
  have hB := randomPoset_not_borelIn M _ _ hG (not_borelIn_of_not_meagreCoveringEqAleph1In hc)
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hfit : (randomResult b).Fits (M.extend _ hG).carrier :=
    ⟨iff_of_true rfl (existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hs),
      hb.trans (not_congr (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).symm),
      iff_of_true rfl hd, iff_of_false Bool.false_ne_true (not_not_intro hC), iff_of_true rfl hn,
      iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩
  exact hfit.ordinary (mt chIn_implies_dominatingNumberEqAleph1In hd) hp ht
    (randomPoset_not_existsQSetIn M hκ hω h1 hG)

/-- Attach a random extension to *any* large-power recipe with a tree and large covering.
The new recipe again admits the power collapse. -/
theorem Raised.random {x : Pattern} (h : x.Raised.{u} false) (hx : x.covering) :
    (randomResult x.bounding).Raised.{u} false := by
  apply CTM.Builds.step h
  rintro M ⟨hc, hv⟩
  have hC := hv.largeCovering.mp hx
  have hT : ExistsBinarySouslinTreeIn M.carrier :=
    not_not.mp fun ht ↦ Bool.false_ne_true (hv.souslinHypothesis.mpr ht)
  refine CTM.Next.of_change M (randomAleph2 M)
    (fun h ↦ Bool.false_ne_true (h.2.largeCovering.mpr hC)) ?_
  intro G hG
  have hT' := (randomAleph2_profile M hG hc.2 hT).souslin
  have hp : ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier := fun hp ↦
    hv.largePower.mp rfl (hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) ((randomAleph2_power_iff M hG hc.2).mp hp) hc.1)
  exact ⟨randomAleph2_continuum M hG hc.2,
    holds_random M hv.largeBounding hC aleph2In_mem isOrdinal_aleph2In (omega_subset_alephNatIn 2)
      (fun _ h ↦ h) hG (iff_of_true rfl hp) (iff_of_false Bool.false_ne_true (not_not_intro hT'))⟩

/-- With a ground ensuring Souslin's hypothesis, varying the number of random reals
changes the power while keeping the other entries. -/
theorem random_without_tree (M : CTM.{u}) (hb : b ↔ ¬ BoundingNumberEqAleph1In M.carrier)
    (hc : ¬ MeagreCoveringEqAleph1In M.carrier) (h2 : ContinuumEqAleph2In M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hS : ∀ κ (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) G
      (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G),
      ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) (power : Bool) :
    ((randomResult b).ordinary power true).Next M := by
  have hground : ¬ ((randomResult b).ordinary power true).Holds M.carrier :=
    fun h ↦ Bool.false_ne_true (h.largeCovering.mpr hc)
  cases power with
  | false =>
    refine CTM.Next.of_change M (randomAleph2 M) hground ?_
    intro G hG
    exact holds_random M hb hc aleph2In_mem isOrdinal_aleph2In (omega_subset_alephNatIn 2)
      (fun _ h ↦ h) hG (iff_of_false Bool.false_ne_true
        (not_not_intro ((randomAleph2_power_iff M hG h2.2).mpr hp)))
      (iff_of_true rfl (hS _ _ _ G hG))
  | true =>
    obtain ⟨κ, hκ, hcard, ha, hF, hle, t, ht, htf, htd, htc, hts⟩ := exists_strong_limit M.carrier
    have hω : ZFSet.omega ⊆ κ := fun _ h ↦ ha (omega_subset_alephNatIn 2 h)
    refine CTM.Next.of_change M (randomPoset M.carrier κ hκ hω) hground ?_
    intro G hG
    have hnot := not_power_of_short_union M hκ hcard hω hF hle ht htf htd htc hts hG
    exact holds_random M hb hc hκ hcard.1 hω ha hG (iff_of_true rfl hnot)
      (iff_of_true rfl (hS _ _ _ G hG))

/-- Full Martin's axiom for `ℵ₁` dense sets gives the large bounding case. -/
theorem random_martin (power : Bool) :
    UniformlyPresented.{u} ((largeB true false false).ordinary power true) := by
  apply CTM.Builds.step builds_martin
  rintro M ⟨hMA, hc, hp⟩
  have hB := martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hC := martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In hMA
  exact random_without_tree (b := true) M (iff_of_true rfl hB) hC hc hp
    (fun _ hκ hω _ hG ↦ randomPoset_not_existsBinarySouslinTreeIn M hκ hω hMA hG) power

/-- The restricted axiom is reached by one uniform step over each initial ground. -/
private theorem keeping : CTM.Builds CommonGround fun N : CTM.{u} =>
    (∃ B ∈ N.carrier, CanjarIteration.Increasing (aleph1In N.carrier) B ∧
      CanjarIteration.Unbounded N.carrier (aleph1In N.carrier) B ∧
      KeepingMartinAxiomIn N.carrier B) ∧
    BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
    ContinuumEqAleph2In N.carrier ∧ HasInjectionIn N.carrier
      (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) := by
  apply CTM.Builds.single
  rintro M ⟨hg, -⟩
  obtain ⟨P, hp⟩ := forcing_keepingProfile M hg
  exact CTM.Next.of_change M P (fun h =>
    continuumEqAleph2In_implies_not_chIn h.2.2.2.1 (gchIn_implies_chIn hg)) hp

/-- The axiom restricted to posets preserving an unbounded family gives small bounding. -/
theorem random_keeping (power : Bool) :
    UniformlyPresented.{u} ((splitBD true false true).ordinary power true) := by
  apply CTM.Builds.step keeping
  rintro M ⟨⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hp⟩
  exact random_without_tree (b := false) M (iff_of_false Bool.false_ne_true (not_not_intro hb))
    hC hc hp (fun _ hκ hω _ hG ↦
      (randomMeasureRep hκ hω).not_existsBinarySouslinTreeIn_of_keepingMartinAxiom
        (randomPoset_hasCCC hκ hω) hB hinc hu hMA hG) power

end TopologyByExample.Forcing.UniverseProfile.Pattern
