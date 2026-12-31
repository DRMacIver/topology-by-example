/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.SlantChart

/-!
# Connecting good shifts over a compact interval

A bounded piecewise affine shift need not avoid the obstruction on its
own. Accompany it by a small finite affine correction supported strictly
between the two ends of the interval.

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

variable {γ η : ℝ → Shift} {f g : Pt ≃ₜ Pt}

/-- The part of the available region strictly between two transverse planes. -/
def slab (O : Set Pt) (u v : ℝ) := O ∩ {x : Pt | x 0 ∈ Ioo u v}

theorem slab_open (ho : IsOpen O) (u v) : IsOpen (slab O u v) :=
  ho.inter (isOpen_Ioo.preimage (continuous_apply _))

/-- Data of a connection. The two tails are constant, so connections with
matching shifts can be joined without introducing any discontinuity. -/
structure Route (K B O : Set Pt) (β u v : ℝ) (p q : Shift)
    (γ : ℝ → Shift) (g : Pt ≃ₜ Pt) : Prop where
  order : u ≤ v
  continuous : Continuous γ
  rules : Rules univ γ
  bounded : ∀ t, Bounded β (γ t)
  left : ∀ t, t ≤ u → γ t = p
  right : ∀ t, v ≤ t → γ t = q
  adjusts : Adjustment (slab O u v) g
  small : ∀ x, dist (g x) x < 10 * β
  avoids : ∀ t ∈ Icc u v, axis t ∈ K → g (atShift t (γ t)) ∉ B

/-- Existence of a bounded connection with its local correction. -/
def Link (K B O : Set Pt) (β u v : ℝ) (p q : Shift) : Prop :=
  ∃ γ g, Route K B O β u v p q γ g

theorem Link.constant (hβ : 0 < β) (hu : u ≤ v)
    (hp : ∀ t ∈ Icc u v, Good K B β t p) : Link K B O β u v p p :=
  ⟨fun _ ↦ p, Homeomorph.refl _, hu, continuous_const, .const _ _,
    fun _ ↦ (hp _ ⟨le_rfl, hu⟩).bounded, fun _ _ ↦ rfl, fun _ _ ↦ rfl, .refl _,
    fun x ↦ (dist_self x).trans_lt (by positivity), fun t ht ↦ (hp t ht).avoids⟩

theorem Route.left_apply (h : Route K B O β v w q d η g) (hf : Adjustment (slab O u v) f)
    (x : Pt) (hx : x 0 ≤ v) : g (f x) = f x := by
  by_cases he : x ∈ slab O u v
  · exact h.adjusts.support.fix (fun hn ↦ (hf.support.maps he).2.2.not_ge hn.2.1.le)
  rw [hf.support.fix he]
  exact h.adjusts.support.fix (fun hn ↦ hx.not_gt hn.2.1)

theorem Route.right_apply (h : Route K B O β u v p q γ f)
    (x : Pt) (hx : v ≤ x 0) : f x = x :=
  h.adjusts.support.fix (fun hn ↦ hx.not_gt hn.2.2)

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
