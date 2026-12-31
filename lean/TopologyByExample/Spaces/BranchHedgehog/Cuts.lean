/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.ArmCharts
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Topology.Order.IntermediateValue

/-!
# Tips and cut points of the hedgehog

Removing a tip preserves connectedness. Every interior point
cuts off the end of its arm, as witnessed by the arm height
coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem tip_complement (v : Word) :
    IsPreconnected ({arm v 1}ᶜ : Set Space) := by
  apply isPreconnected_of_forall root
  intro x hx
  obtain ⟨w, t, rfl⟩ := exists_arm x
  refine ⟨arm w '' Icc (0 : I) t, ?_, ⟨0, left_mem_Icc.mpr unitInterval.nonneg', arm_zero _⟩,
    ⟨t, right_mem_Icc.mpr unitInterval.nonneg', rfl⟩,
    isPreconnected_Icc.image _ (continuous_arm _).continuousOn⟩
  rintro _ ⟨s, hs, rfl⟩ he
  change arm w s = arm v 1 at he
  have hw : v = w := by
    by_contra hn
    simpa [hn] using congrArg (coord v) he
  subst v
  obtain rfl := arm_injective w he
  exact hx (congrArg (arm w) (le_antisymm unitInterval.le_one' hs.2))

theorem interior_cut (v : Word) {t : I} (ht : t.val ∈ Ioo (0 : ℝ) 1) :
    ¬ IsPreconnected ({arm v t}ᶜ : Set Space) := by
  intro h
  have h₀ : root ∈ ({arm v t}ᶜ : Set Space) := by
    intro he
    exact ht.1.ne (by simpa using congrArg (coord v) (show root = arm v t from he))
  have h₁ : arm v 1 ∈ ({arm v t}ᶜ : Set Space) := by
    intro he
    exact ht.2.ne' (by simpa using congrArg (coord v) (show arm v 1 = arm v t from he))
  obtain ⟨x, hx, hh⟩ := h.intermediate_value h₀ h₁ (continuous_coord v).continuousOn
    (show t.val ∈ Icc (coord v root) (coord v (arm v 1)) by
      simp)
  refine hx ((on_arm (show coord v x ≠ 0 from hh.symm ▸ ht.1.ne')).symm.trans ?_)
  exact congrArg (arm v) (Subtype.ext hh)

theorem not_cut_space : ¬ CutPointSpace Space :=
  fun h ↦ h.cut _ (tip_complement [])

end TopologyByExample.BranchHedgehog
