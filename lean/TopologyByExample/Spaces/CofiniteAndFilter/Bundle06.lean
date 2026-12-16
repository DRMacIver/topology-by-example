/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle02

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle06`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CofiniteTrace
section _Consolidated_001

/-!
# A cofinite trace on a rigid continuum

There is an arc connected rigid space that is not well-filtered.

Let `D` be a regular `T₁` space and `A ⊆ D` an infinite set all of whose subsets are closed.
Coarsen the topology of `D`: an open set of `D` stays open when, if it meets `A`, it contains
all but finitely many points of `A`.

* The new topology is coarser, so injective paths of `D` remain injective paths. It is `T₁`, and
  `A` carries the cofinite topology: the sets `A \ F`, `F` finite, are compact with empty
  intersection, so the space is not well-filtered.
* Points of `A` cannot be separated from each other, while a point outside `A` is separated from
  any other point by an open set of `D` missing `A` and the complement of its closure. So a
  homeomorphism `h` preserves `A`.
* `h` is continuous for the topology of `D`. Off `A` the two topologies have the same
  neighbourhoods. Let an ultrafilter converge to `x` in `D` while its image avoids a neighbourhood
  `B` of `h x ∈ A`. Then `B ∪ W` is a neighbourhood of `h x` for every open `W` meeting `A`, so
  the image contains every such `W`. Pulling back by `h`, the ultrafilter contains every open set
  meeting `A` in a cofinite set, including the complement of a closed neighbourhood of `x` that
  meets `A` only in `x`.

With `D` the rigid dendrite minus its root and `A` the range of a sequence escaping a compact
exhaustion, `h` is a homeomorphism of `D`, hence the identity.

The declarations are in the namespace `TopologyByExample.CofiniteTrace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample

namespace TopologyByExample.CofiniteTrace

variable {D : Type} [TopologicalSpace D]

/-- `D` with open sets meeting `A` required to contain all but finitely many points of `A`. -/
def Traced (_A : Set D) : Type := D

variable (A : Set D)

/-- The identity from `D`. -/
def ofD (x : D) : Traced A := x

/-- The identity to `D`. -/
def toD (x : Traced A) : D := x

/-- Open sets of `D` that contain all but finitely many points of `A` if they meet `A`. -/
instance : TopologicalSpace (Traced A) where
  IsOpen U := IsOpen (ofD A ⁻¹' U) ∧ ((ofD A ⁻¹' U ∩ A).Nonempty → (A \ ofD A ⁻¹' U).Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun ⟨x, hx, hxA⟩ ↦ by
    rw [preimage_inter, sdiff_inter]
    exact (hU.2 ⟨x, hx.1, hxA⟩).union (hV.2 ⟨x, hx.2, hxA⟩)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨x, hx, hxA⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hxU⟩ := hx
      exact ((hS U hU).2 ⟨x, hxU, hxA⟩).subset
        (sdiff_subset_sdiff_right (preimage_mono (subset_sUnion_of_mem hU)))

variable {A}

/-- The open sets of the traced topology. -/
theorem isOpen_iff {U : Set (Traced A)} : IsOpen U ↔ IsOpen (ofD A ⁻¹' U) ∧
    ((ofD A ⁻¹' U ∩ A).Nonempty → (A \ ofD A ⁻¹' U).Finite) :=
  Iff.rfl

/-- Building an open set of the traced topology. -/
theorem isOpen_mk {U : Set D} (hU : IsOpen U) (h : (U ∩ A).Nonempty → (A \ U).Finite) :
    IsOpen (toD A ⁻¹' U) :=
  ⟨hU, h⟩

/-- The traced topology is coarser. -/
theorem continuous_ofD : Continuous (ofD A) :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1

/-- The traced space is `T₁`. -/
theorem t1Space [T1Space D] : T1Space (Traced A) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine isOpen_mk (A := A) (U := {toD A x}ᶜ) isOpen_compl_singleton fun _ ↦ ?_
  exact (finite_singleton (toD A x)).subset fun y hy ↦ not_not.1 hy.2

/-- Injective paths of `D` remain injective paths. -/
theorem injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace D] :
    InjectivelyPathConnectedSpace (Traced A) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path (toD A x) (toD A y) hxy
  exact ⟨γ.map continuous_ofD, fun s t hst ↦ hγ hst⟩

/-- Embedded arcs of a Hausdorff space `D` remain embedded arcs when every subset of `A` is
closed in `D`, because any compact arc meets `A` in only finitely many points. -/
theorem arcConnectedSpace [T2Space D] [ArcConnectedSpace D] (hcl : ∀ S ⊆ A, IsClosed S) :
    ArcConnectedSpace (Traced A) := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := ArcConnectedSpace.exists_arc (toD A x) (toD A y) hxy
  have hKc : IsClosed (range γ) := (isCompact_range γ.continuous).isClosed
  have hKA_compact : IsCompact (range γ ∩ A) :=
    (isCompact_range γ.continuous).inter_right (hcl A Subset.rfl)
  have hKA_fin : (range γ ∩ A).Finite := by
    have hcover : range γ ∩ A ⊆ ⋃ z : (range γ ∩ A : Set D), ((range γ ∩ A) \ {z.val})ᶜ := by
      intro z hz
      exact mem_iUnion.2 ⟨⟨z, hz⟩, fun h ↦ h.2 rfl⟩
    obtain ⟨t, ht⟩ := hKA_compact.elim_finite_subcover
      (fun z : (range γ ∩ A : Set D) ↦ ((range γ ∩ A) \ {z.val})ᶜ)
      (fun z ↦ (hcl _ (sdiff_subset.trans inter_subset_right)).isOpen_compl) hcover
    refine (t.finite_toSet.image Subtype.val).subset fun z hz ↦ ?_
    obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.1 (ht hz)
    have hzw_eq : z = w.val := by
      by_contra hne
      exact hzw ⟨hz, hne⟩
    exact ⟨w, hw, hzw_eq.symm⟩
  refine ⟨γ.map continuous_ofD, Topology.IsEmbedding.mk ⟨?_⟩ fun s t hst ↦ hγ.injective hst⟩
  refine TopologicalSpace.ext_iff.2 fun U ↦ ?_
  rw [isOpen_induced_iff]
  refine ⟨fun hU ↦ ?_, fun ⟨V, hV, hVU⟩ ↦ hVU ▸ hV.preimage (continuous_ofD.comp γ.continuous)⟩
  obtain ⟨W, hW, rfl⟩ := hγ.isInducing.isOpen_iff.1 hU
  refine ⟨toD A ⁻¹' (W ∪ (range γ)ᶜ),
    isOpen_mk (hW.union hKc.isOpen_compl) (fun _ ↦ hKA_fin.subset fun z hz ↦ ?_), ?_⟩
  · refine ⟨?_, hz.1⟩
    by_contra hzK
    exact hz.2 (Or.inr hzK)
  · ext t
    simp only [mem_preimage, mem_union, mem_compl_iff]
    exact ⟨fun h ↦ h.resolve_right (not_not.2 (mem_range_self t)), Or.inl⟩

/-- Subsets of `A` are compact in the traced topology. -/
theorem isCompact_of_subset {S : Set (Traced A)} (hS : ∀ x ∈ S, toD A x ∈ A) : IsCompact S := by
  classical
  refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
  rcases S.eq_empty_or_nonempty with rfl | ⟨s, hs⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hsU hs)
  have hfin := (hUo i₀).2 ⟨s, hi₀, hS s hs⟩
  have hrest : ∀ y ∈ A \ ofD A ⁻¹' U i₀, ∃ i, ofD A y ∈ U i ∨ ofD A y ∉ S := fun y _ ↦ by
    by_cases hy : ofD A y ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU hy)
      exact ⟨i, Or.inl hi⟩
    · exact ⟨i₀, Or.inr hy⟩
  choose f hf using hrest
  refine ⟨insert i₀ (hfin.toFinset.attach.image fun y ↦ f y.val (hfin.mem_toFinset.1 y.property)),
    fun x hx ↦ ?_⟩
  by_cases hx₀ : x ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx₀⟩
  · have hxA : toD A x ∈ A \ ofD A ⁻¹' U i₀ := ⟨hS x hx, hx₀⟩
    refine mem_iUnion₂.2 ⟨f _ hxA, Finset.mem_insert_of_mem (Finset.mem_image.2
      ⟨⟨toD A x, hfin.mem_toFinset.2 hxA⟩, Finset.mem_attach _ _, rfl⟩), ?_⟩
    exact (hf _ hxA).resolve_right (not_not.2 hx)

