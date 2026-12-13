/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Tree

/-!
# Circle maps and quotients with tree-like fibers

Extend fiberwise lifts to saturated neighborhoods by Tietze extension and
an argument correction. Normalize each lift by subtracting the minimum on
each fiber. Connectedness gives uniqueness and the local descriptions give
continuity of the resulting global real function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Topology Filter Opit1GeneralContinuaAlgCp

variable {X Y : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [TopologicalSpace Y] [T2Space Y] {q : X → Y}

namespace Descent

/-- A lift over a single fiber extends over a saturated neighborhood. -/
theorem local_lift (hc : Continuous q) (hcl : IsClosedMap q) (y : Y)
    (ht : IsTreeLikeContinuum ↥(q ⁻¹' {y})) {f : X → Circle} (hf : Continuous f) :
    ∃ (V : Set Y) (A : X → ℝ), IsOpen V ∧ y ∈ V ∧
      (∀ x, q x ∈ V → ContinuousAt A x) ∧ ∀ x, Circle.exp (A x) = f x := by
  let S := q ⁻¹' {y}
  obtain ⟨u, hu, he⟩ := tree_cover_lift _ ht (fun x : S => f x)
    (hf.comp continuous_subtypeVal)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq (isClosed_singleton.preimage hc)
    (⟨u, hu⟩ : C(↥S, ℝ))
  let r := fun x => f x / Circle.exp (g x)
  have hr : Continuous (fun x => (r x : ℂ)) :=
    continuous_subtypeVal.comp (hf.div' (Circle.exp.continuous.comp g.continuous))
  let B := {x | (r x : ℂ) ∈ Complex.slitPlane}
  have ho : IsOpen B := Complex.isOpen_slitPlane.preimage hr
  refine ⟨(q '' Bᶜ)ᶜ, fun x => Complex.arg (r x) + g x, (hcl _ ho.isClosed_compl).isOpen_compl,
    ?_, ?_, ?_⟩
  · rintro ⟨x, hx, hq⟩
    have h : g x = u ⟨x,hq⟩ := DFunLike.congr_fun hg ⟨x,hq⟩
    apply hx
    change (r x : ℂ) ∈ Complex.slitPlane
    simp only [r, h, he, div_self', Circle.coe_one]
    exact Complex.one_mem_slitPlane
  · intro x hx
    have hb : x ∈ B := by
      by_contra h
      exact hx ⟨x,h,rfl⟩
    exact ((Complex.continuousAt_arg hb).comp (f := fun x => (r x : ℂ))
      hr.continuousAt).add g.continuous.continuousAt
  · intro x
    rw [Circle.exp_add, Circle.exp_arg]
    exact div_mul_cancel _ _

/-- The normalization constant for a real lift over a fiber. -/
def minimum (q : X → Y) (A : X → ℝ) (y : Y) := sInf (A '' (q ⁻¹' {y}))

variable {A B : X → ℝ} {V : Set Y} {y : Y}

omit [T2Space X] in
theorem min_attained (hc : Continuous q) (hs : Surjective q)
    (ha : ∀ x, q x = y → ContinuousAt A x) :
    (∃ x, q x = y ∧ A x = minimum q A y) ∧ (∀ x, q x = y → minimum q A y ≤ A x) := by
  have h : IsCompact (A '' (q ⁻¹' {y})) :=
    (isClosed_singleton.preimage hc).isCompact.image_of_continuousOn
      (fun x hx => (ha x hx).continuousWithinAt)
  exact ⟨h.sInf_mem ((show (q ⁻¹' {y}).Nonempty from hs y).image _),
    fun x hx => csInf_le h.bddBelow ⟨x,hx,rfl⟩⟩

omit [T2Space X] in
/-- Openness of the quotient gives upper semicontinuity of the minimum and
closedness gives lower semicontinuity. -/
theorem continuousAt_minimum (hc : Continuous q) (ho : IsOpenMap q) (hcl : IsClosedMap q)
    (hs : Surjective q) (hv : IsOpen V) (hy : y ∈ V)
    (ha : ∀ x, q x ∈ V → ContinuousAt A x) :
    ContinuousAt (minimum q A) y := by
  have att (z) (hz : z ∈ V) :=
    min_attained (A := A) (y := z) hc hs (fun x hx => ha x (hx.symm ▸ hz))
  refine tendsto_order.mpr ⟨fun a h => ?_, fun b h => ?_⟩
  · let U := interior (A ⁻¹' Ioi a)
    have hU : y ∈ (q '' Uᶜ)ᶜ := by
      rintro ⟨x, hx, he⟩
      exact hx (mem_interior_iff_mem_nhds.mpr ((ha x (he.symm ▸ hy)).preimage_mem_nhds
        (isOpen_Ioi.mem_nhds (h.trans_le ((att y hy).2 x he)))))
    filter_upwards [hv.mem_nhds hy, (hcl _ (isOpen_interior (s := A ⁻¹' Ioi a)).isClosed_compl)
      |>.isOpen_compl.mem_nhds hU] with z hz hz'
    obtain ⟨x,hx,he⟩ := (att z hz).1
    have hu : x ∈ U := by
      by_contra h'
      exact hz' ⟨x,h',hx⟩
    rw [← he]
    exact interior_subset hu
  · obtain ⟨x,hx,he⟩ := (att y hy).1
    have hU : q '' (A ⁻¹' Iio b) ∈ 𝓝 y := by
      rw [← hx]
      exact ho.image_mem_nhds ((ha x (hx.symm ▸ hy)).preimage_mem_nhds
        (isOpen_Iio.mem_nhds (he.trans_lt h)))
    filter_upwards [hv.mem_nhds hy, hU] with z hz hz'
    obtain ⟨w,hw,hw'⟩ := hz'
    exact ((att z hz).2 w hw').trans_lt hw

omit [T2Space X] in
/-- Two lifts on a connected fiber differ by a constant. Their normalized
values are thus independent of the chosen lift. -/
theorem normalized (hc : Continuous q) (hs : Surjective q)
    (ht : ConnectedSpace ↥(q ⁻¹' {y}))
    (ha : ∀ x, q x = y → ContinuousAt A x) (hb : ∀ x, q x = y → ContinuousAt B x)
    (he : ∀ x, Circle.exp (A x) = Circle.exp (B x)) (x : X) (hx : q x = y) :
    A x - minimum q A y = B x - minimum q B y := by
  let S := q ⁻¹' {y}
  have hA : Continuous (fun z : ↥S => A z) :=
    (show ContinuousOn A S from fun z hz => (ha z hz).continuousWithinAt).domRestrict
  have hB : Continuous (fun z : ↥S => B z) :=
    (show ContinuousOn B S from fun z hz => (hb z hz).continuousWithinAt).domRestrict
  have eq := Circle.isCoveringMap_exp.eq_of_comp_eq (hA.sub hB)
    (continuous_const (y := A x - B x)) (by
      funext z
      simp only [Function.comp_apply, Pi.sub_apply, Circle.exp_sub, he, div_self'])
    ⟨x,hx⟩ rfl
  have h (z) (hz : q z = y) : A z - B z = A x - B x := congrFun eq ⟨z,hz⟩
  obtain ⟨⟨a, hqa, hma⟩, mA⟩ := min_attained hc hs ha
  obtain ⟨⟨b, hqb, hmb⟩, mB⟩ := min_attained hc hs hb
  linarith [h a hqa, h b hqb, mA b hqb, mB a hqa]

end Descent

/-- A circle map factors through an open closed quotient with tree-like fibers
up to multiplication by a map with a continuous real angle. -/
theorem lift_through (π : X → Y) (hc : Continuous π) (ho : IsOpenMap π)
    (hcl : IsClosedMap π) (hs : Surjective π)
    (ht : ∀ y, IsTreeLikeContinuum ↥(π ⁻¹' {y})) (f : X → Circle) (hf : Continuous f) :
    ∃ (g : Y → Circle) (F : X → ℝ), Continuous g ∧ Continuous F ∧
      ∀ x, f x = g (π x) * Circle.exp (F x) := by
  choose V A hv hy ha he using fun y => Descent.local_lift hc hcl y (ht y) hf
  let M (y : Y) := Descent.minimum π (A y)
  let F (x : X) := A (π x) x - M (π x) (π x)
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun x => ?_
    have hx := hy (π x)
    have hM : ContinuousAt (M (π x)) (π x) :=
      Descent.continuousAt_minimum hc ho hcl hs (hv _) hx (ha _)
    apply ((ha _ x hx).sub (hM.comp hc.continuousAt)).congr
    filter_upwards [(hv _).preimage hc |>.mem_nhds hx] with z hz
    exact Descent.normalized hc hs (ht (π z)).1.1.2.2.1
      (A := A (π x)) (B := A (π z))
      (fun w hw => ha _ w (hw.symm ▸ (show π z ∈ V (π x) from hz)))
      (fun w hw => ha _ w (hw.symm ▸ hy (π z)))
      (fun w => (he _ w).trans (he _ w).symm) z rfl
  let g := fun y => Circle.exp (M y y)
  have hg (x : X) : f x = g (π x) * Circle.exp (F x) := by
    simp only [F, Circle.exp_sub, he, g]
    rw [mul_comm, div_mul_cancel]
  refine ⟨g, F, (ho.isQuotientMap hc hs).continuous_iff.mpr ?_, hF, hg⟩
  have h : g ∘ π = fun x => f x / Circle.exp (F x) :=
    funext fun x => (eq_div_iff_mul_eq').mpr (hg x).symm
  rw [h]
  exact hf.div' (Circle.exp.continuous.comp hF)

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
