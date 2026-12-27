/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakLimit

/-!
# Weak operator ultralimits with reflexive codomain

Families of linear operators with a common norm bound have simultaneous
weak limits on every vector. The same operator bound holds in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {ι : Type*}

/-- Every bounded family in a reflexive space has a weak ultralimit. -/
theorem IsReflexive.exists_weakLimit (h : IsReflexive F) (U : Ultrafilter ι) (f : ι → F)
    {r : ℝ} (hr : ∀ i, ‖f i‖ ≤ r) : ∃ y, ‖y‖ ≤ r ∧ WeakTendsto f U y := by
  obtain ⟨_, ⟨y, hy, rfl⟩, ht⟩ := (h.isCompact_weak_closedBall 0 r).ultrafilter_le_nhds'
    (U.map fun i ↦ toWeakSpace ℝ F (f i))
    (show _ ∈ Filter.map (fun i ↦ toWeakSpace ℝ F (f i)) U from
      mem_map.mpr (Eventually.of_forall fun i ↦
        ⟨f i, by simpa [Metric.mem_closedBall] using hr i, rfl⟩))
  exact ⟨y, by simpa [Metric.mem_closedBall] using hy, .of_weakSpace ht⟩

/-- Weak operator compactness of norm bounded operator balls when the
codomain is reflexive. -/
theorem IsReflexive.exists_weakOperatorLimit (h : IsReflexive F) (U : Ultrafilter ι)
    (A : ι → E →ₗ[ℝ] F) {C : ℝ} (hc : ∀ i x, ‖A i x‖ ≤ C * ‖x‖) :
    ∃ T : E →ₗ[ℝ] F, (∀ x, ‖T x‖ ≤ C * ‖x‖) ∧
      ∀ x, WeakTendsto (fun i ↦ A i x) U (T x) := by
  choose T hb ht using fun x ↦ h.exists_weakLimit U (fun i ↦ A i x) (fun i ↦ hc i x)
  let L : E →ₗ[ℝ] F :=
    { toFun := T
      map_add' := fun x y ↦ ((ht (x + y)).congr'
        (Eventually.of_forall fun i ↦ map_add (A i) x y)).unique ((ht x).add (ht y))
      map_smul' := fun a x ↦ ((ht (a • x)).congr'
        (Eventually.of_forall fun i ↦ map_smul (A i) a x)).unique
          ((ht x).smul tendsto_const_nhds) }
  exact ⟨L, hb, ht⟩

end TopologyByExample.Banach
