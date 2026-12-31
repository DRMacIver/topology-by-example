/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Uniform
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The small lift along a periodic immersion

Local inverses select a unique nearby lift. Its equation gives both
injectivity and agreement on any subset whose image is fixed. On a
slightly smaller exterior the lift itself is an open embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.TorusTrick

open Real Filter

variable {r R b s : ℝ} {F : Immersion r R} {h : OpenPartialHomeomorph E E}

/-- A lift with displacement smaller than a third of an injectivity radius. -/
structure Nearby (F : Immersion r R) (h : OpenPartialHomeomorph E E) (b : ℝ) where
  /-- The selected lift on the closed exterior. -/
  g : E → E
  /-- Positive error bound. -/
  pos : 0 < b
  /-- The original map is defined on the required image. -/
  source : ∀ x ∈ safe r, F.f x ∈ h.source
  /-- Injectivity in the original coordinates. -/
  radius : ∀ x ∈ safe r, InjOn F.f (ball x (3 * b))
  /-- The lift is near the identity. -/
  close : ∀ x ∈ safe r, dist (g x) x < b
  /-- The commutative square. -/
  square : ∀ x ∈ safe r, F.f (g x) = h (F.f x)

namespace Nearby

variable (L : Nearby F h b)

theorem agree {x y : E} (hx : x ∈ safe r) (hy : dist y x < b)
    (he : F.f y = h (F.f x)) : L.g x = y :=
  L.radius x hx (mem_ball.mpr (by linarith [L.close x hx, L.pos]))
    (mem_ball.mpr (by linarith [L.pos])) ((L.square x hx).trans he.symm)

theorem fix {x : E} (hx : x ∈ safe r) (he : h (F.f x) = F.f x) : L.g x = x :=
  L.agree hx (by simpa using L.pos) he.symm

theorem inj : InjOn L.g (safe r) := by
  intro x hx y hy he
  have hxy : F.f x = F.f y := h.injOn (L.source x hx) (L.source y hy)
    (by rw [← L.square x hx, ← L.square y hy, he])
  have ha := L.close x hx
  rw [he] at ha
  exact L.radius x hx (mem_ball_self (by linarith [L.pos]))
    (mem_ball.mpr (by linarith [L.close y hy, dist_triangle_left y x (L.g y), L.pos])) hxy

theorem localAt (hs : r + b < s) {x : E} (hx : x ∈ safe s) : Local L.g x := by
  have hb := L.pos
  have ho := safe_nhds hx (show r < s by linarith)
  have hx' := mem_of_mem_nhds ho
  have hg : L.g x ∈ safe r := by
    intro n
    linarith [hx n, L.close x hx', dist_triangle_left x (centre n) (L.g x),
      dist_comm (L.g x) (centre n)]
  obtain ⟨e, he, heq⟩ := F.chart _ hg
  have hp : h (F.f x) ∈ e.target := by
    rw [← L.square x hx', heq]
    exact e.map_source he
  let v := e.symm ∘ h ∘ F.f
  have hv : Local v x := Local.comp (f := h ∘ F.f) (g := e.symm) ⟨_, hp, rfl⟩
    (Local.comp (f := F.f) (g := h) ⟨_, L.source x hx', rfl⟩ (F.chart x hx'))
  have hvx : v x = L.g x := by
    unfold v
    rw [comp_apply, comp_apply, ← L.square x hx', heq, e.left_inv he]
  apply hv.congr
  have hclose : ∀ᶠ z in 𝓝 x, dist (v z) z < b :=
    (hv.continuousAt.dist continuousAt_id).eventually
      (gt_mem_nhds (by rw [hvx]; exact L.close x hx'))
  have ht := (h.continuousAt (L.source x hx')).comp (F.chart x hx').continuousAt
  filter_upwards [ho, hclose, ht.preimage_mem_nhds (e.open_target.mem_nhds hp)] with z hz hd ht
  apply (L.agree hz hd _).symm
  rw [heq]
  unfold v
  rw [comp_apply, e.right_inv ht, comp_apply, heq]

end Nearby

end TopologyByExample.FixedPointIndex.TorusTrick
