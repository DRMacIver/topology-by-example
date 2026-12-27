/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinFresh
public import TopologyByExample.Spaces.VerticalBernsteinTopology

/-!
# Scaling and variation

Separate global scalings of the first coordinate from motions that vary it on the hyperplane.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Scaling the first coordinate by c. -/
def Scales (c : ℂˣ) (g : Motion) : Prop := ∀ x, (g x).1 = c.val * x.1

/-- Preservation of the vertical direction by a constant scalar. -/
def Vertical (g : Motion) : Prop := ∃ c, Scales c g

/-- Variation of the first coordinate on the distinguished hyperplane. -/
def Varies (g : Motion) : Prop := Region.Varies (some 0) g

variable {c d : ℂˣ} {f g : Motion}

theorem Scales.mul (hf : Scales c f) (hg : Scales d g) : Scales (c * d) (f * g) := by
  intro x
  rw [Motion.mul_apply, hf, hg, Units.val_mul, mul_assoc]

theorem Scales.inv (hf : Scales c f) : Scales c⁻¹ f⁻¹ := by
  intro x
  calc
    _ = (c⁻¹).val * (c.val * (f⁻¹ x).1) := by rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = _ := by rw [← hf, Motion.apply_inv]

theorem Vertical.mul (hf : Vertical f) (hg : Vertical g) : Vertical (f * g) := by
  obtain ⟨_, ha⟩ := hf
  obtain ⟨_, hb⟩ := hg
  exact ⟨_, ha.mul hb⟩

theorem Vertical.inv (hf : Vertical f) : Vertical f⁻¹ := by
  obtain ⟨_, ha⟩ := hf
  exact ⟨_, ha.inv⟩

theorem Scales.zero_iff (hf : Scales c f) (x : V) : (f x).1 = 0 ↔ x.1 = 0 := by
  simp [hf x, Units.ne_zero c]

theorem Vertical.zero_iff (hf : Vertical f) (x : V) : (f x).1 = 0 ↔ x.1 = 0 :=
  hf.choose_spec.zero_iff x

theorem scales_one : Scales 1 1 := fun x ↦ by simp

theorem vertical_one : Vertical 1 := ⟨1, scales_one⟩

theorem Varies.mul_right (hf : Varies f) (hg : Vertical g) : Varies (f * g) := by
  refine Set.Nontrivial.mono hf ?_
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨g⁻¹ x, (hg.inv.zero_iff x).mpr hx, by simp⟩

theorem varies_none (f : Motion) : Region.Varies none f := by
  exact ⟨0, ⟨f⁻¹ 0, trivial, by simp⟩,
    1, ⟨f⁻¹ (1, 0), trivial, by simp⟩, zero_ne_one⟩

end TopologyByExample.VerticalBernstein
