/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Examples

/-!
# The homeomorphism group of the periodic example

Translations by the offset subgroup exhaust the homeomorphism
group. Every point on the original line has dense orbit even
though the compact-open group is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Example

theorem offset_add (q r : ℚ) : periodic.offset (q + r) = periodic.offset q + periodic.offset r := by
  rw [periodic_offset, periodic_offset, periodic_offset, Rat.cast_add, mul_add]

theorem offset_zero : periodic.offset 0 = 0 := by
  rw [periodic_offset, Rat.cast_zero, mul_zero]

theorem rational_period (q : ℚ) :
    Pattern.Period (range periodic.offset) (periodic.offset q) := by
  intro x
  constructor
  · rintro ⟨r, rfl⟩
    exact ⟨_, offset_add q r⟩
  rintro ⟨r, hr⟩
  refine ⟨r - q, add_left_cancel (a := periodic.offset q) ?_⟩
  rw [← offset_add, add_sub_cancel, hr]

/-- The periods are exactly the rational multiples of √2. -/
theorem amounts : range periodic.amount = range periodic.offset := by
  rw [periodic.periods]
  apply Subset.antisymm
  · intro t ht
    have h := (show Pattern.Period (range periodic.offset) t from ht)
    have hh := (h 0).mp ⟨0, offset_zero⟩
    rwa [add_zero] at hh
  rintro _ ⟨q, rfl⟩
  exact rational_period q

/-- The entire homeomorphism group is parametrised by the additive rationals. -/
theorem group :
    ∃ e : ℚ ≃ (PeriodicLine ≃ₜ PeriodicLine),
      (∀ q, periodic.amount (e q) = √2 * (q : ℝ)) ∧
      (∀ q r, e (q + r) = (e q).trans (e r)) ∧
      (∀ q x, e q (periodic.rows.base x) = periodic.rows.base (√2 * (q : ℝ) + x)) ∧
      ∀ q s n, e q (periodic.rows.joint (s, n)) = periodic.rows.joint (q + s, n) := by
  choose f hf using fun q ↦ periodic.realizes (rational_period q)
  have hi : Injective f := fun q r h ↦ periodic.injective
    ((hf q).symm.trans ((congrArg periodic.amount h).trans (hf r)))
  have hs : Surjective f := by
    intro e
    obtain ⟨q, hq⟩ := amounts.subset (mem_range_self (f := periodic.amount) e)
    exact ⟨q, periodic.amount_injective ((hf q).trans hq)⟩
  refine ⟨Equiv.ofBijective _ ⟨hi, hs⟩, hf, fun q r ↦ ?_, fun q x ↦ ?_, fun q s n ↦ ?_⟩
  · change f (q + r) = (f q).trans (f r)
    apply periodic.amount_injective
    rw [periodic.compose, hf, hf, hf, offset_add, add_comm]
  · exact (periodic.acts (f q) x).trans
      (congrArg (fun t ↦ periodic.rows.base (t + x)) (hf q))
  obtain ⟨j, hj, he⟩ := periodic.offset_image (f q) s
  have h : j = q + s := periodic.injective (by rw [hj, hf, offset_add])
  change f q (periodic.rows.joint (s, n)) = _
  rw [he n, h]

/-- All old points have dense orbits despite discreteness of the group. -/
theorem dense_orbit (x : ℝ) :
    DenseRange (fun e : PeriodicLine ≃ₜ PeriodicLine ↦ e (periodic.rows.base x)) := by
  obtain ⟨e, he, _⟩ := group
  let f : ℝ ≃ₜ ℝ := (Homeomorph.mulLeft₀ _ basic_positive.ne').trans (Homeomorph.addRight x)
  have hd := periodic.rows.dense.comp
    (f.surjective.denseRange.comp Rat.denseRange_cast f.continuous)
    periodic.rows.open_base.continuous
  apply hd.mono
  rintro _ ⟨q, rfl⟩
  refine ⟨e q, ?_⟩
  change (e q) (periodic.rows.base x) = _
  rw [periodic.acts, he]
  rfl

end Example

end TopologyByExample.LineBridges
