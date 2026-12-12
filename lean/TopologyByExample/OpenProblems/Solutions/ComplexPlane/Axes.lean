/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Unit
import all TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Unit
import all TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Primitive

/-!
# The axes of a product in second homology

For a path-connected space with vanishing first rational homology, a product of two
cycles of augmentation zero has zero second homology class. Thus pushing the product
to another space only requires the restrictions of the map to the two axes.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

namespace TopologyByExample.ComplexPlane

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem low_boundary [PathConnectedSpace X] (hv : Subsingleton (SingularHomology ℚ X 1))
    (x : Total ℚ X) (hx : bd x = 0) (ha : aug x = 0) (n : ℕ) (hn : n ≤ 1) :
    ∃ b, part n x = bd b := by
  have h : hc n (part n x) = 0 := by
    change hc n (inc n (proj n x)) = 0
    rw [hc_inc_proj]
    interval_cases n
    · exact (aug_hc_zero x).mp ha
    · exact Subsingleton.elim _ _
  obtain ⟨b, hb⟩ := rep_hc n (part n x) (bd_part_of_bd_eq_zero x hx n)
    (part_part_same n x)
  exact ⟨b, by simpa [h] using hb⟩

private theorem reduced_product [PathConnectedSpace X]
    (hv : Subsingleton (SingularHomology ℚ X 1)) (F : Cross ℚ X)
    (x y : Total ℚ X) (hx : bd x = 0) (hy : bd y = 0) (ha : aug x = 0) (hb : aug y = 0) :
    hc 2 (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y) = 0 := by
  let g := ContinuousMap.id X
  have pair (m n : ℕ) : hc 2 (F.app g g (part m x) (part n y)) = 0 := by
    by_cases hd : m + n = 2
    · by_cases hm : m ≤ 1
      · obtain ⟨u, hu⟩ := low_boundary hv x hx ha m hm
        have h := F.boundary g g u (part n y)
        rw [diff_apply, bd_part_of_bd_eq_zero y hy n, map_zero, add_zero] at h
        rw [hu, ← h, hc_bd]
      · obtain ⟨u, hu⟩ := low_boundary hv y hy hb n (by omega)
        have hpar : bd (parity (part m x)) = 0 := by
          simpa [bd_part_of_bd_eq_zero x hx m] using (parity_bd (part m x)).symm
        have h : bd (F.app g g (parity (part m x)) u) = F.app g g (part m x) (bd u) := by
          simp [F.boundary, diff_apply, hpar]
        rw [hu, ← h, hc_bd]
    · let z := F.app g g (part m x) (part n y)
      have he : part (m + n) z = z :=
        F.degree g g m n _ _ (part_part_same m x) (part_part_same n y)
      have hz : part 2 z = 0 := by rw [← he, part_part_ne hd]
      exact (hc_inc_proj 2 z).symm.trans (by change hc 2 (part 2 z) = 0; rw [hz, map_zero])
  obtain ⟨S, hS⟩ := sum_parts x
  obtain ⟨T, hT⟩ := sum_parts y
  rw [← hS S Finset.Subset.rfl, ← hT T Finset.Subset.rfl]
  simp only [map_sum, LinearMap.coe_sum, Finset.sum_apply, pair, Finset.sum_const_zero, g]

/-- If a map out of a product agrees with the same map on each axis, its effect on
second homology of product cycles is determined by that map and the two augmentations. -/
theorem axes [PathConnectedSpace X] (hv : Subsingleton (SingularHomology ℚ X 1))
    (F : Cross ℚ X) (μ : C(X × X, Y)) (i : C(X, Y)) (o : X)
    (hl : ∀ x, μ (o, x) = i x) (hr : ∀ x, μ (x, o) = i x)
    (x y : Total ℚ X) (hx : bd x = 0) (hy : bd y = 0) :
    hc 2 (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug y • hc 2 (push i x) + aug x • hc 2 (push i y) := by
  let g := ContinuousMap.id X
  let c := ContinuousMap.const X o
  let a := (hc 2).comp (push (K := ℚ) μ)
  have left (u : Total ℚ X) (hu : bd u = 0) :
      a (F.app g g (pt o) u) = hc 2 (push i u) := by
    let w := F.app g g (pt o) u
    have hw : bd w = 0 := by simp [w, F.boundary, diff_apply, hu]
    have hnat : w = push (Target.both.map c g) (F.app c g (pt o) u) := by
      simpa [w, g, c, pt] using F.nat g g c g (pt o) u
    have hpush : push μ w = push i (push ContinuousMap.snd w) := by
      simp only [hnat, push_push]
      congr 2
      exact ContinuousMap.ext (fun p ↦ hl p.2)
    change hc 2 (push μ w) = _
    rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero]), hc_push _ i _ hu,
      show hc 2 (push ContinuousMap.snd w) = hc 2 u by
        simpa [w, g] using hc_projectedRight F 2 (pt o) u (bd_pt _) hu]
  have right (u : Total ℚ X) (hu : bd u = 0) :
      a (F.app g g u (pt o)) = hc 2 (push i u) := by
    let w := F.app g g u (pt o)
    have hw : bd w = 0 := by simp [w, F.boundary, diff_apply, hu]
    have hnat : w = push (Target.both.map g c) (F.app g c u (pt o)) := by
      simpa [w, g, c, pt] using F.nat g g g c u (pt o)
    have hpush : push μ w = push i (push ContinuousMap.fst w) := by
      simp only [hnat, push_push]
      congr 2
      exact ContinuousMap.ext (fun p ↦ hr p.1)
    change hc 2 (push μ w) = _
    rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero]), hc_push _ i _ hu,
      show hc 2 (push ContinuousMap.fst w) = hc 2 u by
        simpa [w, g] using hc_projectedLeft F 2 u (pt o) hu (bd_pt _)]
  let X' := x - aug x • pt o
  let Y' := y - aug y • pt o
  have hx' : bd X' = 0 := by simp [X', hx]
  have hy' : bd Y' = 0 := by simp [Y', hy]
  have h : a (F.app g g X' Y') = 0 := by
    rw [LinearMap.comp_apply, hc_push _ _ _ (by simp [F.boundary, diff_apply, hx', hy'])]
    have hz := reduced_product hv F X' Y' hx' hy' (by simp [X']) (by simp [Y'])
    rw [show hc 2 (F.app g g X' Y') = 0 from hz, map_zero]
  have hp : hc 2 (push i (pt o : Total ℚ X)) = 0 := by
    rw [← hc_inc_proj]
    simp [pt, proj_gen_of_ne (by decide : 0 ≠ 2)]
  simp only [X', Y', map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
    left _ hy, left _ (bd_pt _), right _ hx, hp, smul_zero, sub_zero] at h
  rw [sub_sub, sub_eq_zero] at h
  exact h.trans (add_comm _ _)

end TopologyByExample.ComplexPlane
