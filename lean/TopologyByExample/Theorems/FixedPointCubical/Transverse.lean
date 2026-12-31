/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.UnitBlock
import TauCetiPlane.AlgebraicTopology.Singular.InvarianceOfDomain
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Good transverse choices at each point of a straight line

The obstruction cannot contain any transverse disc. Otherwise its
chart inverse, followed by projection to the horizontal plane, would
contradict invariance of domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt}

/-- A pair of transverse coordinates. -/
abbrev Shift := ℝ × ℝ

/-- A point of a transverse plane. -/
def atShift (t : ℝ) (p : Shift) := vec t p.1 p.2

/-- The centre line. -/
abbrev axis (t : ℝ) := atShift t 0

theorem shift_continuous (t) : Continuous (atShift t) :=
  continuous_vec continuous_const continuous_fst continuous_snd

theorem axial_continuous (p) : Continuous (fun t ↦ atShift t p) :=
  continuous_vec continuous_id' continuous_const continuous_const

theorem axis_continuous : Continuous axis := axial_continuous _

theorem shift_injective (t) : Function.Injective (atShift t) :=
  fun _ _ h ↦ Prod.ext (congrFun h 1) (congrFun h 2)

/-- An arbitrary open transverse patch contains a point outside the obstruction. -/
theorem transverse (J : Pt ≃ₜ Pt) (hd : Sparse D) (t : ℝ) {U : Set Shift}
    (ho : IsOpen U) (hn : U.Nonempty) : ∃ p ∈ U, atShift t p ∉ J '' D := by
  by_contra! h
  let f (p) := J.symm (atShift t p)
  have hf : Continuous f := J.symm.continuous.comp (shift_continuous _)
  have hm (p) (hp : p ∈ U) : f p ∈ D := by
    obtain ⟨x, hx, he⟩ := h p hp
    unfold f
    rwa [← he, J.symm_apply_apply]
  let π (x : Pt) := (x 0, x 1)
  have hp : Continuous π := (continuous_apply _).prodMk (continuous_apply _)
  have hi : InjOn (π ∘ f) U := by
    intro p hu q hv he
    have e : f p = f q := eq (congrArg Prod.fst he) (congrArg Prod.snd he)
      ((hd.plane _ (hm p hu)).trans (hd.plane _ (hm q hv)).symm)
    exact shift_injective t (J.symm.injective e)
  have hU := ho.image_of_continuousOn_of_injOn (E := Shift) (F := Shift)
    (hp.comp hf).continuousOn hi rfl
  obtain ⟨p, hu⟩ := hn
  have h' : (π ⁻¹' ((π ∘ f) '' U)) ∈ 𝓝 (f p) :=
    (hU.preimage hp).mem_nhds (mem_image_of_mem _ hu)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp h'
  obtain ⟨y, hy, he, ht⟩ := hd.holes _ (hm _ hu) _ hr
  obtain ⟨q, hq, hπ⟩ := hb (mem_ball.mpr ht)
  have e : f q = y := eq (congrArg Prod.fst hπ) (congrArg Prod.snd hπ)
    ((hd.plane _ (hm q hq)).trans he.symm)
  exact hy (e ▸ hm q hq)

assert_standard_axioms transverse

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
