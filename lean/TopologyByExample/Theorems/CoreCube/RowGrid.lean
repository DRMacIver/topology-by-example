/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.GridMarks
public import TopologyByExample.Theorems.CoreCube.RowRecognition
public import TopologyByExample.Theorems.CoreBase.TimeApproximation

/-!
# Pointwise fixation of the time and grid base

The ordinary points at fully marked vertices are detected by the marks
away from the two possible exceptional times. The ordinary points then
determine the extra layer over zero by specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreCube.GridMarks

open CoreBase.Space Space

variable {F S T : Type} [TopologicalSpace F] [T0Space F] [TopologicalSpace S] [TopologicalSpace T]
  {v : F × CoreBase.Grid} {P C Q u : Bool} {M : GridMarks v P C Q}

/-- All ordinary points in a fully marked time line are fixed. -/
theorem ordinary_fixed (e : Space (M.design u) S T ≃ₜ Space (M.design u) S T)
    (x : CoreBase.Space v P C Q) (hx : ¬ x.tag)
    (hd : ∀ y ∈ marks v P C Q, y.val.2 = x.val.2 → y ∈ M.D) : e (base x) = base x := by
  refine base_fixed_of_approximation (fun b _ ↦ branching b) x ?_ e
  intro f hf a b h
  exact ordinary_specializes_of_approximation x hx f hf a b
    (fun y hy he ↦ h ⟨y, hd y hy he⟩)

/-- Even sparse markings fix the distinguished ordinary grid. -/
theorem axis_fixed (e : Space (M.design u) S T ≃ₜ Space (M.design u) S T)
    (x : CoreBase.Space v P C Q) (hx : ¬ x.tag) (hv : x.vertex.1 = v.1) :
    e (base x) = base x := by
  refine ordinary_fixed e x hx (fun y hy he ↦ M.axis y hy ?_)
  exact (congrArg (fun w : (F × CoreBase.Grid) × Prop ↦ w.1.1) he).trans hv

/-- All specializations to ordinary points of the base determine an
extra point once the ordinary points themselves are fixed. -/
theorem base_fixed_of_ordinary
    (e : Space (M.design u) S T ≃ₜ Space (M.design u) S T)
    (h : ∀ g : Space (M.design u) S T ≃ₜ Space (M.design u) S T,
      ∀ y : CoreBase.Space v P C Q, ¬ y.tag → g (base y) = base y)
    (x : CoreBase.Space v P C Q) : e (base x) = base x := by
  by_cases hx : x.tag
  · let z : CoreBase.Space v P C Q := ordinary x.time x.vertex x.allowed x.whisker
    have hs : x ⤳ z := spec.mpr ⟨rfl, specializes_rfl, False.elim⟩
    refine base_fixed_of_specializes x (fun g ↦ ?_) e
    have ht := (hs.map (continuous_base (A := M.design u))).map g.symm.continuous
    rw [h g.symm z id] at ht
    suffices g.symm (base x) ⤳ base x by
      have hu := this.map g.continuous
      rw [g.apply_symm_apply] at hu
      exact base_specializes.mp hu
    obtain ⟨y, he, hyz⟩ := below_base ht
    obtain ⟨h₁, h₂, _⟩ := spec.mp hyz
    have hy : CoreBase.Space.tag y := by
      by_contra hn
      have heq := base.inj (g.symm.injective (he.trans (h g.symm y hn).symm))
      exact hn (heq ▸ hx)
    rw [he]
    have hyx : (y : CoreBase.Space v P C Q) ⤳ x := spec.mpr ⟨h₁, h₂, fun _ ↦ hy⟩
    exact hyx.map (continuous_base (A := M.design u))
  · exact h e x hx

/-- All base points are fixed for arbitrary attachments and sites.
It suffices to mark the ordinary points at rational times. -/
theorem base_fixed (e : Space (M.design u) S T ≃ₜ Space (M.design u) S T)
    (hd : ∀ y ∈ marks v P C Q, ¬ y.tag → y ∈ M.D)
    (x : CoreBase.Space v P C Q) : e (base x) = base x := by
  refine base_fixed_of_ordinary e (fun g y hy ↦ ?_) x
  refine ordinary_fixed g y hy fun z hz he ↦ hd z hz ?_
  have ht : z.tag = y.tag := congrArg Prod.snd he
  rwa [ht]

end TopologyByExample.CoreCube.GridMarks
