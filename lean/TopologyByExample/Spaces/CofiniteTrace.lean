/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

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
