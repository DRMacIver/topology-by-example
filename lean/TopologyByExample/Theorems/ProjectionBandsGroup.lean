/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterTopology
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Topology.Separation.Connected

/-!
# Rigid stars with distinct marked points

The centre is the only point without a compact neighbourhood. Removing
it leaves connected open pieces, one for each arm. A homeomorphism of
the star therefore identifies two copies of the arm by a homeomorphism
preserving their marked points. Distinct markings of a single rigid
space prevent even permutations of the arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Bands

open Space

variable {X : Type} [TopologicalSpace X] [T2Space X] {a : OmegaOne → Arm X}

private theorem fixed_hub [CompactSpace X]
    (hh : ∀ K : Set (Space a), IsCompact K → K ∉ 𝓝 hub)
    (e : Space a ≃ₜ Space a) : e hub = hub := by
  cases he : e hub with
  | hub => rfl
  | pt i y =>
    exfalso
    have hk : IsCompact (range (arm i : X → Space a)) := isCompact_range (continuous_arm i)
    apply hh _ (hk.image e.symm.continuous)
    have h : range (pt i : _ → Space a) ⊆ range (arm i) := by
      rintro _ ⟨z, rfl⟩
      exact ⟨_, arm_ne _ z.prop⟩
    have hn : range (arm i) ∈ 𝓝 (e hub) :=
      mem_of_superset ((open_punctured_arm i).mem_nhds ⟨y, he.symm⟩) h
    exact mem_of_superset (e.continuous.continuousAt.preimage_mem_nhds hn)
      (fun z hz ↦ ⟨e z, hz, e.symm_apply_apply z⟩)

variable [∀ i, ConnectedSpace {x // x ≠ (a i).o}]

private theorem punctured_image (e : Space a ≃ₜ Space a)
    (he : e hub = hub) (i : OmegaOne) : ∃ j, ∀ y, e (pt i y) ∈ range (pt j) := by
  let g (y : {x // x ≠ (a i).o}) := e (pt i y)
  have hc : Continuous g := by
    apply e.continuous.comp
    refine ((continuous_arm i).comp continuous_subtypeVal).congr ?_
    exact fun y ↦ arm_ne _ y.prop
  have aux (y) : ∃ j z, g y = pt j z := by
    cases hy : g y with
    | hub =>
      have : (pt i y : Space a) = hub := e.injective (hy.trans he.symm)
      contradiction
    | pt j z => exact ⟨j, z, rfl⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty {x // x ≠ (a i).o})
  obtain ⟨j, z, hz⟩ := aux x
  have h : IsClopen (g ⁻¹' range (pt j)) := by
    refine ⟨isOpen_compl_iff.mp ?_, (open_punctured_arm j).preimage hc⟩
    apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨k, t, ht⟩ := aux y
    have hk : j ≠ k := by
      rintro rfl
      exact hy ⟨t, ht.symm⟩
    refine ⟨g ⁻¹' range (pt k), ?_, (open_punctured_arm k).preimage hc, t, ht.symm⟩
    rintro s ⟨u, hu⟩ ⟨v, hv⟩
    exact hk (pt.inj (hv.trans hu.symm)).1
  have hall := h.eq_univ ⟨x, z, hz.symm⟩
  exact ⟨j, fun y ↦ show y ∈ g ⁻¹' range (pt j) by rw [hall]; trivial⟩

private theorem full_image (e : Space a ≃ₜ Space a)
    (he : e hub = hub) (i : OmegaOne) :
    ∃ j, ∀ x, e (arm i x) = arm j (retract j (e (arm i x))) := by
  obtain ⟨j, hj⟩ := punctured_image e he i
  refine ⟨j, fun x ↦ ?_⟩
  by_cases hx : x = (a i).o
  · subst x
    rw [arm_root, he]
    exact (arm_root j).symm
  rw [arm_ne _ hx]
  obtain ⟨z, hz⟩ := hj ⟨x, hx⟩
  rw [← hz, ← arm_ne _ z.prop, retract_arm]

variable [CompactSpace X]
  (rigid : ∀ i j (e : X ≃ₜ X), e (a i).o = (a j).o → i = j ∧ e = Homeomorph.refl X)

include rigid in
private theorem fixed_arm (e : Space a ≃ₜ Space a) (he : e hub = hub) (i : OmegaOne) :
    ∀ x, e (arm i x) = arm i x := by
  obtain ⟨j, hj⟩ := full_image e he i
  obtain ⟨k, hk⟩ := full_image e.symm (e.symm_apply_eq.mpr he.symm) j
  let g (x : X) := retract j (e (arm i x))
  let h (x : X) := retract k (e.symm (arm j x))
  change ∀ x, e (arm i x) = arm j (g x) at hj
  change ∀ x, e.symm (arm j x) = arm k (h x) at hk
  have hl (x : X) : (arm i x : Space a) = arm k (h (g x)) := by
    rw [← hk, ← hj, e.symm_apply_apply]
  obtain ⟨y⟩ := (inferInstance : Nonempty {x // x ≠ (a i).o})
  have heq := (arm_inj y.prop (hl y.val)).1
  subst k
  have hr (x : X) : (arm j x : Space a) = arm j (g (h x)) := by
    rw [← hj, ← hk, e.apply_symm_apply]
  let u : X ≃ₜ X :=
    { toFun := g
      invFun := h
      left_inv := fun x ↦ by simpa only [retract_arm] using congrArg (retract i) (hl x).symm
      right_inv := fun x ↦ by simpa only [retract_arm] using congrArg (retract j) (hr x).symm
      continuous_toFun := (continuous_retract j).comp (e.continuous.comp (continuous_arm i))
      continuous_invFun := (continuous_retract i).comp
        (e.symm.continuous.comp (continuous_arm j)) }
  have hu : u (a i).o = (a j).o := by
    change retract j (e (arm i (a i).o)) = _
    rw [arm_root, he]
    rfl
  obtain ⟨rfl, hu⟩ := rigid i j u hu
  intro x
  exact (hj x).trans (congrArg (arm i) (congrArg (fun v : X ≃ₜ X ↦ v x) hu))

variable (hh : ∀ K : Set (Space a), IsCompact K → K ∉ 𝓝 hub)

include rigid hh in
/-- Distinct marked points of a rigid compact arm make the star rigid. -/
theorem rigidSpace : RigidSpace (Space a) := by
  constructor
  intro e
  have he := fixed_hub hh e
  ext z
  cases z with
  | hub => exact he
  | pt i y =>
    change e (pt i y) = pt i y
    rw [← arm_ne i y.prop]
    exact fixed_arm rigid e he i y.val

include rigid hh in
/-- The compact-open homeomorphism group of this rigid star is trivial. -/
theorem group : CompactOpenHomeoGroup (Space a) := by
  have := rigidSpace rigid hh
  exact HomeoGroups.rigid_compactOpenHomeoGroup

end TopologyByExample.IndependentProjection.Bands
