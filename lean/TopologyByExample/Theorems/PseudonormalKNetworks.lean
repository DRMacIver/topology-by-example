/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactCharacterCoherence
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Tactic.TypeStar

/-!
# Disjoint open expansions from a σ-locally finite k-network

Suppose a space with such a network is weakly locally compact or of
pointwise countable type. A discrete family of closed sets then admits
a disjoint open expansion provided each member can be separated from
every disjoint closed set. Pseudonormality gives this for countable
closed sets, including the singletons of any closed discrete subspace.
Normality gives it for all closed sets.

Compact neighbourhoods or sequences approaching a compact set give
neighbourhoods covered by bounded levels of the network. Local finiteness
lets us avoid members up to the largest level used whose closures miss
the point. Comparing two such bounds gives disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

/-- If a sequence of sets contains every compact part of a closed neighbourhood
in some term, a point of countable type has a neighbourhood in one term. -/
theorem HasCountableTypeAt.mem_nhds_of_compact_covers {x : X} (ht : HasCountableTypeAt x)
    {C : Set X} (hc : IsClosed C) (hx : C ∈ 𝓝 x) {A : ℕ → Set X}
    (ha : ∀ L ⊆ C, IsCompact L → ∃ n, L ⊆ A n) : ∃ n, A n ∈ 𝓝 x := by
  obtain ⟨K, hxk, hk, hb⟩ := ht
  obtain ⟨V, hv⟩ := (𝓝ˢ K).exists_antitone_basis
  by_contra! hn
  have hex (n) : ∃ y ∈ V n ∩ C, y ∉ A n :=
    not_subset.mp fun hs ↦ hn n (mem_of_superset
      (inter_mem (mem_nhdsSet_iff_forall.mp (hv.mem n) x hxk) hx) hs)
  choose y hy hm using hex
  have hlim := hv.tendsto (fun n ↦ (hy n).1)
  obtain ⟨n, hs⟩ := ha _ inter_subset_right ((compact_union_range hk hlim).inter_right hc)
  exact hm n (hs ⟨.inr (mem_range_self n), (hy n).2⟩)

namespace SigmaLocallyFiniteKNetwork

variable {B : ℕ → Set (Set X)}

/-- Up to any fixed level, each network member meeting a sufficiently small
neighbourhood of a point has that point in its closure. -/
theorem exists_avoiding_nhds (hl : ∀ k, LocallyFinite (fun b : B k ↦ b.val)) (x : X) (n : ℕ) :
    ∃ V ∈ 𝓝 x, ∀ k ≤ n, ∀ M ∈ B k, (M ∩ V).Nonempty → x ∈ closure M := by
  let V (k : ℕ) := ⋂ (b : B k) (_ : x ∉ closure b.val), (closure b.val)ᶜ
  have hv (k : ℕ) : V k ∈ 𝓝 x :=
    (hl k).closure.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) x
  refine ⟨⋂ k ∈ Iic n, V k, (biInter_mem (finite_Iic n)).mpr fun k _ ↦ hv k, ?_⟩
  rintro k hk M hm ⟨z, hz, hzv⟩
  by_contra h
  exact mem_iInter₂.mp (mem_iInter₂.mp hzv k hk) ⟨M, hm⟩ h (subset_closure hz)

omit [TopologicalSpace X] in
private theorem bound_finite_union {F : Set (Set X)} {U : Set X}
    (hf : F ⊆ ⋃ k, B k) (hfin : F.Finite) (hsub : ⋃₀ F ⊆ U) :
    ∃ n, ⋃₀ F ⊆ {z | ∃ k ≤ n, ∃ M ∈ B k, z ∈ M ∧ M ⊆ U} := by
  choose level hlevel using fun M : F ↦ mem_iUnion.mp (hf M.property)
  have := hfin.to_subtype
  obtain ⟨n, hn'⟩ := (finite_range level).bddAbove
  refine ⟨n, fun z hz ↦ ?_⟩
  obtain ⟨M, hm, hzm⟩ := mem_sUnion.mp hz
  exact ⟨level ⟨M, hm⟩, hn' (mem_range_self _), M, hlevel ⟨M, hm⟩, hzm,
    (subset_sUnion_of_mem hm).trans hsub⟩

