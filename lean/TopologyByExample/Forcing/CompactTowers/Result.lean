/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactTowers.Last
public import TopologyByExample.Forcing.CompactTowers.Partners
public import TopologyByExample.Forcing.GradedFull.Models
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free sets and free sequences with a uniformising tower

The five reserved positions in each block yield the three principles
on point families and far relations. Distribute the requests for the
Q-set, partitions and tower among the remaining positions. This gives
four models with no Souslin tree, according to the uniformity of the
meagre ideal and the existence of a partition of Cantor space into
ℵ₁ closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel BoundedQSet CompactPoints CompactTowers PartitionForcing.Different

/-- The uniformising tower coexists with all three principles on point
families and far relations. In the case of small uniformity the iteration
also gives the two localisation principles. -/
theorem exists_qSet_uniformisingTower_points (n part : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false n false part true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier ∧
      PointFamiliesFreeIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧
      (n = false → SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier) := by
  obtain ⟨M, c, hGCH, ⟨F⟩, hc, hC⟩ := exists_pointGround.{u}
  obtain ⟨b, hb, b', hb', hs⟩ := exists_books hc hC
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines (gchIn_implies_chIn hGCH)
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  obtain ⟨W, hW, hWL, hWs, hWm, hWr⟩ := exists_partner (C := C) (B := B) F hb' hs.tower.1 hX n
  obtain ⟨U, hu, he, hAll, hSm, G, hG, hcont, hut, hloc, hfinal⟩ :=
    exists_uniformising_schedule D hGCH hb hb' hs.task hs.tower L n part hW hWL hWs hWm
  obtain ⟨ht, hp, hf, hq⟩ := hs.last hGCH he hWr hAll hSm hG
  exact ⟨_, hfinal true (iff_of_true rfl ht), hcont, hut, hp, hf, hq, hloc⟩

assert_standard_axioms exists_qSet_uniformisingTower_points

end TopologyByExample.Forcing.UniverseProfile
