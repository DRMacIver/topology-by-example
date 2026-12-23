/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessGraphLaws

/-!
# Size, category and paths in graphs with many edges

These results cover graphs over arbitrary T₁ spaces `X`, separable or not. If `X` is not separable,
then every point of `X` is an end of edges, so there are uncountably many of them.

## Main results

* `TopologyByExample.EdgeGraph.cardinality`: the graph has cardinality `max #X 𝔠`.
* `TopologyByExample.EdgeGraph.not_countableChainCondition`,
  `TopologyByExample.EdgeGraph.not_hasCountableDispersionSet`: graphs with uncountably
  many ends of edges.
* `TopologyByExample.EdgeGraph.isMeagre`: graphs with meagre edges.
* `TopologyByExample.EdgeGraph.eq_of_joined`: paths in graphs with totally path disconnected edges.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

universe u

variable {X G : Type u} {E : Type} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace G]
  {S : Set X}

namespace EdgeGraph

omit [TopologicalSpace X] in
private theorem mk_edges : #(DenseGraphEdge S) ≤ max #X ℵ₀ := by
  let f : DenseGraphEdge S → X × X × ℕ := fun i ↦ (i.a, i.b, i.index)
  have hf : Function.Injective f := by
    rintro ⟨a, b, h, n⟩ ⟨a', b', h', n'⟩ he
    simp only [f, Prod.mk.injEq, Subtype.val_inj] at he
    obtain ⟨rfl, rfl, rfl⟩ := he
    rfl
  refine (mk_le_of_injective hf).trans ?_
  have h : #(X × X × ℕ) = #X * (#X * ℵ₀) := by simp [mk_prod]
  rw [h]
  refine (mul_le_mul' (le_max_left _ ℵ₀) (mul_le_mul' (le_max_left _ ℵ₀) (le_max_right #X _))).trans
    ?_
  rw [mul_eq_self (le_max_right _ _), mul_eq_self (le_max_right _ _)]

/-- The cardinality of a graph whose edges have the cardinality of the continuum. -/
theorem cardinality [Nontrivial S] (O : EdgeGraph S E G) (hE : #E = 𝔠) : #G = max #X 𝔠 := by
  apply le_antisymm
  · let f : X ⊕ (DenseGraphEdge S × E) → G := Sum.elim O.v fun p ↦ O.e p.1 p.2
    have hf : Function.Surjective f := fun z ↦ by
      rcases O.cover z with ⟨x, hx⟩ | ⟨i, t, ht⟩
      · exact ⟨Sum.inl x, hx⟩
      · exact ⟨Sum.inr (i, t), ht⟩
    have hc : ℵ₀ ≤ max #X 𝔠 := aleph0_le_continuum.trans (le_max_right _ _)
    have he : #(DenseGraphEdge S) ≤ max #X 𝔠 :=
      mk_edges.trans (max_le_max le_rfl aleph0_le_continuum)
    calc #G ≤ #(X ⊕ (DenseGraphEdge S × E)) := mk_le_of_surjective hf
      _ = #X + #(DenseGraphEdge S) * 𝔠 := by simp [mk_sum, mk_prod, hE]
      _ ≤ max #X 𝔠 + max #X 𝔠 * max #X 𝔠 :=
        add_le_add (le_max_left _ _) (mul_le_mul' he (le_max_right _ _))
      _ = max #X 𝔠 := by rw [mul_eq_self hc, add_eq_self hc]
  · refine max_le (mk_le_of_injective O.isClosedEmbedding_v.injective) ?_
    obtain ⟨a, b, h⟩ := exists_pair_ne S
    simpa [hE] using
      lift_mk_le_lift_mk_of_injective (O.isOpenEmbedding_e ⟨a, b, h, 0⟩).injective

/-- Points of edges are not isolated. -/
theorem not_isOpen_singleton [T1Space G] [PreconnectedSpace G] (O : EdgeGraph S E G)
    (i : DenseGraphEdge S) (t : E) : ¬IsOpen {O.e i t} := by
  intro h
  have hu := IsClopen.eq_univ ⟨isClosed_singleton, h⟩ (singleton_nonempty _)
  exact O.e_ne_v (hu ▸ mem_univ (O.v i.a.val) : O.v i.a.val ∈ ({O.e i t} : Set G)).symm

/-- An edge contains convergent sequences that are not eventually constant. -/
theorem not_sequentiallyDiscreteSpace [Nontrivial S] [FirstCountableTopology E] [T1Space G]
    [PreconnectedSpace G] (O : EdgeGraph S E G) : ¬SequentiallyDiscreteSpace G := by
  intro hd
  obtain ⟨a, b, h⟩ := exists_pair_ne S
  have k := hd.isLocallyConstant (O.isOpenEmbedding_e ⟨a, b, h, 0⟩).continuous
  obtain ⟨t, -⟩ := O.surjective_h 0
  apply O.not_isOpen_singleton ⟨a, b, h, 0⟩ t
  rw [← image_singleton]
  refine (O.isOpenEmbedding_e _).isOpenMap _ ?_
  convert k.isOpen_fiber (O.e ⟨a, b, h, 0⟩ t) using 1
  ext s
  simp [(O.isOpenEmbedding_e ⟨a, b, h, 0⟩).injective.eq_iff]

/-- With uncountably many ends of edges there are uncountably many disjoint open edges. -/
theorem not_countableChainCondition [Uncountable S] (O : EdgeGraph S E G) :
    ¬∀ C : Set (Set G), (∀ s ∈ C, IsOpen s ∧ s.Nonempty) → C.PairwiseDisjoint id →
      C.Countable := by
  intro hc
  obtain ⟨a⟩ : Nonempty S := inferInstance
  obtain ⟨t, -⟩ := O.surjective_h 0
  let f : ({a}ᶜ : Set S) → Set G := fun b ↦ range (O.e ⟨a, b.val, fun h ↦ b.property h.symm, 0⟩)
  have hne (b) : O.e ⟨a, b.val, fun h ↦ b.property h.symm, 0⟩ t ∈ f b := mem_range_self t
  have hd (b c) (z : G) (hb : z ∈ f b) (hz : z ∈ f c) : b = c := by
    obtain ⟨s, rfl⟩ := hb
    obtain ⟨s', hs⟩ := hz
    exact Subtype.ext (congrArg DenseGraphEdge.b (O.e_index hs)).symm
  have hf : Function.Injective f := fun b c h ↦ hd b c _ (hne b) (h ▸ hne b)
  have h := hc (range f) (by
    rintro _ ⟨b, rfl⟩
    exact ⟨(O.isOpenEmbedding_e _).isOpen_range, _, hne b⟩) (by
    rintro _ ⟨b, rfl⟩ _ ⟨c, rfl⟩ hbc
    exact disjoint_left.mpr fun z hz hz' ↦ hbc (congrArg f (hd b c z hz hz')))
  have h' : ({a}ᶜ : Set S).Countable := by
    have := h.to_subtype
    exact ((rangeFactorization_injective).mpr hf).countable
  exact not_countable_univ (by simpa using h'.union (countable_singleton a))

/-- A countable set misses an edge if there are uncountably many ends of edges. The components of
the edge are open and so have more than one point. -/
theorem not_hasCountableDispersionSet [Uncountable S] [T1Space G] [PreconnectedSpace G]
    [LocallyConnectedSpace G] (O : EdgeGraph S E G) : ¬HasCountableDispersionSet G := by
  rintro ⟨T, hT, hd⟩
  obtain ⟨a⟩ : Nonempty S := inferInstance
  obtain ⟨t, -⟩ := O.surjective_h 0
  let P : Set S := {b | ∃ z ∈ T, ∃ i s, O.e i s = z ∧ i.b = b}
  have hP : P.Countable := by
    have : ∀ z ∈ T, {b : S | ∃ i s, O.e i s = z ∧ i.b = b}.Countable := by
      refine fun z _ ↦ Subsingleton.countable ?_
      rintro _ ⟨i, s, h, rfl⟩ _ ⟨j, s', h', rfl⟩
      exact congrArg DenseGraphEdge.b (O.e_index (h.trans h'.symm))
    refine (hT.biUnion this).mono ?_
    rintro b ⟨z, hz, h⟩
    exact mem_biUnion hz h
  have hu : P ∪ {a} ≠ univ :=
    fun h ↦ not_countable_univ (h ▸ hP.union (countable_singleton a))
  obtain ⟨b, hb⟩ := (ne_univ_iff_exists_notMem _).mp hu
  let i : DenseGraphEdge S := ⟨a, b, fun h ↦ hb (Or.inr h.symm), 0⟩
  have hV : IsOpen (range (O.e i)) := (O.isOpenEmbedding_e i).isOpen_range
  have hsub : range (O.e i) ⊆ Tᶜ := by
    rintro _ ⟨s, rfl⟩ hs
    exact hb (Or.inl ⟨_, hs, i, s, rfl, rfl⟩)
  apply O.not_isOpen_singleton i t
  have hz : O.e i t ∈ range (O.e i) := mem_range_self t
  have := (hd _ ((connectedComponentIn_subset _ _).trans hsub)
    (isPreconnected_connectedComponentIn (x := O.e i t))).eq_singleton_of_mem
    (mem_connectedComponentIn hz)
  exact this ▸ hV.connectedComponentIn

/-- A graph on a dense set of ends is meagre if its edges are. -/
theorem isMeagre [Nontrivial S] (O : EdgeGraph S E G) (hS : Dense S)
    (hE : IsMeagre (univ : Set E)) : IsMeagre (univ : Set G) := by
  have hv : IsNowhereDense (range O.v) := by
    rw [O.isClosedEmbedding_v.isClosed_range.isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨x, rfl⟩ := interior_subset hz
    obtain ⟨U, hU, hUW⟩ := O.nhds_v x _ (mem_interior_iff_mem_nhds.mp hz)
    obtain ⟨V, hV, hx, r, hr, k⟩ := DenseGraph.tube_basis hU
    obtain ⟨a, ha, haS⟩ := hS.inter_open_nonempty V hV ⟨x, hx⟩
    obtain ⟨b, hb⟩ := exists_ne (⟨a, haS⟩ : S)
    let i : DenseGraphEdge S := ⟨⟨a, haS⟩, b, Ne.symm hb, 0⟩
    obtain ⟨t, ht⟩ := O.surjective_h (-r - 1)
    obtain ⟨y, hy⟩ := hUW (show O.e i t ∈ O.π ⁻¹' U from k (by
      rw [O.π_e]
      exact Or.inr (Or.inl ⟨ha, show O.h t < -r by linarith⟩)))
    exact O.e_ne_v hy.symm
  obtain ⟨K, hK, hKc, hu⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hE
  have hL (k : Set E) (hk : k ∈ K) : IsNowhereDense (⋃ i, O.e i '' k) := by
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    have hW : (interior (closure (⋃ i, O.e i '' k)) ∩ (range O.v)ᶜ).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty,
        disjoint_compl_right_iff_subset] at h
      have := hv
      rw [O.isClosedEmbedding_v.isClosed_range.isNowhereDense_iff] at this
      exact (this ▸ interior_maximal h isOpen_interior hz : z ∈ (∅ : Set G))
    obtain ⟨w, hw, hwv⟩ := hW
    obtain ⟨x, hx⟩ | ⟨i, t, rfl⟩ := O.cover w
    · exact hwv ⟨x, hx⟩
    have ho : IsOpen (O.e i ⁻¹' interior (closure (⋃ i, O.e i '' k))) :=
      isOpen_interior.preimage (O.isOpenEmbedding_e i).continuous
    have hs : O.e i ⁻¹' interior (closure (⋃ i, O.e i '' k)) ⊆ closure k := by
      intro s hs
      rw [mem_closure_iff]
      intro V hV hsV
      obtain ⟨y, ⟨s', hs', rfl⟩, hy⟩ := mem_closure_iff.mp (interior_subset hs) _
        ((O.isOpenEmbedding_e i).isOpenMap V hV) (mem_image_of_mem _ hsV)
      obtain ⟨j, c, hc, h⟩ := mem_iUnion.mp hy
      obtain rfl := O.e_index h
      exact ⟨_, hs', (O.isOpenEmbedding_e j).injective h ▸ hc⟩
    exact (hK k hk ▸ interior_maximal hs ho hw : t ∈ (∅ : Set E))
  have hall : (univ : Set G) = range O.v ∪ ⋃ k ∈ K, ⋃ i, O.e i '' k := by
    refine (eq_univ_of_forall fun z ↦ ?_).symm
    rcases O.cover z with ⟨x, hx⟩ | ⟨i, t, rfl⟩
    · exact Or.inl ⟨x, hx⟩
    · obtain ⟨k, hk, ht⟩ := hu (mem_univ t)
      exact Or.inr (mem_biUnion hk (mem_iUnion.mpr ⟨i, t, ht, rfl⟩))
  rw [hall]
  exact hv.isMeagre.union (isMeagre_biUnion hKc fun k hk ↦ (hL k hk).isMeagre)

/-- Paths that start on an edge are constant if the edges are totally path disconnected. -/
theorem eq_of_joined [T1Space G] [TotallyPathDisconnectedSpace E] (O : EdgeGraph S E G)
    {i : DenseGraphEdge S} {t : E} {z : G} (h : Joined (O.e i t) z) : z = O.e i t := by
  obtain ⟨γ⟩ := h
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let e := (O.isOpenEmbedding_e i).isEmbedding.toHomeomorph
  let V := range (O.e i)
  have hv : IsOpen V := (O.isOpenEmbedding_e i).isOpen_range
  let K := γ ⁻¹' {O.e i t}
  have hclosed : IsClosed K := isClosed_singleton.preimage γ.continuous
  have hopen : IsOpen K := by
    rw [isOpen_iff_mem_nhds]
    intro s hs
    have hs' : γ s = O.e i t := hs
    have hsV : s ∈ γ ⁻¹' V := show γ s ∈ V from hs'.symm ▸ mem_range_self t
    refine mem_of_superset (pathComponentIn_mem_nhds ((hv.preimage γ.continuous).mem_nhds hsV)) ?_
    intro u hu
    let f : ↥(γ ⁻¹' V) → E := fun v ↦ e.symm ⟨γ v.val, v.property⟩
    have hf : Continuous f :=
      e.symm.continuous.comp ((γ.continuous.comp continuous_subtypeVal).subtype_mk _)
    have hj : JoinedIn (γ ⁻¹' V) s u := hu
    have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (hj.joined_subtype.map hf)
    have heq : γ s = γ u := congrArg Subtype.val (e.symm.injective he)
    exact heq.symm.trans hs'
  have hall := IsClopen.eq_univ ⟨hclosed, hopen⟩ (show K.Nonempty from ⟨0, γ.source⟩)
  exact γ.target ▸ (hall ▸ mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ K)

/-- Graphs with totally path disconnected edges are neither path connected nor locally path
connected. -/
theorem not_pathConnectedSpace [Nontrivial S] [T1Space G] [PreconnectedSpace G]
    [TotallyPathDisconnectedSpace E] (O : EdgeGraph S E G) :
    ¬PathPreconnectedSpace G ∧ ¬LocallyPathConnectedSpace G := by
  obtain ⟨a, b, h⟩ := exists_pair_ne S
  obtain ⟨t, -⟩ := O.surjective_h 0
  let i : DenseGraphEdge S := ⟨a, b, h, 0⟩
  refine ⟨fun hp ↦ O.e_ne_v (O.eq_of_joined (hp.joined (O.e i t) (O.v a.val))).symm, fun hp ↦ ?_⟩
  apply O.not_isOpen_singleton i t
  convert (isOpen_univ.pathComponentIn (O.e i t) : IsOpen (pathComponentIn univ (O.e i t))) using 1
  ext z
  rw [pathComponentIn_univ]
  exact ⟨fun hz ↦ hz ▸ Joined.refl _, O.eq_of_joined⟩

/-- The vertices carry the topology of `X`, so paths of vertices are paths in `X`. -/
theorem totallyPathDisconnectedSpace_vertices [TotallyPathDisconnectedSpace G]
    (O : EdgeGraph S E G) : TotallyPathDisconnectedSpace X :=
  ⟨fun _ _ h ↦ O.isClosedEmbedding_v.injective
    (TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map O.isClosedEmbedding_v.continuous))⟩

end EdgeGraph

namespace DenseGraph

/-- If `X` is not separable, then uncountably many of its points are ends of edges. -/
theorem uncountable_selected (h : ¬SeparableSpace X) : Uncountable (selected X) :=
  ⟨fun _ ↦ h ⟨selected X, to_countable _, dense_selected⟩⟩

end DenseGraph

end TopologyByExample
