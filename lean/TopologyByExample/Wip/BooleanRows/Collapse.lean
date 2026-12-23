/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanRows.Pattern
import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows

/-!
# A uniform operation on the power coordinate

If the continuum is `ℵ₂` and the power of `ℵ₁` is larger, force the latter down to
`ℵ₂`. This changes exactly one of the thirteen values. The proof uses the preservation
theorems for extensions without new `ω₁`-sequences and works for every generic.

This file adapts proofs written by Claude (Anthropic's AI model) in
`Forcing.PowerCollapse.Realised` and `Forcing.PowerCollapse.Collapse`.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- Lower the power of `ℵ₁`, retaining the witnessing forcing. -/
theorem Holds.collapse {v : UniverseProfile} {W : CTM.{u}} (h : v.Holds W.carrier)
    (hv : v.largePower = true) (hc : ContinuumEqAleph2In W.carrier) :
    UniformlyPresented.{u} {v with largePower := false} := by
  have hA : powersetIn W.carrier (aleph1In W.carrier) ∈ W.carrier := powersetIn_mem aleph1In_mem
  let P := collapseAleph2Poset W.carrier _ hA
  refine ByForcing.of_change W P
    (fun h' ↦ Bool.false_ne_true (h'.largePower.mpr (h.largePower.mp hv))) ?_
  intro G hG
  let N := W.extend P hG
  have hN := collapseAleph2_noNewAleph1Sequences W hA hG
  have hp : PowerAleph1EqContinuumIn N.carrier := by
    unfold PowerAleph1EqContinuumIn
    rw [hN.powersetIn_aleph1In_eq]
    exact hasInjectionIn_trans (hN.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
      (collapseAleph2_hasInjectionIn W hA hG) (hN.continuumEqAleph2In hc).1
  have hQ : ¬ ExistsQSetIn N.carrier :=
    fun hQ ↦ h.largePower.mp hv (hN.existsQSetIn hQ).powerAleph1EqContinuumIn
  have hQW : ¬ ExistsQSetIn W.carrier := fun hQ ↦ h.largePower.mp hv hQ.powerAleph1EqContinuumIn
  have ht {M : CTM.{u}} (hq : ¬ ExistsQSetIn M.carrier) : TowerNumberEqAleph1In M.carrier := by
    by_contra ht
    exact hq (existsQSetIn_of_not_towerNumberEqAleph1In ht)
  have hM {M : CTM.{u}} (hq : ¬ ExistsQSetIn M.carrier) : ¬ MartinAxiomAleph1In M.carrier :=
    fun h' ↦ hq (existsQSetIn_of_martinAxiomAleph1In h')
  exact {
    ch := h.ch.trans hN.chIn_iff.symm
    largePower := iff_of_false Bool.false_ne_true (not_not_intro hp)
    smallSplitting := h.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
    largeTower := h.largeTower.trans (not_congr (iff_of_true (ht hQW) (ht hQ)))
    largeBounding := h.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
    largeDominating := h.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
    largeCovering := h.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
    largeUniformity := h.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
    noQSet := h.noQSet.trans (iff_of_true hQW hQ)
    borel := h.borel.trans hN.borelIn_iff.symm
    martin := h.martin.trans (iff_of_false (hM hQW) (hM hQ))
    souslinHypothesis := h.souslinHypothesis.trans (not_congr hN.existsBinarySouslinTreeIn_iff.symm)
    closedPartition := h.closedPartition.trans hN.closedPartitionIn_iff.symm }

/-- Each raised construction supplies both choices of the power of `ℵ₁`. -/
theorem Pattern.Raised.both {x : Pattern} {sh : Bool} (h : x.Raised.{u} sh) (power : Bool) :
    UniformlyPresented.{u} (x.ordinary power sh) := by
  cases power
  · obtain ⟨N, hc, hv⟩ := ByForcing.exists_model h
    exact hv.collapse rfl hc
  · exact ByForcing.mono h fun _ hN ↦ hN.2

end TopologyByExample.Forcing.UniverseProfile
