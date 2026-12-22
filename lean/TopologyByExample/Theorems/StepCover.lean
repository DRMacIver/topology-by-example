/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StepPieces
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# The covering by finite step functions

Two distinct translates of the same function disagree everywhere on the unit
interval. Hence the constant translations act freely, with disjoint translates
of each open ball of radius one half. Distance to a fibre defines a metric
on the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.StepOrbits

open OpenProblems.Solutions.TbeOp3572 OpenProblems.Solutions.TbeOp3572.StepGroup

variable {G : Type} [Group G]

instance : IsIsometricSMul G (Total G) where
  isometry_smul g := by
    refine Isometry.of_dist_eq fun x y ↦ ?_
    change dist ((constant G g).val * x.val) ((constant G g).val * y.val) =
      dist x.val y.val
    simp only [dist_def, disagree, StepGroup.mul_apply, ne_eq, mul_right_inj]

private theorem eq_one_of_close {g : G} {x : Total G} (h : dist (g • x) x < 1) : g = 1 := by
  obtain ⟨t, ht, he⟩ := exists_eq_of_dist_lt_one (φ := (constant G g).val * x.val)
    (ψ := x.val) h
  simpa only [StepGroup.mul_apply, constant_apply g t ht, mul_eq_right] using he

/-- A ball of radius one half meets no nonidentity translate of itself. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  toContinuousConstSMul := inferInstance
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    refine ⟨ball x (1 / 2), ball_mem_nhds x (by norm_num), ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    apply eq_one_of_close (x := y)
    rw [mem_ball] at hy hg
    linarith [dist_triangle_right (g • y) y x]

private theorem metrizable_of_isometric_cover {X Y : Type*} [MetricSpace X] [TopologicalSpace Y]
    [MulAction G X] [IsIsometricSMul G X] {p : X → Y} (hp : IsQuotientCoveringMap p G)
    (hc : ∀ y, IsClosed (p ⁻¹' {y})) : MetrizableSpace Y := by
  choose s hs using hp.surjective
  let F (y : Y) := p ⁻¹' {y}
  have hn (y : Y) : (F y).Nonempty := ⟨s y, hs y⟩
  let d (x y : Y) := infDist (s x) (F y)
  have lift (u : X) (y : Y) : d (p u) y = infDist u (F y) := by
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp (hs (p u))
    have hi : (g • ·) '' F y = F y := by
      refine Subset.antisymm ?_ ?_
      · rintro _ ⟨v, hv, rfl⟩
        exact (hp.map_smul g).trans (show p v = y from hv)
      · intro v hv
        exact ⟨g⁻¹ • v, (hp.map_smul g⁻¹).trans (show p v = y from hv), smul_inv_smul g v⟩
    simpa only [hi, hg] using infDist_image (x := u) (t := F y) (isometry_smul X g)
  have hself (x : Y) : d x x = 0 := infDist_zero_of_mem (show s x ∈ F x from hs x)
  have hle (x y : Y) : d x y ≤ d y x := by
    refine (le_infDist (x := s y) (hn x)).mpr fun u hu ↦ ?_
    rw [← show p u = x from hu, lift, dist_comm]
    exact infDist_le_dist_of_mem (show s y ∈ F y from hs y)
  have htri (x y z : Y) : d x z ≤ d x y + d y z := by
    refine sub_le_iff_le_add.mp ((le_infDist (x := s x) (hn y)).mpr fun u hu ↦ ?_)
    rw [← show p u = y from hu, lift, sub_le_iff_le_add, add_comm]
    exact infDist_le_infDist_add_dist
  have hopen (U : Set Y) : IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, d x y < r → y ∈ U := by
    rw [← hp.isOpen_preimage, Metric.isOpen_iff]
    constructor
    · intro h x hx
      obtain ⟨r, hr, hb⟩ := h (s x) (show p (s x) ∈ U by rwa [hs])
      refine ⟨r, hr, fun y hy ↦ ?_⟩
      obtain ⟨v, hv, hvd⟩ := (infDist_lt_iff (x := s x) (hn y)).mp hy
      rw [← show p v = y from hv]
      exact hb (mem_ball.mpr (by rwa [dist_comm]))
    · intro h u hu
      obtain ⟨r, hr, hb⟩ := h (p u) hu
      refine ⟨r, hr, fun v hv ↦ hb (p v) ?_⟩
      rw [lift]
      exact (infDist_le_dist_of_mem (show v ∈ F (p v) from rfl)).trans_lt
        (by rw [dist_comm]; exact mem_ball.mp hv)
  have hzero (x y : Y) (h : d x y = 0) : x = y := by
    exact (hs x).symm.trans (((hc y).mem_iff_infDist_zero (hn y)).mpr h)
  let := MetricSpace.ofDistTopology d hself (fun x y ↦ le_antisymm (hle x y) (hle y x))
    htri hopen hzero
  infer_instance

/-- Distinct points of each fibre are at least unit distance apart, so the orbit
distance separates points. -/
theorem metrizable : MetrizableSpace (Space G) := by
  apply metrizable_of_isometric_cover quotient_covering
  intro z
  apply isClosed_of_pairwise_le_dist (ε := 1) one_pos
  intro u hu v hv hne
  obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp
    ((show project u = z from hu).trans (show project v = z from hv).symm)
  exact le_of_not_gt fun h ↦ hne (by simp only [eq_one_of_close h, one_smul])

end TopologyByExample.StepOrbits
