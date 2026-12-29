/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceArcPatch

/-!
# Keeping a circle parametrization under an arc replacement

In the oriented coordinate the new parametrization is continuous
and strictly increasing, with the same endpoint values. This
preserves the circle bijection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace LevelArc.Turn.Patch

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {f : X → ℝ}
  {W : Set X} {Q R : X → Circle} {P : LevelArc A f W} {T : P.Turn Q}

theorem at_point (hr : T.Patch R) {t : ℝ} (ht : t ∈ Icc P.w.a P.w.d) :
    R (P.point t) = T.p.write (P.w.update T.trace t) := by
  rw [(hr.onArc _ (mem_image_of_mem _ ht)).eq_of_nhds, comp_apply, P.chart_point ht]
  rfl

theorem continuous (hr : T.Patch R) (h : Bearing W Q) {x : X} (hx : x ∈ W) :
    ContinuousAt R x := by
  by_cases hs : x ∈ P.arc
  · have he := P.source hs
    have hc : ContinuousAt T.output (P.e x) := by
      obtain ⟨t, ht, rfl⟩ := hs
      rw [P.chart_point ht]
      exact T.p.continuous_write.continuousAt.comp
        (P.w.continuousAt_modify T.input (T.continuousAt_input h ht))
    exact (hc.comp (P.e.continuousAt he)).congr (hr.onArc x hs).symm
  exact (h.cont x hx).congr (hr.off x ⟨hx, hs⟩).symm

theorem inj (hr : T.Patch R) : InjOn R P.arc := by
  rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ he
  rw [hr.at_point hs, hr.at_point ht] at he
  exact congrArg P.point ((Window.strictMono_update T.inc).injOn hs ht
    (T.p.injective_write he))

theorem image_eq (hr : T.Patch R) (h : Bearing W Q) : R '' P.arc = Q '' P.arc := by
  rw [arc, ← image_comp, ← image_comp]
  have hR : EqOn (R ∘ P.point) (T.p.write ∘ P.w.update T.trace) (Icc P.w.a P.w.d) :=
    fun _ ht ↦ hr.at_point ht
  have hQ : EqOn (Q ∘ P.point) (T.p.write ∘ T.trace) (Icc P.w.a P.w.d) :=
    fun _ ht ↦ (Longitude.write_read (T.avoid _ ht)).symm
  rw [hR.image_eq, hQ.image_eq, image_comp, image_comp, Window.image_update
    (T.continuous_trace h) T.inc]

theorem bearing (hr : T.Patch R) (h : Bearing W Q) : Bearing W R :=
  h.replace P.sub (fun x hx ↦ (hr.off x hx).eq_of_nhds)
    (fun _ hx ↦ hr.continuous h hx) hr.inj (hr.image_eq h)

end LevelArc.Turn.Patch

end TopologyByExample.FixedPointIndex.Surface
