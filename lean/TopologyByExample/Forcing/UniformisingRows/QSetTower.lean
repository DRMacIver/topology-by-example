/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.InternalForms.MartinTowerIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UniformisingRows.CodedModel
import TopologyByExample.Forcing.UniformisingRows.CodedTower
import all TopologyByExample.Forcing.Universe.QSet

/-!
# A `Q`-set and a tower with Martin's axiom, with a small nonmeagre set

There is a model with an uncountable `Q`-set, `cov(ℳ) = 𝔠 = ℵ₂` and `non(ℳ) = ℵ₁`, in which some
increasing `ω₁`-tower has `σ`-centred posets all restrictions of which satisfy Martin's axiom for
`ℵ₁` dense sets. There is such a model with a Souslin tree and one without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ) = 𝔠 = ℵ₂`, with an uncountable `Q`-set and a tower whose posets
satisfy Martin's axiom for `ℵ₁` dense sets. The argument says whether there are no Souslin trees. -/
theorem exists_qset_martinTower (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsMartinNSVTowerIn N.carrier := by
  obtain ⟨V, ⟨T, hT, hST⟩, -, -, hcV, hpV, hV⟩ := exists_ctm_model6b_st_ma_sigma_centred_nsv.{u}
  have hω : ZFSet.omega.{u} ∈ V.carrier := omega_mem
  have hX₀ := cantorRealsIn_mem (M := V.carrier)
  obtain ⟨N, I, hI, hIc, hN, hclub, h0, h1, hn, hTree⟩ := exists_coded_iteration (sh = true) V
    (hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem hω) aleph2In_mem hpV hcV.2)
  have hcov := hN.not_meagreCoveringEqAleph1In
  have hP := powersetIn_mem (omega_mem (M := N.carrier))
  have hc : ContinuumEqAleph2In N.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem fun h ↦
      hcov (chIn_implies_meagreCoveringEqAleph1In h), h0⟩
  have hp : PowerAleph1EqContinuumIn N.carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hP h1 hc.1
  -- A set of `ℵ₁` reals of the first model is a `Q`-set.
  have hQ : ExistsQSetIn N.carrier := by
    obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn
    have hfr : ZFSet.IsFunc (aleph1In V.carrier) (ran f) f := ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩, hff.2⟩
    have hR := ran_mem hf
    refine ⟨ran f, hN.subset hR, fun h ↦ ?_, hN.isQSetIn hR (fun x hx ↦ ?_)
      (hasInjectionIn_ran_of_func aleph1In_mem hf hff)⟩
    · have hinj : HasInjectionIn N.carrier (aleph1In N.carrier) (ran f) := hN.aleph1 ▸
        ⟨f, hN.subset hf, hfr, fun a ha b hb x hx ↦ hfi a ha b hb x (by
          obtain ⟨c, hc⟩ := mem_ran.mp hx
          exact (ZFSet.pair_mem_prod.mp (hff.1 hc)).2)⟩
      exact not_isCountableIn_aleph1In
        (hasInjectionIn_trans aleph1In_mem (hN.subset hR) omega_mem hinj h)
    · obtain ⟨a, ha⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hff.1 ha)).2
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hCH := continuumEqAleph2In_implies_not_chIn hc
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨N, holds_withQSet ?_ ?_ hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs), hc,
      hN.existsMartinNSVTowerIn hclub hV⟩
  · constructor <;> simp [withQSet, withTree, *]
  · cases sh
    · exact iff_of_false Bool.false_ne_true (not_not_intro
        ⟨T, hN.subset hT, hTree Bool.false_ne_true T hT hST⟩)
    · exact iff_of_true rfl (hN.not_existsBinarySouslinTreeIn rfl hI hIc)

/-- The profile `realised_qset_tree` with a tower whose posets satisfy Martin's axiom for `ℵ₁` dense
sets. -/
theorem realised_qset_tree_martinTower : ∃ N : CTM.{u},
    (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsMartinNSVTowerIn N.carrier :=
  exists_qset_martinTower false

/-- The profile `realised_qset_noTree` with a tower whose posets satisfy Martin's axiom for `ℵ₁`
dense sets. -/
theorem realised_qset_noTree_martinTower : ∃ N : CTM.{u},
    (withQSet true false true true false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsMartinNSVTowerIn N.carrier :=
  exists_qset_martinTower true

assert_standard_axioms realised_qset_tree_martinTower
assert_standard_axioms realised_qset_noTree_martinTower

end TopologyByExample.Forcing.UniverseProfile
