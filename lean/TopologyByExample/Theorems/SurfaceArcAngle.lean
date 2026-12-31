/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceLevelArc
public import TopologyByExample.Theorems.SurfaceBearing
public import TopologyByExample.Theorems.SurfaceLongitude

/-!
# An increasing longitude on a level arc

Use the image of one point beyond the arc as pole. The induced
angle along the arc is continuous and injective, so the orientation
can be chosen to make it increasing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace LevelArc

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {f : X → ℝ}
  {W : Set X} {Q : X → Circle} (P : LevelArc A f W)

/-- A choice of stereographic coordinate increasing along the arc. -/
structure Turn (Q : X → Circle) where
  /-- The coordinate. -/
  p : Longitude
  /-- The pole is omitted on this arc. -/
  avoid : ∀ t ∈ Icc P.w.a P.w.d, Q (P.point t) ≠ p.pivot
  /-- The longitude increases along the arc. -/
  inc : StrictMonoOn (p.read ∘ Q ∘ P.point) (Icc P.w.a P.w.d)

theorem turn (h : Bearing W Q) : Nonempty (P.Turn Q) := by
  obtain ⟨s, hs, hm⟩ := P.extra
  have hn : Q (P.point s) ∉ (Q ∘ P.point) '' Icc P.w.a P.w.d := by
    rintro ⟨t, ht, he⟩
    have he' := h.bij.injOn (P.sub (mem_image_of_mem _ ht)) (P.flat.on_axis hm) he
    have heq : t = s :=
      Complex.ofReal_injective (P.e.symm.injOn (P.track t ht) hm he')
    exact hs.not_ge (heq ▸ ht.2)
  have hu : MapsTo P.point (Icc P.w.a P.w.d) W := image_subset_iff.mp P.sub
  have hc : ContinuousOn (Q ∘ P.point) (Icc P.w.a P.w.d) :=
    fun t ht ↦ (h.cont _ (hu ht)).comp_continuousWithinAt (P.cont t ht)
  obtain ⟨p, hp, hi⟩ := Longitude.increasing P.w.ad.le hc (h.bij.injOn.comp P.inj hu) hn
  exact ⟨⟨p, fun t ht he ↦ hn ⟨t, ht, he.trans hp⟩, hi⟩⟩

namespace Turn

variable {P} (T : P.Turn Q)

/-- The old longitude in the planar chart. -/
def input : ℂ → ℝ := T.p.read ∘ Q ∘ P.e.symm

/-- Its restriction to the real axis. -/
def trace (t : ℝ) := T.input t

theorem continuousAt_input (h : Bearing W Q) {t : ℝ} (ht : t ∈ Icc P.w.a P.w.d) :
    ContinuousAt T.input (t : ℂ) :=
  ((Longitude.continuousAt_read (T.avoid t ht)).comp
    (h.cont _ (P.sub (mem_image_of_mem _ ht)))).comp (f := P.e.symm)
      (P.e.continuousAt_symm (P.track t ht))

theorem continuous_trace (h : Bearing W Q) : ContinuousOn T.trace (Icc P.w.a P.w.d) :=
  fun _ ht ↦ ((T.continuousAt_input h ht).comp
    Complex.continuous_ofReal.continuousAt).continuousWithinAt

end Turn

end LevelArc

end TopologyByExample.FixedPointIndex.Surface
