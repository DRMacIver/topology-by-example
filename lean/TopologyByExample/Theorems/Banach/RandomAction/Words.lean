/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomAction.Average
public import TopologyByExample.Theorems.Banach.RandomAction.Family
public import TopologyByExample.Theorems.Banach.Unitary.Neighborhood
public import TopologyByExample.Theorems.Banach.JointSection
public import Mathlib.GroupTheory.FreeGroup.Basic

/-!
# Lifting products of arbitrary length

Every word in the multiplication operators acts on the fibers by a
corresponding word in the original subgroup. All these fiber words
project onto the same target value.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter MeasureTheory TopologicalSpace
open scoped InnerProductSpace

namespace TopologyByExample.Banach.RandomAction

universe u v w z

open scoped Oscillation.Strong

variable {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {S : Subgroup (E ≃ₗᵢ[ℂ] E)}
  {G : Type u} [Group G] {p : S →* G}
  {q : G × unitInterval → S} {a : G → Paths E ≃ₗᵢ[ℂ] Paths E}

/-- Fiber representatives of one word. -/
theorem word (hs : ∀ z, p (q z) = z.1) (ha : ∀ x, Acts (a x) (fun t ↦ (q (x, t)).val))
    (w : FreeGroup G) : ∃ b : unitInterval → S,
      Acts (FreeGroup.lift a w) (fun t ↦ (b t).val) ∧
      ∀ t, p (b t) = FreeGroup.lift (id : G → G) w := by
  induction w using FreeGroup.induction_on with
  | one =>
    rw [map_one, map_one]
    exact ⟨fun _ ↦ 1, acts_one, fun _ ↦ map_one _⟩
  | of x =>
    rw [FreeGroup.lift_apply_of, FreeGroup.lift_apply_of]
    exact ⟨fun t ↦ q (x, t), ha x, fun t ↦ hs (x, t)⟩
  | inv_of x ih =>
    obtain ⟨b, hb, hp⟩ := ih
    rw [map_inv, map_inv]
    exact ⟨fun t ↦ (b t)⁻¹, hb.inv, fun t ↦ by rw [map_inv, hp]⟩
  | mul x y ih ik =>
    obtain ⟨b, hb, hp⟩ := ih
    obtain ⟨c, hc, hp'⟩ := ik
    rw [map_mul, map_mul]
    exact ⟨fun t ↦ b t * c t, hb.mul hc, fun t ↦ by rw [map_mul, hp, hp']⟩

variable [TopologicalSpace G]

/-- The averaged representation controls the target homomorphism
uniformly over all words, with no bound on the word length. -/
theorem control (hp : Continuous p) (hs : ∀ z, p (q z) = z.1)
    (ha : ∀ x, Acts (a x) (fun t ↦ (q (x, t)).val)) :
    JointClosure.ControlsAtOne (FreeGroup.lift a) (FreeGroup.lift (id : G → G)) := by
  intro V hv
  have hn : p ⁻¹' V ∈ 𝓝 (1 : S) := hp.continuousAt.preimage_mem_nhds (by rwa [map_one])
  obtain ⟨F, ε, he, hh⟩ := Oscillation.Strong.subgroup_test S hn
  let U := {T : Paths E ≃ₗᵢ[ℂ] Paths E | energy F T < ε ^ 2}
  have hu : IsOpen U := isOpen_lt (continuous_energy F) continuous_const
  refine ⟨U, hu.mem_nhds ?_, fun w hw ↦ ?_⟩
  · change energy (μ := (volume : Measure unitInterval)) F 1 < ε ^ 2
    rw [energy_one]
    exact pow_pos he _
  obtain ⟨b, hb, hv⟩ := word hs ha w
  obtain ⟨t, ht⟩ := hb.exists_small he (F := F) hw
  rw [← hv t]
  exact hh _ ht

end TopologyByExample.Banach.RandomAction
