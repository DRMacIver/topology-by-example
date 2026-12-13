/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
public import TopologyByExample.Theorems.PolishSpacesOperators
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Components of products with totally disconnected spaces

In a product of a totally disconnected space with a connected space, the fibres of the first
projection are precisely the components. This restricts the possible compatible group structures
and the orbits of countable dense subsets under homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolishRemainder

open PolishSpaces FrontierMined

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable [TotallyDisconnectedSpace X] [PreconnectedSpace Y]

private theorem mem_component (p q : X × Y) :
    q ∈ connectedComponent p ↔ q.1 = p.1 := by
  obtain ⟨x, y⟩ := p
  rw [connectedComponent_prod, connectedComponent_eq_singleton,
    PreconnectedSpace.connectedComponent_eq_univ]
  simp

/-- If the product admits a topological group structure, so does its connected factor. -/
theorem group_of_prod [AdmitsTopologicalGroupStructure (X × Y)] :
    AdmitsTopologicalGroupStructure Y := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X × Y)
  let _ := g
  let H := Subgroup.connectedComponentOfOne (X × Y)
  let e : H ≃ₜ Y :=
    { toFun := fun p ↦ p.val.2
      invFun := fun y ↦ ⟨((1 : X × Y).1, y), (mem_component _ _).2 rfl⟩
      left_inv := fun p ↦ Subtype.ext (Prod.ext ((mem_component _ _).1 p.property).symm rfl)
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_snd.comp continuous_subtypeVal
      continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _ }
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mp ⟨inferInstance, inferInstance⟩

/-- A dense grid can meet every occupied component twice. Adding a point on a previously
unoccupied component produces a countable dense subset in a different orbit. -/
theorem not_cdh_prod (hu : ¬Countable X) [SeparableSpace X] [SeparableSpace Y] [Nontrivial Y] :
    ¬CountableDenseHomogeneousSpace (X × Y) := by
  intro h
  obtain ⟨A, hAc, hAd⟩ := exists_countable_dense X
  obtain ⟨B, hBc, hBd⟩ := exists_countable_dense Y
  obtain ⟨a, ha⟩ : ∃ a, a ∉ A := by
    by_contra! hh
    exact hu (countable_univ_iff.mp (hAc.mono fun x _ ↦ hh x))
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  let T := insert y (insert z B)
  let D := A ×ˢ T
  let p := (a, y)
  have hd : Dense D := hAd.prod (hBd.mono fun u hu ↦ Or.inr (Or.inr hu))
  have hc : D.Countable := hAc.prod ((hBc.insert z).insert y)
  obtain ⟨f, hf⟩ := h.out (insert p D) D (hc.insert p) (hd.mono (subset_insert p D)) hc hd
  have hp : f p ∈ D := hf ▸ mem_image_of_mem _ (mem_insert p D)
  have hpre (v : Y) (hv : v ∈ T) : f.symm ((f p).1, v) = p := by
    let q := ((f p).1, v)
    have hq : q ∈ D := ⟨hp.1, hv⟩
    obtain ⟨w, hw, hwe⟩ := hf.symm ▸ hq
    have hwp : (f.symm q).1 = p.1 := by
      have hi := f.symm.continuous.mapsTo_connectedComponent (f p)
        ((mem_component (f p) q).2 rfl)
      exact (mem_component _ _).1 (by simpa using hi)
    have hw' : f.symm q = w := by rw [← hwe, f.symm_apply_apply]
    rcases hw with rfl | hw
    · exact hw'
    · have hwa : w.1 = a := hw' ▸ hwp
      exact (ha (hwa ▸ hw.1)).elim
  have he := f.symm.injective ((hpre y (Or.inl rfl)).trans (hpre z (Or.inr (Or.inl rfl))).symm)
  exact hyz (congrArg Prod.snd he)

/-- TBE-OP-5368. The product of Baire space and the real projective plane is bihomogeneous,
fails countable dense homogeneity and admits no compatible topological group structure. -/
theorem op5368 :
    PolishSpacesRowMUA3x013BihomogeneousAndNotCountableDenseHomogeneousAndNotHFED566 := by
  have := RealProjectivePlane.nontrivial
  have := RealProjectivePlane.pathPreconnectedSpace
  have := RealProjectivePlane.metrizableSpace
  have := RealProjectivePlane.compactSpace
  have : IsCompletelyMetrizableSpace RealProjectivePlane :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have := realProjectivePlane_bihomogeneous
  have : BihomogeneousSpace ℕ := ⟨fun x y ↦
    ⟨(Equiv.swap x y).toHomeomorph (fun _ ↦ by simp only [isOpen_discrete]),
      by simp, by simp⟩⟩
  have : BihomogeneousSpace (ℕ → ℕ) := piNat_bihomogeneous
  exact ⟨(ℕ → ℕ) × RealProjectivePlane, inferInstance,
    fun _ ↦ realProjectivePlane_not_admitsTopologicalGroupStructure
      (group_of_prod (X := ℕ → ℕ)), prod_bihomogeneous, inferInstance,
    not_cdh_prod Sweep29CRigidPolish.not_countable_nat_fun, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.PolishRemainder
