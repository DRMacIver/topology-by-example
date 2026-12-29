/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceArcAngle
public import TopologyByExample.Theorems.SurfaceHorizontalBlend
import Mathlib.Topology.Separation.Regular

/-!
# Extending an angular replacement to the surface

Work on an open neighbourhood of the compact arc whose closure lies
inside the chart. The formula agrees with the old angle whenever the
horizontal coordinate leaves the given interval. We only need the
germs at points of the curve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace LevelArc.Turn

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {f : X → ℝ}
  {W : Set X} {Q R : X → Circle} {P : LevelArc A f W} (T : P.Turn Q)

/-- The interpolated angle at a point in the plane chart. -/
def output (z : ℂ) := T.p.write (P.w.modify T.input z)

/-- A replacement of angles with the indicated germs on and off the arc. -/
structure Patch (R : X → Circle) : Prop where
  /-- The old angle away from the arc. -/
  off : ∀ x ∈ W \ P.arc, R =ᶠ[𝓝 x] Q
  /-- The interpolated formula on the arc. -/
  onArc : ∀ x ∈ P.arc, R =ᶠ[𝓝 x] T.output ∘ P.e

theorem exists_patch [T4Space X] (h : Bearing W Q) : ∃ R, T.Patch R := by
  classical
  obtain ⟨U, ho, hu, hs⟩ := normal_exists_closure_subset P.compact.isClosed P.e.open_source P.source
  let R := fun x ↦ if x ∈ U ∧ (P.e x).re ∈ Icc P.w.a P.w.d then T.output (P.e x) else Q x
  refine ⟨R, ?_, ?_⟩
  · intro x hx
    by_cases he : x ∈ P.e.source
    · have hn : (P.e x).re ∉ Icc P.w.a P.w.d := fun ht ↦ hx.2 (P.mem_arc hx.1 he ht)
      have hc := Complex.continuous_re.continuousAt.comp (P.e.continuousAt he)
      filter_upwards [hc (isClosed_Icc.isOpen_compl.mem_nhds hn)] with y hy
      exact ite_eq_right fun h ↦ hy h.2
    have hn : x ∉ closure U := fun hy ↦ he (hs hy)
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hn] with y hy
    exact ite_eq_right fun h ↦ hy (subset_closure h.1)
  intro x hx
  have he := P.source hx
  have hn : Q x ≠ T.p.pivot := by
    obtain ⟨t, ht, rfl⟩ := hx
    exact T.avoid t ht
  filter_upwards [ho.mem_nhds (hu hx), P.e.open_source.mem_nhds he,
    (h.cont x (P.sub hx)).eventually_ne hn] with y hy hy' hq
  by_cases ht : (P.e y).re ∈ Icc P.w.a P.w.d
  · exact ite_eq_left ⟨hy, ht⟩
  change R y = T.output (P.e y)
  simp only [R, ht, and_false, ite_false, output, P.w.modify_off T.input ht]
  simp only [input, comp_apply,
    P.e.left_inv hy', Longitude.write_read hq]

end LevelArc.Turn

end TopologyByExample.FixedPointIndex.Surface
