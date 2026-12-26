/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Gauge

/-!
# Families of open star-shaped sets with continuous gauges

Allow unbounded fibres and vary the fibre with a parameter. The condition
that contraction sends even the closure into the open set rules out jumps
of the radial function. Here the closure is in the whole product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E] [AddCommGroup E]
  [Module ℝ E] [ContinuousSMul ℝ E]

/-- An open family containing the zero section, with each contraction of
the closure still inside the family. -/
structure IsRadialFamily (S : Set (X × E)) : Prop where
  isOpen : IsOpen S
  zero : ∀ x, (x, 0) ∈ S
  shrink : ∀ (x : X) (v : E), (x, v) ∈ closure S → ∀ t : ℝ, 0 < t → t < 1 → (x, t • v) ∈ S

/-- The Minkowski functional in each fibre. -/
def fiberGauge (S : Set (X × E)) (x : X) (v : E) : ℝ :=
  gauge {w | (x, w) ∈ S} v

section

omit [TopologicalSpace X] [TopologicalSpace E] [ContinuousSMul ℝ E]

theorem fiberGauge_nonneg (S : Set (X × E)) (x : X) (v : E) : 0 ≤ fiberGauge S x v :=
  gauge_nonneg _

theorem fiberGauge_smul (S : Set (X × E)) (x : X) (v : E) {t : ℝ} (ht : 0 ≤ t) :
    fiberGauge S x (t • v) = t * fiberGauge S x v :=
  gauge_smul_of_nonneg ht v

end

namespace IsRadialFamily

variable {S : Set (X × E)} (h : IsRadialFamily S)
include h

omit [ContinuousSMul ℝ E] in
theorem isOpen_fiber (x : X) : IsOpen {v | (x, v) ∈ S} :=
  h.isOpen.preimage (continuous_const.prodMk continuous_id)

theorem gauge_lt_one {x : X} {v : E} : fiberGauge S x v < 1 ↔ (x, v) ∈ S := by
  refine ⟨fun hv ↦ ?_, fun hv ↦ gauge_lt_one_of_mem_of_isOpen (h.isOpen_fiber x) hv⟩
  have ha : Absorbent ℝ {v | (x, v) ∈ S} :=
    absorbent_nhds_zero ((h.isOpen_fiber x).mem_nhds (h.zero x))
  obtain ⟨t, ht, h1, w, hw, rfl⟩ := exists_lt_of_gauge_lt ha hv
  exact h.shrink x w (subset_closure hw) t ht h1

theorem gauge_lt_iff {x : X} {v : E} {a : ℝ} (ha : 0 < a) :
    fiberGauge S x v < a ↔ (x, a⁻¹ • v) ∈ S := by
  rw [← h.gauge_lt_one, fiberGauge_smul _ _ _ (inv_pos.mpr ha).le,
    inv_mul_lt_iff₀ ha, mul_one]

theorem gauge_le_of_mem_closure {x : X} {v : E} {a : ℝ} (ha : 0 < a)
    (hm : (x, a⁻¹ • v) ∈ closure S) : fiberGauge S x v ≤ a := by
  by_contra! hgt
  have hg := ha.trans hgt
  have hh := h.shrink _ _ hm (a / fiberGauge S x v) (div_pos ha hg)
    ((div_lt_one hg).mpr hgt)
  rw [smul_smul, div_eq_mul_inv, mul_right_comm, mul_inv_cancel₀ ha.ne', one_mul] at hh
  exact (lt_irrefl _ ((h.gauge_lt_iff hg).mpr hh))

/-- Joint continuity of the gauges, including when some rays have no
boundary point in the fibre. -/
theorem continuous_fiberGauge : Continuous fun p : X × E ↦ fiberGauge S p.1 p.2 := by
  refine continuous_iff_continuousAt.mpr fun p ↦ tendsto_order.mpr ⟨?_, ?_⟩
  · intro a ha
    by_cases hn : a < 0
    · exact Eventually.of_forall fun q ↦ hn.trans_le (fiberGauge_nonneg S q.1 q.2)
    obtain ⟨b, hb, hp⟩ := exists_between ha
    have hb0 := (le_of_not_gt hn).trans_lt hb
    have hq : (p.1, b⁻¹ • p.2) ∉ closure S :=
      fun hm ↦ hp.not_ge (h.gauge_le_of_mem_closure hb0 hm)
    have hcont : Continuous fun q : X × E ↦ (q.1, b⁻¹ • q.2) := by fun_prop
    filter_upwards [hcont.continuousAt (isClosed_closure.isOpen_compl.mem_nhds hq)] with q hq'
    exact hb.trans_le (le_of_not_gt fun hlt ↦ hq' (subset_closure ((h.gauge_lt_iff hb0).mp hlt)))
  · intro a ha
    have ha0 := (fiberGauge_nonneg S p.1 p.2).trans_lt ha
    have hcont : Continuous fun q : X × E ↦ (q.1, a⁻¹ • q.2) := by fun_prop
    filter_upwards [hcont.continuousAt (h.isOpen.mem_nhds ((h.gauge_lt_iff ha0).mp ha))]
      with q hq
    exact (h.gauge_lt_iff ha0).mpr hq

end IsRadialFamily

end TopologyByExample.Banach
