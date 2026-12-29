/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeMASplitting.Splitting
public import TopologyByExample.Forcing.LongHitting.Ground
public import TopologyByExample.Forcing.LongHitting.Small
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.Cardinals.Continuum
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.NSVTower.Extension
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Rows

/-!
# Small hitting subfamilies with weak separation and an NSV tower

At continuum `ℵ₃`, weak separation of orthogonal families is compatible with hitting
subfamilies below the bounding number. The tower and the Souslin tree are retained from the
initial model and the splitting family from the Cohen step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open Forcing.Signed Forcing.UniverseProfile

/-- The conclusions of the iteration, all in a single model. -/
def Outcome (N : CTM.{u}) : Prop :=
  (withQSet true true true true true false false false).Holds N.carrier ∧
  ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
  BoundingNumberEqContinuumIn N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
  ExistsSigmaCentredNSVTowerIn N.carrier ∧ WeakSeparationIn N.carrier ∧
  HittingBelowBoundingIn N.carrier

private theorem profile (N : CTM.{u}) (hc : ContinuumGtAleph2In N.carrier)
    (hs : SplittingNumberEqAleph1In N.carrier) (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hC : ¬ MeagreCoveringEqAleph1In N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hT : ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true true true true true false false false).Holds N.carrier := by
  have hp := hQ.powerAleph1EqContinuumIn
  have h0 := continuumGtAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hC
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ (by simp [withQSet, hT]) (by simp [withQSet, hQ])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- The last step raises the continuum, while preserving the initial witnesses. -/
theorem builds : CTM.Builds Ground.{u} Outcome := by
  refine ready.step fun M ⟨⟨hp, ⟨S, hS, hST⟩, hNS⟩, A, hA, hs⟩ ↦ ?_
  obtain ⟨x, i, B, hB⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨s⟩ := schedule hB.B_mem hp.1 hp.2
  refine ⟨s.poset, fun G hG ↦ ?_⟩
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ccc_aleph1In_eq M _ s.ccc hG
  obtain ⟨hc, hpow, hbe⟩ := s.powers hG hp.2
  have hsep := s.rowSeparators hG
  have hQ := hsep.existsQSetIn hsub h1 hB
  have hs' := s.eventuallySplits hG hA hs
  rw [← h1] at hs'
  have hsp := hs'.splittingNumberEqAleph1In (hsub hA)
  refine ⟨hp.strict hG hc, profile _ hc hsp (s.not_bounding hG) (s.bounds hG).2 hQ
    ⟨S, hsub hS, s.preserves hG hS hST⟩, fun h ↦ hc h.2, hpow, hbe, ?_,
    hNS.extend M _ s.ccc hG, hsep.weakSeparationIn h1, s.hittingBelowBounding hG hp.1⟩
  obtain ⟨F, hF, hi, hsize, hhit⟩ := hsp
  exact ⟨F, hF, hi, hasInjectionIn_trans hF aleph1In_mem aleph2In_mem hsize
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)), hhit⟩

/-- Hitting subfamilies of size below `𝔟` together with an uncountable Q-set, a Souslin
tree, a σ-centred NSV tower and weak separation of orthogonal families. -/
theorem exists_hitting_tower :
    ∃ N : CTM.{u}, (withQSet true true true true true false false false).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      BoundingNumberEqContinuumIn N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
      ExistsSigmaCentredNSVTowerIn N.carrier ∧ WeakSeparationIn N.carrier ∧
      HittingBelowBoundingIn N.carrier :=
  (byRecipe builds).exists_model

end TopologyByExample.LongHitting
