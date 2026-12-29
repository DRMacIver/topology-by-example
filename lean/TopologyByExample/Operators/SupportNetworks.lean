/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase

/-!
# Networks in finite support extensions

Locally finite families in the original space remain locally finite in its
extension. The vertex singletons form one more locally finite family. A
compact set meets only finitely many vertices, and the union of its supports
is compact, so adjoining this extra family also preserves k-networks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*} [TopologicalSpace X]

/-- Vertices indexed by finite sets of equal size form a discrete subspace. -/
theorem isDiscrete_vertices (n : ℕ) :
    IsDiscrete (vertex '' {A : Finset X | A.card = n}) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨A, hA, rfl⟩
  refine ⟨chart A, isOpen_chart A, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨vertex_mem_chart.mpr (Finset.Subset.refl _), mem_image_of_mem _ hA⟩)⟩
  rintro _ ⟨h, B, hB, rfl⟩
  exact congrArg vertex (Finset.eq_of_subset_of_card_le (vertex_mem_chart.mp h)
    ((show A.card = n from hA).trans (show B.card = n from hB).symm).le)

/-- Countably many discrete subspaces suffice in the extension exactly when
they suffice in the original space. -/
theorem sigmaDiscrete_iff : SigmaDiscreteSpace (FiniteSupportExtension X) ↔
    SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.of_injective continuous_base isOpenEmbedding_base.injective,
    fun h ↦ ?_⟩
  obtain ⟨D, hd, hi⟩ := h.out
  let L : ℕ ⊕ ℕ → Set (FiniteSupportExtension X) :=
    Sum.elim (fun n ↦ base '' D n) (fun n ↦ vertex '' {A : Finset X | A.card = n})
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ ⊕ ℕ)
  refine ⟨L ∘ e, eq_univ_of_forall ?_, fun n ↦ ?_⟩
  · rintro (x | A)
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hd.symm ▸ mem_univ x : x ∈ ⋃ n, D n)
      obtain ⟨m, hm⟩ := he (.inl n)
      exact mem_iUnion.mpr ⟨m, by rw [Function.comp_apply, hm]; exact mem_image_of_mem _ hn⟩
    obtain ⟨m, hm⟩ := he (.inr A.card)
    refine mem_iUnion.mpr ⟨m, ?_⟩
    rw [Function.comp_apply, hm]
    exact ⟨A, rfl, rfl⟩
  · rw [Function.comp_apply]
    cases e n with
    | inl k => exact (hi k).image isOpenEmbedding_base.isInducing
    | inr k => exact isDiscrete_vertices k

/-- The singletons of all vertices form a locally finite family. -/
theorem locallyFinite_vertices :
    LocallyFinite (fun A : Finset X ↦ ({vertex A} : Set (FiniteSupportExtension X))) := by
  intro z
  have hz : z ∈ chart (support z) := by
    cases z with
    | base _ => trivial
    | vertex _ => exact Finset.Subset.refl _
  refine ⟨_, (isOpen_chart _).mem_nhds hz, (support z).powerset.finite_toSet.subset ?_⟩
  rintro A ⟨_, rfl, hA⟩
  exact Finset.mem_powerset.mpr (vertex_mem_chart.mp hA)

/-- A locally finite family in the original space is locally finite in the extension. -/
theorem locallyFinite_base {ι : Type*} {N : ι → Set X} (h : LocallyFinite N) :
    LocallyFinite (fun i ↦ base '' N i) := by
  choose V hv hf using h
  intro z
  let U := ⋃ x ∈ (support z : Set X), interior (V x)
  have ho : IsOpen U := isOpen_biUnion fun _ _ ↦ isOpen_interior
  have hs : (support z : Set X) ⊆ U := fun x hx ↦
    mem_iUnion₂.mpr ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hv x)⟩
  refine ⟨_, (isOpen_support_subset ho).mem_nhds hs,
    ((support z).finite_toSet.biUnion fun x _ ↦ hf x).subset ?_⟩
  rintro i ⟨_, ⟨y, hy, rfl⟩, hU⟩
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hU (by simp : y ∈ (support (base y) : Set X)))
  exact mem_iUnion₂.mpr ⟨x, hx, y, hy, interior_subset hxy⟩

private def layers (C : Set (Set (FiniteSupportExtension X))) (N : ℕ → Set (Set X)) :
    ℕ → Set (Set (FiniteSupportExtension X))
  | 0 => C
  | n + 1 => Set.image base '' N n

omit [TopologicalSpace X] in
private theorem iUnion_layers (C : Set (Set (FiniteSupportExtension X)))
    (N : ℕ → Set (Set X)) :
    (⋃ n, layers C N n) = C ∪ Set.image base '' (⋃ n, N n) := by
  rw [← union_iUnion_nat_succ, image_iUnion]
  rfl

private theorem locallyFinite_layers {C : Set (Set (FiniteSupportExtension X))}
    {N : ℕ → Set (Set X)} (hc : LocallyFinite (fun c : C ↦ (c : Set (FiniteSupportExtension X))))
    (hn : ∀ n, LocallyFinite (fun b : N n ↦ (b : Set X))) :
    ∀ n, LocallyFinite (fun b : layers C N n ↦ (b : Set (FiniteSupportExtension X))) := by
  rintro (_ | n)
  · exact hc
  have he : layers C N (n + 1) = range (fun b : N n ↦ base '' (b : Set X)) := by
    ext s
    simp [layers]
  rw [he]
  exact (locallyFinite_base (hn n)).on_range

