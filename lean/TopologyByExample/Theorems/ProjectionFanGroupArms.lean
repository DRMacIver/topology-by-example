/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanGroupCompact
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Homeomorphisms permute rigid arms

The punctured arms are connected and open in the punctured star.
An automorphism fixing the centre therefore sends an entire arm to
an arm. After identifying both arms with the original rigid space,
the induced map is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X} [TopologicalSpace X]
  [T1Space X] [ConnectedSpace {x : X // x ≠ o}]

private theorem punctured_image (e : Space F P o ≃ₜ Space F P o)
    (he : e hub = hub) (i : ι) : ∃ j, ∀ y, e (pt i y) ∈ range (pt j) := by
  let g (y : {x : X // x ≠ o}) := e (pt i y)
  have hc : Continuous g := by
    apply e.continuous.comp
    refine ((continuous_arm i).comp continuous_subtypeVal).congr ?_
    exact fun y ↦ arm_ne _ y.prop
  have aux (y) : ∃ j z, g y = pt j z := by
    have hne : g y ≠ hub := fun h ↦ by
      have : (pt i y : Space F P o) = hub := e.injective (h.trans he.symm)
      contradiction
    cases hy : g y with
    | hub => exact (hne hy).elim
    | pt j z => exact ⟨j, z, rfl⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty {x : X // x ≠ o})
  obtain ⟨j, z, hz⟩ := aux x
  have h : IsClopen (g ⁻¹' range (pt j)) := by
    refine ⟨isOpen_compl_iff.mp ?_, (open_punctured_arm j).preimage hc⟩
    apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨k, t, ht⟩ := aux y
    have hk : j ≠ k := fun h ↦ hy ⟨t, by rw [h]; exact ht.symm⟩
    refine ⟨g ⁻¹' range (pt k), ?_, (open_punctured_arm k).preimage hc, t, ht.symm⟩
    rintro s ⟨a, ha⟩ ⟨b, hb⟩
    exact hk (pt.inj (hb.trans ha.symm)).1
  have hall := h.eq_univ ⟨x, z, hz.symm⟩
  exact ⟨j, fun y ↦ show y ∈ g ⁻¹' range (pt j) by rw [hall]; trivial⟩

private theorem full_image (e : Space F P o ≃ₜ Space F P o)
    (he : e hub = hub) (i : ι) :
    ∃ j, ∀ x, e (arm i x) = arm j (retract j (e (arm i x))) := by
  obtain ⟨j, hj⟩ := punctured_image e he i
  refine ⟨j, fun x ↦ ?_⟩
  by_cases hx : x = o
  · subst x
    rw [arm_root, he]
    exact (arm_root j).symm
  rw [arm_ne _ hx]
  obtain ⟨z, hz⟩ := hj ⟨x, hx⟩
  rw [← hz, ← arm_ne _ z.prop, retract_arm]

variable [RigidSpace X] (hF : F ≤ cofinite)

include hF in
/-- An automorphism fixing the centre preserves every coordinate other
than the index of the arm. -/
theorem homeo_arm_of_hub (e : Space F P o ≃ₜ Space F P o) (he : e hub = hub) (i : ι) :
    ∃ j, ∀ x, e (arm i x) = arm j x := by
  obtain ⟨j, hj⟩ := full_image e he i
  obtain ⟨k, hk⟩ := full_image e.symm (e.symm_apply_eq.mpr he.symm) j
  let g (x : X) := retract j (e (arm i x))
  let h (x : X) := retract k (e.symm (arm j x))
  change ∀ x, e (arm i x) = arm j (g x) at hj
  change ∀ x, e.symm (arm j x) = arm k (h x) at hk
  have hl (x : X) : (arm i x : Space F P o) = arm k (h (g x)) := by
    rw [← hk, ← hj, e.symm_apply_apply]
  obtain ⟨y⟩ := (inferInstance : Nonempty {x : X // x ≠ o})
  have heq := (arm_inj y.prop (hl y.val)).1
  subst k
  have hr (x : X) : (arm j x : Space F P o) = arm j (g (h x)) := by
    rw [← hj, ← hk, e.apply_symm_apply]
  let u : X ≃ₜ X :=
    { toFun := g
      invFun := h
      left_inv := fun x ↦ by simpa only [fold_arm] using congrArg fold (hl x).symm
      right_inv := fun x ↦ by simpa only [fold_arm] using congrArg fold (hr x).symm
      continuous_toFun := (continuous_retract hF j).comp (e.continuous.comp (continuous_arm i))
      continuous_invFun := (continuous_retract hF i).comp
        (e.symm.continuous.comp (continuous_arm j)) }
  have hu (x : X) : g x = x := congrArg (fun a : X ≃ₜ X ↦ a x) (RigidSpace.out u)
  exact ⟨j, fun x ↦ (hj x).trans (congrArg (arm j) (hu x))⟩

variable [Infinite ι] [Nontrivial X] [ConnectedSpace X] [CompactSpace X]
  (hsmall : ∀ D : Set ι, D.Infinite → ∃ A ∈ F, (D \ A).Infinite)

include hF hsmall in
theorem homeo_pt (e : Space F P o ≃ₜ Space F P o) (i : ι) :
    ∃ j, ∀ y, e (pt i y) = pt j y := by
  obtain ⟨j, hj⟩ := homeo_arm_of_hub hF e (homeo_hub hsmall e) i
  exact ⟨j, fun y ↦ by simpa only [arm_ne _ y.prop] using hj y.val⟩

end TopologyByExample.IndependentProjection.Fan
