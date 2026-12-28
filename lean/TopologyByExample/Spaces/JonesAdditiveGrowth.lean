/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveSteps
import TopologyByExample.Spaces.BernsteinGroupHomeomorphism
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic.Linarith

/-!
# Growing an analytic motion

Starting at the identity, we admit a total displacement of at most
one half. This keeps the horizontal map bijective with positive
derivative and leaves freedom to perturb the vertical shifts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open JonesGraph BernsteinGroup

namespace Motion

variable {c d : ℝ} {u v : ℝ → ℝ} {m e : Motion}

theorem create (hu : Bound c u) (hc : c ≤ 1 / 2) (hv : Continuous v) :
    ∃ e : Motion, (∀ x, e.h x = x + u x) ∧ e.b = v := by
  obtain ⟨H, hH⟩ := hu.homeo hc
  have ha : ContDiff ℝ ω H := by
    rw [show (⇑H) = fun x ↦ x + u x from funext hH]
    exact contDiff_id.add (smooth hu)
  have hd (x : ℝ) : HasDerivAt H (1 + deriv u x) x := by
    rw [show (⇑H) = fun x ↦ x + u x from funext hH]
    exact (hasDerivAt_id x).add (diff hu x).hasDerivAt
  have hp (x : ℝ) : 0 < 1 + deriv u x := by
    linarith [(abs_le.mp (bound_derivative hu x)).1]
  have ht : Continuous (fun x ↦ 1 + deriv u x) :=
    continuous_const.add ((smooth hu).continuous_deriv (by simp))
  exact ⟨⟨⟨H, _, hp, ht, hd⟩, ha, v, hv⟩, hH, rfl⟩

theorem grow (hm : Step c origin m) (hs : c + d ≤ 1 / 2)
    (hu : Bound d u) (hv : Bound d v) :
    ∃ e : Motion, Step d m e ∧ (∀ x, e.h x = m.h x + u x) ∧
      (∀ x, e.h.slope x = m.h.slope x + deriv u x) ∧ ∀ x, e.b x = m.b x + v x := by
  obtain ⟨e, he, hb⟩ := create (hm.axis.add hu) hs (m.continuous.add (smooth hv).continuous)
  have he' (x) : e.h x = m.h x + u x := by
    rw [he]
    change x + (m.h x - x + u x) = m.h x + u x
    rw [← add_assoc, add_sub_cancel]
  have hd (x : ℝ) : e.h.slope x = m.h.slope x + deriv u x := by
    apply (e.h.differential x).unique
    rw [show (⇑e.h.toHomeomorph) = fun x ↦ m.h x + u x from funext he']
    exact (m.h.differential x).add (diff hu x).hasDerivAt
  refine ⟨e, ⟨?_, ?_⟩, he', hd, fun x ↦ congrFun hb x⟩
  · simpa only [he', add_sub_cancel_left] using hu
  simpa only [hb, Pi.add_apply, add_sub_cancel_left] using hv

/-- Agreement of the actions on whole marked fibres. -/
def Keeps (P : Set ℝ) (m e : Motion) : Prop :=
  ∀ p : Plane, p.1 ∈ P → e.skew p = m.skew p

theorem preserves {P : Set ℝ} (hu : Flat P u) (hv : ∀ x ∈ P, v x = 0)
    (hh : ∀ x, e.h x = m.h x + u x) (hd : ∀ x, e.h.slope x = m.h.slope x + deriv u x)
    (hb : ∀ x, e.b x = m.b x + v x) : Keeps P m e := by
  intro p hp
  change (e.h p.1, e.h.slope p.1 * p.2 + e.b p.1) =
    (m.h p.1, m.h.slope p.1 * p.2 + m.b p.1)
  rw [hh, hd, hb, (hu _ hp).1, (hu _ hp).2, hv _ hp, add_zero, add_zero, add_zero]

end Motion

end TopologyByExample.JonesAdditive