private theorem exists_open_bound_of_cover (hl : ∀ k, LocallyFinite (fun b : B k ↦ b.val))
    {x : X} {U : Set X} (h : ∃ n, {z | ∃ k ≤ n, ∃ M ∈ B k, z ∈ M ∧ M ⊆ U} ∈ 𝓝 x) :
    ∃ (n : ℕ) (W : Set X), IsOpen W ∧ x ∈ W ∧
      (∀ z ∈ W, ∃ k ≤ n, ∃ M ∈ B k, z ∈ M ∧ M ⊆ U) ∧
      ∀ k ≤ n, ∀ M ∈ B k, (M ∩ W).Nonempty → x ∈ closure M := by
  obtain ⟨n, hcov⟩ := h
  obtain ⟨V, hv, hav⟩ := exists_avoiding_nhds hl x n
  obtain ⟨W, hw, hwopen, hxw⟩ := mem_nhds_iff.mp (inter_mem hcov hv)
  refine ⟨n, W, hwopen, hxw, fun _ hz ↦ (hw hz).1, ?_⟩
  rintro k hk' M hm ⟨z, hzm, hzw⟩
  exact hav k hk' M hm ⟨z, hzm, (hw hzw).2⟩

/-- A neighbourhood covered by finitely many members inside `U` can be
shrunk to control intersections up to the largest level used. -/
theorem exists_open_bound_of_finite_union (hl : ∀ k, LocallyFinite (fun b : B k ↦ b.val))
    {x : X} {U : Set X} (h : ∃ F ⊆ ⋃ k, B k, F.Finite ∧ ⋃₀ F ∈ 𝓝 x ∧ ⋃₀ F ⊆ U) :
    ∃ (n : ℕ) (W : Set X), IsOpen W ∧ x ∈ W ∧
      (∀ z ∈ W, ∃ k ≤ n, ∃ M ∈ B k, z ∈ M ∧ M ⊆ U) ∧
      ∀ k ≤ n, ∀ M ∈ B k, (M ∩ W).Nonempty → x ∈ closure M := by
  obtain ⟨F, hf, hfin, hcov, hsub⟩ := h
  obtain ⟨n, hn⟩ := bound_finite_union hf hfin hsub
  exact exists_open_bound_of_cover hl ⟨n, mem_of_superset hcov hn⟩

/-- Inside an open set containing a closed neighbourhood, one finite initial
segment both covers a smaller neighbourhood and controls its intersections. -/
theorem exists_open_bound [WeaklyLocallyCompactSpace X] (hn : IsKNetwork (⋃ k, B k))
    (hl : ∀ k, LocallyFinite (fun b : B k ↦ b.val)) {x : X} {C U : Set X}
    (hc : IsClosed C) (hx : C ∈ 𝓝 x) (ho : IsOpen U) (hcu : C ⊆ U) :
    ∃ (n : ℕ) (W : Set X), IsOpen W ∧ x ∈ W ∧
      (∀ z ∈ W, ∃ k ≤ n, ∃ M ∈ B k, z ∈ M ∧ M ⊆ U) ∧
      ∀ k ≤ n, ∀ M ∈ B k, (M ∩ W).Nonempty → x ∈ closure M := by
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  obtain ⟨F, hf, hfin, hcov, hsub⟩ :=
    hn _ (hk.inter_right hc) _ ho (inter_subset_right.trans hcu)
  exact exists_open_bound_of_finite_union hl
    ⟨F, hf, hfin, mem_of_superset (inter_mem hxk hx) hcov, hsub⟩

variable [SigmaLocallyFiniteKNetwork X]

