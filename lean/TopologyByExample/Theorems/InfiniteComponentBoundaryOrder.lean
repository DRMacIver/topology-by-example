/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteBranchExtensions

/-!
# `TopologyByExample.Theorems.InfiniteComponentBoundaryOrder`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DendriteFiniteBoundaries
section _Consolidated_001

/-!
# Finite-boundary neighborhoods in dendrites

A point on the initial part of the unique arc from p to y separates p from y.
Its p-side component has only that point in its boundary. Compactness extracts
finitely many such cuts to exclude the complement of a prescribed open
neighborhood. Their intersection is an open neighborhood of p with finite
boundary, contained in the prescribed neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X)

include hX in
/-- A one-point cut inside a neighborhood separates its center from any prescribed outside point. -/
theorem exists_pointBoundary_cut {p y : X} {U : Set X} (hU : IsOpen U)
    (hp : p ∈ U) (hy : y ∉ U) :
    ∃ c ∈ U, ∃ V : Set X, PointBoundary V c ∧ p ∈ V ∧ y ∉ closure V := by
  have hpy : p ≠ y := fun he ↦ hy (he ▸ hp)
  obtain ⟨f, hf⟩ := InjectivelyPathConnectedSpace.exists_injective_path p y hpy
  have hd : Dense (Ioo (0 : I) 1) := by
    apply dense_iff_exists_between.mpr
    intro a b hab
    obtain ⟨t, hat, htb⟩ := exists_between hab
    exact ⟨t, ⟨lt_of_le_of_lt a.property.1 hat, lt_of_lt_of_le htb b.property.2⟩, hat, htb⟩
  obtain ⟨t, ht, htU⟩ := hd.exists_mem_open (hU.preimage f.continuous)
    ⟨0, by simpa only [mem_preimage, f.source] using hp⟩
  have hpc : p ≠ f t := by
    intro he
    have he' := hf (f.source.trans he)
    exact (ne_of_gt ht.1) he'.symm
  let V := connectedComponentIn ({f t}ᶜ : Set X) p
  have hb : PointBoundary V (f t) := pointBoundary_puncture_component (f t) ⟨p, hpc⟩
  have hpV : p ∈ V := mem_connectedComponentIn hpc
  have hyV : y ∉ V := by
    intro hyV
    have hsub := hX.arc_subset_of_isPreconnected isPreconnected_connectedComponentIn hpV hyV f hf
    exact hb.not_mem (hsub (mem_range_self t))
  refine ⟨f t, htU, V, hb, hpV, ?_⟩
  intro hycl
  rcases hb.closure_subset hycl with he | he
  · exact hy (he ▸ htU)
  · exact hyV he

variable [CompactSpace X]

include hX in
/-- Every open neighborhood in a dendrite contains an open neighborhood with finite boundary. -/
theorem exists_finite_boundary_neighborhood (p : X) {U : Set X} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ V ⊆ U ∧ (frontier V).Finite := by
  classical
  have hcut (y : (Uᶜ : Set X)) := exists_pointBoundary_cut hX hU hp y.property
  choose c hc V hb hpV hyV using hcut
  have hcover : (Uᶜ : Set X) ⊆ ⋃ y : (Uᶜ : Set X), (closure (V y))ᶜ := by
    intro y hy
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
  obtain ⟨F, hF⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun y : (Uᶜ : Set X) ↦ (closure (V y))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcover
  let W : Set X := ⋂ y ∈ F, V y
  have hWo : IsOpen W := isOpen_biInter_finset fun y _ ↦ (hb y).isOpen
  have hpW : p ∈ W := mem_iInter₂.mpr fun y _ ↦ hpV y
  have hWU : W ⊆ U := by
    intro x hx
    by_contra hxU
    obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hF hxU)
    exact hxy (subset_closure (mem_iInter₂.mp hx y hyF))
  refine ⟨W, hWo, hpW, hWU, ?_⟩
  apply (F.finite_toSet.image c).subset
  intro x hx
  by_contra hxC
  have hxW : x ∈ W := by
    apply mem_iInter₂.mpr
    intro y hy
    have hxcl : x ∈ closure (V y) :=
      closure_minimal (fun z hz ↦ subset_closure (mem_iInter₂.mp hz y hy))
        isClosed_closure hx.1
    rcases (hb y).closure_subset hxcl with he | he
    · exact False.elim (hxC ⟨y, hy, he.symm⟩)
    · exact he
  apply hx.2
  rw [hWo.interior_eq]
  exact hxW

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.InfiniteComponentBoundaryOrder
section _Consolidated_002

