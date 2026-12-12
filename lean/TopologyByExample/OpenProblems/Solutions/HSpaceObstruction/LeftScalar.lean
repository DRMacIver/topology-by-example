/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Primitive

/-!
# Left multiplication by cycles of augmentation one

For homogeneous inputs, the component of a left multiplier in degree zero determines
its action on homology in the input degree.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X : Type} [Field K] [TopologicalSpace X]

/-- A cycle of augmentation one acts on each homogeneous homology class as the left unit
in the degree of that class. -/
theorem left_scalar [PathConnectedSpace X] (M : Total K X →ₗ[K] Total K X →ₗ[K] Total K X)
    (hd : ∀ x y, bd (M x y) = diff M x y)
    (hg : ∀ m n x y, part m x = x → part n y = y → part (m + n) (M x y) = M x y)
    (e : Total K X) (he : aug e = 1) (he0 : part 0 e = e) (n : ℕ)
    (hl : ∀ x, bd x = 0 → hc n (M e x) = hc n x)
    (w x : Total K X) (hw : bd w = 0) (ha : aug w = 1) (hx : bd x = 0)
    (hx' : part n x = x) : hc n (M w x) = hc n x := by
  classical
  have hpartCycle (i : ℕ) : bd (part i w) = 0 := by
    cases i with
    | zero => simp [part]
    | succ i => rw [← part_bd, hw, map_zero]
  have heCycle : bd e = 0 := by
    rw [← he0]
    simp [part]
  let c := part 0 w - e
  have hc0 : part 0 c = c := by
    change part 0 (part 0 w - e) = _
    rw [map_sub, he0]
    simp [c, part]
  have hcCycle : bd c = 0 := by simp [c, hpartCycle, heCycle]
  have hcAug : aug c = 0 := by simp [c, ha, he]
  have hcClass := (aug_hc_zero c).mp hcAug
  obtain ⟨b, hb⟩ := rep_hc 0 c hcCycle hc0
  have hcBoundary : c = bd b := by simpa [hcClass] using hb
  have hleft : hc n (M (part 0 w) x) = hc n x := by
    have hM : bd (M b x) = M (bd b) x := by
      simpa [diff_apply, hx] using hd b x
    have hzero : hc n (M c x) = 0 := by rw [hcBoundary, ← hM, hc_bd]
    change hc n (M (part 0 w - e) x) = 0 at hzero
    simpa [LinearMap.sub_apply, hl x hx, sub_eq_zero] using hzero
  have hpositive (i : ℕ) (hi : i ≠ 0) : hc n (M (part i w) x) = 0 := by
    have hdeg := hg i n (part i w) x (by simp [part]) hx'
    have hne : i + n ≠ n := by omega
    calc
      hc n (M (part i w) x) = hc n (part n (M (part i w) x)) := (hc_inc_proj _ _).symm
      _ = 0 := by
        rw [← hdeg]
        simp [part, proj_inc_of_ne hne]
  obtain ⟨S, hS⟩ := sum_parts w
  have hs : ∑ i ∈ insert 0 S, part i w = w := hS _ (Finset.subset_insert _ _)
  calc
    hc n (M w x) = ∑ i ∈ insert 0 S, hc n (M (part i w) x) := by
      conv_lhs => rw [← hs]
      simp [map_sum, LinearMap.sum_apply]
    _ = hc n (M (part 0 w) x) := by
      exact Finset.sum_eq_single_of_mem 0 (Finset.mem_insert_self _ _) fun i _ hi ↦ hpositive i hi
    _ = hc n x := hleft

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
