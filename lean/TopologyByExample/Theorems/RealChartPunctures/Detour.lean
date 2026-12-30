/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Detours across punctured charts

In real coordinates choose an interval around the puncture. Replace
the inverse chart on that interval by a path joining its two ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Punctures

variable {X : Type*} [TopologicalSpace X] {U : Set X}

/-- Replace a small interval of the inverse chart by a path inside the old space. -/
theorem detour (hu : IsPathConnected U) {V : Set ℝ} {f : ℝ → X} (hf : ContinuousOn f V)
    {t a b : ℝ} (hs : ∀ z ∈ V, z ≠ t → f z ∈ U)
    (ha : a ∈ V) (hb : b ∈ V) (hl : a < t) (hr : t < b) :
    ∃ g : ℝ → X, ContinuousOn g V ∧ MapsTo g V U ∧ EqOn g f (V \ Ioo a b) := by
  have h := hu.joinedIn _ (hs a ha hl.ne) _ (hs b hb hr.ne')
  let p := h.somePath
  let v (z : ℝ) := p.extend ((z - a) / (b - a))
  have hc : Continuous v := p.continuous_extend.comp
    ((continuous_id.sub continuous_const).div_const _)
  have hab := hl.trans hr
  have va : v a = f a := by unfold v; rw [sub_self, zero_div, Path.extend_zero]
  have vb : v b = f b := by unfold v; rw [div_self (sub_ne_zero.mpr hab.ne'), Path.extend_one]
  let g (z : ℝ) := if z ≤ a then f z else if b ≤ z then f z else v z
  refine ⟨g, ?_, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict] at hf ⊢
    change Continuous (fun z : V ↦ if (z : ℝ) ≤ a then f z else
      if b ≤ (z : ℝ) then f z else v z)
    refine hf.if_le (hf.if_le (hc.comp continuous_subtypeVal)
      continuous_const continuous_subtypeVal ?_) continuous_subtypeVal continuous_const ?_
    · intro z hz
      change b = (z : ℝ) at hz
      change f z = v z
      rw [← hz, vb]
    intro z hz
    change (z : ℝ) = a at hz
    change f z = if b ≤ (z : ℝ) then f z else v z
    rw [hz, ite_eq_right hab.not_ge, va]
  · intro z hz
    dsimp [g]
    split
    · exact hs z hz (lt_of_le_of_lt ‹z ≤ a› hl).ne
    split
    · exact hs z hz (hr.trans_le ‹b ≤ z›).ne'
    have he : range p.extend ⊆ U := by
      rw [p.extend_range]
      exact range_subset_iff.mpr h.somePath_mem
    exact he (mem_range_self _)
  intro z hz
  dsimp [g]
  split
  · rfl
  split
  · rfl
  exact (hz.2 ⟨lt_of_not_ge ‹¬ z ≤ a›, lt_of_not_ge ‹¬ b ≤ z›⟩).elim

end Punctures

end TopologyByExample.LineBridges
