/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.ArmOrbits
import TopologyByExample.Spaces.TwinCone.DiskAction
import TopologyByExample.Spaces.TwinCone.DiskTurns
import Mathlib.Tactic.NormNum

/-!
# Finitely many orbits on the two cones

Rotations suffice on the boundary of the split disk. For an interior
split point, move its projection to the half-radius and then rotate its
direction. All these motions fix the unsplit centre of the disk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TwinCone

open FilippovDiskConstructions

private theorem lift_origin (m : Motion) : m.lift origin = origin := by
  refine eq_of_proj_eq_of_notMem (Subtype.ext ?_) ?_
  · exact m.zero
  · change m.f 0 ∉ centres
    simp [m.zero, centres]

private theorem align (x : Disk) (p : centres) (hx : (proj x).val = p.val) :
    ∃ m : Motion, m.lift x = liftOn centres_sub p oneS1 := by
  obtain ⟨m, hp, hu⟩ := Motion.turn p (x.val.2 p)
  have eq : m.centreMap p = p := Subtype.ext hp
  have he := m.act_fibre x p hx
  rw [eq, hu, norm_one, inv_one, one_smul] at he
  refine ⟨m, ?_⟩
  change m.act x = _
  have h : (proj (m.act x)).val = p.val := by rw [Motion.proj_act, hx, hp]
  exact (eq_liftOn centres_sub h).trans (congrArg (liftOn centres_sub p) (Subtype.ext he))

private def half : centres :=
  ⟨1 / 2, by
    rw [centres, Set.mem_sdiff, Metric.mem_ball, dist_zero_right, Set.mem_singleton_iff]
    norm_num⟩

private def rim : Disk :=
  liftOff ⟨1, by simp⟩ (by simp [centres])

private theorem disk_orbits : ∃ S : Set Disk, S.Finite ∧ ∀ x : Disk,
    ∃ g : Disk ≃ₜ Disk, g origin = origin ∧ g x ∈ S := by
  refine ⟨{origin, rim, liftOn centres_sub half oneS1}, by simp, fun x ↦ ?_⟩
  by_cases h : (proj x).val = 0
  · have hx : x = origin := eq_of_proj_eq_of_notMem (Subtype.ext h)
      (by change (proj x).val ∉ centres; rw [h]; simp [centres])
    exact ⟨Homeomorph.refl _, rfl, by simp [hx]⟩
  obtain ⟨m, hm⟩ := Motion.rotate _ h
  have hr : ‖(proj x).val‖ ≤ 1 := by
    simpa only [Metric.mem_closedBall, dist_zero_right] using (proj x).property
  rcases hr.eq_or_lt with he | hl
  · rw [he, Complex.ofReal_one] at hm
    have hx : m.lift x = rim := eq_of_proj_eq_of_notMem (Subtype.ext hm)
      (by change m.f (proj x).val ∉ centres; rw [hm]; simp [centres])
    exact ⟨m.lift, lift_origin m, by simp [hx]⟩
  · obtain ⟨n, hn⟩ := Motion.move_real _ (norm_pos_iff.mpr h) hl
    have hx : (proj (n.lift (m.lift x))).val = half.val := by
      change n.f (m.f (proj x).val) = 1 / 2
      rw [hm, hn]
    obtain ⟨k, hk⟩ := align _ half hx
    exact ⟨(m.lift.trans n.lift).trans k.lift, by simp [lift_origin], by simp [hk]⟩

/-- Finitely many homeomorphism orbits suffice on the two joined cones. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := space_orbits disk_orbits

end TopologyByExample.TwinCone
