/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedRows.Construction
public import TopologyByExample.Forcing.ProtectedTree.Models
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BorelGuesses.Steps
import TopologyByExample.Forcing.JointProfiles.Power
import TopologyByExample.Forcing.ProperIteration.Alternate
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.Unpredictable.LastStep

/-!
# Mixed iterations ending in a branch extension without Souslin trees

At odd stages mark with a coherent tree as guide. Force with that tree
after the iteration. The branch supplies separation and unpredictability.
Choose the size of the power set of the first uncountable ordinal last.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration UniverseProfile ProtectedTree CoherentTree
  CoherentNormality PartitionForcing.Different NoNewReals

/-- An order preserving all old Souslin trees preserves a specified ground tree. -/
theorem ProperIteration.Supplies.preservesTree {M : CTM.{u}} {κ S : ZFSet.{u}}
    {A : CSIterSpec M κ} (h : Supplies A PreservesSouslin) (hS : S ∈ M.carrier) :
    Supplies A (Preserves S) :=
  fun β hβ P ho Q hp hl ht K hk H hh ↦
    h β hβ P ho Q hp hl ht K hk H hh S (hk.base_subset hS)

namespace MixedRows

variable {s b d c n B P : Bool} {J : CTM.{u} → Prop}

/-- Transfer the cardinal characteristics through the final branch and optional collapse. -/
private theorem Result.after_branch {W V : CTM.{u}} (h : Result W s b d c n B P J)
    (hc : ContinuumEqAleph2In W.carrier) (hp : ¬ PowerAleph1EqContinuumIn W.carrier)
    (hV : TreeExtension W V) (hnt : ¬ ExistsBinarySouslinTreeIn V.carrier) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ J N := by
  have hb : B = true → b = true := fun hB ↦ h.values.bounding.mpr fun hb ↦
    not_borelIn_of_boundingNumberEqAleph1In hb (h.values.borel.mp hB)
  have hQ := hV.branchProperties.noQSet
  have hv := hV.cell (h.values.cell_withoutTree true hc (iff_of_true rfl hp)) hb h.partition
  have hvc := hV.continuumEqAleph2In hc
  obtain ⟨N, hs, hn, hh⟩ := (holds_of_cell hv (iff_of_true rfl hnt) (iff_of_true rfl hQ)
    (UniverseProfile.tower hQ) rfl rfl).choosePower rfl hvc power
  exact ⟨N, hh, hs.continuumEqAleph2In hvc, hn.separationPrincipleIn hV.separationPrincipleIn,
    hn.unpredictabilityPrincipleIn hV.unpredictabilityPrincipleIn,
    h.extra N (hV.treeStep.lastStep.sameReals.trans hs.sameReals)⟩

/-- Put protected markings at the odd stages of any construction. -/
theorem Construction.separation_with (h : Construction s b d c n B P J) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ J N := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨A, D, w, ha, hr⟩ := h M hM.ch
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hM.diamond
  let F := spec hS hT A.κ_mem A.κ_ord
  let R := alternate (limitMix A D) F
  have hf : Supplies F (Stage S) := supplies hS hT _ _
  have hAll : CHStages R := (allPic_alternate (supplies_limitMix ha.picLeft ha.picRight)
    (hf.mono fun _ _ h ↦ h.pic)).chStages hM.ch
  obtain ⟨G, hg, -⟩ := exists_generic M (full R) (full R).one_mem_P
  have hp : Supplies R (Preserves S) := supplies_mix (evens_mem A.κ_mem)
    ((supplies_limitMix ha.treesLeft ha.treesRight).preservesTree hS)
    (hf.mono fun _ _ h ↦ h.preserves)
  obtain ⟨V, hv, hnt⟩ := ProtectedTree.exists_treeExtension hAll hg hS hT
    (coherent_of_merging hS hT hm) hp hf.cofinally_right
  exact (hr F (hf.mono fun _ _ h ↦ h.totallyProper) hAll G hg).after_branch
    (hAll.continuumEqAleph2In hg ha.real.cofinally_limit)
    (hAll.not_powerAleph1EqContinuumIn hg (hM.large rfl)) hv hnt power

/-- Separation and unpredictability with the prescribed profile. -/
theorem Construction.separation (h : Construction.{u} s b d c n B P) (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨N, hN, hc, hs, hu, -⟩ := h.separation_with power
  exact ⟨N, hN, hc, hs, hu⟩

end MixedRows

end TopologyByExample.Forcing
