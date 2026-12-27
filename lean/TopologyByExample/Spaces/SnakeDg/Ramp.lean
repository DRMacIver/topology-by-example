/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Increasing ramps and their closed limits

A ramp starts at height `a`, reaches its maximum at `a + b`, and is
constant on each side. We allow `b = 0`, filling in the whole interval
at the jump so that the relation remains closed in all variables.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

/-- The completed graph of a ramp of width `b` beginning at `a`. -/
def Ramp (a b : ℝ) (t r : I) : Prop :=
  (0 < (r : ℝ) → a + r * b ≤ (t : ℝ)) ∧ ((r : ℝ) < 1 → (t : ℝ) ≤ a + r * b)

namespace Ramp

variable {a b : ℝ} {t s r q : I}

theorem of_eq (h : (t : ℝ) = a + r * b) : Ramp a b t r :=
  ⟨fun _ ↦ h.ge, fun _ ↦ h.le⟩

theorem exists_value (a b : ℝ) (t : I) : ∃ r : I, Ramp a b t r := by
  by_cases h : (t : ℝ) ≤ a
  · refine ⟨0, ?_⟩
    simp [Ramp, h]
  by_cases k : a + b ≤ (t : ℝ)
  · refine ⟨1, ?_⟩
    simp [Ramp, k]
  have hb : 0 < b := by linarith
  let r : I := ⟨((t : ℝ) - a) / b, (div_nonneg (by linarith) hb.le),
    (div_le_iff₀ hb).mpr (by linarith)⟩
  refine ⟨r, of_eq ?_⟩
  change (t : ℝ) = a + ((t : ℝ) - a) / b * b
  rw [div_mul_cancel₀ _ hb.ne']
  linarith

theorem mono (hb : 0 ≤ b) (h : Ramp a b t r) (k : Ramp a b s q)
    (ht : t < s) : r ≤ q := by
  by_contra! hr
  have hr' : (q : ℝ) < (r : ℝ) := hr
  exact (not_le.mpr (show (t : ℝ) < s from ht))
    ((k.2 (hr'.trans_le r.property.2)).trans
      ((add_le_add_right (mul_le_mul_of_nonneg_right hr'.le hb) _).trans
        (h.1 (q.property.1.trans_lt hr'))))

theorem uniq (hb : 0 < b) (h : Ramp a b t r) (k : Ramp a b t q) : r = q := by
  have hle {u v : I} (hu : Ramp a b t u) (hv : Ramp a b t v) : u ≤ v := by
    by_contra! hlt
    have hl : (v : ℝ) < (u : ℝ) := hlt
    exact (not_le.mpr (add_lt_add_right (mul_lt_mul_of_pos_right hl hb) a))
      ((hu.1 (v.property.1.trans_lt hl)).trans (hv.2 (hl.trans_le u.property.2)))
  exact le_antisymm (hle h k) (hle k h)

theorem at_zero (ha : 0 < a) (hb : 0 ≤ b) (h : Ramp a b 0 r) : r = 0 := by
  have hle : (r : ℝ) ≤ 0 := by
    by_contra! he
    have hm := h.1 he
    change a + (r : ℝ) * b ≤ 0 at hm
    linarith [mul_nonneg he.le hb]
  exact Subtype.ext (le_antisymm hle r.property.1)

theorem at_one (ha : a + b < 1) (hb : 0 ≤ b) (h : Ramp a b 1 r) : r = 1 := by
  have hle : 1 ≤ (r : ℝ) := by
    by_contra! he
    have hm := h.2 he
    change 1 ≤ a + (r : ℝ) * b at hm
    linarith [mul_le_of_le_one_left hb he.le]
  exact Subtype.ext (le_antisymm r.property.2 hle)

theorem connected (hb : 0 ≤ b) (a : ℝ) (t : I) :
    IsConnected {r : I | Ramp a b t r} := by
  refine ⟨exists_value a b t, isPreconnected_iff_ordConnected.mpr ⟨?_⟩⟩
  intro r hr q hq u hu
  refine ⟨fun he ↦ ?_, fun he ↦ ?_⟩
  · have hl : (u : ℝ) ≤ q := hu.2
    exact (add_le_add_right (mul_le_mul_of_nonneg_right hl hb) _).trans
      (hq.1 (he.trans_le hl))
  · have hl : (r : ℝ) ≤ u := hu.1
    exact (hr.2 (hl.trans_lt he)).trans
      (add_le_add_right (mul_le_mul_of_nonneg_right hl hb) _)

theorem closed {X : Type*} [TopologicalSpace X] {a b : X → ℝ} {t r : X → I}
    (ha : Continuous a) (hb : Continuous b) (ht : Continuous t) (hr : Continuous r) :
    IsClosed {x | Ramp (a x) (b x) (t x) (r x)} := by
  have hc := continuous_subtypeVal.comp hr
  have hd := ha.add (hc.mul hb)
  have he := continuous_subtypeVal.comp ht
  exact (isClosed_imp (isOpen_lt continuous_const hc) (isClosed_le hd he)).inter
    (isClosed_imp (isOpen_lt hc continuous_const) (isClosed_le he hd))

end Ramp

end TopologyByExample.SnakeDg
