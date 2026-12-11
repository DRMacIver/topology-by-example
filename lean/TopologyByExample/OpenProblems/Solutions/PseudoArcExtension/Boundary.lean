/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.NestedSubcontinua
public import Mathlib.Topology.Connected.Clopen

/-!
# Boundaries of neighbourhoods of nested continua

If an open set meets a subcontinuum, that subcontinuum has arbitrarily small
neighbourhoods whose frontiers lie in the open set. Also, any two points in a
proper subcontinuum lie in a smallest subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- A subcontinuum meeting an open set has a neighbourhood, inside any prescribed neighbourhood,
whose frontier lies in that open set. -/
theorem relative_boundary (hNest : HasNestedSubcontinua X) {K O V : Set X}
    (hk : IsCompact K) (hc : IsPreconnected K) (ho : IsOpen O) (hko : K ⊆ O)
    (hv : IsOpen V) (hi : (K ∩ V).Nonempty) :
    ∃ W : Set X, IsOpen W ∧ K ⊆ W ∧ closure W ⊆ O ∧ frontier W ⊆ V := by
  classical
  let F : Set X := Vᶜ
  let M : Set F := Subtype.val ⁻¹' K
  let N : Set F := Subtype.val ⁻¹' O
  have : CompactSpace F := isCompact_iff_compactSpace.mp hv.isClosed_compl.isCompact
  have hM : IsCompact M := (hk.isClosed.preimage continuous_subtypeVal).isCompact
  have hN : IsOpen N := ho.preimage continuous_subtypeVal
  have hcomponent (x : F) (hx : x ∈ M) : connectedComponent x ⊆ N := by
    let C := connectedComponentIn F x.val
    have hC : IsCompact C :=
      (isClosed_connectedComponentIn_of_isClosed hv.isClosed_compl x.val).isCompact
    have hCK : C ⊆ K := by
      rcases hNest C K hC isPreconnected_connectedComponentIn hk hc
          ⟨x.val, mem_connectedComponentIn x.property, hx⟩ with h | h
      · exact h
      · obtain ⟨y, hyK, hyV⟩ := hi
        exact (connectedComponentIn_subset F x.val (h hyK) hyV).elim
    intro y hy
    apply hko
    apply hCK
    change y.val ∈ connectedComponentIn F x.val
    rw [connectedComponentIn_eq_image x.property]
    exact mem_image_of_mem _ hy
  have hclopen : ∀ x ∈ M, ∃ A : Set F, IsClopen A ∧ x ∈ A ∧ A ⊆ N := by
    intro x hx
    let I := {A : Set F // IsClopen A ∧ x ∈ A}
    have hdisjoint : Disjoint Nᶜ (⋂ A : I, A.val) := by
      rw [← connectedComponent_eq_iInter_isClopen]
      exact disjoint_left.mpr fun _ hy hcomp ↦ hy (hcomponent x hx hcomp)
    obtain ⟨s, hs⟩ := hN.isClosed_compl.isCompact.elim_finite_subfamily_closed
      (fun A : I ↦ A.val) (fun A ↦ A.property.1.isClosed) hdisjoint
    exact ⟨⋂ A ∈ s, A.val, isClopen_biInter_finset fun A _ ↦ A.property.1,
      mem_iInter₂.mpr fun A _ ↦ A.property.2,
      fun y hy ↦ of_not_not fun hyN ↦ hs.notMem_of_mem_left hyN hy⟩
  let I := {A : Set F // IsClopen A ∧ A ⊆ N}
  obtain ⟨s, hs⟩ := hM.elim_finite_subcover (fun A : I ↦ A.val)
    (fun A ↦ A.property.1.isOpen) (by
      intro x hx
      obtain ⟨A, hA, hxA, hAN⟩ := hclopen x hx
      exact mem_iUnion.mpr ⟨⟨A, hA, hAN⟩, hxA⟩)
  let A : Set F := ⋃ i ∈ s, i.val
  have hA : IsClopen A := isClopen_biUnion_finset fun i _ ↦ i.property.1
  have hAN : A ⊆ N := iUnion₂_subset fun i _ ↦ i.property.2
  let S : Set X := Subtype.val '' A
  let T : Set X := Subtype.val '' Aᶜ
  have hS : IsClosed S := (hA.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hT : IsClosed T := (hA.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hSO : S ⊆ O := by
    rintro _ ⟨x, hx, rfl⟩
    exact hAN hx
  have hST : Disjoint S T :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  have hKT : Disjoint K T := by
    rw [Set.disjoint_left]
    rintro _ hx ⟨y, hy, rfl⟩
    exact hy (hs hx)
  have hsep : Disjoint (K ∪ S) (Oᶜ ∪ T) :=
    disjoint_union_left.mpr
      ⟨disjoint_union_right.mpr ⟨disjoint_compl_right_iff_subset.mpr hko, hKT⟩,
        disjoint_union_right.mpr ⟨disjoint_compl_right_iff_subset.mpr hSO, hST⟩⟩
  obtain ⟨W, Z, hW, hZ, hWin, hZin, hWZ⟩ :=
    normal_separation (hk.isClosed.union hS) (ho.isClosed_compl.union hT) hsep
  have hcl : Disjoint (closure W) (Oᶜ ∪ T) := (hWZ.closure_left hZ).mono_right hZin
  refine ⟨W, hW, subset_union_left.trans hWin, ?_, ?_⟩
  · intro x hx
    by_contra hxo
    exact Set.disjoint_left.mp hcl hx (Or.inl hxo)
  · rw [hW.frontier_eq]
    intro x hx
    by_contra hxV
    let y : F := ⟨x, hxV⟩
    by_cases hy : y ∈ A
    · exact hx.2 (hWin (Or.inr ⟨y, hy, rfl⟩))
    · exact Set.disjoint_left.mp hcl hx.1 (Or.inr ⟨y, hy, rfl⟩)

/-- Points of the same composant lie in a smallest proper subcontinuum. Inside that
subcontinuum the second point lies outside the composant of the first. -/
theorem minimal_pair (hNest : HasNestedSubcontinua X) {p q : X} (h : q ∈ composant p) :
    ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ K ≠ Set.univ ∧
      ∃ hp : p ∈ K, ∃ hq : q ∈ K, (⟨q, hq⟩ : K) ∉ composant (⟨p, hp⟩ : K) := by
  classical
  let I := {C : Set X // IsCompact C ∧ IsPreconnected C ∧ p ∈ C ∧ q ∈ C}
  obtain ⟨C₀, hC₀c, hC₀p, hC₀proper, hp₀, hq₀⟩ := h
  let i₀ : I := ⟨C₀, hC₀c, hC₀p, hp₀, hq₀⟩
  have : Nonempty I := ⟨i₀⟩
  let K : Set X := ⋂ i : I, i.val
  have hKclosed : IsClosed K := isClosed_iInter fun i ↦ i.property.1.isClosed
  have hp : p ∈ K := mem_iInter.mpr fun i ↦ i.property.2.2.1
  have hq : q ∈ K := mem_iInter.mpr fun i ↦ i.property.2.2.2
  have hdir : Directed (· ⊇ ·) (fun i : I ↦ i.val) := by
    intro i j
    rcases hNest i.val j.val i.property.1 i.property.2.1 j.property.1 j.property.2.1
        ⟨p, i.property.2.2.1, j.property.2.2.1⟩ with hij | hji
    · exact ⟨i, Subset.rfl, hij⟩
    · exact ⟨j, hji, Subset.rfl⟩
  have hKpc : IsPreconnected K := by
    rw [isPreconnected_iff_subset_of_fully_disjoint_closed hKclosed]
    intro A B hA hB hcov hAB
    by_contra! hn
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
    have hKV : K ⊆ U ∪ V := hcov.trans (union_subset_union hAU hBV)
    obtain ⟨i, hi⟩ := exists_subset_nhds_of_compactSpace hdir
      (fun i ↦ i.property.1.isClosed)
      (mem_nhdsSet_iff_forall.mpr fun x hx ↦ (hU.union hV).mem_nhds (hKV hx))
    obtain ⟨x, hxK, hxA⟩ := not_subset.mp hn.1
    obtain ⟨y, hyK, hyB⟩ := not_subset.mp hn.2
    obtain ⟨z, _, hzU, hzV⟩ := i.property.2.1 U V hU hV hi
      ⟨y, iInter_subset _ i hyK, hAU ((hcov hyK).resolve_right hyB)⟩
      ⟨x, iInter_subset _ i hxK, hBV ((hcov hxK).resolve_left hxA)⟩
    exact Set.disjoint_left.mp hUV hzU hzV
  refine ⟨K, hKclosed.isCompact, hKpc, ?_, hp, hq, ?_⟩
  · intro he
    exact hC₀proper (eq_univ_of_univ_subset (he ▸ (iInter_subset _ i₀ : K ⊆ i₀.val)))
  · rintro ⟨D, hDc, hDp, hDproper, hpD, hqD⟩
    let f : K → X := Subtype.val
    let i : I := ⟨f '' D, hDc.image continuous_subtypeVal, hDp.image f
      continuous_subtypeVal.continuousOn, mem_image_of_mem f hpD, mem_image_of_mem f hqD⟩
    apply hDproper
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, heq⟩ := iInter_subset (fun i : I ↦ i.val) i x.property
    exact (Subtype.val_injective heq : y = x) ▸ hy

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
