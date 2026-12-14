/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Parabola
import Mathlib.Tactic.Linarith

/-!
# Meeting affine parabolas and projecting their arcs

Translation by a group element and multiplication by a nonzero rational let us transfer the
prescribed generator density to any affine copy of the wall. A projection along a fixed
direction is locally injective on each such wall away from one possible critical value.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.BiconnectedGroups

/-- Pull the open restrictions back along the inverse of the affine change of coordinates
and apply the density supplied by the original generators. -/
theorem wall_hits (d : ℕ → Coordinate → ℝ × ℝ) (m : Coordinate → ℕ)
    (hw : WallDense parabola d m) (H : Space (ℝ × ℝ)) (hd : ∀ n, d n ∈ H)
    (i : Coordinate) (J : Set Coordinate) (hi : i ∉ J) (hm : ∀ j ∈ J, m i ≤ m j)
    (y : H) (q : ℚ) (hq : q ≠ 0) (U : Set (ℝ × ℝ)) (ho : IsOpen U)
    (hu : ∃ p ∈ U, parabola (q • p + y.val i) = 0)
    (V : Set (J → ℝ × ℝ)) (hv : IsOpen V) (hn : V.Nonempty) :
    ∃ x ∈ H, x i ∈ U ∧ parabola (q • x i + y.val i) = 0 ∧ (fun j : J ↦ x j.val) ∈ V := by
  let g (k : Coordinate) (z : ℝ × ℝ) := q⁻¹ • (z - y.val k)
  have hg (k) : Continuous (g k) := by
    have hc : Continuous (fun z : ℝ × ℝ ↦ z - y.val k) := continuous_id.sub continuous_const
    exact hc.const_smul q⁻¹
  have hinv (k) (p) : g k (q • p + y.val k) = p := by
    simp only [g, add_sub_cancel_right, inv_smul_smul₀ hq]
  let G (w : J → ℝ × ℝ) (j : J) := g j.val (w j)
  have hc : Continuous G := continuous_pi fun j ↦ (hg _).comp (continuous_apply j)
  obtain ⟨p, hp, hp'⟩ := hu
  obtain ⟨w, hwV⟩ := hn
  have he : G (fun j ↦ q • w j + y.val j.val) = w := funext fun j ↦ hinv _ _
  obtain ⟨n, hU, hz, hV⟩ := hw i J hi hm _ (ho.preimage (hg i))
    ⟨q • p + y.val i, by rwa [mem_preimage, hinv], hp'⟩ _ (hv.preimage hc)
    ⟨fun j ↦ q • w j + y.val j.val, by rwa [mem_preimage, he]⟩
  refine ⟨q⁻¹ • (d n - y.val), H.smul_mem _ (H.sub_mem (hd n) y.property), hU, ?_, hV⟩
  change parabola (q • (q⁻¹ • (d n i - y.val i)) + y.val i) = 0
  rwa [smul_inv_smul₀ hq, sub_add_cancel]

/-- The projection onto the first coordinate minus a multiple of the second is locally
injective on the wall, except possibly over one value of the projection. -/
theorem local_inj_wall (q : ℚ) (hq : q ≠ 0) (h : ℝ × ℝ) (s : ℝ) :
    ∃ a : ℝ, ∀ p : ℝ × ℝ, p.1 - s * p.2 ≠ a → ∃ U ∈ 𝓝 p,
      Set.InjOn (fun x : ℝ × ℝ ↦ x.1 - s * x.2) (U ∩ {x | parabola (q • x + h) = 0}) := by
  let f (t : ℝ) := (q : ℝ) * t ^ 2 + 2 * h.1 * t + (h.1 ^ 2 + 1 - h.2) / (q : ℝ)
  let c := (1 - 2 * s * h.1) / (2 * s * (q : ℝ))
  refine ⟨c - s * f c, fun p hp ↦ ?_⟩
  by_cases hw : parabola (q • p + h) = 0
  · have hfg : p.2 = f p.1 := (parabola_eq_zero_iff_graph q hq h p).mp hw
    have hcrit : p.1 ≠ c := fun he ↦ hp (by rw [hfg, he])
    obtain ⟨U, hu, hab⟩ : ∃ U ∈ 𝓝 p, ∀ x ∈ U, ∀ y ∈ U, x.1 + y.1 ≠ 2 * c := by
      rcases lt_or_gt_of_ne hcrit with hlt | hgt
      · refine ⟨{x | x.1 < c}, (isOpen_lt continuous_fst continuous_const).mem_nhds hlt,
          fun x hx y hy ↦ ?_⟩
        exact ne_of_lt (by linarith only [show x.1 < c from hx, show y.1 < c from hy])
      · refine ⟨{x | c < x.1}, (isOpen_lt continuous_const continuous_fst).mem_nhds hgt,
          fun x hx y hy ↦ ?_⟩
        exact ne_of_gt (by linarith only [show c < x.1 from hx, show c < y.1 from hy])
    refine ⟨U, hu, ?_⟩
    rintro x ⟨hx, hxw⟩ y ⟨hy, hyw⟩ he
    have hxg := (parabola_eq_zero_iff_graph q hq h x).mp hxw
    have hyg := (parabola_eq_zero_iff_graph q hq h y).mp hyw
    change x.1 - s * x.2 = y.1 - s * y.2 at he
    rw [hxg, hyg] at he
    have hf : (x.1 - y.1) * (1 - s * ((q : ℝ) * (x.1 + y.1) + 2 * h.1)) = 0 := by
      linarith only [he]
    rcases mul_eq_zero.mp hf with heq | hsum
    · have hxy := sub_eq_zero.mp heq
      exact Prod.ext hxy (by rw [hxg, hyg, hxy])
    · by_cases hs : s = 0
      · simp [hs] at hsum
      have hqr : (q : ℝ) ≠ 0 := by exact_mod_cast hq
      apply (hab x hx y hy).elim
      unfold c
      rw [← mul_div_assoc, eq_div_iff (by positivity : 2 * s * (q : ℝ) ≠ 0)]
      linarith only [hsum]
  · have hc : Continuous (fun x : ℝ × ℝ ↦ parabola (q • x + h)) :=
      continuous_parabola.comp ((continuous_id.const_smul q).add (continuous_const (y := h)))
    exact ⟨_, (isOpen_ne_fun hc continuous_const).mem_nhds hw,
      fun _ hx ↦ (hx.1 hx.2).elim⟩

end TopologyByExample.BiconnectedGroups
