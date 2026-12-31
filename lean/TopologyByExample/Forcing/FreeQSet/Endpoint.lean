/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.QSet
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.Universe.Partition

/-!
# The profile of the free set iteration with a Q-set

The Hechler stages give large bounding and covering numbers. Apply the splitting
argument for the chosen first coordinate to the very same iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Hechler UniverseProfile

/-- A first coordinate and decision table keeping the splitting number small give
free or bounded sets together with an uncountable Q-set and `𝔰 < 𝔟, cov(ℳ)`. -/
theorem exists_profile {M : CTM.{u}} {R T : ZFSet.{u}} (hGCH : GCHIn M.carrier)
    (hs : Start M R T)
    (small : ∀ B : Book M, Stages B R T → ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
      SplittingNumberEqAleph1In (M.extend _ hG).carrier) :
    ∃ N : CTM.{u}, (withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨B, hb, hsep, hcof, hf⟩ := hs.exists_iteration hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hQ := hsep.existsQSetIn hs hb hG
  have hF := hf G hG
  have hT := hF.not_existsBinarySouslinTreeIn
  have hsplit := small B hb G hG
  obtain ⟨X, hX, hx⟩ := exists_eventuallySplits (gchIn_implies_chIn hGCH)
  obtain ⟨hbound, hcov⟩ : ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
    HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func hX hx hcof hG
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hG hcov
  have h₀ := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbound
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbound
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_of_cell ?_ (by simp [withQSet, hT]) (by simp [withQSet, hQ])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hsplit) rfl rfl, hc, hF⟩
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_profile

end TopologyByExample.Forcing.FreeQSet
