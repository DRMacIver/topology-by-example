/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Tips
public import TopologyByExample.Theorems.UnstablePointRelative
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Subspaces admitting a common gate

Fix a natural number k. Require every active label different from k,
and its associated parameter, to be less than k. Require the zeroth
parameter to be less than k off the trunk. The resulting region of
the puncture contains every point whose radius times k exceeds one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Room

open Gate UnstablePoint

variable {B : Type} [TopologicalSpace B] {π : C(B, Parameters)}

/-- The active labels permit inserting a common final label k after a
possible decrease of radius. -/
structure Fits (k : ℕ) (x : Raw π) : Prop where
  /-- The new label clears the parameter at zero. -/
  first : x.h < 1 → (π x.b 0 : ℝ) < k
  /-- All other labels precede the new one. -/
  prior : 0 < x.h → x.h < 1 → ∀ i, 0 < x.w i → i ≠ k →
    i < k ∧ (π x.b i : ℝ) < k

theorem fits_of_radius {k : ℕ} {x : Raw π} (h : 1 < x.r * k) : Fits k x := by
  constructor
  · intro hh
    have h₀ := (le_div_iff₀ (by positivity)).mp (x.bound hh)
    exact lt_of_mul_lt_mul_left
      (((mul_le_mul_of_nonneg_left (by linarith : (π x.b 0 : ℝ) ≤ 1 + (π x.b 0 : ℝ))
        x.rad.1).trans h₀).trans_lt h) x.rad.1
  · intro hh hh' i hi _
    have h₀ := (le_div_iff₀ (by positivity)).mp (x.large hh hh' i hi).2
    have h' : 1 + (i : ℝ) + (π x.b i : ℝ) < k :=
      lt_of_mul_lt_mul_left (h₀.trans_lt h) x.rad.1
    have ha : (i : ℝ) < k := by linarith [(π x.b i).coe_nonneg]
    exact ⟨Nat.cast_lt.mp ha, by linarith [show 0 ≤ (i : ℝ) by positivity]⟩

variable [MetrizableSpace B] [SecondCountableTopology B] [Nonempty B]

/-- The region of the puncture admitting k as a common final label. -/
def region (π : C(B, Parameters)) (k : ℕ) : Set (Punctured (apex π)) :=
  {x | Fits k (raw x.val)}

theorem mem_interior_of_radius {k : ℕ} {x : Punctured (apex π)}
    (h : 1 < radius x.val * k) : x ∈ interior (region π k) := by
  have ho : IsOpen {y : Punctured (apex π) | 1 < radius y.val * k} :=
    isOpen_lt continuous_const (((continuous_radius π).comp continuous_subtypeVal).mul
      continuous_const)
  exact interior_maximal (fun _ hy ↦ fits_of_radius hy) ho h

/-- Every subset bounded away from radius zero lies in the interior
of a region admitting a common final label. -/
theorem bounded {K : Set (Punctured (apex π))} {δ : ℝ} (hd : 0 < δ)
    (h : ∀ x ∈ K, δ ≤ radius x.val) : ∃ k, K ⊆ interior (region π k) := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / δ)
  have hh : 1 < δ * k := by rw [mul_comm]; exact (div_lt_iff₀ hd).mp hk
  exact ⟨k, fun x hx ↦ mem_interior_of_radius
    (hh.trans_le (mul_le_mul_of_nonneg_right (h x hx) (by positivity)))⟩

/-- Compact subsets of the puncture have a common final label on a neighbourhood. -/
theorem compact {K : Set (Punctured (apex π))} (hk : IsCompact K) :
    ∃ k, K ⊆ interior (region π k) := by
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact ⟨0, empty_subset _⟩
  obtain ⟨x, -, h⟩ := hk.exists_isMinOn hn
    ((continuous_radius π).comp continuous_subtypeVal).continuousOn
  exact bounded ((radius_pos_iff _).mpr x.property) (fun _ hy ↦ h hy)

end TopologyByExample.GateSpace.Room
