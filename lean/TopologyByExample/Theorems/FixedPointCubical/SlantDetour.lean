/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Connection

/-!
# Detouring a connector in the given coordinates

Conjugate the normalized finite affine change back to the original
axes. The correction fixes both constant parts of the interpolation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

theorem on_slant (hl : l < r) (hn : p ≠ q) (ht : t ∈ Icc l r) :
    atShift t (join l r p q t) = slant hl hn (diag (fraction l r t)) := by
  obtain ⟨h₀, h₁⟩ := fraction_mem hl ht
  rw [diag, slant_plane, fraction_spec hl, join, clip, min_eq_right h₁, max_eq_right h₀]

theorem on_tails (hl : l < r) (hn : p ≠ q) (ht : t ≤ l ∨ r ≤ t) :
    atShift t (join l r p q t) ∈ slant hl hn '' tails := by
  rcases ht with ht | ht
  · refine ⟨vec (fraction l r t) 0 0, .inl ⟨fraction_le hl ht, rfl, rfl⟩, ?_⟩
    rw [slant_plane, fraction_spec hl, zero_smul, add_zero, join_left hl ht]
  refine ⟨vec (fraction l r t) 1 0, .inr ⟨fraction_ge hl ht, rfl, rfl⟩, ?_⟩
  rw [slant_plane, fraction_spec hl, one_smul, add_sub_cancel, join_right hl ht]

theorem slant_detour (hd : Sparse D) (hl : l < r) (hn : p ≠ q) (ho : IsOpen O)
    (hs : MapsTo (slant hl hn) block.region O)
    (ha : atShift l p ∉ J '' D) (hb : atShift r q ∉ J '' D) :
    ∃ g : Pt ≃ₜ Pt, Adjustment O g ∧
      (∀ t, t ≤ l ∨ r ≤ t → g (atShift t (join l r p q t)) = atShift t (join l r p q t)) ∧
      (∀ t ∈ Icc l r, g (atShift t (join l r p q t)) ∉ J '' D) := by
  let f := slant hl hn
  let H := J.trans f.symm
  have he (x : Pt) : x ∈ H '' D ↔ f x ∈ J '' D := by
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y, hy, (f.apply_symm_apply (J y)).symm⟩
    rintro ⟨y, hy, h⟩
    exact ⟨y, hy, f.symm_apply_eq.mpr h⟩
  have h₀ : start ∉ H '' D := by rwa [he, show f start = _ from slant_start hl hn]
  have h₁ : finish ∉ H '' D := by rwa [he, show f finish = _ from slant_finish hl hn]
  obtain ⟨g, hg, hg', hx⟩ := detour hd (ho.preimage f.continuous) hs h₀ h₁
  refine ⟨_, hg.conjugate (slant_rules hl hn), fun t ht ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨z, hz, he'⟩ := on_tails hl hn ht
    rw [← he', Homeomorph.trans_apply, Homeomorph.trans_apply,
      Homeomorph.symm_apply_apply, hg' hz]
    rfl
  rw [on_slant hl hn ht, Homeomorph.trans_apply, Homeomorph.trans_apply,
    Homeomorph.symm_apply_apply]
  exact fun h ↦ hx _ (fraction_mem hl ht) ((he _).mpr h)

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
