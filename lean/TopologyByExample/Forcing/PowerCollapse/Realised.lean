/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows

/-!
# From `2^ℵ₁ > 𝔠` to `2^ℵ₁ = 𝔠`

If a universe with `𝔠 = ℵ₂ < 2^ℵ₁` has a given profile, then the profile which differs only in
`2^ℵ₁ = 𝔠` also occurs: collapse the power set of `ω₁` to `ω₂` with conditions of size `ℵ₁`. No
uncountable `Q`-set appears, so `𝔱 = ℵ₁` and the failure of `MA(ℵ₁)` persist.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

variable {v : UniverseProfile}

/-- An extension with no new `ω₁`-sequences in which `2^ℵ₁` has dropped to `𝔠` keeps every other
entry of the profile. -/
theorem Holds.lowerPower {W N : CTM.{u}} (h : v.Holds W.carrier) (hv : v.largePower = true)
    (hN : NoNewAleph1Sequences W.carrier N.carrier) (hp : PowerAleph1EqContinuumIn N.carrier) :
    ({v with largePower := false} : UniverseProfile).Holds N.carrier := by
  have hQW : ¬ ExistsQSetIn W.carrier := fun hQ ↦ h.largePower.mp hv hQ.powerAleph1EqContinuumIn
  have hQ : ¬ ExistsQSetIn N.carrier := fun hQ ↦ hQW (hN.existsQSetIn hQ)
  have ht {M : CTM.{u}} (hQ : ¬ ExistsQSetIn M.carrier) : TowerNumberEqAleph1In M.carrier := by
    by_contra ht
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  have hM {M : CTM.{u}} (hQ : ¬ ExistsQSetIn M.carrier) : ¬ MartinAxiomAleph1In M.carrier :=
    fun h ↦ hQ (existsQSetIn_of_martinAxiomAleph1In h)
  exact {
    ch := h.ch.trans hN.chIn_iff.symm
    largePower := by simp [hp]
    smallSplitting := h.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
    largeTower := h.largeTower.trans (not_congr (iff_of_true (ht hQW) (ht hQ)))
    largeBounding := h.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
    largeDominating := h.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
    largeCovering := h.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
    largeUniformity := h.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
    noQSet := h.noQSet.trans (iff_of_true hQW hQ)
    borel := h.borel.trans hN.borelIn_iff.symm
    martin := h.martin.trans (iff_of_false (hM hQW) (hM hQ))
    souslinHypothesis :=
      h.souslinHypothesis.trans (not_congr hN.existsBinarySouslinTreeIn_iff.symm)
    closedPartition := h.closedPartition.trans hN.closedPartitionIn_iff.symm }

/-- If a model of `𝔠 = ℵ₂` and `2^ℵ₁ > 𝔠` has the profile `v`, every generic collapse of the power
set of `ω₁` gives the profile which differs from `v` only in that `2^ℵ₁ = 𝔠`. -/
theorem Holds.powerCollapse {W : CTM.{u}} {G : Set ZFSet.{u}} (h : v.Holds W.carrier)
    (hv : v.largePower = true) (hc : ContinuumEqAleph2In W.carrier)
    (hG : IsGeneric (powerCollapsePoset W.carrier) G) :
    ({v with largePower := false} : UniverseProfile).Holds (W.extend _ hG).carrier :=
  h.lowerPower hv (collapseAleph2_noNewAleph1Sequences W _ hG)
    (powerCollapse_powerAleph1EqContinuumIn hc hG)

/-- If a model of `𝔠 = ℵ₂` and `2^ℵ₁ > 𝔠` has the profile `v`, the profile which differs from `v`
only in that `2^ℵ₁ = 𝔠` is realised. -/
theorem realised_of_collapse (W : CTM.{u}) (hv : v.largePower = true) (h : v.Holds W.carrier)
    (hc : ContinuumEqAleph2In W.carrier) :
    ({v with largePower := false} : UniverseProfile).Realised.{u} := by
  obtain ⟨G, hG, -⟩ := exists_generic W (powerCollapsePoset W.carrier) (ForcingPoset.one_mem_P _)
  exact ⟨_, h.powerCollapse hv hc hG⟩

variable {s b d c n B P : Bool}

/-- A model of `𝔠 = ℵ₂` with a Souslin tree and `2^ℵ₁ > 𝔠` gives the profile of its cell with
`2^ℵ₁ = 𝔠`. -/
theorem realised_withTree_of_power (W : CTM.{u})
    (h : (withTree true s b d c n B P).Cell W.carrier)
    (hT : ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier) :
    (withTree false s b d c n B P).Realised.{u} := by
  have hQ : ¬ ExistsQSetIn W.carrier := fun hQ ↦
    h.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  have ht : TowerNumberEqAleph1In W.carrier := by
    by_contra ht
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  exact realised_of_collapse W rfl (h.holds hT hQ ht rfl rfl rfl rfl) hc

/-- A model of `𝔠 = ℵ₂` with no Souslin tree and `2^ℵ₁ > 𝔠` gives the profile of its cell with
`2^ℵ₁ = 𝔠`. -/
theorem realised_withoutTree_of_power (W : CTM.{u})
    (h : (withoutTree true s b d c n B P).Cell W.carrier)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier) :
    (withoutTree false s b d c n B P).Realised.{u} := by
  have hQ : ¬ ExistsQSetIn W.carrier := fun hQ ↦
    h.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  have ht : TowerNumberEqAleph1In W.carrier := by
    by_contra ht
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  refine realised_of_collapse (v := withoutTree true s b d c n B P) W rfl ?_ hc
  exact {
    ch := h.ch
    largePower := h.largePower
    smallSplitting := h.smallSplitting
    largeTower := by simp [withoutTree, withTree, ht]
    largeBounding := h.largeBounding
    largeDominating := h.largeDominating
    largeCovering := h.largeCovering
    largeUniformity := h.largeUniformity
    noQSet := by simp [withoutTree, withTree, hQ]
    borel := h.borel
    martin := by
      simpa [withoutTree, withTree] using fun h ↦ hQ (existsQSetIn_of_martinAxiomAleph1In h)
    souslinHypothesis := by simp [withoutTree, hT]
    closedPartition := h.closedPartition }

end TopologyByExample.Forcing.UniverseProfile
