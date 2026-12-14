/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Homogeneous Noetherian spaces are extremally disconnected

Every homogeneous Noetherian topological space is extremally disconnected:

1. A Noetherian space has finitely many irreducible components, each closed.
2. Autohomeomorphisms permute the irreducible components.
3. If two distinct irreducible components met at a point `p`, homogeneity would place every point
   of the space in at least two distinct irreducible components; then any irreducible component `C`
   would be covered by the finitely many other closed irreducible components, forcing `C` to be
   contained in one of them, a contradiction.
4. Hence the finitely many irreducible components are pairwise disjoint, so each is clopen.
5. For any open set `U`, `closure U` is the union of those irreducible components meeting `U`,
   hence open.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

private theorem homeomorph_image_mem_irreducibleComponents {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) {C : Set X} (hC : C ∈ irreducibleComponents X) :
    h '' C ∈ irreducibleComponents X := by
  refine ⟨hC.1.image h h.continuous.continuousOn, fun D hD hsub ↦ ?_⟩
  have hpre : C ⊆ h.symm '' D := by
    intro x hx
    exact ⟨h x, hsub (mem_image_of_mem h hx), h.symm_apply_apply x⟩
  have hEq := hC.2 (hD.image h.symm h.symm.continuous.continuousOn) hpre
  intro y hyD
  have hyC : h.symm y ∈ C := hEq (mem_image_of_mem h.symm hyD)
  exact ⟨h.symm y, hyC, h.apply_symm_apply y⟩

