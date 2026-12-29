/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Characteristics
public import TopologyByExample.Forcing.Orbit.Free
public import TopologyByExample.Forcing.Orbit.Separation
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.FreeHechler.Souslin
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.Universe.Partition

/-!
# Cardinal characteristics of an orbit iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel UniverseProfile

variable {M : CTM.{u}} {B : Book M} {p : Plan M} {G : Set ZFSet.{u}}

/-- All but the Souslin hypothesis are determined by the ordinary stages. -/
theorem Plan.Core.profile_of_tree (s : p.Core B) (hG : IsGeneric (B.poset B.index_top) G)
    {sh : Bool} (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (withQSet false true true true true false false sh).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier := by
  have hQ := s.existsQSetIn hG
  obtain ⟨hbound, hcov, hsplit⟩ := s.cardinals hG
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering p.gch hG hcov
  have h₀ := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbound
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbound
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨holds_of_cell ?_ hT (by simp [withQSet, hQ])
    (s.tower hG) rfl rfl, hc⟩
  constructor <;> simp [withQSet, withTree, *]

/-- The profile follows from the regular stages alone. -/
theorem Plan.Regular.profile (s : p.Regular B) (hG : IsGeneric (B.poset B.index_top) G) :
    (withQSet false true true true true false false true).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ FreeOrBoundedIn (M.extend _ hG).carrier := by
  have hf := s.freeOrBoundedIn hG
  have ht := hf.not_existsBinarySouslinTreeIn
  obtain ⟨h, hc⟩ := s.profile_of_tree hG (sh := true) (by simp [ht])
  exact ⟨h, hc, hf⟩

end TopologyByExample.Forcing.Orbit
