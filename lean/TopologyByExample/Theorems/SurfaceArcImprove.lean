/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceArcBearing
public import TopologyByExample.Theorems.SurfacePolarTest

/-!
# Regularity gained by an arc replacement

The modified plane map is regular throughout the central subarc
and remains regular at every point where it was already regular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace LevelArc.Turn.Patch

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {f : X → ℝ}
  {W : Set X} {Q R : X → Circle} {P : LevelArc A f W} {T : P.Turn Q}

private theorem local_angle (hr : T.Patch R) {t : ℝ} (ht : t ∈ Icc P.w.a P.w.d) :
    T.p.read ∘ R ∘ P.e.symm =ᶠ[𝓝 (t : ℂ)] P.w.modify T.input := by
  have he := hr.onArc (P.point t) (mem_image_of_mem _ ht)
  filter_upwards [P.e.open_target.mem_nhds (P.track t ht),
    (P.e.continuousAt_symm (P.track t ht)).eventually he] with z hz he'
  simp only [comp_apply, he', P.e.right_inv hz, output, Longitude.read_write]

private theorem changed (hr : T.Patch R) (h : Bearing W Q) {t : ℝ}
    (ht : t ∈ Icc P.w.a P.w.d) (hg : Horizontal (P.w.modify T.input) t) :
    A.RegularAt (radial f R) (P.point t) := by
  have hp : R (P.point t) ≠ T.p.pivot := by
    rw [hr.at_point ht]
    exact T.p.write_ne _
  have hc := hr.continuous h (P.sub (mem_image_of_mem _ ht))
  exact (P.adapted.test (P.track t ht) hc hp).mpr (hg.congr (hr.local_angle ht))

theorem preserve (hr : T.Patch R) (h : Bearing W Q) {x : X}
    (hx : x ∈ W) (hg : A.RegularAt (radial f Q) x) : A.RegularAt (radial f R) x := by
  by_cases hs : x ∈ P.arc
  · obtain ⟨t, ht, rfl⟩ := hs
    have htest := P.adapted.test (P.track t ht) (h.cont _ hx) (T.avoid t ht)
    exact hr.changed h ht (Window.preserve T.inc ht (htest.mp hg))
  apply hg.congr
  filter_upwards [hr.off x ⟨hx, hs⟩] with y hy
  rw [radial, radial, hy]

theorem improve (hr : T.Patch R) (h : Bearing W Q) {x : X}
    (hx : x ∈ W) (hs : x ∈ P.strip) : A.RegularAt (radial f R) x := by
  obtain ⟨t, ht, rfl⟩ := P.arc_of_strip hx hs
  have hm : (P.e (P.point t)).re ∈ Ioo P.w.b P.w.c := hs.2
  rw [P.chart_point ht, Complex.ofReal_re] at hm
  exact hr.changed h ht (Window.improve T.inc hm)

end LevelArc.Turn.Patch

end TopologyByExample.FixedPointIndex.Surface
