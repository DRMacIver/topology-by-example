/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseBernsteinGraph
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Covering properties and separation in graphs on dense sets

A graph on a dense set in `X` contains `X` as a closed set of vertices, and every edge is open. The
edges are copies of the real line in one version and copies of Bernstein's connected set in the
other. Both versions map to the first one by the horizontal coordinate, and neighbourhoods of
vertices are pulled back along this map. This is all that is needed here.

## Main definitions

* `TopologyByExample.EdgeGraph S E G`: the space `G` has vertices `X` and an edge `E` for each pair
  of points of `S` and each index.

## Main statements

* `TopologyByExample.EdgeGraph.metacompactSpace`, `countablyMetacompactSpace`,
  `countablyParacompactSpace`, `paracompactSpace`, `lindelofSpace`, `secondCountableTopology`.
* `TopologyByExample.EdgeGraph.t2Space`, `t25Space`, `functionallyHausdorffSpace`,
  `completelyRegularSpace`, `semiregularSpace`, `not_semiregularSpace`, `normalSpace`,
  `completelyNormalSpace`.
* `TopologyByExample.EdgeGraph.not_pseudocompactSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] {S : Set X} {E G : Type*} [TopologicalSpace E]
  [TopologicalSpace G]

private theorem finite_mem {Y : Type*} {V : Set (Set Y)} {y : Y}
    (h : {a : V | y ∈ (a : Set Y)}.Finite) : {a | a ∈ V ∧ y ∈ a}.Finite :=
  (h.image Subtype.val).subset fun a ha ↦ ⟨⟨a, ha.1⟩, ha.2, rfl⟩

private theorem finite_inter {Y : Type*} {V : Set (Set Y)} {N : Set Y}
    (h : {a : V | ((a : Set Y) ∩ N).Nonempty}.Finite) :
    {a | a ∈ V ∧ (a ∩ N).Nonempty}.Finite :=
  (h.image Subtype.val).subset fun a ha ↦ ⟨⟨a, ha.1⟩, ha.2, rfl⟩

/-- A space with closed vertex set `X` and with open edges `E`, mapped to the real-edge graph. -/
structure EdgeGraph (S : Set X) (E G : Type*) [TopologicalSpace E] [TopologicalSpace G] where
  /-- The vertices. -/
  v : X → G
  /-- The edges. -/
  e : DenseGraphEdge S → E → G
  /-- The horizontal coordinate on an edge. -/
  h : E → ℝ
  /-- The map to the graph with real edges. -/
  π : G → DenseGraph S
  continuous_h : Continuous h
  surjective_h : Function.Surjective h
  continuous_π : Continuous π
  π_v : ∀ x, π (v x) = .v x
  π_e : ∀ i t, π (e i t) = .edge i (h t)
  cover : ∀ z, (∃ x, v x = z) ∨ ∃ i t, e i t = z
  isClosedEmbedding_v : IsClosedEmbedding v
  isOpenEmbedding_e : ∀ i, IsOpenEmbedding (e i)
  nhds_v : ∀ x, ∀ W ∈ 𝓝 (v x), ∃ U ∈ 𝓝 (DenseGraph.v (S := S) x), π ⁻¹' U ⊆ W

/-- The graph with real edges. -/
def DenseGraph.edgeGraph : EdgeGraph S ℝ (DenseGraph S) where
  v := .v
  e := .edge
  h := id
  π := id
  continuous_h := continuous_id
  surjective_h := Function.surjective_id
  continuous_π := continuous_id
  π_v _ := rfl
  π_e _ _ := rfl
  cover z := by
    cases z with
    | v x => exact Or.inl ⟨x, rfl⟩
    | edge i t => exact Or.inr ⟨i, t, rfl⟩
  isClosedEmbedding_v := DenseGraph.isClosedEmbedding_v
  isOpenEmbedding_e := DenseGraph.isOpenEmbedding_edge
  nhds_v _ W hW := ⟨W, hW, Subset.rfl⟩

/-- The graph with Bernstein edges. -/
def DenseBernsteinGraph.edgeGraph :
    EdgeGraph S BernsteinPlane.carrier (DenseBernsteinGraph S) where
  v := .v
  e := .edge
  h := height
  π := project
  continuous_h := cont_height
  surjective_h := height_surjective
  continuous_π := cont_project
  π_v _ := rfl
  π_e _ _ := rfl
  cover z := by
    cases z with
    | v x => exact Or.inl ⟨x, rfl⟩
    | edge i t => exact Or.inr ⟨i, t, rfl⟩
  isClosedEmbedding_v := isClosedEmbedding_v
  isOpenEmbedding_e := isOpenEmbedding_edge
  nhds_v _ _ hW := vertex_nhds hW

namespace EdgeGraph

variable (O : EdgeGraph S E G)
include O

/-- The tube over a set of vertices. -/
def tube (U : Set X) (r : ℝ) : Set G := O.π ⁻¹' DenseGraph.tube S U r

theorem isOpen_tube {U : Set X} (hU : IsOpen U) {r : ℝ} (hr : 0 < r) : IsOpen (O.tube U r) :=
  (DenseGraph.isOpen_tube hU hr).preimage O.continuous_π

@[simp] theorem v_mem_tube {x : X} {U : Set X} {r : ℝ} : O.v x ∈ O.tube U r ↔ x ∈ U := by
  rw [tube, mem_preimage, O.π_v]
  rfl

theorem e_mem_tube {i : DenseGraphEdge S} {t : E} {U : Set X} {r : ℝ} :
    O.e i t ∈ O.tube U r ↔ (i.a.val ∈ U ∧ i.b.val ∈ U) ∨ (i.a.val ∈ U ∧ O.h t < -r) ∨
      (i.b.val ∈ U ∧ r < O.h t) := by
  rw [tube, mem_preimage, O.π_e]
  rfl

theorem exists_tube {x : X} {W : Set G} (hW : W ∈ 𝓝 (O.v x)) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ r : ℝ, 0 < r ∧ O.tube U r ⊆ W := by
  obtain ⟨U, hU, h⟩ := O.nhds_v x W hW
  obtain ⟨V, hV, hx, r, hr, h'⟩ := DenseGraph.tube_basis hU
  exact ⟨V, hV, hx, r, hr, (preimage_mono h').trans h⟩

theorem e_ne_v {i : DenseGraphEdge S} {t : E} {x : X} : O.e i t ≠ O.v x := fun h ↦ by
  have := congrArg O.π h
  rw [O.π_e, O.π_v] at this
  cases this

theorem e_index {i j : DenseGraphEdge S} {s t : E} (h : O.e i s = O.e j t) : i = j := by
  have := congrArg O.π h
  rw [O.π_e, O.π_e] at this
  exact (DenseGraph.edge.inj this).1

theorem v_notMem_image {i : DenseGraphEdge S} {K : Set E} {x : X} : O.v x ∉ O.e i '' K := by
  rintro ⟨t, _, h⟩
  exact O.e_ne_v h

theorem e_mem_image {i j : DenseGraphEdge S} {K : Set E} {t : E} :
    O.e j t ∈ O.e i '' K ↔ i = j ∧ t ∈ K := by
  constructor
  · rintro ⟨s, hs, h⟩
    obtain rfl := O.e_index h
    exact ⟨rfl, (O.isOpenEmbedding_e i).injective h ▸ hs⟩
  · rintro ⟨rfl, h⟩
    exact mem_image_of_mem _ h

theorem isClosed_image [T1Space X] (i : DenseGraphEdge S) {K : Set E} (hK : IsClosed K)
    {a b : ℝ} (hab : K ⊆ O.h ⁻¹' Icc a b) : IsClosed (O.e i '' K) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
  rcases O.cover z with ⟨x, rfl⟩ | ⟨j, t, rfl⟩
  · have hc : IsOpen (DenseGraph.edge i '' Icc a b)ᶜ :=
      (DenseGraph.isClosed_edge_image i isCompact_Icc).isOpen_compl
    refine mem_of_superset ((hc.preimage O.continuous_π).mem_nhds (by simp [O.π_v])) ?_
    rintro _ hz ⟨t, ht, rfl⟩
    exact hz (by rw [O.π_e]; exact mem_image_of_mem _ (hab ht))
  · by_cases hij : i = j
    · subst j
      refine mem_of_superset ((O.isOpenEmbedding_e i).isOpenMap.image_mem_nhds
        (hK.isOpen_compl.mem_nhds fun h ↦ hz (mem_image_of_mem _ h))) ?_
      rintro _ ⟨s, hs, rfl⟩ h
      exact hs (O.e_mem_image.mp h).2
    · refine mem_of_superset ((O.isOpenEmbedding_e j).isOpen_range.mem_nhds (mem_range_self t)) ?_
      rintro _ ⟨s, rfl⟩ h
      exact hij (O.e_mem_image.mp h).1

/-! ### Covering properties -/

/-- A point-finite refinement on the vertices extends to one on the graph. -/
theorem exists_pointFinite [ParacompactSpace E] {C : Set (Set G)} (hC : ∀ u ∈ C, IsOpen u)
    (hCc : ⋃₀ C = univ) {V : Set (Set X)} (hV : ∀ a ∈ V, IsOpen a) (hVc : ⋃₀ V = univ)
    (hVf : ∀ x, {a : V | x ∈ (a : Set X)}.Finite) (hVC : ∀ a ∈ V, ∃ u ∈ C, a ⊆ O.v ⁻¹' u) :
    ∃ W : Set (Set G), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧
      (∀ z, {w : W | z ∈ (w : Set G)}.Finite) ∧ ∀ w ∈ W, ∃ u ∈ C, w ⊆ u := by
  choose! f hf hVf' using hVC
  have hP (i : DenseGraphEdge S) := MetacompactSpace.pointFinite_refinement
    ((fun u ↦ O.e i ⁻¹' u) '' C)
    (forall_mem_image.mpr fun u hu ↦ (hC u hu).preimage (O.isOpenEmbedding_e i).continuous)
    (eq_univ_of_forall fun t ↦ by
      obtain ⟨u, hu, ht⟩ := mem_sUnion.mp (hCc ▸ mem_univ (O.e i t))
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, ht⟩)
  choose P hPo hPc hPf hPC using hP
  let g : Set X → Set G := fun a ↦ f a ∩ O.tube a 1
  refine ⟨g '' V ∪ ⋃ i, image (O.e i) '' P i, ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · rintro _ (⟨a, ha, rfl⟩ | h)
    · exact (hC _ (hf a ha)).inter (O.isOpen_tube (hV a ha) one_pos)
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.mp h
      exact (O.isOpenEmbedding_e i).isOpenMap _ (hPo i p hp)
  · rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · obtain ⟨a, ha, hx⟩ := mem_sUnion.mp (hVc ▸ mem_univ x)
      exact mem_sUnion.mpr ⟨g a, Or.inl (mem_image_of_mem _ ha),
        hVf' a ha hx, O.v_mem_tube.mpr hx⟩
    · obtain ⟨p, hp, ht⟩ := mem_sUnion.mp (hPc i ▸ mem_univ t)
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hp⟩),
        mem_image_of_mem _ ht⟩
  · refine Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · refine ((finite_mem (hVf x)).image g).subset ?_
      rintro _ ⟨⟨w, ⟨a, ha, rfl⟩ | h⟩, hw, rfl⟩
      · exact mem_image_of_mem _ ⟨ha, O.v_mem_tube.mp hw.2⟩
      · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.mp h
        exact (O.v_notMem_image hw).elim
    · refine ((((finite_mem (hVf i.a)).union (finite_mem (hVf i.b))).image g).union
        ((finite_mem (hPf i t)).image (image (O.e i)))).subset ?_
      rintro _ ⟨⟨w, ⟨a, ha, rfl⟩ | h⟩, hw, rfl⟩
      · refine Or.inl (mem_image_of_mem _ ?_)
        rcases O.e_mem_tube.mp hw.2 with h | h | h
        · exact Or.inl ⟨ha, h.1⟩
        · exact Or.inl ⟨ha, h.1⟩
        · exact Or.inr ⟨ha, h.1⟩
      · obtain ⟨j, p, hp, rfl⟩ := mem_iUnion.mp h
        obtain ⟨rfl, ht⟩ := O.e_mem_image.mp hw
        exact Or.inr (mem_image_of_mem _ ⟨hp, ht⟩)
  · rintro _ (⟨a, ha, rfl⟩ | h)
    · exact ⟨f a, hf a ha, inter_subset_left⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.mp h
      obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hPC i p hp
      exact ⟨u, hu, image_subset_iff.mpr h⟩

theorem sUnion_preimage {C : Set (Set G)} (hC : ⋃₀ C = univ) :
    ⋃₀ (preimage O.v '' C) = univ := by
  rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hC, preimage_univ]

/-- The graph is metacompact if the space of vertices is. -/
theorem metacompactSpace [ParacompactSpace E] [MetacompactSpace X] : MetacompactSpace G := by
  refine ⟨fun C hC hCc ↦ ?_⟩
  obtain ⟨V, hV, hVc, hVf, hVC⟩ := MetacompactSpace.pointFinite_refinement (preimage O.v '' C)
    (forall_mem_image.mpr fun u hu ↦ (hC u hu).preimage O.isClosedEmbedding_v.continuous)
    (O.sUnion_preimage hCc)
  exact O.exists_pointFinite hC hCc hV hVc hVf fun a ha ↦ by
    obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hVC a ha
    exact ⟨u, hu, h⟩

/-- The graph is countably metacompact if the space of vertices is. -/
theorem countablyMetacompactSpace [ParacompactSpace E] [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace G := by
  refine ⟨fun C hc hC hCc ↦ ?_⟩
  obtain ⟨V, hV, hVc, hVf, hVC⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (preimage O.v '' C) (hc.image _)
    (forall_mem_image.mpr fun u hu ↦ (hC u hu).preimage O.isClosedEmbedding_v.continuous)
    (O.sUnion_preimage hCc)
  exact O.exists_pointFinite hC hCc hV hVc hVf fun a ha ↦ by
    obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hVC a ha
    exact ⟨u, hu, h⟩

/-- A locally finite refinement on the vertices extends to one on the graph. -/
theorem exists_locallyFinite [ParacompactSpace E] {C : Set (Set G)} (hC : ∀ u ∈ C, IsOpen u)
    (hCc : ⋃₀ C = univ) {V : Set (Set X)} (hV : ∀ a ∈ V, IsOpen a) (hVc : ⋃₀ V = univ)
    (hVf : LocallyFinite fun a : V ↦ (a : Set X)) (hVC : ∀ a ∈ V, ∃ u ∈ C, a ⊆ O.v ⁻¹' u) :
    ∃ W : Set (Set G), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧
      (LocallyFinite fun w : W ↦ (w : Set G)) ∧ ∀ w ∈ W, ∃ u ∈ C, w ⊆ u := by
  choose! f hf hVf' using hVC
  have hP (i : DenseGraphEdge S) := paracompactSpace_iff_sets.1 ‹ParacompactSpace E›
    ((fun u ↦ O.e i ⁻¹' u) '' C)
    (forall_mem_image.mpr fun u hu ↦ (hC u hu).preimage (O.isOpenEmbedding_e i).continuous)
    (eq_univ_of_forall fun t ↦ by
      obtain ⟨u, hu, ht⟩ := mem_sUnion.mp (hCc ▸ mem_univ (O.e i t))
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, ht⟩)
  choose P hPo hPc hPf hPC using hP
  let g : Set X → Set G := fun a ↦ f a ∩ O.tube a 1
  let Q : Set G := ⋃ a ∈ V, g a
  have hgo : ∀ a ∈ V, IsOpen (g a) := fun a ha ↦
    (hC _ (hf a ha)).inter (O.isOpen_tube (hV a ha) one_pos)
  have hQ : IsOpen Q := isOpen_biUnion hgo
  let B (i : DenseGraphEdge S) : Set E :=
    ⋃ s ∈ (O.e i ⁻¹' Q)ᶜ, O.h ⁻¹' Metric.ball (O.h s) 1
  have hB (i) : IsOpen (B i) :=
    isOpen_biUnion fun s _ ↦ Metric.isOpen_ball.preimage O.continuous_h
  let k (i : DenseGraphEdge S) (p : Set E) : Set G := O.e i '' (p ∩ B i)
  refine ⟨g '' V ∪ ⋃ i, k i '' P i, ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · rintro _ (⟨a, ha, rfl⟩ | h)
    · exact hgo a ha
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.mp h
      exact (O.isOpenEmbedding_e i).isOpenMap _ ((hPo i p hp).inter (hB i))
  · by_cases hz : z ∈ Q
    · obtain ⟨a, ha, hz⟩ := mem_iUnion₂.mp hz
      exact mem_sUnion.mpr ⟨g a, Or.inl (mem_image_of_mem _ ha), hz⟩
    rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · obtain ⟨a, ha, hx⟩ := mem_sUnion.mp (hVc ▸ mem_univ x)
      exact (hz (mem_iUnion₂.mpr ⟨a, ha, hVf' a ha hx, O.v_mem_tube.mpr hx⟩)).elim
    · obtain ⟨p, hp, ht⟩ := mem_sUnion.mp (hPc i ▸ mem_univ t)
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hp⟩),
        mem_image_of_mem _ ⟨ht, mem_iUnion₂.mpr ⟨t, hz, Metric.mem_ball_self one_pos⟩⟩⟩
  · suffices ∃ N ∈ 𝓝 z, {w | w ∈ g '' V ∪ ⋃ i, k i '' P i ∧ (w ∩ N).Nonempty}.Finite by
      obtain ⟨N, hN, h⟩ := this
      exact ⟨N, hN, .of_finite_image (f := Subtype.val)
        (h.subset (by rintro _ ⟨w, hw, rfl⟩; exact ⟨w.property, hw⟩))
        Subtype.val_injective.injOn⟩
    rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · have hxQ : O.v x ∈ Q := by
        obtain ⟨a, ha, hx⟩ := mem_sUnion.mp (hVc ▸ mem_univ x)
        exact mem_iUnion₂.mpr ⟨a, ha, hVf' a ha hx, O.v_mem_tube.mpr hx⟩
      obtain ⟨U, hU, hxU, r, hr, hUQ⟩ := O.exists_tube (hQ.mem_nhds hxQ)
      obtain ⟨N, hN, hNf⟩ := hVf x
      obtain ⟨M, hMN, hM, hxM⟩ := mem_nhds_iff.mp hN
      refine ⟨O.tube (U ∩ M) (r + 1), (O.isOpen_tube (hU.inter hM) (by linarith)).mem_nhds
        (O.v_mem_tube.mpr ⟨hxU, hxM⟩), ((finite_inter hNf).image g).subset ?_⟩
      rintro _ ⟨⟨a, ha, rfl⟩ | h, y, hy, hy'⟩
      · refine mem_image_of_mem _ ⟨ha, ?_⟩
        rcases O.cover y with ⟨y, rfl⟩ | ⟨i, t, rfl⟩
        · exact ⟨y, O.v_mem_tube.mp hy.2, hMN (O.v_mem_tube.mp hy').2⟩
        · have h1 := O.e_mem_tube.mp hy.2
          have h2 := O.e_mem_tube.mp hy'
          have : (i.a.val ∈ a ∧ i.a.val ∈ U ∩ M) ∨ (i.b.val ∈ a ∧ i.b.val ∈ U ∩ M) := by
            rcases h1 with h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2
            · exact Or.inl ⟨h1.1, h2.1⟩
            · exact Or.inl ⟨h1.1, h2.1⟩
            · exact Or.inr ⟨h1.2, h2.1⟩
            · exact Or.inl ⟨h1.1, h2.1⟩
            · exact Or.inl ⟨h1.1, h2.1⟩
            · linarith [h1.2, h2.2]
            · exact Or.inr ⟨h1.1, h2.2⟩
            · linarith [h1.2, h2.2]
            · exact Or.inr ⟨h1.1, h2.1⟩
          exact this.elim (fun h ↦ ⟨_, h.1, hMN h.2.2⟩) fun h ↦ ⟨_, h.1, hMN h.2.2⟩
      · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.mp h
        obtain ⟨t, ⟨-, ht⟩, rfl⟩ := hy
        obtain ⟨s, hs, hst⟩ := mem_iUnion₂.mp ht
        have hst : |O.h t - O.h s| < 1 := hst
        rw [abs_lt] at hst
        refine (hs (hUQ (O.e_mem_tube.mpr ?_))).elim
        rcases O.e_mem_tube.mp hy' with h | h | h
        · exact Or.inl ⟨h.1.1, h.2.1⟩
        · exact Or.inr (Or.inl ⟨h.1.1, by linarith [h.2]⟩)
        · exact Or.inr (Or.inr ⟨h.1.1, by linarith [h.2]⟩)
    · obtain ⟨N, hN, hNf⟩ := hPf i t
      have pt (x : X) : {a | a ∈ V ∧ x ∈ a}.Finite := by
        obtain ⟨M, hM, hMf⟩ := hVf x
        exact (finite_inter hMf).subset fun a ha ↦ ⟨ha.1, x, ha.2, mem_of_mem_nhds hM⟩
      refine ⟨O.e i '' N, (O.isOpenEmbedding_e i).isOpenMap.image_mem_nhds hN,
        ((((pt i.a).union (pt i.b)).image g).union ((finite_inter hNf).image (k i))).subset ?_⟩
      rintro _ ⟨⟨a, ha, rfl⟩ | h, y, hy, s, hs, rfl⟩
      · refine Or.inl (mem_image_of_mem _ ?_)
        rcases O.e_mem_tube.mp hy.2 with h | h | h
        · exact Or.inl ⟨ha, h.1⟩
        · exact Or.inl ⟨ha, h.1⟩
        · exact Or.inr ⟨ha, h.1⟩
      · obtain ⟨j, p, hp, rfl⟩ := mem_iUnion.mp h
        obtain ⟨rfl, hs'⟩ := O.e_mem_image.mp hy
        exact Or.inr (mem_image_of_mem _ ⟨hp, s, hs'.1, hs⟩)
  · rintro _ (⟨a, ha, rfl⟩ | h)
    · exact ⟨f a, hf a ha, inter_subset_left⟩
    · obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.mp h
      obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hPC i p hp
      exact ⟨u, hu, image_subset_iff.mpr (inter_subset_left.trans h)⟩

/-- The graph is countably paracompact if the space of vertices is. -/
theorem countablyParacompactSpace [ParacompactSpace E] [CountablyParacompactSpace X] :
    CountablyParacompactSpace G := by
  refine ⟨fun C hc hC hCc ↦ ?_⟩
  obtain ⟨V, hV, hVc, hVf, hVC⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (preimage O.v '' C) (hc.image _)
    (forall_mem_image.mpr fun u hu ↦ (hC u hu).preimage O.isClosedEmbedding_v.continuous)
    (O.sUnion_preimage hCc)
  exact O.exists_locallyFinite hC hCc hV hVc hVf fun a ha ↦ by
    obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hVC a ha
    exact ⟨u, hu, h⟩

/-- The graph is paracompact if the space of vertices is. -/
theorem paracompactSpace [ParacompactSpace E] [ParacompactSpace X] : ParacompactSpace G := by
  refine paracompactSpace_iff_sets.2 fun C hC hCc ↦ ?_
  obtain ⟨V, hV, hVc, hVf, hVC⟩ := paracompactSpace_iff_sets.1 ‹ParacompactSpace X›
    (preimage O.v '' C)
    (forall_mem_image.mpr fun u hu ↦ (hC u hu).preimage O.isClosedEmbedding_v.continuous)
    (O.sUnion_preimage hCc)
  exact O.exists_locallyFinite hC hCc hV hVc hVf fun a ha ↦ by
    obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hVC a ha
    exact ⟨u, hu, h⟩

/-- With countably many edges the graph is Lindelöf if the space of vertices is. -/
theorem lindelofSpace [Countable S] [LindelofSpace E] [LindelofSpace X] : LindelofSpace G := by
  have h : (univ : Set G) = range O.v ∪ ⋃ i, range (O.e i) := by
    refine (eq_univ_of_forall fun z ↦ ?_).symm
    rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · exact Or.inl (mem_range_self x)
    · exact Or.inr (mem_iUnion.mpr ⟨i, mem_range_self t⟩)
  refine ⟨h ▸ (isLindelof_range O.isClosedEmbedding_v.continuous).union
    (isLindelof_iUnion fun i ↦ isLindelof_range (O.isOpenEmbedding_e i).continuous)⟩

/-- With countably many edges the graph is second countable if the space of vertices is. -/
theorem secondCountableTopology [Countable S] [SecondCountableTopology E]
    [SecondCountableTopology X] : SecondCountableTopology G := by
  let b : Set (Set G) := (range fun p : countableBasis X × ℕ ↦ O.tube p.1 (p.2 + 1)) ∪
    range fun p : DenseGraphEdge S × countableBasis E ↦ O.e p.1 '' p.2
  have hb : IsTopologicalBasis b := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z W hz hW ↦ ?_
    · rintro _ (⟨p, rfl⟩ | ⟨p, rfl⟩)
      · exact O.isOpen_tube (isOpen_of_mem_countableBasis p.1.property) (by positivity)
      · exact (O.isOpenEmbedding_e _).isOpenMap _ (isOpen_of_mem_countableBasis p.2.property)
    · rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
      · obtain ⟨U, hU, hx, r, hr, h⟩ := O.exists_tube (hW.mem_nhds hz)
        obtain ⟨B, hB, hxB, hBU⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hx hU
        obtain ⟨n, hn⟩ := exists_nat_ge r
        exact ⟨_, Or.inl ⟨⟨⟨B, hB⟩, n⟩, rfl⟩, O.v_mem_tube.mpr hxB,
          (preimage_mono (DenseGraph.tube_mono hBU (by linarith))).trans h⟩
      · obtain ⟨B, hB, htB, hBW⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open
          (show t ∈ O.e i ⁻¹' W from hz) (hW.preimage (O.isOpenEmbedding_e i).continuous)
        exact ⟨_, Or.inr ⟨⟨i, ⟨B, hB⟩⟩, rfl⟩, mem_image_of_mem _ htB, image_subset_iff.mpr hBW⟩
  exact hb.secondCountableTopology ((countable_range _).union (countable_range _))

/-! ### Continuous functions -/

omit O in
private theorem clamp_nonneg (s : ℝ) : 0 ≤ max 0 (min 1 s) := le_max_left _ _

/-- The values on an edge of the extension of a function with values `a` and `b` at the ends. -/
def _root_.TopologyByExample.DenseGraph.interpolate (r a b t : ℝ) : ℝ :=
  min a b + (a - min a b) * max 0 (min 1 (-t - r)) + (b - min a b) * max 0 (min 1 (t - r))

omit O in
theorem interpolate_mem {r a b c d t : ℝ} (hr : 0 ≤ r) (ha : a ∈ Icc c d) (hb : b ∈ Icc c d) :
    DenseGraph.interpolate r a b t ∈ Icc c d := by
  have h0 := clamp_nonneg (-t - r)
  have h1 := clamp_nonneg (t - r)
  have h2 : max 0 (min 1 (-t - r)) ≤ 1 := max_le zero_le_one (min_le_left _ _)
  have h3 : max 0 (min 1 (t - r)) ≤ 1 := max_le zero_le_one (min_le_left _ _)
  have ha' := sub_nonneg.mpr (min_le_left a b)
  have hb' := sub_nonneg.mpr (min_le_right a b)
  have hc := le_min ha.1 hb.1
  unfold DenseGraph.interpolate
  constructor
  · nlinarith [mul_nonneg ha' h0, mul_nonneg hb' h1]
  · rcases le_total t 0 with ht | ht
    · have : max 0 (min 1 (t - r)) = 0 := max_eq_left ((min_le_right _ _).trans (by linarith))
      rw [this]
      nlinarith [mul_le_of_le_one_right ha' h2, ha.2]
    · have : max 0 (min 1 (-t - r)) = 0 := max_eq_left ((min_le_right _ _).trans (by linarith))
      rw [this]
      nlinarith [mul_le_of_le_one_right hb' h3, hb.2]

omit O in
theorem interpolate_left {r a b t : ℝ} (hr : 0 ≤ r) (ht : t < -(r + 1)) :
    DenseGraph.interpolate r a b t = a := by
  have h1 : max 0 (min 1 (-t - r)) = 1 := by
    rw [min_eq_left (by linarith), max_eq_right zero_le_one]
  have h2 : max 0 (min 1 (t - r)) = 0 := max_eq_left ((min_le_right _ _).trans (by linarith))
  rw [DenseGraph.interpolate, h1, h2]
  ring

omit O in
theorem interpolate_right {r a b t : ℝ} (hr : 0 ≤ r) (ht : r + 1 < t) :
    DenseGraph.interpolate r a b t = b := by
  have h1 : max 0 (min 1 (t - r)) = 1 := by
    rw [min_eq_left (by linarith), max_eq_right zero_le_one]
  have h2 : max 0 (min 1 (-t - r)) = 0 := max_eq_left ((min_le_right _ _).trans (by linarith))
  rw [DenseGraph.interpolate, h1, h2]
  ring

/-- Extend a function on the vertices to the graph. -/
def _root_.TopologyByExample.DenseGraph.extend (f : X → ℝ) (r : ℝ) : DenseGraph S → ℝ
  | .v x => f x
  | .edge i t => DenseGraph.interpolate r (f i.a) (f i.b) t

omit O in
theorem continuous_extend {f : X → ℝ} (hf : Continuous f) {r : ℝ} (hr : 0 ≤ r) :
    Continuous (DenseGraph.extend (S := S) f r) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  cases z with
  | v x =>
    refine Metric.nhds_basis_closedBall.tendsto_right_iff.mpr fun ε hε ↦ ?_
    have hU : IsOpen (f ⁻¹' Metric.ball (f x) ε) := Metric.isOpen_ball.preimage hf
    refine mem_of_superset ((DenseGraph.isOpen_tube hU (show 0 < r + 1 by linarith)).mem_nhds
      (show DenseGraph.v x ∈ _ from Metric.mem_ball_self hε)) ?_
    have hs := Metric.ball_subset_closedBall (x := f x) (ε := ε)
    rintro (y | ⟨i, t⟩) hy
    · exact hs hy
    · rcases hy with h | h | h
      · have h1 := hs h.1
        have h2 := hs h.2
        rw [Real.closedBall_eq_Icc] at h1 h2
        change DenseGraph.interpolate _ _ _ _ ∈ Metric.closedBall _ _
        rw [Real.closedBall_eq_Icc]
        exact interpolate_mem hr h1 h2
      · change DenseGraph.interpolate _ _ _ _ ∈ Metric.closedBall _ _
        rw [interpolate_left hr h.2]
        exact hs h.1
      · change DenseGraph.interpolate _ _ _ _ ∈ Metric.closedBall _ _
        rw [interpolate_right hr h.2]
        exact hs h.1
  | edge i t =>
    refine (DenseGraph.isOpenEmbedding_edge i).continuousAt_iff.mp ?_
    refine Continuous.continuousAt (f := fun t ↦ DenseGraph.interpolate r (f i.a) (f i.b) t) ?_
    unfold DenseGraph.interpolate
    fun_prop

omit [TopologicalSpace X] O in
/-- The extension of a function that vanishes off `U` vanishes off a tube over `U`. -/
theorem extend_eq_zero {f : X → ℝ} (h0 : ∀ x, 0 ≤ f x) {U : Set X} (hU : ∀ x ∉ U, f x = 0)
    {r : ℝ} {z : DenseGraph S} (hz : z ∉ DenseGraph.tube S U r) :
    DenseGraph.extend f r z = 0 := by
  cases z with
  | v x => exact hU x hz
  | edge i t =>
    change DenseGraph.interpolate r _ _ _ = 0
    unfold DenseGraph.interpolate
    have hz : ¬((i.a.val ∈ U ∧ i.b.val ∈ U) ∨ (i.a.val ∈ U ∧ t < -r) ∨
      (i.b.val ∈ U ∧ r < t)) := hz
    by_cases ha : i.a.val ∈ U
    · have hb : i.b.val ∉ U := fun h ↦ hz (Or.inl ⟨ha, h⟩)
      have ht : -r ≤ t := not_lt.mp fun h ↦ hz (Or.inr (Or.inl ⟨ha, h⟩))
      rw [hU _ hb, min_eq_right (h0 _), max_eq_left (a := (0 : ℝ)) (b := min 1 (-t - r))
        ((min_le_right _ _).trans (by linarith))]
      ring
    · by_cases hb : i.b.val ∈ U
      · have ht : t ≤ r := not_lt.mp fun h ↦ hz (Or.inr (Or.inr ⟨hb, h⟩))
        rw [hU _ ha, min_eq_left (h0 _), max_eq_left (a := (0 : ℝ)) (b := min 1 (t - r))
          ((min_le_right _ _).trans (by linarith))]
        ring
      · rw [hU _ ha, hU _ hb]
        simp

/-- A continuous function on the vertices extends continuously to the graph. -/
theorem exists_extend {f : X → ℝ} (hf : Continuous f) : ∃ F : C(G, ℝ), ∀ x, F (O.v x) = f x :=
  ⟨⟨_, (continuous_extend hf le_rfl).comp O.continuous_π⟩, fun x ↦ by
    change DenseGraph.extend f 0 (O.π (O.v x)) = f x
    rw [O.π_v]
    rfl⟩

/-- A point on an edge has continuous bump functions with arbitrarily small support. -/
theorem exists_bump [T1Space X] [CompletelyRegularSpace E] (i : DenseGraphEdge S) (t : E)
    {W : Set G} (hW : IsOpen W) (ht : O.e i t ∈ W) :
    ∃ F : C(G, ℝ), F (O.e i t) = 1 ∧ (∀ z ∉ W, F z = 0) ∧ ∀ z, F z ∈ Icc (0 : ℝ) 1 := by
  let V : Set E := O.e i ⁻¹' W ∩ O.h ⁻¹' Ioo (O.h t - 1) (O.h t + 1)
  have hV : IsOpen V := (hW.preimage (O.isOpenEmbedding_e i).continuous).inter
    (isOpen_Ioo.preimage O.continuous_h)
  obtain ⟨f, hf, hft, hfV⟩ := CompletelyRegularSpace.completely_regular t Vᶜ hV.isClosed_compl
    (not_not.mpr ⟨ht, by simp⟩)
  let g : E → ℝ := fun s ↦ 1 - f s
  have hg : Continuous g := continuous_const.sub (continuous_subtypeVal.comp hf)
  have hgV : ∀ s ∉ V, g s = 0 := fun s hs ↦ by
    have : f s = 1 := hfV hs
    simp [g, this]
  classical
  let F : G → ℝ := fun z ↦ if h : ∃ s, O.e i s = z then g h.choose else 0
  have Fe (s : E) : F (O.e i s) = g s := by
    have h : ∃ s', O.e i s' = O.e i s := ⟨s, rfl⟩
    have := (O.isOpenEmbedding_e i).injective h.choose_spec
    simp only [F, dite_eq_left h, this]
  have F0 (z : G) (h : z ∉ O.e i '' V) : F z = 0 := by
    by_cases k : ∃ s, O.e i s = z
    · obtain ⟨s, rfl⟩ := k
      rw [Fe, hgV s fun hs ↦ h (mem_image_of_mem _ hs)]
    · simp only [F, dite_eq_right k]
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases k : ∃ s, O.e i s = z
    · obtain ⟨s, rfl⟩ := k
      refine (O.isOpenEmbedding_e i).continuousAt_iff.mp ?_
      rw [show F ∘ O.e i = g from funext Fe]
      exact hg.continuousAt
    · have hc := O.isClosed_image i (isClosed_Icc.preimage O.continuous_h)
        (Subset.refl (O.h ⁻¹' Icc (O.h t - 1) (O.h t + 1)))
      refine (continuousAt_const (y := (0 : ℝ))).congr
        (mem_of_superset (hc.isOpen_compl.mem_nhds ?_) fun y hy ↦ (F0 y fun h ↦ hy ?_).symm)
      · rintro ⟨s, _, h⟩
        exact k ⟨s, h⟩
      · have hVc : V ⊆ O.h ⁻¹' Icc (O.h t - 1) (O.h t + 1) := fun s hs ↦ Ioo_subset_Icc_self hs.2
        exact image_mono hVc h
  refine ⟨⟨F, hF⟩, ?_, fun z hz ↦ F0 z ?_, fun z ↦ ?_⟩
  · change F _ = 1
    rw [Fe]
    simp [g, hft]
  · rintro ⟨s, hs, rfl⟩
    exact hz hs.1
  · change F z ∈ _
    by_cases k : ∃ s, O.e i s = z
    · obtain ⟨s, rfl⟩ := k
      rw [Fe]
      exact ⟨sub_nonneg.mpr (f s).property.2, sub_le_self _ (f s).property.1⟩
    · rw [F0 z fun h ↦ k (by obtain ⟨s, _, h⟩ := h; exact ⟨s, h⟩)]
      exact ⟨le_rfl, zero_le_one⟩

/-! ### Separation -/

/-- To separate the points of the graph it suffices to separate vertices. -/
theorem separated_or [T1Space X] [CompletelyRegularSpace E] [T1Space G] {z w : G} (h : z ≠ w) :
    (∃ F : C(G, ℝ), F z ≠ F w) ∨ ∃ x y, x ≠ y ∧ O.v x = z ∧ O.v y = w := by
  rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
  · rcases O.cover w with ⟨y, rfl⟩ | ⟨i, t, rfl⟩
    · exact Or.inr ⟨x, y, fun k ↦ h (k ▸ rfl), rfl, rfl⟩
    · obtain ⟨F, h1, h0, -⟩ := O.exists_bump i t isOpen_compl_singleton h.symm
      exact Or.inl ⟨F, by rw [h1, h0 _ (by simp)]; exact zero_ne_one⟩
  · obtain ⟨F, h1, h0, -⟩ := O.exists_bump i t isOpen_compl_singleton h
    exact Or.inl ⟨F, by rw [h1, h0 _ (by simp)]; exact one_ne_zero⟩

/-- Tubes over disjoint sets are disjoint. -/
theorem disjoint_tube {U V : Set X} (h : Disjoint U V) :
    Disjoint (O.tube U 1) (O.tube V 1) := by
  have hd {x : X} (hx : x ∈ U) (hy : x ∈ V) : False := disjoint_left.mp h hx hy
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
  · exact hd (O.v_mem_tube.mp hz) (O.v_mem_tube.mp hz')
  · rcases O.e_mem_tube.mp hz with a | a | a <;> rcases O.e_mem_tube.mp hz' with b | b | b
    · exact hd a.1 b.1
    · exact hd a.1 b.1
    · exact hd a.2 b.1
    · exact hd a.1 b.1
    · exact hd a.1 b.1
    · linarith [a.2, b.2]
    · exact hd a.1 b.2
    · linarith [a.2, b.2]
    · exact hd a.1 b.1

/-- The graph is Hausdorff if the space of vertices is. -/
theorem t2Space [T2Space X] [CompletelyRegularSpace E] [T1Space G] : T2Space G := by
  refine ⟨fun z w h ↦ ?_⟩
  rcases O.separated_or h with ⟨F, hF⟩ | ⟨x, y, hxy, rfl, rfl⟩
  · obtain ⟨U, V, hU, hV, hz, hw, hd⟩ := t2_separation hF
    exact ⟨_, _, hU.preimage F.continuous, hV.preimage F.continuous, hz, hw, hd.preimage F⟩
  · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hxy
    exact ⟨_, _, O.isOpen_tube hU one_pos, O.isOpen_tube hV one_pos, O.v_mem_tube.mpr hx,
      O.v_mem_tube.mpr hy, O.disjoint_tube hd⟩

theorem closure_tube_subset {U : Set X} {r s : ℝ} (hs : 0 < s) (hr : s < r) :
    closure (O.tube U r) ⊆ O.tube (closure U) s := by
  have hc := (DenseGraph.isClosed_closedTube (S := S) (isClosed_closure (s := U))
    (hs.trans hr)).preimage O.continuous_π
  refine (closure_minimal (fun z hz ↦ ?_) hc).trans fun z hz ↦ ?_
  · rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · rw [mem_preimage, O.π_v]
      exact subset_closure (O.v_mem_tube.mp hz)
    · rw [mem_preimage, O.π_e]
      rcases O.e_mem_tube.mp hz with a | a | a
      · exact Or.inl ⟨subset_closure a.1, subset_closure a.2⟩
      · exact Or.inr (Or.inl ⟨subset_closure a.1, a.2.le⟩)
      · exact Or.inr (Or.inr ⟨subset_closure a.1, a.2.le⟩)
  · rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · rw [mem_preimage, O.π_v] at hz
      exact O.v_mem_tube.mpr hz
    · rw [mem_preimage, O.π_e] at hz
      refine O.e_mem_tube.mpr ?_
      rcases hz with a | a | a
      · exact Or.inl a
      · exact Or.inr (Or.inl ⟨a.1, a.2.trans_lt (neg_lt_neg hr)⟩)
      · exact Or.inr (Or.inr ⟨a.1, hr.trans_le a.2⟩)

omit O in
private theorem t25_iff {Y : Type*} [TopologicalSpace Y] : T25Space Y ↔
    ∀ x y : Y, x ≠ y → ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      Disjoint (closure U) (closure V) := by
  constructor
  · intro _ x y h
    obtain ⟨U, hU, hUo, V, hV, hVo, hd⟩ := exists_open_nhds_disjoint_closure h
    exact ⟨U, V, hUo, hVo, hU, hV, hd⟩
  · refine fun h ↦ ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := h x y hxy
    exact Filter.disjoint_of_disjoint_of_mem hd (mem_lift' (hU.mem_nhds hx))
      (mem_lift' (hV.mem_nhds hy))

/-- Distinct points of the graph have disjoint closed neighbourhoods if this holds on vertices. -/
theorem t25Space [T25Space X] [CompletelyRegularSpace E] [T1Space G] : T25Space G := by
  refine t25_iff.mpr fun z w h ↦ ?_
  rcases O.separated_or h with ⟨F, hF⟩ | ⟨x, y, hxy, rfl, rfl⟩
  · obtain ⟨U, V, hU, hV, hz, hw, hd⟩ := t25_iff.mp inferInstance _ _ hF
    exact ⟨_, _, hU.preimage F.continuous, hV.preimage F.continuous, hz, hw,
      (hd.preimage F).mono (F.continuous.closure_preimage_subset _)
        (F.continuous.closure_preimage_subset _)⟩
  · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t25_iff.mp ‹T25Space X› _ _ hxy
    exact ⟨_, _, O.isOpen_tube hU two_pos, O.isOpen_tube hV two_pos, O.v_mem_tube.mpr hx,
      O.v_mem_tube.mpr hy, (O.disjoint_tube hd).mono
        (O.closure_tube_subset one_pos one_lt_two) (O.closure_tube_subset one_pos one_lt_two)⟩

/-- Continuous functions separate the points of the graph if they separate vertices. -/
theorem functionallyHausdorffSpace [T1Space X] [FunctionallyHausdorffSpace X]
    [CompletelyRegularSpace E] [T1Space G] : FunctionallyHausdorffSpace G := by
  refine functionallyHausdorffSpace_iff_real.mpr fun z w h ↦ ?_
  rcases O.separated_or h with h | ⟨x, y, hxy, rfl, rfl⟩
  · exact h
  · obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp ‹_› x y hxy
    obtain ⟨F, hF⟩ := O.exists_extend f.continuous
    exact ⟨F, by rwa [hF, hF]⟩

/-- The graph over a completely regular T₁ space is completely regular. -/
theorem completelyRegularSpace [T1Space X] [CompletelyRegularSpace X] [CompletelyRegularSpace E] :
    CompletelyRegularSpace G := by
  suffices ∀ z : G, ∀ W : Set G, IsOpen W → z ∈ W → ∃ F : C(G, ℝ), F z = 1 ∧
      (∀ w ∉ W, F w = 0) ∧ ∀ w, F w ∈ Icc (0 : ℝ) 1 by
    refine ⟨fun z K hK hz ↦ ?_⟩
    obtain ⟨F, h1, h0, h⟩ := this z Kᶜ hK.isOpen_compl hz
    refine ⟨fun w ↦ ⟨1 - F w, sub_nonneg.mpr (h w).2, sub_le_self _ (h w).1⟩, by fun_prop, ?_, ?_⟩
    · exact Subtype.ext (by simp [h1])
    · exact fun w hw ↦ Subtype.ext (by simp [h0 w (not_not.mpr hw)])
  intro z W hW hz
  rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
  · obtain ⟨U, hU, hx, r, hr, h⟩ := O.exists_tube (hW.mem_nhds hz)
    obtain ⟨f, hf, hfx, hfU⟩ := CompletelyRegularSpace.completely_regular x Uᶜ hU.isClosed_compl
      (not_not.mpr hx)
    let g : X → ℝ := fun y ↦ 1 - f y
    have hg : Continuous g := continuous_const.sub (continuous_subtypeVal.comp hf)
    have hg' (y) : g y ∈ Icc (0 : ℝ) 1 :=
      ⟨sub_nonneg.mpr (f y).property.2, sub_le_self _ (f y).property.1⟩
    have hgU : ∀ y ∉ U, g y = 0 := fun y hy ↦ by
      have : f y = 1 := hfU hy
      simp [g, this]
    refine ⟨⟨_, (continuous_extend hg hr.le).comp O.continuous_π⟩, ?_, fun w hw ↦ ?_, fun w ↦ ?_⟩
    · change DenseGraph.extend g r (O.π (O.v x)) = 1
      rw [O.π_v]
      change g x = 1
      simp [g, hfx]
    · exact extend_eq_zero (fun y ↦ (hg' y).1) hgU fun k ↦ hw (h k)
    · change DenseGraph.extend g r (O.π w) ∈ _
      cases O.π w with
      | v y => exact hg' y
      | edge i t => exact interpolate_mem hr.le (hg' _) (hg' _)
  · exact O.exists_bump i t hW hz

omit O in
private theorem semiregular_iff {Y : Type*} [TopologicalSpace Y] : SemiregularSpace Y ↔
    ∀ x : Y, ∀ W : Set Y, IsOpen W → x ∈ W → ∃ U : Set Y, IsOpen U ∧ x ∈ U ∧
      interior (closure U) ⊆ W := by
  constructor
  · intro h x W hW hx
    obtain ⟨U, hU, hxU, hUW⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hx hW
    have hU : interior (closure U) = U := hU
    exact ⟨U, hU ▸ isOpen_interior, hxU, hU.trans_subset hUW⟩
  · refine fun h ↦ ⟨isTopologicalBasis_of_isOpen_of_nhds
      (fun U (hU : interior (closure U) = U) ↦ hU ▸ isOpen_interior) fun x W hx hW ↦ ?_⟩
    obtain ⟨U, hU, hxU, hUW⟩ := h x W hW hx
    exact ⟨_, interior_closure_idem, hU.subset_interior_closure hxU, hUW⟩

/-- The graph over a semiregular T₁ space is semiregular. -/
theorem semiregularSpace [T1Space X] [SemiregularSpace X] [RegularSpace E] :
    SemiregularSpace G := by
  refine semiregular_iff.mpr fun z W hW hz ↦ ?_
  rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
  · obtain ⟨U, hU, hx, r, hr, h⟩ := O.exists_tube (hW.mem_nhds hz)
    obtain ⟨V, hV, hxV, hVU⟩ := semiregular_iff.mp ‹_› x U hU hx
    refine ⟨O.tube V (r + 1), O.isOpen_tube hV (by linarith), O.v_mem_tube.mpr hxV,
      Subset.trans (fun w hw ↦ ?_) h⟩
    have hsub := O.closure_tube_subset (U := V) hr (lt_add_one r)
    rcases O.cover w with ⟨y, rfl⟩ | ⟨i, t, rfl⟩
    · refine O.v_mem_tube.mpr (hVU (mem_interior.mpr ⟨_, fun a ha ↦ ?_,
        isOpen_interior.preimage O.isClosedEmbedding_v.continuous, hw⟩))
      exact O.v_mem_tube.mp (hsub (interior_subset ha))
    · have ht : t ∈ closure (O.e i ⁻¹' O.tube V (r + 1)) := by
        rw [← (O.isOpenEmbedding_e i).isOpenMap.preimage_closure_eq_closure_preimage
          (O.isOpenEmbedding_e i).continuous]
        exact (interior_subset hw : O.e i t ∈ closure _)
      have hVU' : V ⊆ U := hV.subset_interior_closure.trans hVU
      let C : Set E := {_s : E | i.a.val ∈ V ∧ i.b.val ∈ V} ∪
        ({_s : E | i.a.val ∈ V} ∩ O.h ⁻¹' Iic (-(r + 1)) ∪
          {_s : E | i.b.val ∈ V} ∩ O.h ⁻¹' Ici (r + 1))
      have hc : IsClosed C :=
        isClosed_const.union ((isClosed_const.inter (isClosed_Iic.preimage O.continuous_h)).union
          (isClosed_const.inter (isClosed_Ici.preimage O.continuous_h)))
      have hs : O.e i ⁻¹' O.tube V (r + 1) ⊆ C := fun s hs ↦
        (O.e_mem_tube.mp hs).imp_right (Or.imp (And.imp_right le_of_lt) (And.imp_right le_of_lt))
      refine O.e_mem_tube.mpr ?_
      rcases closure_minimal hs hc ht with k | k | k
      · exact Or.inl ⟨hVU' k.1, hVU' k.2⟩
      · exact Or.inr (Or.inl ⟨hVU' k.1, lt_of_le_of_lt k.2 (by linarith)⟩)
      · exact Or.inr (Or.inr ⟨hVU' k.1, lt_of_lt_of_le (by linarith) k.2⟩)
  · obtain ⟨K, hK, hKc, hKW⟩ := exists_mem_nhds_isClosed_subset (inter_mem
      ((hW.preimage (O.isOpenEmbedding_e i).continuous).mem_nhds hz)
      ((isOpen_Ioo.preimage O.continuous_h).mem_nhds
        (show O.h t ∈ Ioo (O.h t - 1) (O.h t + 1) by simp)))
    have hc := O.isClosed_image i hKc fun s hs ↦ Ioo_subset_Icc_self (hKW hs).2
    exact ⟨_, (O.isOpenEmbedding_e i).isOpenMap _ isOpen_interior,
      mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hK), interior_subset.trans
        ((closure_minimal (image_mono interior_subset) hc).trans
          (image_subset_iff.mpr fun s hs ↦ (hKW hs).1))⟩

/-- The graph is not semiregular if a point `x` of the base has an open neighbourhood `U` such that
every smaller open neighbourhood `V` of `x` has a point `y` outside `U` in its closure at which no
edge ends and for which `V ∪ {y}` is open. -/
theorem not_semiregularSpace {x : X} {U : Set X} (hU : IsOpen U) (hx : x ∈ U)
    (h : ∀ V : Set X, IsOpen V → x ∈ V →
      ∃ y ∈ closure V, y ∉ U ∧ y ∉ S ∧ IsOpen (insert y V)) : ¬SemiregularSpace G := by
  intro hs
  obtain ⟨W, hW, hxW, hWU⟩ := semiregular_iff.mp hs _ _ (O.isOpen_tube hU one_pos)
    (O.v_mem_tube.mpr hx)
  obtain ⟨V, hV, hxV, r, hr, hVW⟩ := O.exists_tube (hW.mem_nhds hxW)
  obtain ⟨y, hyV, hyU, hyS, hy⟩ := h V hV hxV
  have hVt : O.v '' V ⊆ W := by
    rintro _ ⟨a, ha, rfl⟩
    exact hVW (O.v_mem_tube.mpr ha)
  have hyc : O.v y ∈ closure W :=
    (closure_mono hVt
      (image_closure_subset_closure_image O.isClosedEmbedding_v.continuous
        (mem_image_of_mem _ hyV)))
  have hm (a : S) (ha : a.val ∈ insert y V) : a.val ∈ V :=
    ha.resolve_left fun e ↦ hyS (e ▸ a.property)
  have hsub : O.tube (insert y V) r ⊆ closure W := by
    intro z hz
    rcases O.cover z with ⟨a, rfl⟩ | ⟨i, t, rfl⟩
    · rcases O.v_mem_tube.mp hz with rfl | ha
      · exact hyc
      · exact subset_closure (hVW (O.v_mem_tube.mpr ha))
    · refine subset_closure (hVW (O.e_mem_tube.mpr ?_))
      exact (O.e_mem_tube.mp hz).imp (fun k ↦ ⟨hm _ k.1, hm _ k.2⟩)
        (Or.imp (fun k ↦ ⟨hm _ k.1, k.2⟩) fun k ↦ ⟨hm _ k.1, k.2⟩)
  exact hyU (O.v_mem_tube.mp (hWU (interior_maximal hsub (O.isOpen_tube hy hr)
    (O.v_mem_tube.mpr (mem_insert y V)))))

/-! ### Normality -/

/-- The points of an edge near which the edge lies in the tube over `U` and misses `B`. -/
def safe (U : Set X) (B : Set G) (i : DenseGraphEdge S) : Set E :=
  {t | ∀ s, |O.h s - O.h t| < 1 → O.e i s ∈ O.tube U 0 ∧ O.e i s ∉ B}

theorem isClosed_safe (U : Set X) (B : Set G) (i : DenseGraphEdge S) :
    IsClosed (O.safe U B i) := by
  have h : O.safe U B i = ⋂ s : E, ⋂ _ : ¬(O.e i s ∈ O.tube U 0 ∧ O.e i s ∉ B),
      {t | 1 ≤ |O.h s - O.h t|} := by
    ext t
    simp only [safe, mem_iInter]
    exact forall_congr' fun s ↦ ⟨fun h k ↦ not_lt.mp fun h' ↦ k (h h'),
      fun h h' ↦ by_contra fun k ↦ not_le.mpr h' (h k)⟩
  rw [h]
  exact isClosed_iInter fun s ↦ isClosed_iInter fun _ ↦ isClosed_le continuous_const
    (continuous_const.sub O.continuous_h).abs

theorem isOpen_assemble {U : Set X} {B : Set G} (hu : IsOpen U) (hb : IsClosed B)
    (hd : ∀ x ∈ U, O.v x ∉ B) {P : DenseGraphEdge S → Set E} (hp : ∀ i, IsOpen (P i))
    (hs : ∀ i, O.safe U B i ⊆ P i) : IsOpen (O.v '' U ∪ ⋃ i, O.e i '' P i) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ (⟨x, hx, rfl⟩ | hz)
  · obtain ⟨W, hw, hxw, r, hr, h⟩ := O.exists_tube (hb.isOpen_compl.mem_nhds (hd x hx))
    refine mem_of_superset ((O.isOpen_tube (hu.inter hw) (show 0 < r + 1 by linarith)).mem_nhds
      (O.v_mem_tube.mpr ⟨hx, hxw⟩)) fun z hz ↦ ?_
    rcases O.cover z with ⟨y, rfl⟩ | ⟨i, t, rfl⟩
    · exact Or.inl (mem_image_of_mem _ (O.v_mem_tube.mp hz).1)
    · refine Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ (hs i fun s hst ↦ ?_)⟩)
      rw [abs_lt] at hst
      have hs' : O.e i s ∈ O.tube (U ∩ W) r := by
        refine O.e_mem_tube.mpr ?_
        rcases O.e_mem_tube.mp hz with h | h | h
        · exact Or.inl h
        · exact Or.inr (Or.inl ⟨h.1, by linarith [h.2]⟩)
        · exact Or.inr (Or.inr ⟨h.1, by linarith [h.2]⟩)
      exact ⟨preimage_mono (DenseGraph.tube_mono inter_subset_left hr.le) hs',
        h (preimage_mono (DenseGraph.tube_mono inter_subset_right le_rfl) hs')⟩
  · obtain ⟨i, hz⟩ := mem_iUnion.mp hz
    exact mem_of_superset (((O.isOpenEmbedding_e i).isOpenMap _ (hp i)).mem_nhds hz)
      ((subset_iUnion (fun i ↦ O.e i '' P i) i).trans subset_union_right)

/-- Separated sets have disjoint neighbourhoods if their traces on the vertices do. -/
theorem separatedNhds [CompletelyNormalSpace E] {A B : Set G} (hAB : Disjoint (closure A) B)
    (hBA : Disjoint A (closure B)) (h : SeparatedNhds (O.v ⁻¹' A) (O.v ⁻¹' B)) :
    SeparatedNhds A B := by
  obtain ⟨U₀, V₀, hU₀, hV₀, hau, hbv, huv⟩ := h
  have hv := O.isClosedEmbedding_v.continuous
  let U := U₀ ∩ O.v ⁻¹' (closure B)ᶜ
  let V := V₀ ∩ O.v ⁻¹' (closure A)ᶜ
  have hU : IsOpen U := hU₀.inter (isClosed_closure.isOpen_compl.preimage hv)
  have hV : IsOpen V := hV₀.inter (isClosed_closure.isOpen_compl.preimage hv)
  have hUV {x} (h : x ∈ U) (h' : x ∈ V) : False := disjoint_left.mp huv h.1 h'.1
  have sep (i : DenseGraphEdge S) : SeparatedNhds (O.e i ⁻¹' A ∪ O.safe U (closure B) i)
      (O.e i ⁻¹' B ∪ O.safe V (closure A) i) := by
    have he := (O.isOpenEmbedding_e i).continuous
    have self (W : Set X) (C : Set G) {t : E} (h : t ∈ O.safe W C i) :
        O.e i t ∈ O.tube W 0 ∧ O.e i t ∉ C := h t (by simp)
    have key (t : E) (h : t ∈ O.safe U (closure B) i) (k : t ∈ O.safe V (closure A) i) :
        False := by
      have h1 := O.e_mem_tube.mp (self _ _ h).1
      have h2 := O.e_mem_tube.mp (self _ _ k).1
      have hl : i.a.val ∈ U → i.a.val ∈ V → False := hUV
      have hr : i.b.val ∈ U → i.b.val ∈ V → False := hUV
      rcases h1 with h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2 <;> grind
    refine separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal ?_ ?_)
    · rw [closure_union, (O.isClosed_safe _ _ _).closure_eq]
      refine disjoint_left.mpr fun t ht ht' ↦ ?_
      rcases ht with h | h
      · have h := he.closure_preimage_subset A h
        exact ht'.elim (disjoint_left.mp hAB h) fun k ↦ (self _ _ k).2 h
      · exact ht'.elim (fun k ↦ (self _ _ h).2 (subset_closure k)) (key t h)
    · rw [closure_union, (O.isClosed_safe _ _ _).closure_eq]
      refine disjoint_left.mpr fun t ht ht' ↦ ?_
      rcases ht' with h | h
      · have h := he.closure_preimage_subset B h
        exact ht.elim (fun k ↦ disjoint_left.mp hBA k h) fun k ↦ (self _ _ k).2 h
      · exact ht.elim (fun k ↦ (self _ _ h).2 (subset_closure k)) fun k ↦ key t k h
  choose P Q hp hq hap hbq hd using sep
  refine ⟨_, _, O.isOpen_assemble hU isClosed_closure (fun _ h ↦ h.2) hp
    fun i ↦ subset_union_right.trans (hap i), O.isOpen_assemble hV isClosed_closure
    (fun _ h ↦ h.2) hq fun i ↦ subset_union_right.trans (hbq i), fun z hz ↦ ?_, fun z hz ↦ ?_,
    disjoint_left.mpr ?_⟩
  · rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · exact Or.inl (mem_image_of_mem _ ⟨hau hz, disjoint_left.mp hBA hz⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ (hap i (Or.inl hz))⟩)
  · rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
    · exact Or.inl (mem_image_of_mem _ ⟨hbv hz, fun h ↦ disjoint_left.mp hAB h hz⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ (hbq i (Or.inl hz))⟩)
  · rintro _ (⟨x, hx, rfl⟩ | hz) (⟨y, hy, hxy⟩ | hz')
    · exact hUV hx (O.isClosedEmbedding_v.injective hxy ▸ hy)
    · obtain ⟨i, hz'⟩ := mem_iUnion.mp hz'
      exact O.v_notMem_image hz'
    · obtain ⟨i, hz⟩ := mem_iUnion.mp hz
      exact O.v_notMem_image (hxy ▸ hz)
    · obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hz
      obtain ⟨j, hz'⟩ := mem_iUnion.mp hz'
      obtain ⟨rfl, ht'⟩ := O.e_mem_image.mp hz'
      exact disjoint_left.mp (hd j) ht ht'

/-- The graph over a normal space is normal. -/
theorem normalSpace [CompletelyNormalSpace E] [NormalSpace X] : NormalSpace G := by
  have hv := O.isClosedEmbedding_v.continuous
  refine ⟨fun A B hA hB hd ↦ O.separatedNhds (hA.closure_eq.symm ▸ hd) (hB.closure_eq.symm ▸ hd) ?_⟩
  exact normal_separation (hA.preimage hv) (hB.preimage hv) (hd.preimage _)

/-- The graph over a completely normal space is completely normal. -/
theorem completelyNormalSpace [CompletelyNormalSpace E] [CompletelyNormalSpace X] :
    CompletelyNormalSpace G := by
  have hv := O.isClosedEmbedding_v.continuous
  refine ⟨fun A B hA hB ↦ separatedNhds_iff_disjoint.mp (O.separatedNhds hA hB ?_)⟩
  exact separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal
    ((hA.preimage _).mono_left (hv.closure_preimage_subset A))
    ((hB.preimage _).mono_right (hv.closure_preimage_subset B)))

/-- With countably many edges the graph over a perfectly normal T₁ space is perfectly normal. -/
theorem perfectlyNormalSpace [Countable S] [T1Space X] [CompletelyNormalSpace E]
    [PerfectlyNormalSpace E] [PerfectlyNormalSpace X] : PerfectlyNormalSpace G where
  toNormalSpace := O.normalSpace
  closed_gdelta C hC := by
    obtain ⟨U, hU, hCU⟩ := isGδ_iff_eq_iInter_nat.mp
      (PerfectlyNormalSpace.closed_gdelta (hC.preimage O.isClosedEmbedding_v.continuous))
    have hE (i : DenseGraphEdge S) := isGδ_iff_eq_iInter_nat.mp
      (PerfectlyNormalSpace.closed_gdelta (hC.preimage (O.isOpenEmbedding_e i).continuous))
    choose P hP hCP using hE
    let K (i : DenseGraphEdge S) (n m : ℕ) : Set E := (P i n)ᶜ ∩ O.h ⁻¹' Icc (-(m : ℝ)) m
    have hK (i n m) : IsClosed (O.e i '' K i n m) :=
      O.isClosed_image i ((hP i n).isClosed_compl.inter (isClosed_Icc.preimage O.continuous_h))
        inter_subset_right
    have h : C = (⋂ n, (O.v '' (U n)ᶜ)ᶜ) ∩
        ⋂ i : DenseGraphEdge S, ⋂ n : ℕ, ⋂ m : ℕ, (O.e i '' K i n m)ᶜ := by
      ext z
      simp only [mem_inter_iff, mem_iInter, mem_compl_iff]
      rcases O.cover z with ⟨x, rfl⟩ | ⟨i, t, rfl⟩
      · have hx : O.v x ∈ C ↔ ∀ n, x ∈ U n := by
          rw [← mem_preimage, hCU, mem_iInter]
        simp only [O.isClosedEmbedding_v.injective.mem_set_image, mem_compl_iff, not_not, hx,
          O.v_notMem_image, not_false_eq_true, implies_true, and_true]
      · have ht : O.e i t ∈ C ↔ ∀ n, t ∈ P i n := by
          rw [← mem_preimage, hCP, mem_iInter]
        rw [ht]
        constructor
        · refine fun h ↦ ⟨fun n ⟨x, _, hx⟩ ↦ O.e_ne_v hx.symm, fun j n m hz ↦ ?_⟩
          obtain ⟨rfl, hz'⟩ := O.e_mem_image.mp hz
          exact hz'.1 (h n)
        · intro h n
          by_contra hn
          obtain ⟨m, hm⟩ := exists_nat_ge |O.h t|
          exact h.2 i n m (mem_image_of_mem _ ⟨hn, abs_le.mp hm⟩)
    rw [h]
    refine (IsGδ.iInter_of_isOpen fun n ↦ (O.isClosedEmbedding_v.isClosedMap _
      (hU n).isClosed_compl).isOpen_compl).inter (IsGδ.iInter fun i ↦ IsGδ.iInter fun n ↦
        IsGδ.iInter_of_isOpen fun m ↦ (hK i n m).isOpen_compl)

/-! ### Unbounded functions -/

/-- A continuous function takes the value `n` at height `c` on the `n`th edge between two points. -/
theorem exists_unbounded [T1Space X] (i : DenseGraphEdge S) (c : ℝ) :
    ∃ F : C(G, ℝ), ∀ n t, O.h t = c → F (O.e ⟨i.a, i.b, i.ne, n⟩ t) = n := by
  classical
  let f : DenseGraph S → ℝ
    | .v _ => 0
    | .edge j t => (if j.a = i.a ∧ j.b = i.b then (j.index : ℝ) else 0) * max 0 (1 - |t - c|)
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    cases z with
    | v x =>
      obtain ⟨U, hU, hx, hne⟩ : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
          ¬(i.a.val ∈ U ∧ i.b.val ∈ U) := by
        by_cases hxa : x = i.a.val
        · exact ⟨{i.b.val}ᶜ, isOpen_compl_singleton,
            hxa ▸ fun e ↦ i.ne (Subtype.ext e), fun h ↦ h.2 rfl⟩
        · exact ⟨{i.a.val}ᶜ, isOpen_compl_singleton, hxa, fun h ↦ h.1 rfl⟩
      refine (continuousAt_const (y := (0 : ℝ))).congr (mem_of_superset
        ((DenseGraph.isOpen_tube hU (show 0 < |c| + 1 by positivity)).mem_nhds
          (show DenseGraph.v x ∈ _ from hx)) ?_)
      rintro (y | ⟨j, t⟩) hy
      · rfl
      · change 0 = (if j.a = i.a ∧ j.b = i.b then (j.index : ℝ) else 0) * max 0 (1 - |t - c|)
        have far (h : 1 ≤ |t - c|) : max 0 (1 - |t - c|) = 0 := max_eq_left (by linarith)
        rcases hy with h | h | h
        · have : ¬(j.a = i.a ∧ j.b = i.b) := fun k ↦ hne ⟨k.1 ▸ h.1, k.2 ▸ h.2⟩
          rw [ite_eq_right this, zero_mul]
        · rw [far, mul_zero]
          have := h.2
          exact le_abs.mpr (Or.inr (by linarith [neg_abs_le c]))
        · rw [far, mul_zero]
          have := h.2
          exact le_abs.mpr (Or.inl (by linarith [le_abs_self c]))
    | edge j t =>
      refine (DenseGraph.isOpenEmbedding_edge j).continuousAt_iff.mp ?_
      refine Continuous.continuousAt (f := fun t ↦
        (if j.a = i.a ∧ j.b = i.b then (j.index : ℝ) else 0) * max 0 (1 - |t - c|)) ?_
      fun_prop
  refine ⟨⟨_, hf.comp O.continuous_π⟩, fun n t ht ↦ ?_⟩
  change f (O.π _) = n
  rw [O.π_e]
  change (if _ then _ else _) * _ = _
  simp [ht]

/-- A graph with at least one edge has an unbounded continuous function. -/
theorem not_pseudocompactSpace [T1Space X] (i : DenseGraphEdge S) : ¬PseudocompactSpace G := by
  intro h
  obtain ⟨F, hF⟩ := O.exists_unbounded i 0
  obtain ⟨t, ht⟩ := O.surjective_h 0
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range F).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have := hb (mem_range_self (O.e ⟨i.a, i.b, i.ne, n⟩ t))
  rw [hF n t ht] at this
  exact not_le.mpr hn this

/-- An end of an edge has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace [T1Space X] (i : DenseGraphEdge S) :
    ¬WeaklyLocallyCompactSpace G := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (O.v i.a.val)
  obtain ⟨U, -, hx, r, -, h⟩ := O.exists_tube hKn
  obtain ⟨F, hF⟩ := O.exists_unbounded i (-(r + 1))
  obtain ⟨t, ht⟩ := O.surjective_h (-(r + 1))
  obtain ⟨b, hb⟩ := (hK.image F.continuous).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have ht' : O.h t < -r := by linarith
  have hm : O.e ⟨i.a, i.b, i.ne, n⟩ t ∈ K := h (O.e_mem_tube.mpr (Or.inr (Or.inl ⟨hx, ht'⟩)))
  have := hb (mem_image_of_mem F hm)
  rw [hF n t ht] at this
  exact not_le.mpr hn this

end EdgeGraph

instance [Nonempty X] : Nonempty (DenseGraph.onDense X) := Nonempty.map DenseGraph.v ‹_›

instance [Nonempty X] : Nonempty (DenseBernsteinGraph.onDense X) :=
  Nonempty.map DenseBernsteinGraph.v ‹_›

/-- A dense set in a nontrivial T₁ space spans an edge. -/
theorem DenseGraph.nonempty_edge [T1Space X] [Nontrivial X] :
    Nonempty (DenseGraphEdge (DenseGraph.selected X)) := by
  obtain ⟨a, b, h⟩ := exists_pair_ne (DenseGraph.selected X)
  exact ⟨⟨a, b, h, 0⟩⟩

theorem DenseGraph.not_pseudocompactSpace [T1Space X] [Nontrivial X] :
    ¬PseudocompactSpace (DenseGraph.onDense X) :=
  DenseGraph.edgeGraph.not_pseudocompactSpace DenseGraph.nonempty_edge.some

theorem DenseBernsteinGraph.not_pseudocompactSpace [T1Space X] [Nontrivial X] :
    ¬PseudocompactSpace (DenseBernsteinGraph.onDense X) :=
  DenseBernsteinGraph.edgeGraph.not_pseudocompactSpace DenseGraph.nonempty_edge.some

theorem DenseBernsteinGraph.not_weaklyLocallyCompactSpace [T1Space X] [Nontrivial X] :
    ¬WeaklyLocallyCompactSpace (DenseBernsteinGraph.onDense X) :=
  DenseBernsteinGraph.edgeGraph.not_weaklyLocallyCompactSpace DenseGraph.nonempty_edge.some

end TopologyByExample
