/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Compact subsets contract in the finite-range function space

A projection onto finitely many coordinates matches the identity on the
finite set of principal evaluations in a compact subset. It is continuous
into the uniform topology. Straight interpolation gives the nullhomotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

open scoped BoundedContinuousFunction unitInterval

/-- Restrict every coordinate label to a fixed set of labels. -/
def cut (F : Set A) (x : Space A) : Space A :=
  ofFun (fun s ↦ coord x (s ∩ F))
    ((finite_coord x).subset (by rintro _ ⟨s, rfl⟩; exact ⟨s ∩ F, rfl⟩))

theorem cut_point {F : Set A} {a : A} (ha : a ∈ F) : cut F (point a) = point a := by
  classical
  apply coord_ext
  intro s
  simp [cut, ha]

/-- Only finitely many coordinates enter the projection for finite sets of labels. -/
theorem continuous_val_cut {F : Set A} (hf : F.Finite) :
    Continuous fun x ↦ (cut F x).val := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply Metric.tendsto_nhds.mpr
  intro ε he
  have hp : ∀ᶠ y in 𝓝 x, ∀ s ∈ 𝒫 F, dist (coord y s) (coord x s) < ε / 2 :=
    hf.powerset.eventually_all.mpr fun s _ ↦
      (continuous_coord s).continuousAt.preimage_mem_nhds
        (Metric.ball_mem_nhds _ (half_pos he))
  filter_upwards [hp] with y hy
  exact lt_of_le_of_lt ((BoundedContinuousFunction.dist_le (half_pos he).le).mpr
    fun i ↦ (hy (i.subset ∩ F) inter_subset_right).le) (half_lt_self he)

/-- Norm continuity permits straight interpolation with a constant map. -/
theorem null_of_val {Y : Type*} [TopologicalSpace Y] (f : C(Y, Space A))
    (hf : Continuous fun y ↦ (f y).val) : f.Nullhomotopic := by
  let z : Space A := binary ∅
  refine ⟨z, ⟨{
    toFun := fun p ↦ segment p.1 (f p.2) z
    continuous_toFun := ?_
    map_zero_left := fun y ↦ segment_zero _ _
    map_one_left := fun y ↦ segment_one _ _ }⟩⟩
  have ht : Continuous fun p : I × Y ↦ (p.1 : ℝ) := continuous_subtypeVal.comp continuous_fst
  apply continuous_iff_continuousAt.mpr
  intro p
  apply continuousAt_of_val
  exact (((continuous_const.sub ht).smul (hf.comp continuous_snd)).add
    (ht.smul (continuous_const (y := z.val)))).continuousAt


/-- Any map meeting only finitely many principal evaluations contracts. -/
theorem null_of_finite {Y : Type*} [TopologicalSpace Y] (f : C(Y, Space A))
    (h : (range f ∩ range point).Finite) : f.Nullhomotopic := by
  let F := point ⁻¹' (range f ∩ range point)
  have hf : F.Finite := h.preimage point_injective.injOn
  have hc : Continuous fun y ↦ (cut F (f y)).val := (continuous_val_cut hf).comp f.continuous
  let g : C(Y, Space A) := ⟨fun y ↦ cut F (f y), continuous_iff_continuousAt.mpr
    fun y ↦ continuousAt_of_val hc.continuousAt⟩
  have hg (y) (hy : f y ∈ range point) : g y = f y := by
    obtain ⟨a, ha⟩ := hy
    change cut F (f y) = f y
    rw [← ha]
    exact cut_point (F := F) (show a ∈ F from ⟨⟨y, ha.symm⟩, mem_range_self a⟩)
  have hh : f.Homotopic g := ⟨{
    toFun := fun p ↦ segment p.1 (f p.2) (g p.2)
    continuous_toFun := continuous_segment continuous_fst (f.continuous.comp continuous_snd)
      (hc.comp continuous_snd) (fun p ↦ hg p.2)
    map_zero_left := fun _ ↦ segment_zero _ _
    map_one_left := fun _ ↦ segment_one _ _ }⟩
  obtain ⟨z, hz⟩ := null_of_val g hc
  exact ⟨z, hh.trans hz⟩

/-- Every map with compact domain contracts. -/
theorem null_of_compact {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    (f : C(Y, Space A)) : f.Nullhomotopic :=
  null_of_finite f (((isCompact_range f.continuous).inter_right isClosed_points).finite
    (isDiscrete_points.mono inter_subset_right))

/-- All sphere maps contract. -/
theorem weaklyContractible : LocalHomotopy.WeakContractible (Space A) :=
  ⟨⟨binary ∅⟩, fun _ f ↦ null_of_compact f⟩

end TopologyByExample.BingFunctions
