/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Topology.UrysohnsLemma

/-!
# Extending an isotopy over a second factor

Allow the endpoint time to vary continuously in the new factor,
from one at the distinguished point to zero outside the chosen
neighbourhood. The second coordinate is constant along each track.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- Extend a supported motion on one factor to the product, tapering
the motion away from a chosen point in the second factor. -/
theorem product_extension {K : Set X} {F : Isotopy X} (hf : F ∈ supportedIn K)
    {ε : ℝ} (hd : ∀ t x, dist (F.map t x) x < ε) (a : Y) {r : ℝ} (hr : 0 < r) :
    ∃ G ∈ supportedIn (K ×ˢ closedBall a r), (∀ t x, dist (G.map t x) x < ε) ∧
      ∀ t x, G.map t (x, a) = (F.map t x, a) := by
  obtain ⟨g, h₀, h₁, hg⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_ball (x := a) (ε := r)).isClosed_compl isClosed_singleton
    (disjoint_singleton_right.mpr (not_not.mpr (mem_ball_self hr)))
  let c (y : Y) : I := ⟨g y, hg y⟩
  have hc : Continuous c := g.continuous.subtype_mk _
  let b (p : I × (X × Y)) := (p.1 * c p.2.2, p.2.1)
  have hb : Continuous b := by unfold b; fun_prop
  let H (t : I) : X × Y ≃ₜ X × Y :=
    { toFun := fun p ↦ (F.map (t * c p.2) p.1, p.2)
      invFun := fun p ↦ ((F.map (t * c p.2)).symm p.1, p.2)
      left_inv := fun p ↦ by simp
      right_inv := fun p ↦ by simp
      continuous_toFun := (F.continuous.comp
        (hb.comp (continuous_const.prodMk continuous_id))).prodMk continuous_snd
      continuous_invFun := (F.continuous_symm.comp
        (hb.comp (continuous_const.prodMk continuous_id))).prodMk continuous_snd }
  let G : Isotopy (X × Y) := ⟨H, fun p ↦ by simp [H, F.start],
    (F.continuous.comp hb).prodMk continuous_snd.snd,
    (F.continuous_symm.comp hb).prodMk continuous_snd.snd⟩
  refine ⟨G, fun t p hp ↦ ?_, fun t p ↦ ?_, fun t x ↦ ?_⟩
  · change (F.map (t * c p.2) p.1, p.2) = p
    by_cases h : p.1 ∈ K
    · have hz : c p.2 = 0 := Subtype.ext
        (h₀ (show p.2 ∈ (ball a r)ᶜ from fun h' ↦ hp ⟨h, ball_subset_closedBall h'⟩))
      rw [hz, mul_zero, F.start]
    exact Prod.ext (hf _ _ h) rfl
  · change dist (F.map (t * c p.2) p.1, p.2) p < ε
    rw [Prod.dist_eq, dist_self]
    exact max_lt (hd _ _) (dist_nonneg.trans_lt (hd t p.1))
  · have ha : c a = 1 := Subtype.ext (h₁ (show a ∈ ({a} : Set Y) from rfl))
    change (F.map (t * c a) x, a) = _
    rw [ha, mul_one]

end TopologyByExample.FixedPointIndex.Isotopy
