/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Setup
import Mathlib.Tactic.Linarith

/-!
# Leaving the two endpoint collars fixed

The two arcs agree on initial and terminal intervals. Their interior
points are never fixed, so all changes in the middle can avoid the
entire fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

/-- Horizontal parameters of the protected collars. -/
def collars (r : ℝ) : Set ℝ := Icc 0 r ∪ Icc (1 - r) 1

theorem compact_collars (r : ℝ) : IsCompact (collars r) := isCompact_Icc.union isCompact_Icc

theorem mem_collars {s r : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    s ∈ collars r ↔ s ≤ r ∨ 1 - r ≤ s :=
  or_congr (and_iff_right hs.1) (and_iff_left hs.2)

theorem collars_of_endpoints {P : ℝ → Prop} (h : ∀ s : ℝ, s = 0 ∨ s = 1 → ∀ᶠ t in 𝓝 s, P t) :
    ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧ ∀ s ∈ collars r, P s := by
  obtain ⟨u, hu, hu'⟩ := nhds_basis_closedBall.mem_iff.mp (h 0 (.inl rfl))
  obtain ⟨v, hv, hv'⟩ := nhds_basis_closedBall.mem_iff.mp (h 1 (.inr rfl))
  refine ⟨min (1 / 8) (min u v), lt_min (by norm_num) (lt_min hu hv),
    (min_le_left _ _).trans_lt (by norm_num), ?_⟩
  rintro s (hs | hs)
  · apply hu'
    rw [mem_closedBall, Real.dist_eq, sub_zero, abs_of_nonneg hs.1]
    exact hs.2.trans ((min_le_right _ _).trans (min_le_left _ _))
  apply hv'
  rw [mem_closedBall, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr hs.2)]
  linarith [hs.1, show min (1 / 8) (min u v) ≤ v from
    (min_le_right _ _).trans (min_le_right _ _)]

theorem Ready.collar (h : Ready f e F) :
    ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧
      ∀ s ∈ collars r, f (e (s, 0, 0)) = e (s, tent s, 0) :=
  collars_of_endpoints fun _ ↦ h.near

theorem Ready.not_fixed (h : Ready f e F) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) :
    f (e (s, 0, 0)) ≠ e (s, 0, 0) := by
  intro he
  rcases ((h.fixed _).mp he).resolve_left (h.free_bottom (Ioo_subset_Icc_self hs)) with h₀ | h₁
  · exact hs.1.ne' (congrArg Prod.fst h₀)
  · exact hs.2.ne (congrArg Prod.fst h₁)

theorem Ready.off_fixed (h : Ready f e F) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1)
    {p : Space n} (hp : f (e (s, 0, 0)) = e p) :
    p ∉ F ∧ p ≠ (0, 0, 0) ∧ p ≠ (1, 0, 0) := by
  have he : f (e p) ≠ e p := by
    rw [← hp]
    exact fun he ↦ h.not_fixed hs (f.injective he)
  simpa only [ne_eq, h.fixed, not_or] using he

theorem Ready.upper_clear (h : Ready f e F) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    (s, tent s, 0) ∉ F :=
  h.free _ hs _ ⟨tent_nonneg hs, le_rfl⟩

theorem above {s t : ℝ} (he : IsOpenEmbedding e) (hs : s ∈ Ioo (0 : ℝ) 1) :
    e (s, tent s, 0) ≠ e (t, 0, 0) := by
  intro h
  exact (tent_pos hs).ne' (congrArg (fun p : Space n ↦ p.2.1) (he.injective h))

end TopologyByExample.FixedPointIndex.Cancellation