/-- Add the vertex singletons to the original network. -/
theorem sigmaLocallyFiniteNetwork_iff :
    SigmaLocallyFiniteNetwork (FiniteSupportExtension X) ↔ SigmaLocallyFiniteNetwork X := by
  refine ⟨fun _ ↦ SigmaLocallyFiniteNetwork.of_isInducing isOpenEmbedding_base.isInducing,
    fun h ↦ ?_⟩
  obtain ⟨N, hn, hf⟩ := h.out
  refine ⟨⟨_, ?_, locallyFinite_layers locallyFinite_vertices.on_range hf⟩⟩
  rw [iUnion_layers]
  rintro (x | A) U ho hx
  · obtain ⟨s, hs, hxs, hsu⟩ := hn x _ (isOpen_iff.mp ho).1 hx
    exact ⟨_, Or.inr (mem_image_of_mem _ hs), mem_image_of_mem base hxs, image_subset_iff.mpr hsu⟩
  exact ⟨_, Or.inl (mem_range_self A), rfl, singleton_subset_iff.mpr hx⟩

/-- All supports of points in an open set lie in its original trace. -/
theorem supports_subset_trace {K U : Set (FiniteSupportExtension X)}
    (ho : IsOpen U) (hs : K ⊆ U) : (⋃ z ∈ K, (support z : Set X)) ⊆ base ⁻¹' U := by
  refine iUnion₂_subset ?_
  rintro (x | A) hx y hy
  · obtain rfl : y = x := by simpa using hy
    exact hs hx
  exact (isOpen_iff.mp ho).2 A (hs hx) _ (Finset.singleton_subset_iff.mpr hy)

/-- A finite cover of the supports leaves only finitely many vertices to cover. -/
theorem sigmaLocallyFiniteKNetwork_iff :
    SigmaLocallyFiniteKNetwork (FiniteSupportExtension X) ↔ SigmaLocallyFiniteKNetwork X := by
  refine ⟨fun _ ↦ SigmaLocallyFiniteKNetwork.of_isInducing isOpenEmbedding_base.isInducing,
    fun h ↦ ?_⟩
  obtain ⟨N, hn, hf⟩ := h.out
  refine ⟨⟨_, ?_, locallyFinite_layers locallyFinite_vertices.on_range hf⟩⟩
  rw [iUnion_layers]
  intro K hk U ho hs
  obtain ⟨F, hF, hfin, hc, hu⟩ := hn _ (isCompact_supports hk) _ (isOpen_iff.mp ho).1
    (supports_subset_trace ho hs)
  refine ⟨(fun A ↦ {vertex A}) '' (vertex ⁻¹' K) ∪ Set.image base '' F,
    union_subset_union (image_subset_range _ _) (image_mono hF),
    ((finite_vertices hk).image _).union (hfin.image _), ?_, ?_⟩
  · rintro (x | A) hx
    · have hx' : x ∈ ⋃ z ∈ K, (support z : Set X) := mem_iUnion₂.mpr ⟨base x, hx, by simp⟩
      obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hc hx')
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hs), mem_image_of_mem _ hxs⟩
    exact mem_sUnion.mpr ⟨_, Or.inl ⟨A, hx, rfl⟩, rfl⟩
  · apply sUnion_subset
    rintro _ (⟨A, hA, rfl⟩ | ⟨s, h, rfl⟩)
    · exact singleton_subset_iff.mpr (hs hA)
    exact image_subset_iff.mpr ((subset_sUnion_of_mem h).trans hu)

/-- All vertices lie in the closure of the isolated empty vertex. -/
theorem denseIsolatedPoints_iff :
    DenseIsolatedPoints (FiniteSupportExtension X) ↔ DenseIsolatedPoints X := by
  refine ⟨DenseIsolatedPoints.of_isOpenEmbedding isOpenEmbedding_base, fun h ↦
    DenseIsolatedPoints.iff.mpr ?_⟩
  rintro U ho ⟨x | A, hx⟩
  · obtain ⟨y, hy, hiso⟩ := DenseIsolatedPoints.iff.mp h _ (isOpen_iff.mp ho).1 ⟨x, hx⟩
    refine ⟨base y, hy, ?_⟩
    simpa only [image_singleton] using isOpenEmbedding_base.isOpenMap _ hiso
  exact ⟨vertex ∅, (isOpen_iff.mp ho).2 A hx (vertex ∅) (Finset.empty_subset _),
    isOpen_empty_vertex⟩

/-- Every open set containing a vertex contains the isolated empty vertex. -/
theorem sigmaLocallyFinitePiBase_iff :
    SigmaLocallyFinitePiBase (FiniteSupportExtension X) ↔ SigmaLocallyFinitePiBase X := by
  refine ⟨SigmaLocallyFinitePiBase.of_isOpenEmbedding isOpenEmbedding_base, ?_⟩
  rintro ⟨N, hn, hf⟩
  refine ⟨layers {{vertex ∅}} N, ?_, locallyFinite_layers (locallyFinite_of_finite _) hf⟩
  rw [iUnion_layers]
  constructor
  · rintro _ (rfl | ⟨s, hs, rfl⟩)
    · exact ⟨isOpen_empty_vertex, singleton_nonempty _⟩
    exact ⟨isOpenEmbedding_base.isOpenMap _ (hn.1 _ hs).1, (hn.1 _ hs).2.image _⟩
  rintro U ho ⟨x | A, hx⟩
  · obtain ⟨s, hs, hsu⟩ := hn.2 _ (isOpen_iff.mp ho).1 ⟨x, hx⟩
    exact ⟨_, Or.inr (mem_image_of_mem _ hs), image_subset_iff.mpr hsu⟩
  exact ⟨_, Or.inl rfl, singleton_subset_iff.mpr
    ((isOpen_iff.mp ho).2 A hx (vertex ∅) (Finset.empty_subset _))⟩

end TopologyByExample.FiniteSupportExtension
