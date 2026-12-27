/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircleDominance
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.HomotopyIsolated
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Local homotopy properties of the spoked circle

Small based loops contract in the ambient space. But the inclusion of
the tips cannot be contracted, which prevents semilocal contractibility
at their common accumulation point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

/-- The spoked circle is nonempty. -/
theorem nonempty : Nonempty Space := ⟨base⟩

/-- Every pair of points is joined by a path. -/
theorem pathPreconnected : PathPreconnectedSpace Space := by
  let _ := pathConnected_space
  infer_instance

/-- The spoked circle is not locally connected. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace Space := by
  intro h
  exact not_dominated (ContinuousMap.id Space) (ContinuousMap.id Space) (Homotopic.refl _)

/-- Each marked tip is isolated among the tips. -/
theorem isOpen_singleton_of_tip_ne {x : tips} (hx : x.val ≠ base) :
    IsOpen ({x} : Set tips) := by
  obtain ⟨x, d, rfl⟩ := x
  rcases index_cases d with ⟨r, rfl⟩ | ⟨q, rfl⟩
  · exact (hx (tip_unmarked r)).elim
  have he : ({tip (marked q)} : Set tips) = {y | marker q.val y.val ≠ 0} := by
    ext y
    constructor
    · rintro rfl
      change marker q.val (spoke (marked q, 1)) ≠ 0
      rw [marker_tip]
      exact one_ne_zero
    intro hy
    change marker q.val y.val ≠ 0 at hy
    have ho : marker q.val y.val = 1 := by
      obtain ⟨y, e, rfl⟩ := y
      change (if e.val.2 q.val then (1 : I) else 0) ≠ 0 at hy
      change (if e.val.2 q.val then (1 : I) else 0) = 1
      split <;> simp_all
    apply Subtype.ext
    exact (eq_spoke_of_marker q hy).trans (by rw [ho]; rfl)
  change IsOpen ({tip (marked q)} : Set tips)
  rw [he]
  exact isOpen_ne_fun ((continuous_marker q.val).comp continuous_subtypeVal) continuous_const

/-- Even the inclusion of the tips is not null-homotopic. -/
theorem not_nullhomotopic_tips : ¬ (subtypeVal tips).Nullhomotopic := by
  rintro ⟨a, h⟩
  let _ := pathConnected_space
  apply not_homotopic_tips (ContinuousMap.const tips (core 0)) (fun _ ↦ mem_range_self _)
  exact (Homotopic.trans ⟨(PathConnectedSpace.somePath (core 0) a).toHomotopyConst⟩ h.symm)

/-- No neighbourhood of the root contracts inside the spoked circle. -/
theorem not_semiContractible : ¬ LocalHomotopy.SemiContractible Space := by
  intro h
  obtain ⟨V, hv, hc⟩ := h base
  let _ := pathConnected_space
  let r : heights := ⟨1 / 2, by norm_num [heights]⟩
  let p : tips := ⟨base, unmarked r, tip_unmarked r⟩
  apply not_nullhomotopic_tips
  exact nullhomotopic_of_isolated_elsewhere (subtypeVal tips) p
    (fun _ hn ↦ isOpen_singleton_of_tip_ne (mt (fun he ↦ Subtype.ext he) hn)) hv hc

private theorem of_mapped_loop {D : Type*} [TopologicalSpace D] {x : Space} {y : D}
    (p : Path x x) (q : Path y y) (g : C(D, Space)) (he : x = g y)
    (hp : ∀ t, p t = g (q t)) (hq : q.Homotopic (Path.refl y)) :
    p.Homotopic (Path.refl x) := by
  subst x
  have h : p = q.map g.continuous := Path.ext (funext hp)
  rw [h]
  exact hq.map g

private theorem semiSimple_core (z : A) :
    ∃ U ∈ 𝓝 (core z), ∀ p : Path (core z) (core z), (∀ t, p t ∈ U) →
      p.Homotopic (Path.refl (core z)) := by
  have : Nontrivial A := by
    refine ⟨(0 : ℝ), ((1 / 2 : ℝ) : A), fun he ↦ ?_⟩
    have hh : (0 : ℝ) = 1 / 2 := (AddCircle.injOn_coe_Ico (1 : ℝ) 0)
      (by norm_num) (by norm_num) he
    norm_num at hh
  obtain ⟨w, hw⟩ := exists_ne z
  obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective w
  refine ⟨{x | project x ≠ (a : A)}, (isOpen_ne_fun project.continuous continuous_const).mem_nhds
    hw.symm, fun p hp ↦ ?_⟩
  let q := p.map project.continuous
  let r := q.map core.continuous
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  have hpr : p.Homotopic r := by
    apply homotopicRel_core p.toContinuousMap
    rintro t (rfl | ht)
    · exact ⟨z, p.source.symm⟩
    have he : t = 1 := ht
    subst t
    exact ⟨z, p.target.symm⟩
  apply hpr.trans
  let e (y : A) : ℝ := (AddCircle.equivIco (1 : ℝ) a y).val
  let l : Path (e z) (e z) :=
    { toFun := fun t ↦ e (q t)
      continuous_toFun := continuous_iff_continuousAt.mpr fun t ↦
        continuousAt_subtypeVal.comp ((AddCircle.continuousAt_equivIco _ _
          (show q t ≠ (a : A) from hp t)).comp q.continuous.continuousAt)
      source' := congrArg e q.source
      target' := congrArg e q.target }
  let g : C(ℝ, Space) := core.comp ⟨_, AddCircle.continuous_mk' (1 : ℝ)⟩
  have he (y : A) : g (e y) = core y :=
    congrArg core (AddCircle.coe_equivIco (p := (1 : ℝ)) (a := a))
  exact of_mapped_loop r l g (he z).symm (fun t ↦ (he (q t)).symm)
    (SimplyConnectedSpace.paths_homotopic _ _)

/-- Every point admits a neighbourhood whose based loops contract in
the spoked circle. -/
theorem semiSimple : LocalHomotopy.SemiSimple Space := by
  intro x
  by_cases h : ∃ q : Label, marker q.val x ≠ 0
  · obtain ⟨q, hq⟩ := h
    refine ⟨{y | marker q.val y ≠ 0},
      (isOpen_ne_fun (continuous_marker _) continuous_const).mem_nhds hq, fun p hp ↦ ?_⟩
    let g : C(I, Space) := ⟨fun t ↦ spoke (marked q, t),
      continuous_spoke.comp (continuous_const.prodMk continuous_id)⟩
    have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace
      (nonempty_Icc.mpr zero_le_one)
    exact of_mapped_loop p (p.map (continuous_marker q.val)) g (eq_spoke_of_marker q hq)
      (fun t ↦ eq_spoke_of_marker q (hp t)) (SimplyConnectedSpace.paths_homotopic _ _)
  have he : core (project x) = x := by
    have hr : radial 0 x = x := dite_eq_right h
    simpa only [hr] using radial_zero x
  exact he ▸ semiSimple_core (project x)

end TopologyByExample.SpokedCircle
