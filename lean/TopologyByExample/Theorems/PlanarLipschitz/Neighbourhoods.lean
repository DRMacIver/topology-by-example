/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Shrinking a family of balls with a positive lower radius bound

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K W : Set ℂ} {r R β : ℝ} {P : ℂ → ℝ → Prop}

/-- Preconnectedness of a union of balls centred on a connected set
which they cover. -/
theorem preconnected_balls (hk : IsConnected K) (hs : K ⊆ W)
    (hw : ∀ z ∈ W, ∃ x ∈ K, ∃ t, z ∈ ball x t ∧ ball x t ⊆ W) : IsPreconnected W := by
  obtain ⟨q, hq⟩ := hk.nonempty
  refine isPreconnected_of_forall q fun z hz ↦ ?_
  obtain ⟨x, hx, t, ht, hb⟩ := hw z hz
  have hp := dist_nonneg.trans_lt (mem_ball.mp ht)
  exact ⟨K ∪ ball x t, union_subset hs hb, Or.inl hq, Or.inr ht,
    hk.isPreconnected.union x hx (mem_ball_self hp) isPreconnected_ball⟩

theorem preconnected_thickening (hk : IsConnected K) (hr : 0 < r) :
    IsPreconnected (thickening r K) := by
  refine preconnected_balls hk (self_subset_thickening hr K) fun z hz ↦ ?_
  obtain ⟨x, hx, h⟩ := mem_thickening_iff.mp hz
  exact ⟨x, hx, r, h, fun _ hw ↦ mem_thickening_iff.mpr ⟨x, hx, mem_ball.mp hw⟩⟩

/-- All the prescribed balls about a single centre. -/
def balls (P : ℂ → ℝ → Prop) (x : ℂ) : Set ℂ := ⋃ t, ⋃ (_ : P x t), ball x t

theorem open_balls (P : ℂ → ℝ → Prop) (x : ℂ) : IsOpen (balls P x) :=
  isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_ball

/-- The union of the balls after multiplying their radii by a common factor. -/
def shrunken (K : Set ℂ) (P : ℂ → ℝ → Prop) (β : ℝ) : Set ℂ :=
  {z | ∃ x ∈ K, ∃ t, P x t ∧ z ∈ ball x (β * t)}

theorem inside_shrunken {x : ℂ} {t : ℝ} (hx : x ∈ K) (ht : P x t) :
    ball x (β * t) ⊆ shrunken K P β := fun _ hz ↦ ⟨x, hx, t, ht, hz⟩

theorem open_shrunken (K : Set ℂ) (P : ℂ → ℝ → Prop) (β : ℝ) : IsOpen (shrunken K P β) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro z ⟨x, hx, t, ht, hz⟩
  exact mem_of_superset (isOpen_ball.mem_nhds hz) (inside_shrunken hx ht)

theorem initial_shrunken (hβ : 1 / 2 < β) (hr : 0 < r) (h : ∀ x ∈ K, P x r) :
    thickening (r / 2) K ⊆ shrunken K P β := by
  intro z hz
  obtain ⟨x, hx, hd⟩ := mem_thickening_iff.mp hz
  exact ⟨x, hx, r, h x hx, mem_ball.mpr (by linarith [mul_lt_mul_of_pos_right hβ hr])⟩

theorem preconnected_shrunken (hk : IsConnected K) (hi : K ⊆ shrunken K P β) :
    IsPreconnected (shrunken K P β) := by
  refine preconnected_balls hk hi ?_
  rintro z ⟨x, hx, t, ht, hz⟩
  exact ⟨x, hx, _, hz, inside_shrunken hx ht⟩

theorem shrunken_subset (hβ : β < 1) (h : ∀ x ∈ K, ∀ t, P x t → 0 < t ∧ t ≤ 1) :
    shrunken K P β ⊆ thickening 1 K := by
  rintro z ⟨x, hx, t, ht, hz⟩
  obtain ⟨hp, h₁⟩ := h _ hx _ ht
  exact mem_thickening_iff.mpr ⟨x, hx, (mem_ball.mp hz).trans_le
    ((mul_le_of_le_one_left hp.le hβ.le).trans h₁)⟩

/-- The unshrunk balls cover the closure, even for an infinite family. -/
theorem cover_closure (hβ : β < 1) (hr : 0 < r) (h : ∀ x ∈ K, ∀ t, P x t → r ≤ t)
    {z : ℂ} (hz : z ∈ closure (shrunken K P β)) : ∃ x ∈ K, z ∈ balls P x := by
  have hd := mul_pos (sub_pos.mpr hβ) hr
  obtain ⟨w, ⟨x, hx, t, ht, hw⟩, hzw⟩ := Metric.mem_closure_iff.mp hz _ hd
  refine ⟨x, hx, mem_iUnion₂.mpr ⟨t, ht, mem_ball.mpr ?_⟩⟩
  have hv := mul_le_mul_of_nonneg_left (h _ hx _ ht) (sub_pos.mpr hβ).le
  linarith [mem_ball.mp hw, dist_triangle z w x]

/-- A common shrink factor can retain the midpoint of a step of length
less than twice the original radius divided by the growth factor. -/
theorem factor {α : ℝ} (h : 1 < α) : ∃ β : ℝ, 1 / 2 < β ∧ β < 1 ∧ 1 < β * α := by
  have hp : 0 < α := by linarith
  have hh : max (1 / 2) (1 / α) < (1 : ℝ) :=
    max_lt (by norm_num) ((div_lt_iff₀ hp).mpr (by linarith))
  obtain ⟨β, hl, hr⟩ := exists_between hh
  exact ⟨β, (max_lt_iff.mp hl).1, hr, (div_lt_iff₀ hp).mp (max_lt_iff.mp hl).2⟩

end TopologyByExample.PlanarLipschitz
