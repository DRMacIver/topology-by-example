/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.LinearAlgebra.Countable
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic.Linarith
public import TopologyByExample.Spaces.BiconnectedGroups.Recursion

/-!
# Prescribing the trace of a rational span on a parabola

The curve `y = x² + 1` separates the plane. On this curve a nontrivial rational homothety
followed by a translation can return at most two points to the curve. On a horizontal
line the same bound holds without exception. We therefore choose countably many points
in prescribed open sets so that the rational span meets the curve precisely in the
designated generators. For later free choices we instead cut each forbidden parabola
by a fixed vertical line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- The signed vertical displacement from the parabola `y = x² + 1`. -/
def parabola (p : ℝ × ℝ) : ℝ := p.2 - p.1 ^ 2 - 1

/-- The separating function is continuous. -/
theorem continuous_parabola : Continuous parabola :=
  (continuous_snd.sub (continuous_fst.pow 2)).sub continuous_const

/-- The separating function takes both signs. -/
theorem parabola_sign (b : Bool) : ∃ x, Sign b (parabola x) := by
  cases b
  · exact ⟨(0, 0), by norm_num [parabola, Sign]⟩
  · exact ⟨(0, 2), by norm_num [parabola, Sign]⟩

/-- Parametrization of the zero set. -/
theorem parabola_param (t : ℝ) : parabola (t, t ^ 2 + 1) = 0 := by
  unfold parabola
  dsimp
  ring

/-- The real zero set of a nontrivial quadratic or lower degree polynomial is finite. -/
theorem finite_quadratic (a b c : ℝ) (hne : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    {t : ℝ | a * t ^ 2 + b * t + c = 0}.Finite := by
  by_cases h : ∃ t, a * t ^ 2 + b * t + c = 0
  · obtain ⟨t, ht⟩ := h
    have hsub : {u : ℝ | a * (u + t) + b = 0}.Subsingleton := by
      intro u hu v hv
      change a * (u + t) + b = 0 at hu
      change a * (v + t) + b = 0 at hv
      by_cases ha : a = 0
      · have hb : b = 0 := by simpa [ha] using hu
        have hc : c = 0 := by simpa [ha, hb] using ht
        simp [ha, hb, hc] at hne
      exact sub_eq_zero.mp ((mul_eq_zero.mp (show a * (u - v) = 0 by
        linarith only [hu, hv])).resolve_left ha)
    refine (hsub.finite.insert t).subset ?_
    intro u hu
    change a * u ^ 2 + b * u + c = 0 at hu
    have he : (u - t) * (a * (u + t) + b) = 0 := by linarith only [hu, ht]
    exact (mul_eq_zero.mp he).imp_left sub_eq_zero.mp
  exact finite_empty.subset fun t ht ↦ (h ⟨t, ht⟩).elim

private theorem avoid_small {U B : Set ℝ} {x : ℝ} (hU : U ∈ 𝓝 x) (hb : #B < 𝔠) :
    ∃ t ∈ U, t ∉ B := by
  obtain ⟨a, b, ⟨ha, hb'⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  by_contra! h
  exact hb.not_ge ((mk_Ioo_real (ha.trans hb')).symm.le.trans
    (mk_le_mk_of_subset (hsub.trans h)))

/-- Each forbidden affine parabola excludes just one height on a fixed vertical line. -/
theorem parabola_free (H : Space (ℝ × ℝ)) (hH : #H < 𝔠) (i : Coordinate)
    (U : Set (ℝ × ℝ)) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, Fresh parabola H i x := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hn
  let height (a : ℚ × H) : ℝ :=
    (((a.1 : ℝ) * x + (a.2.val i).1) ^ 2 + 1 - (a.2.val i).2) / (a.1 : ℝ)
  have hc : #(range height) < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le (mk_le_aleph0.trans_lt aleph0_lt_continuum) hH
  have hop : IsOpen ((fun t : ℝ ↦ (x, t)) ⁻¹' U) :=
    ho.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht, havoid⟩ := avoid_small (hop.mem_nhds (x := y) hxy) hc
  refine ⟨(x, t), ht, fun z hz q hq he ↦ havoid ⟨(q, ⟨z, hz⟩), ?_⟩⟩
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq
  simp [parabola, Rat.smul_def] at he
  dsimp [height]
  apply (div_eq_iff hq').mpr
  linarith only [he]

/-- Each excluded translate and nonzero rational dilate is a graph. -/
theorem parabola_eq_zero_iff_graph (q : ℚ) (hq : q ≠ 0) (h x : ℝ × ℝ) :
    parabola (q • x + h) = 0 ↔
      x.2 = (q : ℝ) * x.1 ^ 2 + 2 * h.1 * x.1 + (h.1 ^ 2 + 1 - h.2) / (q : ℝ) := by
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq
  change q • x.2 + h.2 - (q • x.1 + h.1) ^ 2 - 1 = 0 ↔ _
  simp only [Rat.smul_def]
  constructor
  · intro he
    field_simp
    linarith only [he]
  · intro he
    field_simp at he
    linarith only [he]

end TopologyByExample.BiconnectedGroups