/-- The traced space is not well-filtered. -/
theorem not_wellFilteredSpace [T1Space D] (hA : A.Infinite) : ¬WellFilteredSpace (Traced A) := by
  intro hwf
  have : T1Space (Traced A) := t1Space
  have hsat : ∀ S : Set (Traced A), IsSaturated S := fun S ↦
    Subset.antisymm (fun y hy ↦ by
      by_contra hyS
      exact (mem_sInter.1 hy {y}ᶜ ⟨isOpen_compl_singleton,
        fun z hz h ↦ hyS (mem_singleton_iff.1 h ▸ hz)⟩) rfl) (subset_saturation S)
  let 𝒦 : Set (Set (Traced A)) := {S | ∃ F : Set D, F.Finite ∧ S = toD A ⁻¹' (A \ F)}
  have hne : 𝒦.Nonempty := ⟨_, ∅, finite_empty, rfl⟩
  have hdir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨F₁, hF₁, rfl⟩ _ ⟨F₂, hF₂, rfl⟩
    refine ⟨_, ⟨F₁ ∪ F₂, hF₁.union hF₂, rfl⟩, ?_, ?_⟩
    · exact fun x hx ↦ ⟨hx.1, fun h ↦ hx.2 (Or.inl h)⟩
    · exact fun x hx ↦ ⟨hx.1, fun h ↦ hx.2 (Or.inr h)⟩
  obtain ⟨K, ⟨F, hF, rfl⟩, hK⟩ := hwf.exists_subset_of_sInter_subset 𝒦 hne hdir
    (fun K hK ↦ by
      obtain ⟨F, -, rfl⟩ := hK
      exact ⟨isCompact_of_subset fun x hx ↦ hx.1, hsat _⟩) ∅ isOpen_empty
    (fun x hx ↦ (mem_sInter.1 hx _ ⟨{toD A x}, finite_singleton _, rfl⟩).2 rfl)
  obtain ⟨a, haA, haF⟩ := (hA.sdiff hF).nonempty
  exact hK (show ofD A a ∈ toD A ⁻¹' (A \ F) from ⟨haA, haF⟩)

/-- Two points can be separated by disjoint open sets. -/
def Sep {Y : Type} [TopologicalSpace Y] (x y : Y) : Prop :=
  ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V

/-- Separation is preserved by homeomorphisms. -/
theorem sep_map {Y : Type} [TopologicalSpace Y] (h : Y ≃ₜ Y) {x y : Y} (hs : Sep x y) :
    Sep (h x) (h y) := by
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := hs
  exact ⟨h '' U, h '' V, h.isOpenMap _ hU, h.isOpenMap _ hV, mem_image_of_mem _ hx,
    mem_image_of_mem _ hy, (disjoint_image_iff h.injective).2 hd⟩

/-- Points of `A` cannot be separated. -/
theorem not_sep (hA : A.Infinite) {x y : Traced A} (hx : toD A x ∈ A) (hy : toD A y ∈ A) :
    ¬Sep x y := by
  rintro ⟨U, V, hU, hV, hxU, hyV, hd⟩
  have hfU := hU.2 ⟨x, hxU, hx⟩
  have hfV := hV.2 ⟨y, hyV, hy⟩
  obtain ⟨a, haA, ha⟩ := (hA.sdiff (hfU.union hfV)).nonempty
  exact Set.disjoint_left.1 hd (by_contra fun h ↦ ha (Or.inl ⟨haA, h⟩))
    (by_contra fun h ↦ ha (Or.inr ⟨haA, h⟩))

/-- A point outside `A` is separated from every other point. -/
theorem sep_of_notMem [T1Space D] [RegularSpace D] (hAc : IsClosed A) {x y : Traced A}
    (hx : toD A x ∉ A) (hxy : x ≠ y) : Sep x y := by
  have hs : (A ∪ {toD A y})ᶜ ∈ 𝓝 (toD A x) :=
    (hAc.union isClosed_singleton).isOpen_compl.mem_nhds fun h ↦
      h.elim hx fun h' ↦ hxy (mem_singleton_iff.1 h')
  obtain ⟨N, hN, hNc, hNs⟩ := exists_mem_nhds_isClosed_subset hs
  refine ⟨toD A ⁻¹' interior N, toD A ⁻¹' Nᶜ, isOpen_mk isOpen_interior fun ⟨z, hz, hzA⟩ ↦
    (hNs (interior_subset hz) (Or.inl hzA)).elim, isOpen_mk hNc.isOpen_compl fun _ ↦ ?_,
    (mem_interior_iff_mem_nhds.2 hN : toD A x ∈ interior N), fun h ↦ hNs h (Or.inr rfl), ?_⟩
  · exact finite_empty.subset fun z hz ↦ hz.2 fun hzN ↦ hNs hzN (Or.inl hz.1)
  · exact Set.disjoint_left.2 fun z hz hz' ↦ hz' (interior_subset hz)

/-- A point lies in `A` exactly when it cannot be separated from some other point. -/
theorem mem_iff [T1Space D] [RegularSpace D] (hA : A.Infinite) (hAc : IsClosed A)
    (x : Traced A) : toD A x ∈ A ↔ ∃ y, y ≠ x ∧ ¬Sep x y := by
  refine ⟨fun hx ↦ ?_, fun ⟨y, hyx, hs⟩ ↦ by_contra fun hx ↦ hs (sep_of_notMem hAc hx hyx.symm)⟩
  obtain ⟨a, haA, hax⟩ := (hA.sdiff (finite_singleton (toD A x))).nonempty
  exact ⟨ofD A a, fun h ↦ hax (mem_singleton_iff.2 h), not_sep hA hx haA⟩

/-- Homeomorphisms preserve `A`. -/
theorem mapsTo [T1Space D] [RegularSpace D] (hA : A.Infinite) (hAc : IsClosed A)
    (h : Traced A ≃ₜ Traced A) {x : Traced A} (hx : toD A x ∈ A) : toD A (h x) ∈ A := by
  obtain ⟨y, hyx, hs⟩ := (mem_iff hA hAc x).1 hx
  refine (mem_iff hA hAc (h x)).2 ⟨h y, fun he ↦ hyx (h.injective he), fun hs' ↦ hs ?_⟩
  simpa using sep_map h.symm hs'

/-- Homeomorphisms are continuous for the original topology. -/
theorem continuous_conj [T1Space D] [RegularSpace D] (hA : A.Infinite)
    (hcl : ∀ S ⊆ A, IsClosed S) (h : Traced A ≃ₜ Traced A) :
    Continuous (fun x : D ↦ toD A (h (ofD A x))) := by
  set g : D → D := fun x ↦ toD A (h (ofD A x))
  have hAc : IsClosed A := hcl A subset_rfl
  have hhc : Continuous (fun x : D ↦ h (ofD A x)) := h.continuous.comp continuous_ofD
  refine continuous_iff_ultrafilter.2 fun x 𝒰 h𝒰 ↦ ?_
  have hτ : Tendsto (fun x : D ↦ h (ofD A x)) 𝒰 (𝓝 (h (ofD A x))) :=
    (hhc.tendsto x).mono_left h𝒰
  intro B hB
  by_contra hBn
  have hBc : (g ⁻¹' B)ᶜ ∈ 𝒰 := Ultrafilter.compl_mem_iff_notMem.2 hBn
  obtain ⟨B', hB'B, hB'o, hxB'⟩ := mem_nhds_iff.1 hB
  by_cases hgx : g x ∈ A
  · have hW : ∀ W : Set D, IsOpen W → (W ∩ A).Nonempty → (A \ W).Finite → g ⁻¹' W ∈ 𝒰 := by
      intro W hWo hWA hWf
      have hO : IsOpen (toD A ⁻¹' (B' ∪ W)) := isOpen_mk (hB'o.union hWo) fun _ ↦
        hWf.subset (sdiff_subset_sdiff_right subset_union_right)
      have hmem : g ⁻¹' (B' ∪ W) ∈ 𝒰 := hτ (hO.mem_nhds (Or.inl hxB'))
      refine mem_of_superset (inter_mem hmem hBc) fun y hy ↦ ?_
      exact hy.1.resolve_left fun h' ↦ hy.2 (hB'B h')
    have hxA : x ∈ A := by
      have := mapsTo hA hAc h.symm (x := h (ofD A x)) hgx
      rwa [Homeomorph.symm_apply_apply] at this
    have hsx : (A \ {x})ᶜ ∈ 𝓝 x :=
      (hcl _ sdiff_subset).isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl
    obtain ⟨N, hN, hNc, hNs⟩ := exists_mem_nhds_isClosed_subset hsx
    obtain ⟨a, haA, hax⟩ := (hA.sdiff (finite_singleton x)).nonempty
    have haN : a ∉ N := fun h' ↦ hNs h' ⟨haA, hax⟩
    have hgi : Function.Injective g := fun u v huv ↦ h.injective huv
    have himg : IsOpen (g '' Nᶜ) := by
      have := h.isOpenMap _ (isOpen_mk (A := A) hNc.isOpen_compl fun _ ↦
        (finite_singleton x).subset fun y hy ↦ by
          by_contra hyx
          exact hy.2 fun hyN ↦ hNs hyN ⟨hy.1, hyx⟩)
      have heq : ofD A ⁻¹' (h '' (toD A ⁻¹' Nᶜ)) = g '' Nᶜ := rfl
      exact heq ▸ (isOpen_iff.1 this).1
    have hgaA : g a ∈ A := mapsTo hA hAc h haA
    have hfin : (A \ g '' Nᶜ).Finite := by
      have hO : IsOpen (h '' (toD A ⁻¹' Nᶜ)) := h.isOpenMap _ (isOpen_mk (A := A)
        hNc.isOpen_compl fun _ ↦ (finite_singleton x).subset fun y hy ↦ by
          by_contra hyx
          exact hy.2 fun hyN ↦ hNs hyN ⟨hy.1, hyx⟩)
      have heq : ofD A ⁻¹' (h '' (toD A ⁻¹' Nᶜ)) = g '' Nᶜ := rfl
      have := (isOpen_iff.1 hO).2 (by rw [heq]; exact ⟨g a, ⟨a, haN, rfl⟩, hgaA⟩)
      rwa [heq] at this
    have hmem := hW _ himg ⟨g a, ⟨a, haN, rfl⟩, hgaA⟩ hfin
    rw [preimage_image_eq _ hgi] at hmem
    exact Ultrafilter.empty_notMem (f := 𝒰) (by
      have := inter_mem hmem (h𝒰 hN)
      rwa [compl_inter_self] at this)
  · have hO : IsOpen (toD A ⁻¹' (B' \ A)) := isOpen_mk (hB'o.sdiff hAc) fun ⟨_, hz1, hz2⟩ ↦
      (hz1.2 hz2).elim
    have hmem : g ⁻¹' (B' \ A) ∈ 𝒰 := hτ (hO.mem_nhds ⟨hxB', hgx⟩)
    exact Ultrafilter.empty_notMem (f := 𝒰) (by
      have := inter_mem hmem hBc
      rwa [show g ⁻¹' (B' \ A) ∩ (g ⁻¹' B)ᶜ = ∅ from
        eq_empty_of_forall_notMem fun y hy ↦ hy.2 (hB'B hy.1.1)] at this)

/-- The traced space over a rigid space is rigid. -/
theorem rigidSpace [T1Space D] [RegularSpace D] [RigidSpace D] (hA : A.Infinite)
    (hcl : ∀ S ⊆ A, IsClosed S) : RigidSpace (Traced A) := by
  refine ⟨fun h ↦ ?_⟩
  let e : D ≃ₜ D :=
    { toFun := fun x ↦ toD A (h (ofD A x))
      invFun := fun x ↦ toD A (h.symm (ofD A x))
      left_inv := fun x ↦ h.symm_apply_apply (ofD A x)
      right_inv := fun x ↦ h.apply_symm_apply (ofD A x)
      continuous_toFun := continuous_conj hA hcl h
      continuous_invFun := continuous_conj hA hcl h.symm }
  have he := RigidSpace.out e
  ext x : 1
  exact DFunLike.congr_fun he (toD A x)

end TopologyByExample.CofiniteTrace

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DeletedTychonoffCorkscrew
section _Consolidated_002

/-!
# The deleted Tychonoff corkscrew

Removing the lower ideal point leaves all the integer levels and the upper ideal
point. Ordinary points have compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace OnePoint Cardinal
namespace TopologyByExample.DeletedTychonoffCorkscrew
open DoubleJones DeletedTychonoffPlank
open TychonoffCorkscrew (gluing)

/-- The open complement of the lower end of the Tychonoff corkscrew. -/
abbrev Space := ↥({(DoubleJones.Space.neg : TychonoffCorkscrew.Space)}ᶜ : Set _)

/-- The upper ideal end. -/
def pos : Space := ⟨.pos, by simp⟩

/-- Inclusion of an integer level. -/
noncomputable def chart (n : ℤ) (y : DeletedTychonoffPlank) : Space :=
  ⟨gluing.chart n y, by simp [DoubleJones.Data.chart]⟩

instance : Nontrivial Space :=
  ⟨⟨pos, chart 0 (mkCoe ⊥ (0 : ℕ)), fun h ↦ by cases congrArg Subtype.val h⟩⟩

/-- Each quadrant remains a closed copy of the deleted plank. -/
theorem closedEmbedding_chart (n : ℤ) : IsClosedEmbedding (chart n) :=
  IsClosedEmbedding.of_comp (g := ((↑) : Space → TychonoffCorkscrew.Space)) .subtypeVal
    (gluing.closedEmbedding_chart n)

private theorem openEmbedding_val : IsOpenEmbedding ((↑) : Space → TychonoffCorkscrew.Space) :=
  isOpen_compl_singleton.isOpenEmbedding_subtypeVal

/-- The bottom edge without its endpoint is an open copy of the countable ordinals. -/
theorem openEmbedding_ordinals : IsOpenEmbedding (chart 0 ∘ fun a ↦ mkCoe a (0 : ℕ)) :=
  IsOpenEmbedding.of_comp _ openEmbedding_val TychonoffCorkscrew.openEmbedding_ordinals

/-- Open sets are detected by their traces on all quadrants and the full upper tails. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    (∀ n, IsOpen (chart n ⁻¹' U)) ∧ (pos ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, chart n y ∈ U) := by
  rw [openEmbedding_val.isOpen_iff_image_isOpen, gluing.isOpen_iff]
  have hm (x : Space) : x.val ∈ Subtype.val '' U ↔ x ∈ U := Subtype.val_injective.mem_set_image
  have hn : (DoubleJones.Space.neg : TychonoffCorkscrew.Space) ∉ Subtype.val '' U := by
    rintro ⟨x, _, he⟩
    exact x.property he
  have he (n : ℤ) : gluing.chart n ⁻¹' Subtype.val '' U = chart n ⁻¹' U :=
    Set.ext fun y ↦ hm (chart n y)
  simp only [hn, false_implies, true_and, he]
  exact and_congr_right fun _ ↦ by
    simp_rw [← hm pos, ← hm (chart _ _)]
    rfl

/-- The deleted corkscrew is scattered. -/
theorem scatteredSpace : ScatteredSpace Space := by
  let _ := TychonoffCorkscrew.scatteredSpace
  exact ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- The surviving closed plank obstructs first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  intro _
  let _ := (closedEmbedding_chart 0).isInducing.firstCountableTopology
  exact DeletedTychonoffPlank.not_sequentialSpace inferInstance

/-- The surviving closed plank obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  DeletedTychonoffPlank.not_countablyParacompactSpace
    (closedEmbedding_chart 0).countablyParacompactSpace

/-- The surviving closed plank obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  DeletedTychonoffPlank.not_metacompactSpace (closedEmbedding_chart 0).metacompactSpace

/-- The open ordinal subspace obstructs the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_isOpenEmbedding openEmbedding_ordinals
    OmegaOne.not_countableChainCondition

/-- The deleted corkscrew has cardinality aleph one. -/
theorem cardinality : #Space = aleph 1 := by
  apply le_antisymm
  · exact (mk_le_of_injective (f := ((↑) : Space → TychonoffCorkscrew.Space))
      Subtype.val_injective).trans TychonoffCorkscrew.cardinality.le
  · rw [← OrdinalCardinalities.deletedTychonoff]
    exact mk_le_of_injective (closedEmbedding_chart 0).injective

/-- Every ordinary point of the full corkscrew has a compact neighbourhood. -/
theorem exists_compact_mem_nhds_chart (n : ℤ) (y : DeletedTychonoffPlank) :
    ∃ K : Set TychonoffCorkscrew.Space, IsCompact K ∧ K ∈ 𝓝 (gluing.chart n y) := by
  obtain ⟨C, hc, hy⟩ := exists_compact_mem_nhds y
  let I := Finset.Icc (n-1) (n+1)
  let O := ⋃ m ∈ I, Raw.layer m '' interior C
  have ho : IsOpen O := isOpen_biUnion fun m _ ↦ Raw.isOpenMap_layer m _ isOpen_interior
  have hf : gluing.chart n y ∈ kernImage gluing.quotient O := by
    rintro (_ | _ | ⟨m,z⟩) hh <;> try contradiction
    obtain ⟨hs, rfl⟩ := DoubleJones.Space.point.inj hh
    exact mem_iUnion₂.mpr ⟨m, Finset.mem_Icc.mpr (gluing.nearby hs.symm),
      mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hy)⟩
  refine ⟨⋃ m ∈ I, gluing.chart m '' C, I.isCompact_biUnion (fun m _ ↦
    hc.image (gluing.continuous_chart m)), mem_of_superset
      ((isClosedMap_iff_kernImage.mp gluing.isClosedMap ho).mem_nhds hf) ?_⟩
  intro x hx
  obtain ⟨z, rfl⟩ := gluing.surjective_quotient x
  obtain ⟨m, hm, u, hu, rfl⟩ := mem_iUnion₂.mp (hx (show gluing.quotient z = _ from rfl))
  exact mem_iUnion₂.mpr ⟨m, hm, mem_image_of_mem _ (interior_subset hu)⟩

private theorem clopen_at_chart (n : ℤ) (y : DeletedTychonoffPlank)
    (z : TychonoffCorkscrew.Space) (hne : gluing.chart n y ≠ z) :
    ∃ V : Set TychonoffCorkscrew.Space, IsClopen V ∧ gluing.chart n y ∈ V ∧ z ∉ V := by
  let x := gluing.chart n y
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds_chart n y
  let _ := TychonoffCorkscrew.scatteredSpace
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let O := interior K ∩ {z}ᶜ
  have hO : IsOpen O := isOpen_interior.inter isOpen_compl_singleton
  have hxO : x ∈ O := ⟨mem_interior_iff_mem_nhds.mpr hx, hne⟩
  let xK : K := ⟨x, interior_subset hxO.1⟩
  obtain ⟨V, hV, hxV, hVO⟩ := exists_isClopen_mem_of_isOpen
    (hO.preimage (continuous_subtypeVal (p := (· ∈ K)))) (show xK ∈ _ from hxO)
  let A := ((↑) : K → TychonoffCorkscrew.Space) '' V
  have hAc : IsClosed A := hK.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ hV.1
  obtain ⟨W, hW, heW⟩ := isOpen_induced_iff.mp hV.2
  have heA : A = W ∩ O := by
    ext p
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨(show u ∈ Subtype.val ⁻¹' W from heW.symm ▸ hu), hVO hu⟩
    · rintro ⟨hp, hpo⟩
      exact ⟨⟨p, interior_subset hpo.1⟩,
        heW ▸ (show (⟨p, interior_subset hpo.1⟩ : K) ∈ Subtype.val ⁻¹' W from hp), rfl⟩
  refine ⟨A, ⟨hAc, heA ▸ hW.inter hO⟩, ⟨xK, hxV, rfl⟩, ?_⟩
  rw [heA]
  exact fun hh ↦ hh.2.2 rfl

/-- Clopen sets distinguish any two points after deletion of the lower end. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  have hfinite (x z : Space) (hxp : x ≠ pos) (hxz : x ≠ z) :
      ∃ V : Set Space, IsClopen V ∧ x ∈ V ∧ z ∉ V := by
    obtain ⟨w, hw⟩ := gluing.surjective_quotient x.val
    cases w with
    | neg => exact (x.property hw.symm).elim
    | pos => exact (hxp (Subtype.ext hw.symm)).elim
    | layer n y =>
      obtain ⟨A, hA, hx, hz⟩ := clopen_at_chart n y z.val
        (fun hh ↦ hxz (Subtype.ext (hw.symm.trans hh)))
      exact ⟨Subtype.val ⁻¹' A, hA.preimage continuous_subtypeVal,
        (show x.val ∈ A from hw ▸ hx), hz⟩
  intro x z h
  by_cases hxp : x = pos
  · obtain ⟨V, hV, hz, hx⟩ := hfinite z x (hxp ▸ h.symm) h.symm
    exact ⟨Vᶜ, hV.compl, hx, fun hv ↦ hv hz⟩
  · exact hfinite x z hxp h

/-- A separating function on the surviving end and a closed neighbourhood of
the deleted end would extend continuously to both ends. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace Space := by
  classical
  intro h
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := t2_separation
    (show (DoubleJones.Space.neg : TychonoffCorkscrew.Space) ≠ .pos by intro h; cases h)
  obtain ⟨f, hf, hfp, hfo⟩ := h.completely_regular_isOpen pos
    (Subtype.val ⁻¹' V) (hv.preimage continuous_subtypeVal) hV
  let F (x : TychonoffCorkscrew.Space) : unitInterval :=
    if h : x ≠ .neg then f ⟨x, h⟩ else 1
  have hF (x : Space) : F x.val = f x := by
    simp [F, (show x.val ≠ .neg from x.property)]
  have hFU : EqOn F 1 U := by
    intro x hx
    by_cases hn : x = .neg
    · simp [F, hn]
    · exact (hF ⟨x, hn⟩).trans (hfo (show x ∉ V from disjoint_left.mp hd hx))
  have hFD : ContinuousOn F ({DoubleJones.Space.neg}ᶜ : Set TychonoffCorkscrew.Space) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr (fun x ↦ (hF x).symm)
  have hFc : Continuous F := continuous_iff_continuousAt.mpr fun x ↦ by
    by_cases hx : x = .neg
    · exact ((continuousOn_congr hFU).mpr continuousOn_const).continuousAt (hu.mem_nhds (hx ▸ hU))
    · exact hFD.continuousAt (isOpen_compl_singleton.mem_nhds hx)
  have eq := TychonoffCorkscrew.ideal_values_eq hFc
  rw [show F .neg = 1 by simp [F], show F .pos = 0 from (hF pos).trans hfp] at eq
  exact one_ne_zero eq

/-- A clopen isolated point in each negative quadrant supports an unbounded
continuous real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Space := by
  classical
  let p := mkCoe (⊥ : OmegaOne) (0 : ℕ)
  have hpo : IsOpen ({p} : Set DeletedTychonoffPlank) := by
    simpa only [image_singleton, p] using isOpenEmbedding_mkCoe_zero.isOpenMap _
      (SuccOrder.isOpen_singleton_bot (α := OmegaOne))
  have hslot (n : ℤ) : gluing.slot n p = n := by
    simp [DoubleJones.Data.slot, gluing, p, mkCoe]
  let f (x : Space) : ℝ := match x.val with
    | .point k y => if y = p then max (-(k : ℝ)) 0 else 0
    | _ => 0
  have hchart (n : ℤ) (y : DeletedTychonoffPlank) :
      f (chart n y) = if y = p then max (-(n : ℝ)) 0 else 0 := by
    change (if y = p then max (-(gluing.slot n y : ℝ)) 0 else 0) = _
    split_ifs with h
    · simp [h, hslot]
    · rfl
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro A hA
    apply isOpen_iff.mpr
    constructor
    · intro n
      have hc : Continuous (({p} : Set DeletedTychonoffPlank).piecewise
          (fun _ ↦ max (-(n : ℝ)) 0) (fun _ ↦ 0)) :=
        Continuous.piecewise
          (by simp [(show IsClopen {p} from ⟨isClosed_singleton, hpo⟩).frontier_eq])
          continuous_const continuous_const
      exact hA.preimage (hc.congr (fun y ↦ (hchart n y).symm))
    · intro hpos
      refine ⟨0, fun n hn y ↦ ?_⟩
      change f (chart n y) ∈ A
      have hnon : -(n : ℝ) ≤ 0 := neg_nonpos.mpr (by exact_mod_cast hn)
      simpa only [hchart, max_eq_right hnon, ite_self] using (show (0 : ℝ) ∈ A from hpos)
  intro h
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨m : ℕ, hm⟩ := exists_nat_gt M
  have hb := hM (mem_range_self (chart (-(m : ℤ)) p))
  change f (chart (-(m : ℤ)) p) ≤ M at hb
  simp [hchart] at hb
  linarith

/-- The closed upper tails exhaust the deleted corkscrew. Each is a closed
subspace of the countably metacompact two-ended space. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let B (k : ℕ) := gluing.quotient '' Raw.upper (-(k : ℤ))
  have hB k : IsClosed (B k) := gluing.isClosedMap _ (Raw.isClopen_upper _).1
  have hBn k : (DoubleJones.Space.neg : TychonoffCorkscrew.Space) ∉ B k := by
    rintro ⟨(_ | _ | ⟨_, _⟩), h, he⟩ <;> contradiction
  let C (k : ℕ) := ((↑) : Space → TychonoffCorkscrew.Space) ⁻¹' B k
  apply countablyMetacompactSpace_of_countable_closed_cover C (fun k ↦
    (hB k).preimage continuous_subtypeVal)
  · apply eq_univ_of_forall
    intro x
    obtain ⟨w, hw⟩ := gluing.surjective_quotient x.val
    cases w with
    | neg => exact (x.property hw.symm).elim
    | pos => exact mem_iUnion.mpr ⟨0, Raw.pos, trivial, hw⟩
    | layer n y => exact mem_iUnion.mpr ⟨n.natAbs, Raw.layer n y,
        (show -((n.natAbs : ℕ) : ℤ) ≤ n by omega), hw⟩
  · intro k
    let inclusion := ((↑) : Space → TychonoffCorkscrew.Space) ∘ ((↑) : C k → Space)
    have hr : range inclusion = B k := by
      ext x
      constructor
      · rintro ⟨u, rfl⟩
        exact u.property
      · intro hx
        exact ⟨⟨⟨x, fun he ↦ hBn k (he ▸ hx)⟩, hx⟩, rfl⟩
    have he : IsClosedEmbedding inclusion :=
      ⟨IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal, hr ▸ hB k⟩
    let _ := TychonoffCorkscrew.countablyMetacompactSpace
    exact he.countablyMetacompactSpace

end TopologyByExample.DeletedTychonoffCorkscrew

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DoubleUltrafilter
section _Consolidated_003

/-!
# Splitting a free ultrafilter in the Stone–Čech compactification of the naturals

The result is a compact locally compact T₁ space. Its two sheets are compact open sets
with noncompact intersection, yet every convergent sequence is eventually equal to its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Splitting a point of a sequentially discrete T₁ space preserves sequential discreteness. -/
theorem WithOrigins.sequentiallyDiscreteSpace {X I : Type*} [TopologicalSpace X] [T1Space X]
    [SequentiallyDiscreteSpace X] {p : X} : SequentiallyDiscreteSpace (WithOrigins X p I) where
  eventually_eq_of_tendsto u a ha := by
    obtain ⟨x, i, rfl⟩ := exists_mk a
    have ht : Tendsto (proj ∘ u) atTop (𝓝 x) := (continuous_proj.tendsto _).comp ha
    filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht,
      ha.eventually ((isOpen_range_chart i).mem_nhds ⟨x, rfl⟩)] with n hn hi
    obtain ⟨y, hy⟩ := hi
    simp only [Function.comp_apply, ← hy, chart_apply, proj_mk] at hn ⊢
    rw [hn]

namespace DoubleUltrafilter

/-- A fixed ultrafilter extending the cofinite filter. -/
noncomputable def point : Ultrafilter ℕ := Ultrafilter.of cofinite

/-- The chosen point is not principal. -/
theorem point_notMem_range_pure : point ∉ range (pure : ℕ → Ultrafilter ℕ) := by
  rintro ⟨n, hn⟩
  have h : ({n}ᶜ : Set ℕ) ∈ point :=
    Ultrafilter.of_le cofinite (finite_singleton n).compl_mem_cofinite
  rw [← hn] at h
  simp at h

/-- The space formed by doubling the chosen point of the ultrafilter space. -/
abbrev Space := WithOrigins (Ultrafilter ℕ) point Bool

/-- Points are closed on both sheets. -/
theorem t1Space : T1Space Space := inferInstance

/-- The two compact sheets cover the space. -/
theorem compactSpace : CompactSpace Space := WithOrigins.compactSpace

/-- Each point lies on an open, locally compact sheet. -/
theorem locallyCompactSpace : LocallyCompactSpace Space := inferInstance

/-- Either sheet embeds the Stone–Čech compactification of the naturals. -/
theorem containsBetaNat : ContainsBetaNat Space :=
  ⟨WithOrigins.chart false, (WithOrigins.isOpenEmbedding_chart false).isEmbedding⟩

/-- The two compact open sheets have noncompact intersection since the split point is
a limit of the principal ultrafilters. -/
theorem not_coherentSpace : ¬CoherentSpace Space := by
  have h : (𝓝[≠] point).NeBot := by
    apply mem_closure_iff_nhdsWithin_neBot.mp
    refine closure_mono ?_ (denseRange_pure point)
    exact fun _ hx he ↦ point_notMem_range_pure (he ▸ hx)
  exact WithOrigins.not_coherentSpace

/-- Projection to the original space is injective on an open neighbourhood of each point,
and all convergent sequences there are eventually constant. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space := by
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact WithOrigins.sequentiallyDiscreteSpace

end DoubleUltrafilter

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.LayerPsi
section _Consolidated_004

/-!
# A Ψ-space without clopen separation of zero sets

Each candidate separation of two level sets has its own convergent
sequence of pairs of adjacent points that violates the separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LayerPsi

/-- A layer of index d has d+1 equal steps between the two distinguished heights. -/
def value (n : ℕ) : ℝ := (Nat.unpair n).2 / ((Nat.unpair n).1 + (1 : ℝ))

private theorem pair_value (d k : ℕ) : value (Nat.pair d k) = k / (d + (1 : ℝ)) := by
  simp [value]

/-- Binary colourings which put opposite colours at the two ends of each finite row. -/
def Colour := {f : ℕ → Bool // ∀ d, f (Nat.pair d 0) = true ∧
  f (Nat.pair d (d + 1)) = false}

private theorem step (f : Colour) (d : ℕ) : ∃ k ≤ d, f.val (Nat.pair d k) = true ∧
    f.val (Nat.pair d (k + 1)) = false := by
  by_contra hn
  have aux (k : ℕ) (hk : k ≤ d + 1) : f.val (Nat.pair d k) = true := by
    induction k with
    | zero => exact (f.property d).1
    | succ k ih =>
      cases he : f.val (Nat.pair d (k + 1)) with
      | true => rfl
      | false => exact (hn ⟨k, by omega, ih (by omega), he⟩).elim
  exact Bool.noConfusion ((aux _ le_rfl).symm.trans (f.property d).2)

/-- A sequence of pairs on the branch of a colouring, converging in height. -/
structure Track (f : Colour) where
  /-- Subsequence of prefix lengths. -/
  index : ℕ → ℕ
  /-- The lengths increase strictly. -/
  mono : StrictMono index
  /-- First points. -/
  red : ℕ → ℕ
  /-- Second points. -/
  blue : ℕ → ℕ
  /-- Both points are in their prescribed layer. -/
  row : ∀ n, (Nat.unpair (red n)).1 = Ellentuck.prefixCode f.val (index n) ∧
    (Nat.unpair (blue n)).1 = Ellentuck.prefixCode f.val (index n)
  /-- Consecutive positions in the finite row. -/
  adjacent : ∀ n, (Nat.unpair (red n)).2 ≤ (Nat.unpair (red n)).1 ∧
    (Nat.unpair (blue n)).2 = (Nat.unpair (red n)).2 + 1
  /-- The first point is red and the second blue. -/
  colours : ∀ n, f.val (red n) = true ∧ f.val (blue n) = false
  /-- Common limit of the two sequences of heights. -/
  level : ℝ
  /-- The red heights converge. -/
  red_limit : Tendsto (value ∘ red) atTop (𝓝 level)
  /-- The blue heights converge. -/
  blue_limit : Tendsto (value ∘ blue) atTop (𝓝 level)

/-- The two heights differ by a quantity tending to zero. Compactness yields a common limit. -/
theorem track_exists (f : Colour) : Nonempty (Track f) := by
  let d := Ellentuck.prefixCode f.val
  choose k hk hc using fun n ↦ step f (d n)
  let s (n : ℕ) := Nat.pair (d n) (k n)
  let t (n : ℕ) := Nat.pair (d n) (k n + 1)
  have hb (n : ℕ) : value (s n) ∈ Icc (0 : ℝ) 1 := by
    rw [show s n = _ from rfl, pair_value]
    refine ⟨by positivity, (div_le_one (by positivity : 0 < (d n : ℝ) + 1)).mpr ?_⟩
    exact_mod_cast (hk n).trans (Nat.le_succ _)
  obtain ⟨x, _, φ, hφ, hs⟩ := isCompact_Icc.tendsto_subseq hb
  have hd : Tendsto d atTop atTop := by
    rw [Nat.cofinite_eq_atTop.symm]
    exact (Ellentuck.prefixCode_injective f.val).tendsto_cofinite
  have ht : Tendsto (value ∘ (t ∘ φ)) atTop (𝓝 x) := by
    have h := hs.add ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
      (hd.comp hφ.tendsto_atTop))
    rw [add_zero] at h
    exact h.congr fun n ↦ by simp [s, t, pair_value, add_div]
  exact ⟨φ, hφ, s ∘ φ, t ∘ φ, fun _ ↦ by simp [s, t, d],
    fun n ↦ by simpa [s, t] using hk (φ n), fun _ ↦ hc _, x, hs, ht⟩

/-- Fix one such sequence of pairs for each colouring. -/
def track (f : Colour) : Track f := Classical.choice (track_exists f)

/-- The subset of isolated points assigned to each colouring. -/
def points (f : Colour) : Set ℕ := range (track f).red ∪ range (track f).blue

private theorem layers_injective (f : Colour) :
    Function.Injective (Ellentuck.prefixCode f.val ∘ (track f).index) :=
  (Ellentuck.prefixCode_injective f.val).comp (track f).mono.injective

private theorem red_injective (f : Colour) : Function.Injective (track f).red := by
  intro n m h
  apply layers_injective f
  simpa only [Function.comp_apply, ← ((track f).row _).1] using
    congrArg (fun a ↦ (Nat.unpair a).1) h

private theorem blue_injective (f : Colour) : Function.Injective (track f).blue := by
  intro n m h
  apply layers_injective f
  simpa only [Function.comp_apply, ← ((track f).row _).2] using
    congrArg (fun a ↦ (Nat.unpair a).1) h

private theorem finite_exceptions (f : Colour) (U : Set ℕ)
    (hr : ∀ᶠ n in atTop, (track f).red n ∈ U)
    (hb : ∀ᶠ n in atTop, (track f).blue n ∈ U) : (points f \ U).Finite := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hr.and hb)
  refine (((finite_Iio k).image (track f).red).union ((finite_Iio k).image
    (track f).blue)).subset ?_
  rintro x ⟨(⟨n, rfl⟩ | ⟨n, rfl⟩), hn⟩
  · exact .inl ⟨n, lt_of_not_ge fun he ↦ hn (hk n he).1, rfl⟩
  exact .inr ⟨n, lt_of_not_ge fun he ↦ hn (hk n he).2, rfl⟩

private theorem finite_inter {f g : Colour} (hfg : f ≠ g) :
    (points f ∩ points g).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp (show f.val ≠ g.val from fun h ↦ hfg (Subtype.ext h))
  have hn {n x : ℕ} (h : k < (track f).index n)
      (he : (Nat.unpair x).1 = Ellentuck.prefixCode f.val ((track f).index n)) :
      x ∉ points g := by
    rintro (⟨m, rfl⟩ | ⟨m, rfl⟩)
    · exact hk (Ellentuck.prefixCode_agree (he.symm.trans ((track g).row m).1) h)
    exact hk (Ellentuck.prefixCode_agree (he.symm.trans ((track g).row m).2) h)
  have hh := (track f).mono.tendsto_atTop.eventually (eventually_gt_atTop k)
  simpa using finite_exceptions f (points g)ᶜ
    (hh.mono fun n h ↦ hn h ((track f).row n).1)
    (hh.mono fun n h ↦ hn h ((track f).row n).2)

/-- The almost disjoint family of sets of pairs. -/
def family : Set (Set ℕ) := range points

/-- Each member is infinite and distinct members meet in a finite set. -/
theorem almost_disjoint : (∀ A ∈ family, A.Infinite) ∧
    family.Pairwise fun A B ↦ (A ∩ B).Finite := by
  constructor
  · rintro _ ⟨f, rfl⟩
    exact (infinite_range_of_injective (red_injective f)).mono subset_union_left
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hn
  exact finite_inter (fun h ↦ hn (congrArg points h))

/-- The Ψ-space obtained by attaching a point for each chosen set of pairs. -/
abbrev Space := PsiSpace family

open PsiSpace

instance : Nontrivial Space := ⟨nat 0, nat 1, by simp⟩

instance : T2Space Space := t2Space almost_disjoint.2

instance : ZeroDimensionalSpace Space := zeroDimensionalSpace almost_disjoint.2

instance : SeparableSpace Space := separableSpace almost_disjoint.1

instance : LocallyCountableSpace Space := by
  constructor
  rintro (n | A)
  · exact ⟨_, (isOpen_singleton_nat n).mem_nhds rfl, countable_singleton _⟩
  exact ⟨_, (isOpen_basic A ∅).mem_nhds (mem_basic A ∅), (countable_singleton _).union
    ((to_countable _).image _)⟩

instance : PrespectralSpace Space := by
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro (n | A) U hx hu
  · exact ⟨_, ⟨isOpen_singleton_nat n, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, hf⟩ := exists_basic_subset hu hx
  exact ⟨_, ⟨isOpen_basic A F, isCompact_basic A F⟩, mem_basic A F, hf⟩

/-- The first derivative lies in the discrete subspace of added points. -/
theorem finite_rank : FiniteCantorBendixsonRankSpace Space := by
  have hn (n : ℕ) : nat n ∉ cbDerivedSet (univ : Set Space) := by
    intro h
    obtain ⟨_, hx, _, hx'⟩ := mem_closure_iff.mp h.2 _ (isOpen_singleton_nat n) rfl
    exact hx' hx
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  rintro (n | A) hx
  · exact hn n hx.1
  obtain ⟨(n | B), hm, hy, hy'⟩ :=
    mem_closure_iff.mp hx.2 _ (isOpen_basic A ∅) (mem_basic A ∅)
  · exact hn n hy
  exact hy' (congrArg PsiSpace.point (inr_mem_basic_iff.mp hm))

/-- The height on the isolated points extends to the limiting height on each added point. -/
def height : Space → ℝ
  | nat n => value n
  | point A => (track (Classical.choose A.property)).level

/-- Any neighbourhood of the assigned limiting height contains both tails. -/
theorem continuous_height : Continuous height := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun A ha ↦ ?_
  let f : Colour := Classical.choose A.property
  have he : points f = A.val := Classical.choose_spec A.property
  have ht := hu.mem_nhds (show (track f).level ∈ U from ha)
  rw [← he]
  exact finite_exceptions f _ ((track f).red_limit.eventually ht)
    ((track f).blue_limit.eventually ht)

/-- A putative clopen separator determines a colouring defeated by its own added point. -/
theorem not_strong : ¬ StronglyZeroDimensionalSpace Space := by
  classical
  intro h
  let A := height ⁻¹' {0}
  let B := (fun x ↦ height x - 1) ⁻¹' {0}
  have hd : Disjoint A B := disjoint_left.mpr fun _ ha hb ↦
    zero_ne_one ((show _ = (0 : ℝ) from ha).symm.trans (sub_eq_zero.mp hb))
  obtain ⟨U, hu, ha, hb⟩ := h.out A B ⟨_, continuous_height, rfl⟩
    ⟨_, continuous_height.sub continuous_const, rfl⟩ hd
  let f : Colour := ⟨fun n ↦ decide (nat n ∈ U), fun d ↦ by
    refine ⟨decide_eq_true (ha ?_), decide_eq_false (hb ?_)⟩
    · change value (Nat.pair d 0) = 0
      simp [pair_value]
    change value (Nat.pair d (d + 1)) - 1 = 0
    rw [pair_value, Nat.cast_add, Nat.cast_one, div_self (by positivity), sub_self]⟩
  let p : family := ⟨points f, f, rfl⟩
  by_cases hp : point p ∈ U
  · have ht : (range (track f).blue).Finite := (isOpen_iff.mp hu.isOpen p hp).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨.inr ⟨n, rfl⟩, of_decide_eq_false ((track f).colours n).2⟩)
    exact infinite_range_of_injective (blue_injective f) ht
  have ht : (range (track f).red).Finite :=
    (isOpen_iff.mp hu.isClosed.isOpen_compl p hp).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨.inl ⟨n, rfl⟩, fun hn ↦ hn (of_decide_eq_true ((track f).colours n).1)⟩)
  exact infinite_range_of_injective (red_injective f) ht

end TopologyByExample.LayerPsi

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.TripledUltrafilter
section _Consolidated_005

/-!
# A normal space that is not coherent and has no nontrivial convergent sequence

The space `TopologyByExample.TripledUltrafilter`.

Fix a free ultrafilter `p ∈ βℕ`. Add to `βℕ` two points `a` and `b` lying above `p`: a set `V`
is open when its trace on `βℕ` is open, it contains `a` and `b` if it contains `p`, and if it
contains `a` (or `b`) then its trace together with `p` is a neighbourhood of `p`.

* The projection `π` to `βℕ` (sending `a, b` to `p`) is continuous and at most three-to-one.
  Convergent sequences in `βℕ` are eventually constant, so no injective sequence converges.
* A closed set containing `a` or `b` contains `p`. Hence two disjoint closed sets have disjoint
  closed traces on `βℕ`, which are separated by disjoint open sets of `βℕ`; their preimages under
  `π` separate the closed sets. So the space is normal.
* `βℕ \ {p}` with `a` (respectively `b`) added is an open copy of `βℕ`, hence compact and
  saturated, but the intersection of the two copies is `βℕ \ {p}`, which is not compact because
  `p` is not isolated. So the space is not coherent.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- `βℕ` with two extra points above `pt`. -/
inductive TripledUltrafilter : Type
  /-- A point of `βℕ`. -/
  | base (u : Ultrafilter ℕ) : TripledUltrafilter
  /-- The first extra point. -/
  | ta : TripledUltrafilter
  /-- The second extra point. -/
  | tb : TripledUltrafilter

namespace TripledUltrafilter

/-- The fixed free ultrafilter. -/
noncomputable abbrev pt : Ultrafilter ℕ := DoubleUltrafilter.point

/-- The trace of a set on `βℕ`. -/
def tr (V : Set TripledUltrafilter) : Set (Ultrafilter ℕ) := {u | base u ∈ V}

/-- Open sets have open trace, contain the extra points when they contain `pt`, and their trace
together with `pt` is a neighbourhood of `pt` when they contain an extra point. -/
instance instTopologicalSpace : TopologicalSpace TripledUltrafilter where
  IsOpen V := IsOpen (tr V) ∧ (base pt ∈ V → ta ∈ V ∧ tb ∈ V) ∧
    (ta ∈ V → insert pt (tr V) ∈ 𝓝 pt) ∧ (tb ∈ V → insert pt (tr V) ∈ 𝓝 pt)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨mem_univ _, mem_univ _⟩,
    fun _ ↦ Filter.mem_of_superset univ_mem fun _ _ ↦ Or.inr trivial,
    fun _ ↦ Filter.mem_of_superset univ_mem fun _ _ ↦ Or.inr trivial⟩
  isOpen_inter V W hV hW := by
    refine ⟨hV.1.inter hW.1, fun h ↦ ⟨⟨(hV.2.1 h.1).1, (hW.2.1 h.2).1⟩,
      ⟨(hV.2.1 h.1).2, (hW.2.1 h.2).2⟩⟩, fun h ↦ ?_, fun h ↦ ?_⟩
    · exact Filter.mem_of_superset (inter_mem (hV.2.2.1 h.1) (hW.2.2.1 h.2))
        fun u ⟨h₁, h₂⟩ ↦ by
          rcases h₁ with rfl | h₁
          · exact Or.inl rfl
          rcases h₂ with rfl | h₂
          · exact Or.inl rfl
          exact Or.inr ⟨h₁, h₂⟩
    · exact Filter.mem_of_superset (inter_mem (hV.2.2.2 h.1) (hW.2.2.2 h.2))
        fun u ⟨h₁, h₂⟩ ↦ by
          rcases h₁ with rfl | h₁
          · exact Or.inl rfl
          rcases h₂ with rfl | h₂
          · exact Or.inl rfl
          exact Or.inr ⟨h₁, h₂⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨V, hVS, hV⟩ ↦
      ⟨⟨V, hVS, ((hS V hVS).2.1 hV).1⟩, ⟨V, hVS, ((hS V hVS).2.1 hV).2⟩⟩,
      fun ⟨V, hVS, hV⟩ ↦ ?_, fun ⟨V, hVS, hV⟩ ↦ ?_⟩
    · have : tr (⋃₀ S) = ⋃ V ∈ S, tr V := by ext u; simp [tr]
      rw [this]; exact isOpen_biUnion fun V hV ↦ (hS V hV).1
    · exact Filter.mem_of_superset ((hS V hVS).2.2.1 hV)
        (insert_subset_insert fun u hu ↦ ⟨V, hVS, hu⟩)
    · exact Filter.mem_of_superset ((hS V hVS).2.2.2 hV)
        (insert_subset_insert fun u hu ↦ ⟨V, hVS, hu⟩)

theorem isOpen_iff {V : Set TripledUltrafilter} :
    IsOpen V ↔ IsOpen (tr V) ∧ (base pt ∈ V → ta ∈ V ∧ tb ∈ V) ∧
    (ta ∈ V → insert pt (tr V) ∈ 𝓝 pt) ∧ (tb ∈ V → insert pt (tr V) ∈ 𝓝 pt) := Iff.rfl

/-- The projection to `βℕ`. -/
noncomputable def proj : TripledUltrafilter → Ultrafilter ℕ
  | base u => u
  | ta => pt
  | tb => pt

theorem continuous_proj : Continuous proj := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff.mpr ⟨hW, fun h ↦ ⟨h, h⟩, fun h ↦ ?_, fun h ↦ ?_⟩
  · exact Filter.mem_of_superset (hW.mem_nhds h) (subset_insert _ _)
  · exact Filter.mem_of_superset (hW.mem_nhds h) (subset_insert _ _)

/-- `pt` is not an isolated point of `βℕ`. -/
theorem nhdsNE_neBot : (𝓝[≠] pt).NeBot := by
  apply mem_closure_iff_nhdsWithin_neBot.mp
  refine closure_mono ?_ (denseRange_pure pt)
  intro x hx he
  have h := mem_singleton_iff.mp he
  subst h
  exact DoubleUltrafilter.point_notMem_range_pure hx

theorem not_isOpen_singleton : ¬ IsOpen ({pt} : Set (Ultrafilter ℕ)) := by
  intro h
  have := nhdsNE_neBot
  have h2 : ({pt}ᶜ : Set (Ultrafilter ℕ)) ∈ 𝓝[≠] pt := self_mem_nhdsWithin
  have h3 : ({pt} : Set (Ultrafilter ℕ)) ∈ 𝓝[≠] pt := mem_nhdsWithin_of_mem_nhds (h.mem_nhds rfl)
  simpa using (inter_mem h2 h3)

theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence TripledUltrafilter := by
  rintro ⟨u, z, hu, hz⟩
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
    have := StoneCechNaturals.extremallyDisconnected
    exact SequentiallyDiscreteSpace.of_extremallyDisconnected
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    ((continuous_proj.tendsto z).comp hz)
  have hfin : (proj ⁻¹' {proj z}).Finite :=
    (Set.toFinite ({base (proj z), ta, tb} : Set TripledUltrafilter)).subset fun x hx ↦ by
      cases x with
      | base v =>
        have hv : v = proj z := hx
        simp [hv]
      | ta => simp
      | tb => simp
  have hinf : {n | u n ∈ proj ⁻¹' {proj z}}.Infinite :=
    Nat.frequently_atTop_iff_infinite.mp hev.frequently
  exact hinf (hfin.preimage hu.injOn)

/-- A closed set containing an extra point contains `pt`. -/
theorem base_mem_of_isClosed {A : Set TripledUltrafilter} (hA : IsClosed A) {x : TripledUltrafilter}
    (hx : x ∈ A)
    (hxt : proj x = pt) : base pt ∈ A := by
  by_contra h
  have hO := isOpen_iff.mp hA.isOpen_compl
  cases x with
  | base v =>
    have hv : v = pt := hxt
    exact h (hv ▸ hx)
  | ta => exact (hO.2.1 h).1 hx
  | tb => exact (hO.2.1 h).2 hx

instance : NormalSpace TripledUltrafilter := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  have hA' : IsClosed (tr A) := ⟨(isOpen_iff.mp hA.isOpen_compl).1⟩
  have hB' : IsClosed (tr B) := ⟨(isOpen_iff.mp hB.isOpen_compl).1⟩
  have hdisj : Disjoint (tr A) (tr B) :=
    disjoint_left.mpr fun u huA huB ↦ disjoint_left.mp hAB huA huB
  obtain ⟨W₁, W₂, hW₁, hW₂, hAW, hBW, hW⟩ := normal_separation hA' hB' hdisj
  have hsub : ∀ {C : Set TripledUltrafilter} {W : Set (Ultrafilter ℕ)}, IsClosed C → tr C ⊆ W →
      C ⊆ proj ⁻¹' W := by
    intro C W hC hCW x hx
    cases x with
    | base v => exact hCW hx
    | ta => exact hCW (base_mem_of_isClosed hC hx rfl)
    | tb => exact hCW (base_mem_of_isClosed hC hx rfl)
  exact ⟨proj ⁻¹' W₁, proj ⁻¹' W₂, hW₁.preimage continuous_proj, hW₂.preimage continuous_proj,
    hsub hA hAW, hsub hB hBW, hW.preimage proj⟩

/-- The copy of `βℕ` in which `pt` is replaced by `ta`. -/
def sheetA : Set TripledUltrafilter := {x | x ≠ base pt ∧ x ≠ tb}

/-- The copy of `βℕ` in which `pt` is replaced by `tb`. -/
def sheetB : Set TripledUltrafilter := {x | x ≠ base pt ∧ x ≠ ta}

theorem isOpen_insert_pt {B : Set (Ultrafilter ℕ)} (hB : IsOpen B) (h : insert pt B ∈ 𝓝 pt) :
    IsOpen (insert pt B) := by
  refine isOpen_iff_mem_nhds.mpr fun u hu ↦ ?_
  rcases hu with rfl | hu
  · exact h
  · exact Filter.mem_of_superset (hB.mem_nhds hu) (subset_insert _ _)

/-- The map `βℕ → TripledUltrafilter` sending `pt` to an extra point `e` and other points to
themselves. -/
noncomputable def sheetMap (e : TripledUltrafilter) (u : Ultrafilter ℕ) : TripledUltrafilter :=
  open Classical in if u = pt then e else base u

theorem continuous_sheetMap_ta : Continuous (sheetMap ta) := by
  classical
  refine continuous_def.mpr fun V hV ↦ ?_
  have hV := isOpen_iff.mp hV
  by_cases hta : ta ∈ V
  · have : sheetMap ta ⁻¹' V = insert pt (tr V) := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, hta]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact isOpen_insert_pt hV.1 (hV.2.2.1 hta)
  · have : sheetMap ta ⁻¹' V = tr V ∩ {pt}ᶜ := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, hta]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact hV.1.inter isOpen_compl_singleton

theorem continuous_sheetMap_tb : Continuous (sheetMap tb) := by
  classical
  refine continuous_def.mpr fun V hV ↦ ?_
  have hV := isOpen_iff.mp hV
  by_cases htb : tb ∈ V
  · have : sheetMap tb ⁻¹' V = insert pt (tr V) := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, htb]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact isOpen_insert_pt hV.1 (hV.2.2.2 htb)
  · have : sheetMap tb ⁻¹' V = tr V ∩ {pt}ᶜ := by
      ext u
      by_cases hu : u = pt
      · subst hu; simp [sheetMap, htb]
      · simp [sheetMap, hu, tr]
    rw [this]
    exact hV.1.inter isOpen_compl_singleton

theorem sheetMap_ne_base_pt (e : TripledUltrafilter) (he : e ≠ base pt) (u : Ultrafilter ℕ) :
    sheetMap e u ≠ base pt := by
  classical
  unfold sheetMap
  split_ifs with hu
  · exact he
  · exact fun h ↦ hu (by cases h; rfl)

theorem sheetMap_ne (e f : TripledUltrafilter) (hef : e ≠ f) (hf : ∀ v, f ≠ base v)
    (u : Ultrafilter ℕ) :
    sheetMap e u ≠ f := by
  classical
  unfold sheetMap
  split_ifs with hu
  · exact hef
  · exact (hf u).symm

theorem sheetMap_of_ne (e : TripledUltrafilter) {u : Ultrafilter ℕ} (hu : u ≠ pt) :
    sheetMap e u = base u := by
  classical
  simp [sheetMap, hu]

theorem sheetMap_pt (e : TripledUltrafilter) : sheetMap e pt = e := by
  classical
  simp [sheetMap]

theorem sheetA_eq_range : sheetA = range (sheetMap ta) := by
  ext x
  constructor
  · rintro ⟨h₁, h₂⟩
    cases x with
    | base v => exact ⟨v, sheetMap_of_ne ta fun hv ↦ h₁ (hv ▸ rfl)⟩
    | ta => exact ⟨pt, sheetMap_pt ta⟩
    | tb => exact absurd rfl h₂
  · rintro ⟨u, rfl⟩
    exact ⟨sheetMap_ne_base_pt ta (by simp) u, sheetMap_ne ta tb (by simp) (by simp) u⟩

theorem sheetB_eq_range : sheetB = range (sheetMap tb) := by
  ext x
  constructor
  · rintro ⟨h₁, h₂⟩
    cases x with
    | base v => exact ⟨v, sheetMap_of_ne tb fun hv ↦ h₁ (hv ▸ rfl)⟩
    | ta => exact absurd rfl h₂
    | tb => exact ⟨pt, sheetMap_pt tb⟩
  · rintro ⟨u, rfl⟩
    exact ⟨sheetMap_ne_base_pt tb (by simp) u, sheetMap_ne tb ta (by simp) (by simp) u⟩

theorem isOpen_sheetA : IsOpen sheetA := by
  refine isOpen_iff.mpr ⟨?_, fun h ↦ absurd rfl h.1, fun _ ↦ ?_, fun h ↦ absurd rfl h.2⟩
  · have : tr sheetA = {pt}ᶜ := by ext u; simp [tr, sheetA]
    rw [this]; exact isOpen_compl_singleton
  · have : insert pt (tr sheetA) = univ := by
      ext u; by_cases hu : u = pt <;> simp [tr, sheetA, hu]
    rw [this]; exact univ_mem

theorem isOpen_sheetB : IsOpen sheetB := by
  refine isOpen_iff.mpr ⟨?_, fun h ↦ absurd rfl h.1, fun h ↦ absurd rfl h.2, fun _ ↦ ?_⟩
  · have : tr sheetB = {pt}ᶜ := by ext u; simp [tr, sheetB]
    rw [this]; exact isOpen_compl_singleton
  · have : insert pt (tr sheetB) = univ := by
      ext u; by_cases hu : u = pt <;> simp [tr, sheetB, hu]
    rw [this]; exact univ_mem

/-- Open sets are saturated. -/
theorem isSaturated_of_isOpen {S : Set TripledUltrafilter} (hS : IsOpen S) : IsSaturated S :=
  Subset.antisymm (fun _ hx ↦ hx S ⟨hS, subset_rfl⟩) (subset_saturation S)

theorem not_coherentSpace : ¬ CoherentSpace TripledUltrafilter := by
  intro h
  have hK := h.isCompact_inter sheetA sheetB
    (sheetA_eq_range ▸ isCompact_range continuous_sheetMap_ta) (isSaturated_of_isOpen isOpen_sheetA)
    (sheetB_eq_range ▸ isCompact_range continuous_sheetMap_tb) (isSaturated_of_isOpen isOpen_sheetB)
  have himg : proj '' (sheetA ∩ sheetB) = {pt}ᶜ := by
    ext u
    constructor
    · rintro ⟨x, ⟨hxA, hxB⟩, rfl⟩
      cases x with
      | base v =>
        intro hv
        have hv' : v = pt := hv
        exact hxA.1 (hv' ▸ rfl)
      | ta => exact absurd rfl hxB.2
      | tb => exact absurd rfl hxA.2
    · intro hu
      exact ⟨base u, ⟨⟨fun h ↦ hu (by cases h; rfl), by simp⟩, ⟨fun h ↦ hu (by cases h; rfl),
        by simp⟩⟩, rfl⟩
  have hc := hK.image continuous_proj
  rw [himg] at hc
  exact not_isOpen_singleton (isClosed_compl_iff.mp hc.isClosed)

end TripledUltrafilter

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.UltrafilterRudinDowker
section _Consolidated_006

/-!
# Ultrafilter closed extension of Rudin's Dowker space

Given a topological space `R` and an ultrafilter `F` on `ℕ`, the *ultrafilter closed extension*
`TopologyByExample.UltrafilterClosedExtension R F` is the disjoint union `R ⊕ ℕ` in which a set
`U` is open if and only if either `U = ∅`, or `inl ⁻¹' U` is open in `R` and `inr ⁻¹' U ∈ F`.

For any `T₁`, totally disconnected, non-countably metacompact space `R` and any free ultrafilter
`F` on `ℕ`:

* `UltrafilterClosedExtension R F` is hyperconnected (`PreirreducibleSpace`), hence connected,
  locally connected, and strongly connected;
* it is `T₁`;
* it is biconnected (`BiconnectedSpace`) without a dispersion point (`¬HasDispersionPoint`);
* `R` embeds into it as a closed subspace, so it is not countably metacompact
  (`¬CountablyMetacompactSpace`).

Instantiating this construction with `R = TopologyByExample.RudinDowker.Space` and
`F = Filter.hyperfilter ℕ` yields `TopologyByExample.UltrafilterRudinDowker`, a ZFC example of a
`T₁`, non-Hausdorff, locally connected, strongly connected, dispersion-free biconnected, totally
path disconnected space that is not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The ultrafilter closed extension of a topological space `R` by an ultrafilter `F` on `ℕ`:
a disjoint union of a closed copy of `R` and a copy of `ℕ` whose nonempty open sets are the sets
whose restriction to `R` is open in `R` and whose restriction to `ℕ` belongs to `F`. -/
@[nolint unusedArguments]
inductive UltrafilterClosedExtension (R : Type) (F : Ultrafilter ℕ) : Type where
  /-- A point of the closed copy of `R`. -/
  | inl (r : R)
  /-- A point of the `ℕ` ultrafilter part. -/
  | inr (n : ℕ)

namespace UltrafilterClosedExtension

section Basic

variable {R : Type} {F : Ultrafilter ℕ}

/-- `inl` is injective. -/
theorem inl_injective : Function.Injective (inl (R := R) (F := F)) :=
  fun _ _ h ↦ by cases h; rfl

/-- `inr` is injective. -/
theorem inr_injective : Function.Injective (inr (R := R) (F := F)) :=
  fun _ _ h ↦ by cases h; rfl

/-- The complement of `range inl` is `range inr`. -/
theorem compl_range_inl : (range (inl (R := R) (F := F)))ᶜ = range (inr (R := R) (F := F)) := by
  ext x
  cases x with
  | inl r => simp
  | inr n => simp

/-- `UltrafilterClosedExtension R F` is nonempty. -/
instance : Nonempty (UltrafilterClosedExtension R F) := ⟨inr 0⟩

/-- `UltrafilterClosedExtension R F` is nontrivial. -/
instance : Nontrivial (UltrafilterClosedExtension R F) :=
  ⟨⟨inr 0, inr 1, fun h ↦ by cases h⟩⟩

end Basic

section Topology

variable {R : Type} [TopologicalSpace R] {F : Ultrafilter ℕ}

/-- The topology on `UltrafilterClosedExtension R F`: a set `s` is open if and only if `s = ∅`,
or `inl ⁻¹' s` is open in `R` and `inr ⁻¹' s ∈ F`. -/
instance : TopologicalSpace (UltrafilterClosedExtension R F) where
  IsOpen s := s = ∅ ∨ (IsOpen (inl ⁻¹' s) ∧ inr ⁻¹' s ∈ F)
  isOpen_univ := Or.inr ⟨isOpen_univ, univ_mem⟩
  isOpen_inter s t := by
    rintro (rfl | ⟨hsR, hsF⟩) (rfl | ⟨htR, htF⟩)
    · exact Or.inl (empty_inter _)
    · exact Or.inl (empty_inter _)
    · exact Or.inl (inter_empty _)
    · exact Or.inr ⟨hsR.inter htR, inter_mem hsF htF⟩
  isOpen_sUnion S hS := by
    by_cases hne : ∃ s ∈ S, s ≠ ∅
    · refine Or.inr ⟨?_, ?_⟩
      · rw [preimage_sUnion]
        refine isOpen_biUnion fun s hs ↦ ?_
        rcases hS s hs with rfl | ⟨hsR, _⟩
        · exact isOpen_empty
        · exact hsR
      · obtain ⟨s, hsS, hsne⟩ := hne
        have hsF : inr ⁻¹' s ∈ F := (hS s hsS).resolve_left hsne |>.2
        exact mem_of_superset hsF (preimage_mono (subset_sUnion_of_mem hsS))
    · push Not at hne
      exact Or.inl (sUnion_eq_empty.mpr hne)

/-- Characterisation of open sets in `UltrafilterClosedExtension R F`. -/
theorem isOpen_iff {s : Set (UltrafilterClosedExtension R F)} :
    IsOpen s ↔ s = ∅ ∨ (IsOpen (inl ⁻¹' s) ∧ inr ⁻¹' s ∈ F) :=
  Iff.rfl

/-- Every open set has open preimage in `R`. -/
theorem isOpen_preimage_inl {s : Set (UltrafilterClosedExtension R F)} (hs : IsOpen s) :
    IsOpen (inl ⁻¹' s) := by
  rcases isOpen_iff.mp hs with rfl | ⟨hsR, _⟩
  · exact isOpen_empty
  · exact hsR

/-- Every nonempty open set has `ℕ`-preimage belonging to `F`. -/
theorem preimage_inr_mem_of_isOpen {s : Set (UltrafilterClosedExtension R F)} (hs : IsOpen s)
    (hne : s.Nonempty) : inr ⁻¹' s ∈ F :=
  (isOpen_iff.mp hs).resolve_left hne.ne_empty |>.2

/-- Every subset of `range inr` whose `ℕ`-preimage belongs to `F` is open. -/
theorem isOpen_image_inr {A : Set ℕ} (hA : A ∈ F) :
    IsOpen (inr (R := R) (F := F) '' A) := by
  refine Or.inr ⟨?_, ?_⟩
  · have hpre : inl (R := R) (F := F) ⁻¹' (inr '' A) = ∅ := by
      ext r
      simp
    rw [hpre]
    exact isOpen_empty
  · rwa [preimage_image_eq _ inr_injective]

/-- `UltrafilterClosedExtension R F` is hyperconnected for every ultrafilter `F`. -/
theorem preirreducibleSpace : PreirreducibleSpace (UltrafilterClosedExtension R F) := by
  refine ⟨fun u v hu hv hu' hv' ↦ ?_⟩
  rw [univ_inter] at hu' hv' ⊢
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem (preimage_inr_mem_of_isOpen hu hu') (preimage_inr_mem_of_isOpen hv hv'))
  exact ⟨inr n, hn⟩

/-- The inclusion `inl : R → UltrafilterClosedExtension R F` is a closed topological embedding. -/
theorem isClosedEmbedding_inl : IsClosedEmbedding (inl (R := R) (F := F)) := by
  refine ⟨⟨⟨?_⟩, inl_injective⟩, ?_⟩
  · ext t
    constructor
    · intro ht
      refine ⟨inl '' t ∪ range inr, Or.inr ⟨?_, ?_⟩, ?_⟩
      · have hpre : inl (R := R) (F := F) ⁻¹' (inl '' t ∪ range inr) = t := by
          ext r
          simp
        rwa [hpre]
      · have hpre : inr (R := R) (F := F) ⁻¹' (inl '' t ∪ range inr) = univ := by
          ext n
          simp
        rw [hpre]
        exact univ_mem
      · ext r
        simp
    · rintro ⟨s, hs, rfl⟩
      exact isOpen_preimage_inl hs
  · rw [← isOpen_compl_iff, compl_range_inl]
    simpa [image_univ] using isOpen_image_inr (R := R) (F := F) (A := univ) univ_mem

/-- If `R` is not countably metacompact, neither is `UltrafilterClosedExtension R F`. -/
theorem not_countablyMetacompactSpace_of_not (hR : ¬CountablyMetacompactSpace R) :
    ¬CountablyMetacompactSpace (UltrafilterClosedExtension R F) := fun _ ↦
  hR (isClosedEmbedding_inl (R := R) (F := F)).countablyMetacompactSpace

section Free

variable (hF : (F : Filter ℕ) ≤ cofinite)
include hF

/-- For a free ultrafilter `F`, the complement of any `inr n` is open. -/
theorem isOpen_compl_singleton_inr (n : ℕ) :
    IsOpen ({inr (R := R) (F := F) n}ᶜ : Set (UltrafilterClosedExtension R F)) := by
  refine Or.inr ⟨?_, ?_⟩
  · have hpre : inl (R := R) (F := F) ⁻¹' ({inr n}ᶜ) = univ := by
      ext r
      simp
    rw [hpre]
    exact isOpen_univ
  · have hpre : inr (R := R) (F := F) ⁻¹' ({inr n}ᶜ) = {n}ᶜ := by
      ext m
      simp
    rw [hpre]
    exact hF (finite_singleton n).compl_mem_cofinite

/-- For a free ultrafilter `F` and a `T₁` space `R`, `UltrafilterClosedExtension R F` is `T₁`. -/
theorem t1Space [T1Space R] : T1Space (UltrafilterClosedExtension R F) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases x with
  | inl r =>
    refine Or.inr ⟨?_, ?_⟩
    · have hpre : inl (R := R) (F := F) ⁻¹' ({inl r}ᶜ) = {r}ᶜ := by
        ext r'
        simp
      rw [hpre]
      exact isClosed_singleton.isOpen_compl
    · have hpre : inr (R := R) (F := F) ⁻¹' ({inl r}ᶜ) = univ := by
        ext n
        simp
      rw [hpre]
      exact univ_mem
  | inr n => exact isOpen_compl_singleton_inr hF n

/-- Every nondegenerate preconnected subset of `UltrafilterClosedExtension R F` meets `ℕ` in a
member of `F`, when `R` is totally disconnected and `F` is free. -/
theorem preimage_inr_mem_of_isPreconnected [TotallyDisconnectedSpace R]
    {s : Set (UltrafilterClosedExtension R F)} (hs : IsPreconnected s) (hns : ¬s.Subsingleton) :
    inr ⁻¹' s ∈ F := by
  by_contra hnot
  have hcompl : (inr (R := R) (F := F) ⁻¹' s)ᶜ ∈ F :=
    Ultrafilter.compl_mem_iff_notMem.mpr hnot
  by_cases hne : (inr (R := R) (F := F) ⁻¹' s).Nonempty
  · obtain ⟨n, hn⟩ := hne
    set O : Set (UltrafilterClosedExtension R F) := inr '' insert n (inr ⁻¹' s)ᶜ
    have hO : IsOpen O := isOpen_image_inr (mem_of_superset hcompl (subset_insert n _))
    have hO' : IsOpen ({inr (R := R) (F := F) n}ᶜ : Set (UltrafilterClosedExtension R F)) :=
      isOpen_compl_singleton_inr hF n
    have hcov : s ⊆ O ∪ {inr n}ᶜ := by
      intro x _
      by_cases hx : x = inr n
      · exact Or.inl ⟨n, mem_insert _ _, hx.symm⟩
      · exact Or.inr hx
    have hsO : (s ∩ O).Nonempty := ⟨inr n, hn, ⟨n, mem_insert _ _, rfl⟩⟩
    have hsO' : (s ∩ {inr n}ᶜ).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty] at hempty
      refine hns fun x hx y hy ↦ ?_
      have hx' : x = inr n := by
        by_contra hxn
        exact eq_empty_iff_forall_notMem.mp hempty x ⟨hx, hxn⟩
      have hy' : y = inr n := by
        by_contra hyn
        exact eq_empty_iff_forall_notMem.mp hempty y ⟨hy, hyn⟩
      exact hx'.trans hy'.symm
    obtain ⟨x, hxs, ⟨m, hm, rfl⟩, hxne⟩ := hs O {inr n}ᶜ hO hO' hcov hsO hsO'
    rcases mem_insert_iff.mp hm with rfl | hmc
    · exact hxne rfl
    · exact hmc hxs
  · rw [not_nonempty_iff_eq_empty] at hne
    have hsub : s ⊆ range (inl (R := R) (F := F)) := by
      intro x hx
      cases x with
      | inl r => exact ⟨r, rfl⟩
      | inr n => exact absurd hx (eq_empty_iff_forall_notMem.mp hne n)
    have htd : IsTotallyDisconnected (range (inl (R := R) (F := F))) := by
      rw [← image_univ]
      exact isClosedEmbedding_inl.isEmbedding.isTotallyDisconnected_image.mpr
        (TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := R))
    exact hns (htd s hsub hs)

/-- For a free ultrafilter `F` and a totally disconnected space `R`,
`UltrafilterClosedExtension R F` is biconnected. -/
theorem biconnectedSpace [TotallyDisconnectedSpace R] :
    BiconnectedSpace (UltrafilterClosedExtension R F) := by
  have : PreirreducibleSpace (UltrafilterClosedExtension R F) := preirreducibleSpace
  refine { isPreconnected_univ := PreconnectedSpace.isPreconnected_univ
           partition_subsingleton := fun s t hs ht hdisj _ ↦ ?_ }
  by_contra hboth
  push Not at hboth
  have hsF := preimage_inr_mem_of_isPreconnected hF hs hboth.1.not_subsingleton
  have htF := preimage_inr_mem_of_isPreconnected hF ht hboth.2.not_subsingleton
  obtain ⟨n, hns, hnt⟩ := Ultrafilter.nonempty_of_mem (inter_mem hsF htF)
  exact Set.disjoint_left.mp hdisj hns hnt

/-- For a free ultrafilter `F`, `UltrafilterClosedExtension R F` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (UltrafilterClosedExtension R F) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  set S : Set (UltrafilterClosedExtension R F) := range inr \ {p}
  have hSsub : S ⊆ {p}ᶜ := fun _ hx ↦ hx.2
  have hSpre : IsPreconnected S := by
    intro u v hu hv _ hSu hSv
    have huF : inr ⁻¹' u ∈ F := preimage_inr_mem_of_isOpen hu (hSu.mono inter_subset_right)
    have hvF : inr ⁻¹' v ∈ F := preimage_inr_mem_of_isOpen hv (hSv.mono inter_subset_right)
    have hpF : inr (R := R) (F := F) ⁻¹' ({p}ᶜ) ∈ F := by
      cases p with
      | inl r =>
        have hpre : inr (R := R) (F := F) ⁻¹' ({inl r}ᶜ) = univ := by
          ext n
          simp
        rw [hpre]
        exact univ_mem
      | inr k =>
        have hpre : inr (R := R) (F := F) ⁻¹' ({inr k}ᶜ) = {k}ᶜ := by
          ext n
          simp
        rw [hpre]
        exact hF (finite_singleton k).compl_mem_cofinite
    obtain ⟨n, ⟨hnu, hnv⟩, hnp⟩ := Ultrafilter.nonempty_of_mem (inter_mem (inter_mem huF hvF) hpF)
    exact ⟨inr n, ⟨⟨n, rfl⟩, hnp⟩, hnu, hnv⟩
  have hSss : S.Subsingleton := hp S hSsub hSpre
  cases p with
  | inl r =>
    have h01 : inr (R := R) (F := F) 0 = inr 1 :=
      hSss ⟨⟨0, rfl⟩, fun h ↦ by cases h⟩ ⟨⟨1, rfl⟩, fun h ↦ by cases h⟩
    cases h01
  | inr k =>
    have h12 : inr (R := R) (F := F) (k + 1) = inr (k + 2) :=
      hSss ⟨⟨k + 1, rfl⟩, fun h ↦ by have := inr_injective h; omega⟩
        ⟨⟨k + 2, rfl⟩, fun h ↦ by have := inr_injective h; omega⟩
    have := inr_injective h12
    omega

end Free

end Topology

end UltrafilterClosedExtension

/-- The ultrafilter closed extension of Rudin's Dowker space by `Filter.hyperfilter ℕ`. -/
abbrev UltrafilterRudinDowker : Type :=
  UltrafilterClosedExtension RudinDowker.Space (Filter.hyperfilter ℕ)

namespace UltrafilterRudinDowker

private theorem totallySeparatedSpace_rudin : TotallySeparatedSpace RudinDowker.Space := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  have hne : ∃ n : ℕ, x.coord n ≠ y.coord n := by
    by_contra hall
    push Not at hall
    exact hxy (RudinDowker.Space.ext (funext hall))
  obtain ⟨n, hn⟩ := hne
  rcases lt_or_gt_of_ne hn with hlt | hgt
  · have hcl := RudinDowker.isClopen_coordinate_le n (x.coord n)
    refine ⟨{z : RudinDowker.Space | z.coord n ≤ x.coord n},
      {z : RudinDowker.Space | z.coord n ≤ x.coord n}ᶜ,
      hcl.isOpen, hcl.isClosed.isOpen_compl,
      show x.coord n ≤ x.coord n from le_rfl,
      show ¬y.coord n ≤ x.coord n from not_le.mpr hlt,
      by simp, disjoint_compl_right⟩
  · have hcl := RudinDowker.isClopen_coordinate_le n (y.coord n)
    refine ⟨{z : RudinDowker.Space | z.coord n ≤ y.coord n}ᶜ,
      {z : RudinDowker.Space | z.coord n ≤ y.coord n},
      hcl.isClosed.isOpen_compl, hcl.isOpen,
      show ¬x.coord n ≤ y.coord n from not_le.mpr hgt,
      show y.coord n ≤ y.coord n from le_rfl,
      by simp, disjoint_compl_left⟩

/-- `UltrafilterRudinDowker` is nonempty. -/
theorem nonempty : Nonempty UltrafilterRudinDowker := inferInstance

/-- `UltrafilterRudinDowker` is nontrivial. -/
theorem nontrivial : Nontrivial UltrafilterRudinDowker := inferInstance

/-- `UltrafilterRudinDowker` is hyperconnected. -/
theorem preirreducibleSpace : PreirreducibleSpace UltrafilterRudinDowker :=
  UltrafilterClosedExtension.preirreducibleSpace

/-- `UltrafilterRudinDowker` is `T₁`. -/
theorem t1Space : T1Space UltrafilterRudinDowker :=
  UltrafilterClosedExtension.t1Space hyperfilter_le_cofinite

/-- `UltrafilterRudinDowker` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace UltrafilterRudinDowker := by
  let _ := totallySeparatedSpace_rudin
  exact UltrafilterClosedExtension.biconnectedSpace hyperfilter_le_cofinite

/-- `UltrafilterRudinDowker` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterRudinDowker :=
  UltrafilterClosedExtension.not_hasDispersionPoint hyperfilter_le_cofinite

/-- `UltrafilterRudinDowker` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace UltrafilterRudinDowker := by
  refine UltrafilterClosedExtension.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  let _ := h
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end UltrafilterRudinDowker

end TopologyByExample

end

end _Consolidated_006
