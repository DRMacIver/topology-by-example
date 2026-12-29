/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLocalPivot
public import TopologyByExample.Theorems.FixedPointPatchPivot
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small isotopies with a prescribed isolated fixed point

Begin with a contraction near the chosen point and perturb away
from it. The final fixed set admits arbitrarily fine covers by
disjoint chart boxes and the initial contraction germ is retained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} [NeZero m] {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Arrange a locally realisable germ at a chosen isolated fixed point
and disjoint chart box covers at every scale for the entire fixed set. -/
theorem small_isotopy_pivot (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    (o : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧ H.map 1 o = o ∧
      CanLocalize (H.map 1) o ∧ (∀ᶠ x in 𝓝 o, H.map 1 x = x → x = o) ∧
      HasSmallChartBoxes m {x | H.map 1 x = x} := by
  obtain ⟨e, he, h₀, hu⟩ := chart_box_at (hc o) (ball_mem_nhds o (half_pos (half_pos hε)))
  obtain ⟨C, hs, hf, hloc, hi⟩ := pivot_in_chart he
  rw [h₀] at hf hloc hi
  have hsmall (t x) : dist (C.map t x) x < ε / 2 := by
    by_cases hx : x ∈ e '' ball 0 1
    · exact (dist_triangle_right _ _ o).trans_lt
        ((add_lt_add (mem_ball.mp (hu (Isotopy.mapsTo_supportedIn hs t hx)))
          (mem_ball.mp (hu hx))).trans_eq (add_halves _))
    rw [hs _ _ hx, dist_self]
    exact half_pos hε
  have hnear : ∀ᶠ x in 𝓝 o, C.map 1 x = x → x = o := by
    have hmem : o ∈ e '' ball 0 (1 / 2) := ⟨0, mem_ball_self (half_pos one_pos), h₀⟩
    filter_upwards [(he.isOpenMap _ isOpen_ball).mem_nhds hmem] with x hx
    exact hi _ (image_mono ball_subset_closedBall hx)
  obtain ⟨H, hd, heq, hboxes⟩ := tame_while_isolated hc (C.map 1).continuous hf hnear (half_pos hε)
  refine ⟨C.trans H, fun t x ↦ ?_, heq.eq_of_nhds.trans hf, hloc.congr heq.symm, ?_, hboxes⟩
  · exact (dist_triangle _ (C.map t x) _).trans_lt
      ((add_lt_add (hd t _) (hsmall t x)).trans_eq (add_halves _))
  filter_upwards [heq, hnear] with x hx hx'
  exact fun h ↦ hx' (hx.symm.trans h)

assert_standard_axioms small_isotopy_pivot

end TopologyByExample.FixedPointIndex
