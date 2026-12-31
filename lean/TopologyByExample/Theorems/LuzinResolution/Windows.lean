/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Segments
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Neighbourhoods at the exceptional fibres

The positive part of a neighbourhood at a site has convex slices
at fixed horizontal parameter. An interior value of the free
coordinate picks a continuous centre in each nearby slice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ}

/-- Parameters for a neighbourhood at a site. Its vertical extent
is twice b. The last condition gives room for the graph with fibre
coordinate c and constant height b. -/
structure Window (E : Set ℝ) where
  /-- The site. -/
  x : E
  /-- The centre of the interval of fibre coordinates. -/
  w : ℝ
  /-- The radius of the interval of fibre coordinates. -/
  ε : ℝ
  /-- The horizontal radius about the site. -/
  ρ : ℝ
  /-- Half the vertical extent. -/
  b : ℝ
  /-- The fibre coordinate of the graph, inside the interval. -/
  c : ℝ
  hx : |(x : ℝ)| ≤ 1
  hρ : 0 < ρ
  hb : 0 < b
  hb' : b ≤ 1
  hc : |c| < 1
  close : |c - w| < ε
  narrow : 2 * ρ ≤ b * (1 - |c|)

namespace Window

variable (W : Window E)

/-- Restrict just the horizontal parameter, height and one
exceptional coordinate. -/
def region : Set (Space E) :=
  {p | |t p - W.x| < W.ρ ∧ v p < 2 * W.b ∧ |z W.x p - W.w| < W.ε}

theorem isOpen : IsOpen W.region :=
  (isOpen_lt (continuous_t.sub continuous_const).abs continuous_const).inter
    ((isOpen_lt continuous_v continuous_const).inter
      (isOpen_lt ((continuous_z _).sub continuous_const).abs continuous_const))

private theorem across (p : Space E) :
    (v p + |t p - W.x|) * (z W.x p - W.w) =
      u p + signal W.x (t p) - (v p + |t p - W.x|) * W.w := by
  rw [mul_sub, law]

private theorem scaled {p : Space E} (hp : p ∈ above W.region) :
    |(v p + |t p - W.x|) * (z W.x p - W.w)| <
      (v p + |t p - W.x|) * W.ε := by
  have h := add_pos_of_pos_of_nonneg hp.1 (abs_nonneg (t p - W.x))
  rw [abs_mul, abs_of_pos h]
  exact mul_lt_mul_of_pos_left hp.2.2.2 h

/-- At fixed horizontal parameter the scaled fibre constraint is affine. -/
theorem segment_mem (s : I) {p q : Space E} (hp : p ∈ above W.region)
    (hq : q ∈ above W.region) (ht : t p = t q) :
    segment s p q ∈ W.region := by
  have ht' : t (segment s p q) = t q := by rw [t_segment, ht, mix_self]
  refine ⟨ht'.symm ▸ hq.2.1, (mix_lt s hp.2.2.1 hq.2.2.1).trans_eq (mix_self _ _), ?_⟩
  have h := add_pos_of_pos_of_nonneg (segment_positive s hp.1 hq.1)
    (abs_nonneg (t (segment s p q) - W.x))
  refine lt_of_mul_lt_mul_left ?_ h.le
  rw [← abs_of_pos h, ← abs_mul, abs_of_pos h]
  have hl := (abs_mix s _ _).trans_lt (mix_lt s (W.scaled hp) (W.scaled hq))
  rw [W.across, W.across q, ht] at hl
  rw [W.across, ht', u_segment, v_segment]
  convert hl using 1
  · congr 1
    unfold mix
    ring
  · unfold mix
    ring

/-- Signed displacement of the centre in a slice. -/
noncomputable def displacement (a : ℝ) : ℝ :=
  (W.b + |a - W.x|) * W.c - signal W.x a

theorem room (a : ℝ) (ha : |a - W.x| < W.ρ) : |W.displacement a| ≤ W.b := by
  have hd := abs_nonneg (a - W.x)
  have hb := add_pos_of_pos_of_nonneg W.hb hd
  unfold displacement
  refine (abs_sub _ _).trans ?_
  rw [abs_mul, abs_of_pos hb]
  have h := mul_le_of_le_one_right hd W.hc.le
  linarith [abs_signal W.x a, W.narrow]

/-- The centre in one slice. -/
noncomputable def graph (a : ℝ) (ha : |a| ≤ 1) (ha' : |a - W.x| < W.ρ) : Space E :=
  up E (a, W.displacement a, W.b) ⟨ha, W.room a ha', W.hb'⟩

theorem graph_mem (a : ℝ) (ha : |a| ≤ 1) (ha' : |a - W.x| < W.ρ) :
    W.graph a ha ha' ∈ above W.region := by
  have hz : z W.x (W.graph a ha ha') = W.c := by
    apply mul_left_cancel₀ (add_pos_of_pos_of_nonneg W.hb (abs_nonneg (a - W.x))).ne'
    exact (law W.x (W.graph a ha ha')).trans (sub_add_cancel _ _)
  refine ⟨W.hb, ha', show W.b < 2 * W.b by linarith [W.hb], ?_⟩
  rw [hz]
  exact W.close

end Window

end TopologyByExample.LuzinResolution
