/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Exterior
public import TopologyByExample.Theorems.AnnularExtension.Parametric.Family
import Mathlib.Tactic.Linarith

/-!
# Joint continuity of the nearby lift

One inverse branch of the immersion suffices near each lifted point. A
common injectivity radius makes the resulting expression valid throughout
a neighbourhood in the product, even when the individual displacement
bounds vary with the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.TorusTrick

open CollarFill

variable {T : Type*} [TopologicalSpace T] {r R s a : ℝ} {F : Immersion r R}
    {h : T → OpenPartialHomeomorph E E} {b : T → ℝ}

/-- A uniform displacement margin suffices for joint continuity of a family of lifts. -/
theorem Nearby.continuous_family (L : ∀ t, Nearby F (h t) (b t))
    (ha : ∀ x ∈ safe r, InjOn F.f (ball x a)) (hb : ∀ t, b t < a)
    (hs : ∀ t, r + b t < s) (hv : Varies h (ball 0 R)) (t : T) {x : E} (hx : x ∈ safe s) :
    ContinuousAt (fun p : T × E ↦ (L p.1).g p.2) (t, x) := by
  have ho := safe_nhds hx (show r < s by linarith [(L t).pos, hs t])
  have hx' := mem_of_mem_nhds ho
  have hg : (L t).g x ∈ safe r := by
    intro n
    linarith [hx n, (L t).close x hx', hs t, dist_triangle_left x (centre n) ((L t).g x),
      dist_comm ((L t).g x) (centre n)]
  obtain ⟨e, he, heq⟩ := F.chart _ hg
  have hp : h t (F.f x) ∈ e.target := by
    rw [← (L t).square x hx', heq]
    exact e.map_source he
  let v (p : T × E) := e.symm (h p.1 (F.f p.2))
  have ht : ContinuousAt (fun p : T × E ↦ h p.1 (F.f p.2)) (t, x) :=
    (hv t _ (mem_ball_zero_iff.mpr (F.bound x hx'))).comp
      (f := fun p : T × E ↦ (p.1, F.f p.2)) (x := (t, x))
      (continuousAt_fst.prodMk
        ((F.chart x hx').continuousAt.comp (x := (t, x)) (f := Prod.snd) continuousAt_snd))
  have hc : ContinuousAt v (t, x) := (e.symm.continuousAt hp).comp
    (f := fun p : T × E ↦ h p.1 (F.f p.2)) (x := (t, x)) ht
  have hvx : v (t, x) = (L t).g x := by
    unfold v
    rw [← (L t).square x hx', heq, e.left_inv he]
  have hclose : ∀ᶠ p in 𝓝 (t, x), dist (v p) p.2 < a :=
    (hc.dist continuousAt_snd).eventually
      (gt_mem_nhds (by rw [hvx]; exact ((L t).close x hx').trans (hb t)))
  apply hc.congr
  filter_upwards [continuousAt_snd.preimage_mem_nhds ho, hclose,
    ht.preimage_mem_nhds (e.open_target.mem_nhds hp)] with p hz hd hh
  apply ha p.2 hz (mem_ball.mpr hd)
    (mem_ball.mpr (((L p.1).close p.2 hz).trans (hb p.1)))
  rw [(L p.1).square p.2 hz, heq]
  unfold v
  rw [e.right_inv hh, heq]

end TopologyByExample.FixedPointIndex.TorusTrick
