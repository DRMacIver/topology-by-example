/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Action
public import TopologyByExample.Spaces.HalfSolenoid.Invariant

/-!
# The two orbits from endpoint-preserving homeomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

/-- The interval homeomorphisms needed away from the seam. -/
def Flexible : Prop :=
  ∀ x y : M, ArcFibres.height x ∈ Ioo (0 : I) 1 → ArcFibres.height y ∈ Ioo (0 : I) 1 →
    ∃ e : M ≃ₜ M, e x = y ∧
      (∀ a, ArcFibres.height (e a) = 0 ↔ ArcFibres.height a = 0) ∧
      (∀ a, ArcFibres.height (e a) = 1 ↔ ArcFibres.height a = 1)

theorem inner {p} (hp : charAt 0 (base p) ≠ 1) : ht p ∈ Ioo (0 : I) 1 := by
  rw [Ne, seam, not_or] at hp
  exact ⟨lt_of_le_of_ne (unitInterval.nonneg _) (Ne.symm hp.1),
    lt_of_le_of_ne (unitInterval.le_one _) hp.2⟩

theorem on_rest (h : Flexible) {x y} (hx : charAt 0 (proj x) ≠ 1)
    (hy : charAt 0 (proj y) ≠ 1) : ∃ e : Space ≃ₜ Space, e x = y := by
  obtain ⟨p, rfl⟩ := collapse_onto x
  obtain ⟨q, rfl⟩ := collapse_onto y
  obtain ⟨e, he, hb, ht'⟩ := h (point p) (point q) (inner hx) (inner hy)
  let s := base p * turn ((ht q).val - (ht p).val)
  have hs : charAt 0 s = charAt 0 (base q) := by
    unfold s
    rw [char_mul, compatible, char_zero_turn, angle_sub, mul_div_cancel,
      compatible]
  let m : Motion := ⟨e, hb, ht', base q / s, by rw [char_div, hs, div_self']⟩
  obtain ⟨f, hf⟩ := m.realizes
  refine ⟨f, (hf p).trans (congrArg collapse (pair_ext ?_ he))⟩
  change base q / s * (base p * turn ((ArcFibres.height (e (point p))).val - (ht p).val)) = _
  rw [he]
  exact div_mul_cancel _ _

theorem two_orbits (h : Flexible) :
    ∃ x y : Space, (∀ e : Space ≃ₜ Space, e x ≠ y) ∧
      ∀ z : Space, (∃ e : Space ≃ₜ Space, e x = z) ∨ (∃ e : Space ≃ₜ Space, e y = z) := by
  obtain ⟨⟨x, hx⟩, ⟨y, hy⟩⟩ := both_types
  refine ⟨x, y, fun e he ↦ hy (he ▸ (seam_iff_homeomorph e x).mpr hx), fun z ↦ ?_⟩
  by_cases hz : charAt 0 (proj z) = 1
  · exact Or.inl (on_seam hx hz)
  · exact Or.inr (on_rest h hy hz)

end TopologyByExample.HalfSolenoid
