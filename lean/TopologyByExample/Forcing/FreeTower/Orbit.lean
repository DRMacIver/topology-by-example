/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreeTower.Colour
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Orbit.Splitting
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Preservation.Continuum

/-!
# A strict power gap with small splitting and a nontrivial automorphism

In the prepared model specialise the orbit of the common forest at
cofinally many stages, interspersed with Hechler forcing and a mixed
permutation tower. The orbit symmetries keep the splitting number small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel UniverseProfile MixedTower

/-- **Cell 5, with a strict power gap and no Souslin trees.** -/
theorem exists_orbit : ∃ N : CTM.{u},
    (withoutTree true true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, A, D, h⟩ := FreeTower.exists_ground.{u}
  obtain ⟨c, B, hd, hs⟩ := h.exists_scheduled
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  obtain ⟨X, hx, hX⟩ := Hechler.exists_eventuallySplits h.ch
  obtain ⟨hb, hcov⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering
    M B.mem B.func hx hX (by
      intro α hα
      obtain ⟨β, hβ, hαβ, ht, ho, hq⟩ := hs.late _ (zfNat_mem_omega 1) _ hα
      exact ⟨_, hβ, hαβ, hs.toFollows.always hβ ht ho (fun e ↦ e hq)⟩) hg
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h0 := mt chIn_implies_dominatingNumberEqAleph1In
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
  have hc := continuumEqAleph2In_of_ccc h.ch hccc hasInjectionIn_fsDomain_aleph2 hg h0
  have hp := not_powerAleph1EqContinuumIn_of_extension M _ hg
    (ccc_alephNatIn_eq M _ hccc hg) hc.2 h.large
  have hv := InvariantValues.of_hechler (hs.toFollows.splitting hg) hb hcov
  exact ⟨_, hv.holds_withoutTree h0 (iff_of_true rfl hp)
    (hs.noTree h.lists hg) (fun hQ ↦ hp hQ.powerAleph1EqContinuumIn), hc,
    nontrivialAutomorphismIn hg (D := c.D) (by rw [hd, h.stages]) hs.ok hs.full hs.tower⟩

assert_standard_axioms exists_orbit

end TopologyByExample.Forcing.FreeTower