/-!
# Infinite puncture components force unbounded boundary sizes

Each of finitely many chosen components forces a different boundary point
in every sufficiently small neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T1Space X]
variable [LocallyConnectedSpace X] [PreconnectedSpace X]

/-- Infinitely many puncture components rule out every uniform finite bound
on neighborhood boundaries. -/
theorem infinite_components_unbounded_boundaries (c : X)
    [Infinite (ConnectedComponents ({c}ᶜ : Set X))] (n : ℕ) :
    ∃ U : Set X, IsOpen U ∧ c ∈ U ∧
      ∀ V : Set X, IsOpen V → c ∈ V → V ⊆ U → Nonempty (Fin (n + 1) ↪ frontier V) := by
  classical
  let e := Infinite.natEmbedding (ConnectedComponents ({c}ᶜ : Set X))
  choose x hx using fun i : Fin (n + 1) ↦ ConnectedComponents.surjective_coe (e i.val)
  let U : Set X := (range (fun i ↦ (x i).val))ᶜ
  have hUo : IsOpen U := (finite_range (fun i ↦ (x i).val)).isClosed.isOpen_compl
  have hcU : c ∈ U := by
    rintro ⟨i, hi⟩
    exact (x i).property (mem_singleton_iff.mpr hi)
  refine ⟨U, hUo, hcU, ?_⟩
  intro V hVo hcV hVU
  let C (i : Fin (n + 1)) := connectedComponentIn ({c}ᶜ : Set X) (x i).val
  have hpoint (i : Fin (n + 1)) : ∃ y ∈ C i, y ∈ frontier V := by
    have hCc : IsConnected (C i) := isConnected_connectedComponentIn_iff.mpr (x i).property
    let : ConnectedSpace (C i) := isConnected_iff_connectedSpace.mp hCc
    let S : Set (C i) := (Subtype.val : C i → X) ⁻¹' V
    have hSne : S.Nonempty := by
      obtain ⟨y, hyV, hyC⟩ := mem_closure_iff.mp (puncture_mem_closure_component c (x i))
        V hVo hcV
      exact ⟨⟨y, hyC⟩, hyV⟩
    have hSproper : S ≠ univ := by
      intro he
      have hyS : (⟨(x i).val, mem_connectedComponentIn (x i).property⟩ : C i) ∈ S :=
        he.symm ▸ mem_univ _
      exact hVU hyS (mem_range_self i)
    obtain ⟨y, hy⟩ := nonempty_frontier_iff.mpr ⟨hSne, hSproper⟩
    exact ⟨y.val, y.property, continuous_subtypeVal.frontier_preimage_subset V hy⟩
  choose y hyC hyV using hpoint
  have hyc (i : Fin (n + 1)) : y i ∈ ({c}ᶜ : Set X) :=
    connectedComponentIn_subset ({c}ᶜ : Set X) (x i).val (hyC i)
  have hcomp (i : Fin (n + 1)) : ConnectedComponents.mk ⟨y i, hyc i⟩ = e i.val := by
    have hi := hyC i
    change y i ∈ connectedComponentIn ({c}ᶜ : Set X) (x i).val at hi
    rw [connectedComponentIn_eq_image (x i).property] at hi
    obtain ⟨z, hz, hzy⟩ := hi
    have he : (⟨y i, hyc i⟩ : ({c}ᶜ : Set X)) = z := Subtype.ext hzy.symm
    rw [he]
    exact (ConnectedComponents.coe_eq_coe'.mpr hz).trans (hx i)
  refine ⟨⟨fun i ↦ ⟨y i, hyV i⟩, ?_⟩⟩
  intro i j he
  apply Fin.ext
  apply e.injective
  rw [← hcomp i, ← hcomp j]
  have heval : y i = y j := congrArg (fun z : frontier V ↦ z.val) he
  exact congrArg ConnectedComponents.mk (Subtype.ext heval)

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_002
