/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Iteration
public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.LadderRows.Collapse
public import TopologyByExample.Forcing.ProperIteration.Continuum
public import TopologyByExample.Forcing.ForestSystems.ForestTightness
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Compact L-spaces in the final models without Souslin trees

The terminal collapse chooses the size of the power of `ω₁`. Since it adds no sequences of
length `ω₁`, it preserves ladder uniformisation and the conditions on the ground nodes needed
to obtain a compact L-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel ProperIteration Approximation UniverseProfile
open PartitionForcing.Different

/-- Tight ground nodes produce a compact L-space after a bounding iteration and a terminal step
that adds no new sequences of length `ω₁`. -/
theorem IsGroundNodes.compactLSpaceIn_after_iteration
    {M N : CTM.{u}} {κ S : ZFSet.{u}} {A : CSIterSpec M κ} {G : Set ZFSet.{u}}
    (h : IsGroundNodes M.carrier S) (hproper : CSIterAllProper M A)
    (hG : IsGeneric (csIterPoset M A (ZFSet.mem_insert κ κ)) G)
    (hN : NoNewAleph1Sequences (M.extend _ hG).carrier N.carrier)
    (hb : Bounding M.carrier (M.extend _ hG).carrier)
    (ht : TightAt M S (M.extend _ hG)) :
    CompactLSpaceIn N.carrier := by
  have h1 := NoNewReals.aleph1_stage hproper _ hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hO : HasInjectionIn (M.extend _ hG).carrier (objects M.carrier S ∅)
      (aleph1In (M.extend _ hG).carrier) := by
    rw [h1]
    obtain ⟨i, hi, hin⟩ := objects_small h.mem (empty_mem M.carrier)
    exact ⟨i, hsub hi, hin⟩
  refine h.compactLSpaceIn (hsub.trans hN.subset) (hN.aleph1In_eq.trans h1) ?_
    (hN.isTight ((isApprox h.mem (empty_mem _) h.nodes.coherent).mono hsub h1) hO (ht ∅ h0))
  exact fun X hX f hf hfX ↦ hb X hX f (hN.func_mem omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) (hsub hX) hf hfX) hfX

/-- Extract either size of the power of `ω₁` from the last model of the iteration, retaining
ladder uniformisation, a compact L-space, and the prescribed value of the partition principle. -/
theorem exists_uniformity_noTree_compactLSpace {M : CTM.{u}} {S : ZFSet.{u}}
    {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} {P : Bool}
    (hGround : IsGround M.carrier true) (h : IsGroundNodes M.carrier S) (ha : CHStages spec)
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)
    (hR : InvariantValues (M.extend _ hG).carrier true false false false true false P)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier)
    (hT : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier)
    (hL : LadderUniformisationIn (M.extend _ hG).carrier)
    (hb : Bounding M.carrier (M.extend _ hG).carrier)
    (ht : TightAt M S (M.extend _ hG)) (power : Bool) :
    ∃ N : CTM.{u}, (withoutQSet power false true false false false true false P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      CompactLSpaceIn N.carrier := by
  have hp := ha.not_powerAleph1EqContinuumIn hG (hGround.large rfl)
  obtain ⟨N, hN, hnoNew, hprofile⟩ :=
    hR.exists_withoutQSet hc hp (iff_of_false Bool.false_ne_true hT) power
  exact ⟨N, hprofile, hN.continuumEqAleph2In hc, hnoNew.ladderUniformisationIn hL,
    h.compactLSpaceIn_after_iteration ha.proper hG hnoNew hb ht⟩

assert_standard_axioms IsGroundNodes.compactLSpaceIn_after_iteration
assert_standard_axioms exists_uniformity_noTree_compactLSpace

end TopologyByExample.Forcing.CompactLSpaces
