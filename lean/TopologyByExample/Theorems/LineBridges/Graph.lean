/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Edges

/-!
# The graph of inseparable pairs is a union of rays and isolated vertices

Two old points can be separated. The same holds of two bridges,
since consecutive bridges use opposite sides at their common
endpoint. Thus the only edges alternate marks and bridges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

private theorem separate {b c : I × ℕ} (h : b ≠ c) (s t : Set ℝ) :
    Disjoint (D.side b s) (D.side c t) :=
  (disjoint_nhds_nhds.mpr (show D.mark b ≠ D.mark c from D.distinct.ne h)).mono
    (D.side_le b s) (D.side_le c t)

private theorem opposite (b c : I × ℕ) :
    Disjoint (D.side b (Iio 0)) (D.side c (Ioi 0)) := by
  by_cases h : b = c
  · subst c
    unfold side
    rw [Filter.disjoint_map (D.opened b).injective]
    exact Filter.disjoint_iff.mpr ⟨Iio 0, self_mem_nhdsWithin, Ioi 0, self_mem_nhdsWithin,
      disjoint_left.mpr fun _ ht ht' ↦ lt_asymm ht ht'⟩
  exact D.separate h _ _

/-- Consecutive bridges approach their common endpoint from opposite sides. -/
theorem disjoint_joint {b c : I × ℕ} (hn : b ≠ c) :
    Disjoint (𝓝 (D.joint b)) (𝓝 (D.joint c)) := by
  have := D.t1
  have he := D.joint_injective.ne hn
  rw [D.joint_filter c, disjoint_sup_right, and_iff_right (disjoint_nhds_pure he)]
  have h : Disjoint (𝓝 (D.joint c)) (pure (D.joint b)) := disjoint_nhds_pure he.symm
  rw [D.joint_filter c] at h
  rw [D.joint_filter b, disjoint_sup_left, Filter.disjoint_map D.base_injective]
  refine ⟨h.symm.mono_right le_sup_right, disjoint_sup_left.mpr ?_⟩
  exact ⟨disjoint_sup_right.mpr ⟨D.separate hn _ _, D.opposite _ _⟩,
    disjoint_sup_right.mpr ⟨(D.opposite _ _).symm, D.separate (step_injective.ne hn) _ _⟩⟩

theorem at_joint {b : I × ℕ} {x : D.Space} (h : Adjacent (D.joint b) x) :
    x = D.point b ∨ x = D.point (step b) := by
  rcases x with y | c
  · exact ((D.ends y b).mp h.symm).imp (congrArg D.base) (congrArg D.base)
  exact (h.2 (D.disjoint_joint (fun he ↦ h.1 (congrArg D.joint he)))).elim

theorem at_base {x : Y} {y : D.Space} (h : Adjacent (D.base x) y) :
    ∃ b, y = D.joint b ∧ (x = D.mark b ∨ x = D.mark (step b)) := by
  rcases y with t | b
  · apply (h.2 _).elim
    change Disjoint (𝓝 (D.base x)) (𝓝 (D.base t))
    rw [← D.open_base.map_nhds_eq, ← D.open_base.map_nhds_eq,
      Filter.disjoint_map D.base_injective]
    exact disjoint_nhds_nhds.mpr fun e ↦ h.1 (congrArg D.base e)
  exact ⟨b, rfl, (D.ends x b).mp h⟩

end Rows

end TopologyByExample.LineBridges
