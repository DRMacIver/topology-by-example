/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.TallBase
public import TopologyByExample.Forcing.Tall.Model

/-!
# A strict recipe giving tower number and continuum equal to ℵ₃

The full iteration from `Tall.Model` gives the filter principle in every
generic extension. Its upper bound for the power of ℵ₂ lets us apply the
padded Martin iteration at any of these endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

theorem builds_tower_aleph3 :
    CTM.Builds Ground.{u} fun M ↦
      TowerNumberEqContinuumIn M.carrier ∧ ContinuumGtAleph2In M.carrier ∧
      HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
        (aleph3In M.carrier) := by
  refine CTM.Builds.single fun M hg ↦ ?_
  let I := Tall.frame M.carrier
  obtain ⟨raw, hr, hrf, hhit⟩ := Tall.listing hg.1
  obtain ⟨book, hb, hbf, h⟩ := Tall.exists_book I hr hrf
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  refine ⟨P, fun G hG ↦ ?_⟩
  have hm := (h.rows hhit hG).meet
  have hp := Tall.power hg.1 h.ccc Tall.conds_le hG
  exact ⟨hg.powers.strict hG hm.continuum, hm.tower hp, hm.continuum, hp⟩

theorem exists_ctm_tower_aleph3 :
    CTM.ByRecipe fun M : CTM.{u} ↦
      TowerNumberEqContinuumIn M.carrier ∧ ContinuumGtAleph2In M.carrier ∧
      HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
        (aleph3In M.carrier) :=
  byRecipe builds_tower_aleph3

end TopologyByExample.Forcing.Signed
