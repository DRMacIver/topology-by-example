/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphLifts

/-!
# Lattice operations on increasing homeomorphisms of a graph

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.JonesGraph.Example

variable {A : Example}

/-- A function on the axis acting by an increasing graph homeomorphism.
The inequalities express both order adjunctions with its inverse. -/
def Rising (A : Example) (f : ℝ → ℝ) : Prop :=
  Continuous (A.lift f) ∧ ∃ g : ℝ → ℝ, Continuous (A.lift g) ∧
    (∀ x y, f x ≤ y ↔ x ≤ g y) ∧ (∀ x y, y ≤ f x ↔ g y ≤ x)

namespace Rising

variable {f g : ℝ → ℝ}

theorem acts (h : A.Rising f) : A.Acts f := by
  obtain ⟨hf, g, hg, hl, hr⟩ := h
  exact acts_of_inverse hf hg (fun x ↦ le_antisymm ((hr x _).mp le_rfl)
    ((hl x _).mp le_rfl)) fun y ↦ le_antisymm ((hl _ y).mpr le_rfl)
      ((hr _ y).mpr le_rfl)

theorem ident (A : Example) : A.Rising id := by
  have hi : Continuous (A.lift id) := continuous_id.congr fun p ↦ by simp [lift]
  exact ⟨hi, id, hi, fun _ _ ↦ Iff.rfl, fun _ _ ↦ Iff.rfl⟩

private theorem continuous_min (hf : Continuous (A.lift f)) (hg : Continuous (A.lift g)) :
    Continuous (A.lift fun x ↦ min (f x) (g x)) := by
  have h := Continuous.if_le hf hg (A.continuous_axis.comp hf)
    (A.continuous_axis.comp hg) fun _ he ↦ A.axis.injective he
  exact h.congr fun p ↦ by
    by_cases ht : f (A.axis p) ≤ g (A.axis p) <;> simp [min_def, lift, ht]

private theorem continuous_max (hf : Continuous (A.lift f)) (hg : Continuous (A.lift g)) :
    Continuous (A.lift fun x ↦ max (f x) (g x)) := by
  have h := Continuous.if_le hg hf (A.continuous_axis.comp hf)
    (A.continuous_axis.comp hg) fun _ he ↦ A.axis.injective he.symm
  exact h.congr fun p ↦ by
    by_cases ht : f (A.axis p) ≤ g (A.axis p) <;> simp [max_def, lift, ht]

theorem lower (hf : A.Rising f) (hg : A.Rising g) : A.Rising fun x ↦ min (f x) (g x) := by
  obtain ⟨hc, u, hu, hl, hr⟩ := hf
  obtain ⟨hd, v, hv, hi, hj⟩ := hg
  exact ⟨continuous_min hc hd, _, continuous_max hu hv,
    fun x y ↦ by simp only [min_le_iff, hl, hi, le_max_iff],
    fun x y ↦ by simp only [le_min_iff, hr, hj, max_le_iff]⟩

theorem upper (hf : A.Rising f) (hg : A.Rising g) : A.Rising fun x ↦ max (f x) (g x) := by
  obtain ⟨hc, u, hu, hl, hr⟩ := hf
  obtain ⟨hd, v, hv, hi, hj⟩ := hg
  exact ⟨continuous_max hc hd, _, continuous_min hu hv,
    fun x y ↦ by simp only [max_le_iff, hl, hi, le_min_iff],
    fun x y ↦ by simp only [le_max_iff, hr, hj, min_le_iff]⟩

theorem affine (h : Linear A.graph) (a : ℝ) {r : ℚ} (hr : 0 < r) :
    A.Rising fun t ↦ a + r * t := by
  have hp : (0 : ℝ) < r := by exact_mod_cast hr
  refine ⟨continuous_affine h a r, fun t ↦ (r : ℝ)⁻¹ * (t - a), ?_, ?_, ?_⟩
  · refine (continuous_affine h (-(r : ℝ)⁻¹ * a) r⁻¹).congr fun p ↦ ?_
    simp only [lift, Rat.cast_inv]
    congr 1
    ring
  · intro x y
    rw [le_inv_mul_iff₀ hp]
    constructor <;> intro <;> linarith
  intro x y
  rw [inv_mul_le_iff₀ hp]
  constructor <;> intro <;> linarith

end Rising

end TopologyByExample.JonesGraph.Example
