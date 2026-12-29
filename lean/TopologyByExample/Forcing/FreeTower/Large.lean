/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreeTower.Profile
import TopologyByExample.Forcing.FilledTowers.LargeRows

/-!
# A permutation tower with large splitting and bounding numbers

Alternate the Hechler and Laver-Prikry forcings alongside the permutation tower
and the orders for common thin relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel UniverseProfile MixedTower

/-- **Cell 1, with a strict power gap and no Souslin trees.** -/
theorem exists_large : ∃ N : CTM.{u},
    (withoutTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier ∧
      NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, A, D, h⟩ := FreeTower.exists_ground.{u}
  obtain ⟨B, ht, hf, hH, hP, hs⟩ := exists_schedule h.ch h.mem h.lists h.available h.ok h.stages
    (Hechler.followable_alwaysCopy M h.ch) (Tower.followable_alwaysPrikry M h.ch fullSections_mem)
  refine h.exists_profile false true ht hf (hs.good h.ok ht ?_ ?_) (large_of_cofinal h.ch ?_ ?_)
  · rintro α hα ⟨_, -, ha⟩
    exact (ha.stageGood M B.mem B.func (apply_mem_codomain B.func hα)).choose
  · rintro α hα ⟨_, -, ha⟩
    exact (ha.stageGood M B.mem B.func (apply_mem_codomain B.func hα)).choose
  · intro γ hγ
    obtain ⟨α, hα, hγα, _, -, ha⟩ := hH γ hγ
    exact ⟨α, hα, hγα, ha⟩
  · intro γ hγ
    obtain ⟨α, hα, hγα, _, -, ha⟩ := hP γ hγ
    exact ⟨α, hα, hγα, ha⟩

assert_standard_axioms exists_large

end TopologyByExample.Forcing.FreeTower