/-- Separation of each member from arbitrary disjoint closed sets suffices.
The members of the discrete family can have any cardinality. -/
theorem disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
    (h : WeaklyLocallyCompactSpace X ∨ PointwiseCountableType X)
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i))
    (hd : IsDiscreteFamily F)
    (hs : ∀ i T, IsClosed T → Disjoint (F i) T → SeparatedNhds (F i) T) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) := by
  let T (i : ι) := ⋃ j ∈ ({i}ᶜ : Set ι), F j
  have ht (i : ι) : Disjoint (F i) (T i) := by
    apply disjoint_left.mpr
    intro x hx hxt
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hxt
    exact disjoint_left.mp (hd.pairwiseDisjoint (fun h ↦ hj h.symm)) hx hxj
  choose U V hu hv hfu htv huv using fun i ↦ hs i (T i) (hd.isClosed_biUnion hc _) (ht i)
  choose G H hg hh hfg huh hgh using fun i ↦ hs i (U i)ᶜ (hu i).isClosed_compl
    (disjoint_compl_right.mono_left (hfu i))
  have hsub (i : ι) : closure (G i) ⊆ U i := by
    simpa only [compl_compl] using
      (((hgh i).closure_left (hh i)).mono_right (huh i)).subset_compl_right
  obtain ⟨B, hn, hl⟩ := SigmaLocallyFiniteKNetwork.out (X := X)
  have hlocal (i : ι) (x : F i) :
      ∃ (n : ℕ) (W : Set X), IsOpen W ∧ x.val ∈ W ∧
        (∀ z ∈ W, ∃ k ≤ n, ∃ M ∈ B k, z ∈ M ∧ M ⊆ U i) ∧
        ∀ k ≤ n, ∀ M ∈ B k, (M ∩ W).Nonempty → x.val ∈ closure M := by
    have hx : closure (G i) ∈ 𝓝 x.val :=
      mem_of_superset ((hg i).mem_nhds (hfg i x.property)) subset_closure
    rcases h with hw | ht
    · exact exists_open_bound hn hl isClosed_closure hx (hu i) (hsub i)
    apply exists_open_bound_of_cover hl
    refine HasCountableTypeAt.mem_nhds_of_compact_covers (ht x.val) isClosed_closure hx ?_
    intro L hs hcL
    obtain ⟨F, hf, hfin, hcov, hsU⟩ := hn L hcL _ (hu i) (hs.trans (hsub i))
    obtain ⟨n, hbound⟩ := bound_finite_union hf hfin hsU
    exact ⟨n, hcov.trans hbound⟩
  choose n W hw hx hcov hav using hlocal
  have sep {i j : ι} (hij : i ≠ j) (x : F i) (y : F j) (hle : n i x ≤ n j y) :
      Disjoint (W i x) (W j y) := by
    apply disjoint_left.mpr
    intro z hzi hzj
    obtain ⟨k, hk, M, hm, hz, hmu⟩ := hcov i x z hzi
    have hy := hav j y k (hk.trans hle) M hm ⟨z, hz, hzj⟩
    exact disjoint_left.mp ((huv i).closure_left (hv i)) (closure_mono hmu hy)
      (htv i (mem_iUnion₂.mpr ⟨j, hij.symm, y.property⟩))
  refine ⟨fun i ↦ ⋃ x : F i, W i x, fun i ↦ isOpen_iUnion (hw i),
    fun i x hxi ↦ mem_iUnion.mpr ⟨⟨x, hxi⟩, hx i _⟩, ?_⟩
  intro i j hij
  apply disjoint_left.mpr
  intro z hzi hzj
  obtain ⟨x, hzx⟩ := mem_iUnion.mp hzi
  obtain ⟨y, hzy⟩ := mem_iUnion.mp hzj
  rcases le_total (n i x) (n j y) with h | h
  · exact disjoint_left.mp (sep hij x y h) hzx hzy
  exact disjoint_left.mp (sep hij.symm y x h) hzy hzx

/-- First countable spaces can take singletons as the compact witnesses. -/
theorem disjoint_open_expansion_of_compact_nhds_or_firstCountable
    (h : WeaklyLocallyCompactSpace X ∨ FirstCountableTopology X)
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F)
    (hs : ∀ i T, IsClosed T → Disjoint (F i) T → SeparatedNhds (F i) T) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) :=
  disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
    (h.imp_right (@pointwiseCountableType_of_firstCountable X _)) F hc hd hs

/-- Compact neighbourhoods suffice for the expansion criterion. -/
theorem disjoint_open_expansion [WeaklyLocallyCompactSpace X]
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F)
    (hs : ∀ i T, IsClosed T → Disjoint (F i) T → SeparatedNhds (F i) T) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) :=
  disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
    (.inl inferInstance) F hc hd hs

end SigmaLocallyFiniteKNetwork

variable [SigmaLocallyFiniteKNetwork X]

namespace PseudonormalSpace

variable [PseudonormalSpace X]

/-- Pseudonormality supplies separation for countable closed sets. -/
theorem disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
    (h : WeaklyLocallyCompactSpace X ∨ PointwiseCountableType X)
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F)
    (hcount : ∀ i, (F i).Countable) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) :=
  SigmaLocallyFiniteKNetwork.disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
    h F hc hd fun i _ ↦ out (hcount i) (hc i)

