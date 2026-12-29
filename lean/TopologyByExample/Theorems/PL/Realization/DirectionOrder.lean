/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.DirectionMaps
public import TopologyByExample.Theorems.PL.Cone
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Relabelling the directions of a cone

A bijection preserving and reflecting comparability identifies a unit
section of the cone of directions with an order realization. This includes
both order-preserving and order-reversing relabellings. It lets a cone on a
subcomplex of one realization supply the corresponding conical pair in the
ambient coordinate space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Function
namespace Directions

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q] [Fintype P] [Fintype Q]
  {s t : Set P}

/-- Identify the unit directions over a subset with the geometric realization
of any poset with the same comparability relation. -/
def levelEquiv (e : s ≃ Q)
    (h : ∀ i j : s, (i ≤ j ∨ j ≤ i) ↔ (e i ≤ e j ∨ e j ≤ e i)) :
    level s ≃ₜ McCord.Realization Q := by
  let f : Q → P := fun j ↦ (e.symm j).val
  have hf : Injective f := Subtype.val_injective.comp e.symm.injective
  have hmem (j : Q) : f j ∈ s := (e.symm j).property
  have he (i : s) : f (e i) = i.val := congrArg Subtype.val (e.symm_apply_apply i)
  have hcomp (i j : Q) : (f i ≤ f j ∨ f j ≤ f i) ↔ (i ≤ j ∨ j ≤ i) := by
    have h' := h (e.symm i) (e.symm j)
    rw [e.apply_symm_apply, e.apply_symm_apply] at h'
    exact h'
  have hsum (z : P → ℝ) (hz : ∀ i ∉ s, z i = 0) : ∑ j, z (f j) = ∑ i, z i :=
    Fintype.sum_of_injective f hf _ z
      (fun i hi ↦ hz i (fun h ↦ hi ⟨e ⟨i, h⟩, he _⟩)) (fun _ ↦ rfl)
  let g (w : McCord.Realization Q) := Function.extend f w.weight 0
  have hg (w : McCord.Realization Q) (j : Q) : g w (f j) = w.weight j :=
    hf.extend_apply _ _ _
  have hz (w : McCord.Realization Q) (i : P) (hi : i ∉ s) : g w i = 0 :=
    Function.extend_apply' _ _ _ fun ⟨j, hj⟩ ↦ hi (hj ▸ hmem j)
  have hr (w : McCord.Realization Q) (i : P) (hi : 0 < g w i) : i ∈ range f := by
    have h' : i ∈ s := by_contra fun h ↦ hi.ne' (hz w i h)
    exact ⟨e ⟨i, h'⟩, he _⟩
  have hm (w : McCord.Realization Q) : McCord.ChainMass (g w) := by
    constructor
    · intro i
      by_cases hi : i ∈ s
      · rw [← show f (e ⟨i, hi⟩) = i from he _, hg]
        exact w.weight_nonneg _
      exact (hz w i hi).ge
    · intro i j hi hj
      obtain ⟨a, rfl⟩ := hr w i hi
      obtain ⟨b, rfl⟩ := hr w j hj
      rw [hg] at hi hj
      exact (hcomp _ _).mpr (w.weight_comparable hi hj)
  refine
    { toFun := fun x ↦ ⟨fun j ↦ x.val.wt (f j), fun j ↦ x.val.nonneg _,
        (hsum _ (fun _ hi ↦ x.val.off hi)).trans x.property,
        fun i j hi hj ↦ (hcomp i j).mp (x.val.chain.comparable hi hj)⟩
      invFun := fun w ↦ ⟨⟨g w, hm w, fun i hi ↦ by_contra fun hn ↦ hi.ne' (hz w i hn)⟩, ?_⟩
      left_inv := fun x ↦ ?_
      right_inv := fun w ↦ ?_
      continuous_toFun := Continuous.subtype_mk (continuous_pi fun j ↦
        (continuous_wt (f j)).comp continuous_subtypeVal) _
      continuous_invFun := ?_ }
  · change ∑ i, g w i = 1
    rw [← hsum _ (hz w)]
    simp only [hg, McCord.Realization.sum_weight]
  · apply Subtype.ext
    refine ext fun i ↦ ?_
    by_cases hi : i ∈ s
    · rw [← show f (e ⟨i, hi⟩) = i from he _]
      exact hg _ _
    exact (hz _ i hi).trans (x.val.off hi).symm
  · exact Subtype.ext (funext (hg w))
  · apply Continuous.subtype_mk
    refine continuous_of_wt fun i ↦ ?_
    by_cases hi : i ∈ s
    · rw [← show f (e ⟨i, hi⟩) = i from he _]
      exact (McCord.Realization.continuous_weight _).congr fun w ↦ (hg w _).symm
    exact continuous_const.congr fun w ↦ (hz w i hi).symm