/-- Every homogeneous Noetherian topological space is extremally disconnected. -/
theorem homogeneous_noetherian_extremallyDisconnected {X : Type*} [TopologicalSpace X]
    [hHom : HomogeneousSpace X] [NoetherianSpace X] : ExtremallyDisconnected X := by
  have hfin : (irreducibleComponents X).Finite := NoetherianSpace.finite_irreducibleComponents
  -- Step 1: distinct irreducible components are pairwise disjoint.
  have hdisj : ∀ C₁ ∈ irreducibleComponents X, ∀ C₂ ∈ irreducibleComponents X,
      C₁ ≠ C₂ → Disjoint C₁ C₂ := by
    intro C₁ hC₁ C₂ hC₂ hne
    by_contra hnot
    rw [Set.not_disjoint_iff] at hnot
    obtain ⟨p, hp1, hp2⟩ := hnot
    -- By homogeneity, every point of `C₁` lies in some other irreducible component `D ≠ C₁`.
    have hcov : C₁ ⊆ ⋃ D ∈ (irreducibleComponents X \ {C₁}), D := by
      intro x _
      obtain ⟨h, hhp⟩ := hHom.out p x
      have h1 : h '' C₁ ∈ irreducibleComponents X :=
        homeomorph_image_mem_irreducibleComponents h hC₁
      have h2 : h '' C₂ ∈ irreducibleComponents X :=
        homeomorph_image_mem_irreducibleComponents h hC₂
      have hne' : h '' C₁ ≠ h '' C₂ := fun heq ↦
        hne (h.injective.image_injective heq)
      have hx1 : x ∈ h '' C₁ := hhp ▸ mem_image_of_mem h hp1
      have hx2 : x ∈ h '' C₂ := hhp ▸ mem_image_of_mem h hp2
      by_cases hEq1 : h '' C₁ = C₁
      · exact mem_iUnion₂.2 ⟨h '' C₂, ⟨h2, fun hEq2 ↦ hne' (hEq1.trans hEq2.symm)⟩, hx2⟩
      · exact mem_iUnion₂.2 ⟨h '' C₁, ⟨h1, hEq1⟩, hx1⟩
    have hfin' : (irreducibleComponents X \ {C₁}).Finite := hfin.sdiff
    -- An irreducible set covered by finitely many closed sets is contained in one of them.
    have hsub_fin : ∀ (S : Finset (Set X)), (∀ K ∈ S, IsClosed K) →
        C₁ ⊆ ⋃ K ∈ S, K → ∃ K ∈ S, C₁ ⊆ K := by
      intro S
      induction S using Finset.induction_on with
      | empty =>
        intro _ hcov0
        obtain ⟨x, hx⟩ := hC₁.1.1
        have := hcov0 hx
        simp at this
      | @insert A T hAT ih =>
        intro hcl hcovA
        have hcov' : C₁ ⊆ A ∪ ⋃ K ∈ T, K := fun x hx ↦ by
          obtain ⟨K, hK, hxK⟩ := mem_iUnion₂.1 (hcovA hx)
          rcases Finset.mem_insert.1 hK with rfl | hKT
          · exact Or.inl hxK
          · exact Or.inr (mem_iUnion₂.2 ⟨K, hKT, hxK⟩)
        have hT_closed : IsClosed (⋃ K ∈ T, K) :=
          T.finite_toSet.isClosed_biUnion fun K hKT ↦ hcl K (Finset.mem_insert_of_mem hKT)
        have hsplit : C₁ ⊆ A ∨ C₁ ⊆ ⋃ K ∈ T, K := by
          by_contra h
          obtain ⟨hA, hT⟩ := not_or.1 h
          obtain ⟨x, hxC, hxA⟩ := Set.not_subset.1 hA
          obtain ⟨y, hyC, hyT⟩ := Set.not_subset.1 hT
          obtain ⟨z, hzC, hzA, hzT⟩ := hC₁.1.2 Aᶜ (⋃ K ∈ T, K)ᶜ
            (hcl A (Finset.mem_insert_self A T)).isOpen_compl hT_closed.isOpen_compl
            ⟨x, hxC, hxA⟩ ⟨y, hyC, hyT⟩
          rcases hcov' hzC with hA | hT
          · exact hzA hA
          · exact hzT hT
        rcases hsplit with hA | hT
        · exact ⟨A, Finset.mem_insert_self A T, hA⟩
        · obtain ⟨K, hKT, hCK⟩ := ih (fun K hKT ↦ hcl K (Finset.mem_insert_of_mem hKT)) hT
          exact ⟨K, Finset.mem_insert_of_mem hKT, hCK⟩
    obtain ⟨D, hDmem, hC1D⟩ := hsub_fin hfin'.toFinset
      (fun K hK ↦ isClosed_of_mem_irreducibleComponents K (hfin'.mem_toFinset.1 hK).1)
      (by simpa [hfin'.mem_toFinset] using hcov)
    obtain ⟨hD, hDne⟩ := hfin'.mem_toFinset.1 hDmem
    exact hDne (Subset.antisymm (hC₁.2 hD.1 hC1D) hC1D)
  -- Step 2: every irreducible component is open (complement of the finite union of the others).
  have hopen_comp : ∀ C ∈ irreducibleComponents X, IsOpen C := by
    intro C hC
    have hEq : C = (⋃ D ∈ (irreducibleComponents X \ {C}), D)ᶜ := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop, not_exists, not_and]
      constructor
      · intro hxC D ⟨hD, hDne⟩ hxD
        have hne : C ≠ D := fun h ↦ hDne (by simp [h])
        exact Set.disjoint_left.1 (hdisj C hC D hD hne) hxC hxD
      · intro hnot
        have hmem : x ∈ irreducibleComponent x := mem_irreducibleComponent
        have hcomp : irreducibleComponent x ∈ irreducibleComponents X :=
          irreducibleComponent_mem_irreducibleComponents x
        by_contra hxC
        exact hnot (irreducibleComponent x) ⟨hcomp, fun hEq ↦ hxC (hEq ▸ hmem)⟩ hmem
    rw [hEq]
    exact ((hfin.sdiff).isClosed_biUnion fun D hD ↦
      isClosed_of_mem_irreducibleComponents D hD.1).isOpen_compl
  -- Step 3: for any open `U`, `closure U` is the union of all irreducible components meeting `U`.
  refine ⟨fun U hU ↦ ?_⟩
  let S : Set (Set X) := {C ∈ irreducibleComponents X | (C ∩ U).Nonempty}
  have hS_sub : S ⊆ irreducibleComponents X := fun _ h ↦ h.1
  have hcl_eq : closure U = ⋃ C ∈ S, C := by
    apply Subset.antisymm
    · refine closure_minimal (fun x hxU ↦ ?_) ?_
      · exact mem_iUnion₂.2 ⟨irreducibleComponent x,
          ⟨irreducibleComponent_mem_irreducibleComponents x, x, mem_irreducibleComponent, hxU⟩,
          mem_irreducibleComponent⟩
      · exact (hfin.subset hS_sub).isClosed_biUnion fun C hC ↦
          isClosed_of_mem_irreducibleComponents C hC.1
    · refine iUnion₂_subset fun C ⟨hC, y, hyC, hyU⟩ x hxC ↦ ?_
      rw [mem_closure_iff]
      intro V hV hxV
      obtain ⟨z, _, hzV, hzU⟩ := hC.1.2 V U hV hU ⟨x, hxC, hxV⟩ ⟨y, hyC, hyU⟩
      exact ⟨z, hzV, hzU⟩
  rw [hcl_eq]
  exact isOpen_biUnion fun C hC ↦ hopen_comp C hC.1

end TopologyByExample