/-- First countability suffices for the countable closed sets case. -/
theorem disjoint_open_expansion_of_compact_nhds_or_firstCountable
    (h : WeaklyLocallyCompactSpace X ∨ FirstCountableTopology X)
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F)
    (hcount : ∀ i, (F i).Countable) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) :=
  disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
    (h.imp_right (@pointwiseCountableType_of_firstCountable X _)) F hc hd hcount

/-- A pseudonormal space with compact neighbourhoods and a σ-locally finite
k-network expands every discrete family of countable closed sets. -/
theorem disjoint_open_expansion [WeaklyLocallyCompactSpace X]
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F)
    (hcount : ∀ i, (F i).Countable) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) :=
  disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
    (.inl inferInstance) F hc hd hcount

/-- The singletons of a closed discrete subspace form a discrete closed family
even in the absence of separation assumptions on the ambient space. -/
private theorem collectionwiseHausdorff_of_compact_nhds_or_pointwiseCountableType
    (h : WeaklyLocallyCompactSpace X ∨ PointwiseCountableType X) :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    let F (i : D) := ({i.val} : Set X)
    have hf : IsDiscreteFamily F := by
      refine isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
        (fun _ _ h ↦ disjoint_singleton.mpr (Subtype.val_injective.ne h)) ?_
      intro J
      apply isClosed_of_subset_discrete_closed _ hd hc
      exact iUnion₂_subset fun i _ ↦ singleton_subset_iff.mpr i.property
    obtain ⟨W, hw, hs, hp⟩ := disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType h F
      (fun i ↦ isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr i.property) hd hc)
      hf (fun _ ↦ countable_singleton _)
    exact ⟨W, hw, fun i ↦ hs i rfl, hp⟩

/-- With compact neighbourhoods and a σ-locally finite k-network,
pseudonormality implies collectionwise Hausdorffness. -/
theorem collectionwiseHausdorff [WeaklyLocallyCompactSpace X] : CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_compact_nhds_or_pointwiseCountableType (.inl inferInstance)

/-- With pointwise countable type and a σ-locally finite k-network,
pseudonormality implies collectionwise Hausdorffness. -/
theorem collectionwiseHausdorff_of_pointwiseCountableType (ht : PointwiseCountableType X) :
    CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_compact_nhds_or_pointwiseCountableType (.inr ht)

/-- With first countability and a σ-locally finite k-network,
pseudonormality implies collectionwise Hausdorffness. -/
theorem collectionwiseHausdorff_of_firstCountable [FirstCountableTopology X] :
    CollectionwiseHausdorffSpace X :=
  collectionwiseHausdorff_of_pointwiseCountableType pointwiseCountableType_of_firstCountable

end PseudonormalSpace

namespace SigmaLocallyFiniteKNetwork

variable [NormalSpace X]

/-- Normality supplies separation for every member of the discrete family. -/
private theorem collectionwiseNormal_of_compact_nhds_or_pointwiseCountableType
    (h : WeaklyLocallyCompactSpace X ∨ PointwiseCountableType X) :
    CollectionwiseNormalSpace X where
  expand S hc hd := disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType h
    (fun i : S ↦ i.val) (fun i ↦ hc _ i.property) hd
    (fun i T ↦ NormalSpace.normal _ T (hc i.val i.property))

/-- With compact neighbourhoods and a σ-locally finite k-network,
normality implies collectionwise normality. -/
theorem collectionwiseNormal [WeaklyLocallyCompactSpace X] : CollectionwiseNormalSpace X :=
  collectionwiseNormal_of_compact_nhds_or_pointwiseCountableType (.inl inferInstance)

/-- With pointwise countable type and a σ-locally finite k-network,
normality implies collectionwise normality. -/
theorem collectionwiseNormal_of_pointwiseCountableType (ht : PointwiseCountableType X) :
    CollectionwiseNormalSpace X :=
  collectionwiseNormal_of_compact_nhds_or_pointwiseCountableType (.inr ht)

/-- With first countability and a σ-locally finite k-network,
normality implies collectionwise normality. -/
theorem collectionwiseNormal_of_firstCountable [FirstCountableTopology X] :
    CollectionwiseNormalSpace X :=
  collectionwiseNormal_of_pointwiseCountableType pointwiseCountableType_of_firstCountable

end SigmaLocallyFiniteKNetwork

end TopologyByExample
