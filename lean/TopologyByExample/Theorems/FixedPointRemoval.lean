/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointDisplacement
public import TopologyByExample.Theorems.FixedPointGraph
public import TopologyByExample.Theorems.HopfDegree

/-!
# Removing a compact fixed set in one chart

Let a self-map homotopic to the identity on a compact CW-complex fix
points only in an open coordinate ball. Assume the map takes the closed
ball into the coordinate chart. If the Euler characteristic is zero and
the dimension of the chart is at least two, there is a fixed-point-free
replacement in that ball, still homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [CWComplexSpace X]
  {n : ℕ}

local notation "E" => Fin (n + 1) → ℝ

/-- Delete all the fixed points in a coordinate ball without changing
the map outside that ball. -/
theorem remove_fixed_set (hn : 1 ≤ n) (hχ : EulerCharacteristicZeroSpace X)
    {e : E → X} (he : IsOpenEmbedding e)
    (f : C(X, X)) (hi : f.Homotopic (ContinuousMap.id X))
    (hout : ∀ y, y ∉ e '' ball 0 1 → f y ≠ y)
    (F : C(E, E)) (hF : ∀ x, ‖x‖ ≤ 1 → f (e x) = e (F x)) :
    ∃ g : C(X, X), g.Homotopic (ContinuousMap.id X) ∧
      (∀ y, y ∉ e '' ball 0 1 → g y = f y) ∧
      MapsTo g (e '' ball 0 1) (range e) ∧ ∀ y, g y ≠ y := by
  have hb (x : E) (hx : ‖x‖ = 1) : F x ≠ x := by
    have hx' : e x ∉ e '' ball 0 1 := by
      rw [he.injective.mem_set_image, mem_ball_zero_iff, hx]
      exact lt_irrefl _
    intro h
    exact hout _ hx' ((hF x hx.le).trans (congrArg e h))
  obtain ⟨w, φ, hw, hφ⟩ := displacement F hb
  obtain ⟨G, hG, hG', hG₀⟩ := radial_replacement F w hw φ hφ
  obtain ⟨r, hr, hr₁, hr₂⟩ := replace_in_ball he f F G hF hG
  have hr' (y : X) (hy : r y = y) : y = e 0 := by
    by_cases hm : y ∈ e '' ball 0 1
    · obtain ⟨x, hx, rfl⟩ := hm
      rw [hr₁ x (mem_ball_zero_iff.mp hx).le] at hy
      exact congrArg e (hG' _ (he.injective hy))
    exact (hout _ hm ((hr₂ y hm).symm.trans hy)).elim
  have heq : ∀ᶠ x in 𝓝 (0 : E), r (e x) = e (expand φ x) := by
    filter_upwards [hG₀, closedBall_mem_nhds (0 : E) zero_lt_one] with x hx hx'
    rw [hr₁ x (mem_closedBall_zero_iff.mp hx'), hx]
  have hz := radial_degree_zero hn hχ he φ r (hr.symm.trans hi) hr' heq
  obtain ⟨P, hP⟩ := (CWComplexes.piSphere_extension_iff_degree_zero hn φ).mpr hz
  obtain ⟨p, hp⟩ := extend_coordinates P
  let H : C(E, E) :=
    ⟨fun x ↦ x + w x • p x, continuous_id.add (w.continuous.smul p.continuous)⟩
  have hH (x : E) (hx : ‖x‖ = 1) : H x = F x := by
    let u : sphere (0 : E) 1 := ⟨x, mem_sphere_zero_iff_norm.mpr hx⟩
    have hpu : p x = (φ u).val := by
      rw [← hP]
      exact hp (SphereExtension.inclusion u)
    change x + w x • p x = F x
    rw [hpu]
    change x + w u • (φ u).val = _
    rw [hφ, add_sub_cancel]
  obtain ⟨g, hg, hg₁, hg₂⟩ := replace_in_ball he f F H hF hH
  have hmap : MapsTo g (e '' ball 0 1) (range e) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨H x, (hg₁ x (mem_ball_zero_iff.mp hx).le).symm⟩
  refine ⟨g, hg.symm.trans hi, hg₂, hmap, fun y hy ↦ ?_⟩
  by_cases hm : y ∈ e '' ball 0 1
  · obtain ⟨x, hx, rfl⟩ := hm
    rw [hg₁ _ (mem_ball_zero_iff.mp hx).le] at hy
    have hn : ‖p x‖ = 1 := by
      let a : closedBall (0 : E) 1 := ⟨x, ball_subset_closedBall hx⟩
      change ‖p a‖ = _
      rw [hp, mem_sphere_zero_iff_norm.mp (P a).property]
    have h : x + w x • p x = x := he.injective hy
    exact smul_ne_zero (hw x).ne' (norm_ne_zero_iff.mp (hn.trans_ne one_ne_zero))
      (add_left_cancel (h.trans (add_zero x).symm))
  exact hout _ hm ((hg₂ y hm).symm.trans hy)

end TopologyByExample.FixedPointIndex
