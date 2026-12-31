/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.Rows
public import TopologyByExample.Forcing.GenericLSpace.SigmaBounded
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Destroy
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Threshold
public import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.Random.Bounding

/-!
# Random reals over splitting nodes

The ground nodes survive a bounding extension by a poset represented by a probability
measure. If the ground model also satisfies the restricted form of Martin's axiom for the
systems of sequences of nodes, the extension has no Souslin tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel Forcing.CompactLSpaces PartitionForcing.Different

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S : ZFSet.{u}}

/-- A bounding extension by a σ-bounded ccc forcing preserves the compact L-space witness. -/
theorem CompactLSpaces.IsGroundNodes.compactLSpaceIn_of_sigmaBounded
    (h : IsGroundNodes M.carrier S) (hP : HasCCC M.carrier P)
    (hw : HasSigmaBoundedCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hb : Bounding M.carrier (M.extend _ hG).carrier) :
    CompactLSpaceIn (M.extend _ hG).carrier := by
  have h1 := ccc_aleph1In_eq M P hP hG
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have ha := isApprox h.mem (empty_mem M.carrier) h.nodes.coherent
  exact h.compactLSpaceIn (subset_genericExtension P hG.one_mem) h1 hb
    ((hw.keepsSystem ha (h.tight ∅ h0)).isTight_extend ha hG h1)

/-- The restricted form of Martin's axiom for systems of nodes handles all threshold orders. -/
theorem NodeMartin.thresholdFilters (h : NodeMartin M.carrier S) (m : MeasureRep.{u, v} M.carrier P)
    (hc : HasCCC M.carrier P) : m.ThresholdFilters := fun h₀ hs hccc hu ↦
  h.filters _ hccc hu fun _ hb ↦
    keepsSystem_thresholdPoset m h₀ hs hc h.splitting h.tight hb

/-- After adding any number of random reals the ground nodes still give a compact L-space,
and there is no Souslin tree. -/
theorem NodeMartin.random (h : NodeMartin M.carrier S) (hg : IsGroundNodes M.carrier S)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    CompactLSpaceIn (M.extend _ hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hc := randomPoset_hasCCC hκ hω
  have m := randomMeasureRep hκ hω
  have hb := BranchingTower.bounding_of_hasCCC hc hG (randomPoset_omega_omega_bounding M hκ hω hG)
  exact ⟨hg.compactLSpaceIn_of_sigmaBounded hc m.hasSigmaBoundedCC hG hb,
    m.not_existsBinarySouslinTreeIn_of_thresholds hc (h.thresholdFilters m hc) hG⟩

end TopologyByExample.Forcing