variable (e : s ≃ Q) (h : ∀ i j : s, (i ≤ j ∨ j ≤ i) ↔ (e i ≤ e j ∨ e j ≤ e i))

theorem levelEquiv_weight (x : level s) (j : Q) :
    (levelEquiv e h x).weight j = x.val.wt (e.symm j).val := rfl

theorem levelEquiv_weight_apply (x : level s) (i : s) :
    (levelEquiv e h x).weight (e i) = x.val.wt i.val := by
  rw [levelEquiv_weight, e.symm_apply_apply]

/-- Relabelling carries a supported subspace to the corresponding subcomplex. -/
theorem levelEquiv_over (x : level s) {u : Set Q}
    (hu : ∀ i : s, i.val ∈ t ↔ e i ∈ u) :
    x.val.Over t ↔ ∀ j, 0 < (levelEquiv e h x).weight j → j ∈ u := by
  constructor
  · intro hx j hj
    have hj' := (hu (e.symm j)).mp (hx (show 0 < x.val.wt (e.symm j).val from hj))
    rwa [e.apply_symm_apply] at hj'
  · intro hx i hi
    apply (hu ⟨i, x.val.mem hi⟩).mpr
    apply hx
    rwa [levelEquiv_weight_apply]

theorem levelEquiv_zero_iff (x : level s) (a : s) :
    x ∈ part s (s \ {a.val}) ↔ (levelEquiv e h x).weight (e a) = 0 := by
  rw [levelEquiv_weight_apply]
  exact ⟨fun hx ↦ (not_lt.mp fun hp ↦ (hx hp).2 rfl).antisymm (x.val.nonneg a.val),
    fun hx _ hi ↦ ⟨x.val.mem hi, fun he ↦ hi.ne' ((show _ = a.val from he).symm ▸ hx)⟩⟩

/-- Removing the direction at a vertex corresponds to putting its mass at zero. -/
def levelDeletedEquiv (a : s) :
    level (s \ {a.val}) ≃ₜ {w : McCord.Realization Q // w.weight (e a) = 0} :=
  (partHomeomorph (show s \ {a.val} ⊆ s from sdiff_subset)).symm.trans
    ((levelEquiv e h).subtype (fun x ↦ levelEquiv_zero_iff e h x a))

include h in
/-- A cone over the upper link after relabelling supplies a cone over the
corresponding subspace in the original directions. -/
theorem isCone_part_of_relabel (a : s) (ht : ∀ i : s, i.val ∈ t ↔ e a < e i)
    (hc : IsCone {w : {w : McCord.Realization Q // w.weight (e a) = 0} |
      ∀ j, 0 < w.val.weight j → e a < j}) :
    IsCone (part (s \ {a.val}) t) := by
  let d := levelDeletedEquiv e h a
  refine hc.congr d.symm fun w ↦ ?_
  obtain ⟨x, rfl⟩ := d.surjective w
  rw [d.symm_apply_apply]
  let z := (partHomeomorph (show s \ {a.val} ⊆ s from sdiff_subset)).symm x
  exact levelEquiv_over e h z.val (u := Ioi (e a)) ht

end Directions

end TopologyByExample.PL
