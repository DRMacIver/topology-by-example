/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Compactification
public import TopologyByExample.Theorems.FixedPointSupportedSpace

/-!
# Compactification in a continuous family

The radial compactification estimate holds uniformly in time. Thus an
isotopy of bounded displacement may be confined to a prescribed ball,
retaining its values wherever both points lie in the fixed core.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Set Function Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.TorusTrick

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {r R M : ℝ}

/-- Joint continuity up to and across the sphere of compactification. -/
theorem Compactifier.transport_family (s : Compactifier) (F : Isotopy V)
    (hb : ∀ t x, dist (F.map t x) x ≤ M) :
    Continuous fun p : I × V ↦ s.transport (F.map p.1) p.2 := by
  apply continuous_iff_continuousAt.mpr
  intro p
  rcases lt_or_ge ‖p.2‖ s.R with hx | hx
  · have hi : ContinuousAt (fun q : I × V ↦ F.map q.1 (s.unpack q.2)) p :=
      F.continuous.continuousAt.comp
        (continuousAt_fst.prodMk ((s.continuousAt_unpack hx).comp continuousAt_snd))
    refine (s.continuous_pack.continuousAt.comp hi).congr ?_
    filter_upwards [(isOpen_lt continuous_snd.norm continuous_const).mem_nhds hx] with q hq
    exact (s.transport_inner _ hq).symm
  · rw [ContinuousAt, s.transport_outer _ hx, tendsto_iff_dist_tendsto_zero]
    let f (q : I × V) := 2 * max (s.weight q.2) 0 * M + dist q.2 p.2
    have hc : Continuous f := by
      have hw : Continuous (s.weight : V → ℝ) := s.continuous_weight
      unfold f
      fun_prop
    have he : f p = 0 := by
      simp only [f, max_eq_right (s.weight_nonpos hx), mul_zero, zero_mul, dist_self, zero_add]
    have ht : Tendsto f (𝓝 p) (𝓝 0) := he ▸ hc.tendsto p
    exact tendsto_const_nhds.squeeze ht (fun _ ↦ dist_nonneg) (fun q ↦
      (dist_triangle _ q.2 _).trans (add_le_add (s.transport_bound _ (hb q.1) q.2) le_rfl))

/-- Compactify a uniformly bounded isotopy by the same change of coordinates at each time. -/
theorem compactify_isotopy [ProperSpace V] (hr : 0 < r) (hR : r < R)
    (F : Isotopy V) (hb : ∀ t x, dist (F.map t x) x ≤ M) :
    ∃ G ∈ Isotopy.supportedIn (ball (0 : V) R),
      ∀ t x, ‖x‖ ≤ r → ‖F.map t x‖ ≤ r → G.map t x = F.map t x := by
  let s : Compactifier := ⟨r, R, hr, hR⟩
  have hz (x : V) : s.transport (F.map 0) x = x :=
    s.transport_ray _ (fun _ _ ↦ F.start _)
  have hi (t : I) : Bijective (s.transport (F.map t)) :=
    ⟨(s.transport_left (F.map t)).injective, (s.transport_left (F.map t).symm).surjective⟩
  obtain ⟨G, hg⟩ := Isotopy.exists_of_bounded _ (s.transport_family F hb) hz hi
    (fun t ↦ s.transport_dist _ (hb t))
  exact ⟨G, fun t x hx ↦ (hg t x).trans (s.transport_outer _
    (not_lt.mp (fun h ↦ hx (mem_ball_zero_iff.mpr h)))),
    fun t x hx hy ↦ (hg t x).trans (s.transport_core _ hx hy)⟩

end TopologyByExample.FixedPointIndex.TorusTrick
