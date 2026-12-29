/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Category
public import TopologyByExample.Forcing.FreeBook.Iteration
public import TopologyByExample.Forcing.FreeTower.Schedule
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FreeBranches.Preparation
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Preservation.Continuum

/-!
# Free sets and a nontrivial automorphism with large power at ω₁

The countably closed preparation precedes the finite support iteration. From a
cofinal schedule of common thin relations obtain free or bounded sets. The mixed
permutation tower gives the automorphism and makes both covering and uniformity
of the meagre ideal large. The strict power gap excludes uncountable Q-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel MixedTower UniverseProfile

/-- The ground model and its two sets of parameters. -/
structure Ground (M : CTM.{u}) (A : ZFSet.{u}) (D : Code.{u}) : Prop where
  ch : CHIn M.carrier
  large : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
    (aleph2In M.carrier)
  mem : A ∈ M.carrier
  lists : FreeBook.Lists M A
  available : FreeBook.Available M A
  stages : D.T = limitStages M.carrier
  ok : D.Ok M.carrier
  full : D.Full M.carrier

theorem exists_ground : ∃ M : CTM.{u}, ∃ A D, Ground M A D := by
  obtain ⟨M, hc, hp, h⟩ := FreeBranches.exists_prepared.{u}
  obtain ⟨A, ha, hl, hv⟩ := h.exists_tables
  obtain ⟨D, ht, ok, hd⟩ := MixedTower.exists_code hc limitStages_mem limitStages_subset
    (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  exact ⟨M, A, D, hc, hp, ha, hl, hv, ht, ok, hd⟩

variable {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {D : Code.{u}}

/-- The two companion rules need only determine the splitting and bounding numbers. -/
theorem Ground.exists_profile (s b : Bool) (h : Ground M A D) (ht : MixedTower.IsTower D B)
    (hf : B.SchedulesCompanions FreeBook.Carries) (hg : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hnum : ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      (s ↔ SplittingNumberEqAleph1In (M.extend _ hG).carrier) ∧
      (b ↔ ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier)) :
    ∃ N : CTM.{u}, (withoutTree true s b true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      NontrivialAutomorphismIn N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have hcov := not_meagreCovering hG h.stages h.ok ht
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have h0 := mt chIn_implies_dominatingNumberEqAleph1In hd
  have hc := continuumEqAleph2In_of_ccc h.ch hccc hasInjectionIn_fsDomain_aleph2 hG h0
  have hp := not_powerAleph1EqContinuumIn_of_extension M _ hG
    (ccc_alephNatIn_eq M _ hccc hG) hc.2 h.large
  obtain ⟨hs, hb⟩ := hnum G hG
  have hv := InvariantValues.of_large hs hb (iff_of_true rfl hcov)
    (iff_of_true rfl (not_meagreUniformity hG h.stages h.ok h.full ht)) hd
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  have hF := FreeBook.freeOrBounded hf hg hG
  refine ⟨_, ?_, hc, hF, nontrivialAutomorphismIn hG h.stages h.ok h.full ht⟩
  exact hv.holds_withoutTree h0 (iff_of_true rfl hp)
    hF.not_existsBinarySouslinTreeIn fun hQ ↦ hp hQ.powerAleph1EqContinuumIn

end TopologyByExample.Forcing.FreeTower
