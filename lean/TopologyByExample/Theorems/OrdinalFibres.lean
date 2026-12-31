/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalHomotopies
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# A metric projection obstructing null-homotopies of ordinal injections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalHomotopies

noncomputable section

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]
  {u : X → Y} {y : Y}

/-- If all fibres of `u` over points other than `y` are metrizable, a continuous map out
of ω₁ is eventually constant or eventually lies in the fibre over `y`. -/
theorem dichotomy (hu : Continuous u)
    (hm : ∀ z ≠ y, MetrizableSpace {p | u p = z}) (f : OmegaOne → X) (hf : Continuous f) :
    ∃ a, ∀ b ≥ a, f b = f a ∨ (u (f b) = y ∧ u (f a) = y) := by
  obtain ⟨a, ha⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq (hu.comp hf)
  by_cases h : u (f a) = y
  · exact ⟨a, fun b hb ↦ .inr ⟨(ha b hb).trans h, h⟩⟩
  let Z := {p | u p = u (f a)}
  let _ : MetrizableSpace Z := hm _ h
  let _ := metrizableSpaceMetric Z
  let g : OmegaOne → Z := fun b ↦ ⟨f (max a b), ha _ (le_max_left _ _)⟩
  have hg : Continuous g :=
    (hf.comp (continuous_const.max continuous_id)).subtype_mk _
  obtain ⟨c, hc⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq hg
  refine ⟨max a c, fun b hb ↦ .inl ?_⟩
  have eq := congrArg Subtype.val ((hc b ((le_max_right _ _).trans hb)).trans
    (hc (max a c) (le_max_right _ _)).symm)
  change f (max a b) = f (max a (max a c)) at eq
  rwa [max_eq_right ((le_max_left a c).trans hb), max_eq_right (le_max_left a c)] at eq

/-- A totally disconnected fibre and metrizable remaining fibres obstruct
null-homotopies of every continuous injection of the countable ordinals. -/
theorem not_nullhomotopic [UniqueSequentialLimitsSpace X] (hu : Continuous u)
    (hd : IsTotallyDisconnected {p | u p = y})
    (hm : ∀ z ≠ y, MetrizableSpace {p | u p = z})
    {f : C(OmegaOne, X)} (hi : Function.Injective f) : ¬ f.Nullhomotopic := by
  rintro ⟨c, ⟨H⟩⟩
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  have hin : Function.Injective fun a ↦ H (0, a) := by simpa using hi
  obtain ⟨a, ha⟩ := fixed_tail (isClosed_eq hu continuous_const) hd (dichotomy hu hm)
    H.continuous hin
  obtain ⟨b, hb⟩ := exists_gt a
  have he : f a = f b := by
    have h₁ := ha a le_rfl 1
    have h₂ := ha b hb.le 1
    simp only [H.apply_zero, H.apply_one, ContinuousMap.const_apply] at h₁ h₂
    exact h₁.symm.trans h₂
  exact hb.ne (hi he)

end

end TopologyByExample.OrdinalHomotopies
