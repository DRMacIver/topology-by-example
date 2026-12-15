/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionPairs
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# Countable-dimensional decompositions

A fixed compact piece of the open unit ball gives a closed product of copies
of that piece in all open cells of the given dimension. In locally finite
spaces the decomposition instead uses sizes of least neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- On a level of constant finite least-neighbourhood size the specialisation
preorder is symmetric, making all open sets relatively clopen. -/
theorem LocallyFiniteSpace.countableDimensional [h : LocallyFiniteSpace X] :
    CountableDimensionalSpace X := by
  have : AlexandrovDiscrete X := alexandrov
  let S (x : X) := {y | y ⤳ x}
  have hf (x : X) : (S x).Finite := by
    obtain ⟨U, hu, hfin⟩ := h.out x
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact hfin.subset fun y hy ↦ hv (Specializes.mem_open hy ho hx)
  let A (n : ℕ) := {x | (S x).ncard = n}
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨(S x).ncard, rfl⟩, fun n ↦ ?_⟩
  have sym (x y : A n) (hxy : x ⤳ y) : y ⤳ x := by
    have hs : S x ⊆ S y := fun z hz ↦ Specializes.trans hz (hxy.map continuous_subtypeVal)
    have he := eq_of_subset_of_ncard_le hs
      (show (S y).ncard ≤ (S x).ncard from (y.property.trans x.property.symm).le) (hf y)
    apply IsInducing.subtypeVal.specializes_iff.mp
    exact (show y.val ∈ S x by rw [he]; exact specializes_rfl)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun x U hx ho ↦ ?_
  have hc : IsClosed U := isOpen_compl_iff.mp <| isOpen_iff_forall_specializes.mpr
    fun y z hyz hz hy ↦ hz ((sym y z hyz).mem_open ho hy)
  exact ⟨U, ⟨hc, ho⟩, hx, subset_rfl⟩

namespace CWComplexes

open PolishSpaces

private theorem compact_layer [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (n : ℕ) (K : Set (Fin n → ℝ)) (hk : IsCompact K) (hs : K ⊆ Metric.ball 0 1) :
    IsClosed (⋃ i : cw.cell n, cw.map n i '' K) ∧
      ∃ _ : TopologicalSpace (cw.cell n), DiscreteTopology (cw.cell n) ∧
        Nonempty ((cw.cell n × K) ≃ₜ (⋃ i : cw.cell n, cw.map n i '' K)) := by
  let : TopologicalSpace (cw.cell n) := ⊥
  have : DiscreteTopology (cw.cell n) := ⟨rfl⟩
  let f : cw.cell n × K → X := fun p ↦ cw.map n p.1 p.2
  have hc : Continuous f := by
    rw [continuous_prod_of_discrete_left]
    exact fun i ↦ ((cw.continuousOn n i).mono
      (hs.trans Metric.ball_subset_closedBall)).domRestrict
  let cell (m : ℕ) (i : cw.cell m) :=
    Topology.RelCWComplex.openCell (C := (univ : Set X)) (D := ∅) m i
  have mem (i : cw.cell n) (x : K) : f (i, x) ∈ cell n i :=
    mem_image_of_mem _ (hs x.property)
  have same (i : cw.cell n) (x : K) {m : ℕ} (j : cw.cell m)
      (he : f (i, x) ∈ cell m j) : (⟨n, i⟩ : Σ k, cw.cell k) = ⟨m, j⟩ := by
    by_contra hn
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) hn) (mem i x) he
  have hi : Function.Injective f := by
    rintro ⟨i, x⟩ ⟨j, y⟩ he
    have he' : i = j := eq_of_heq (Sigma.mk.inj (same i x j (he.symm ▸ mem j y))).2
    subst j
    congr 1
    have ht (z : K) : z.val ∈ (cw.map n i).source := by rw [cw.source_eq]; exact hs z.property
    exact Subtype.ext ((cw.map n i).injOn (ht x) (ht y) he)
  have hclosed : IsClosedMap f := by
    intro S hS
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun m _ j ↦ Or.inl ?_
    change IsClosed (f '' S ∩ cell m j)
    by_cases hmn : m = n
    · subst m
      let g : K → cw.cell n × K := Prod.mk j
      have hg : Continuous g := continuous_const.prodMk continuous_id
      have he : f '' S ∩ cell n j = (f ∘ g) '' (g ⁻¹' S) := by
        ext z
        constructor
        · rintro ⟨⟨⟨i, x⟩, hm, rfl⟩, hx⟩
          obtain rfl : i = j := eq_of_heq (Sigma.mk.inj (same i x j hx)).2
          exact ⟨x, hm, rfl⟩
        rintro ⟨x, hx, rfl⟩
        exact ⟨mem_image_of_mem f hx, mem j x⟩
      rw [he]
      have : CompactSpace K := isCompact_iff_compactSpace.mp hk
      exact (((hS.preimage hg).isCompact).image (hc.comp hg)).isClosed
    have he : f '' S ∩ cell m j = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro _ ⟨⟨⟨i, x⟩, _, rfl⟩, hx⟩
      exact hmn (Sigma.mk.inj (same i x j hx)).1.symm
    rw [he]
    exact isClosed_empty
  have he := IsClosedEmbedding.of_continuous_injective_isClosedMap hc hi hclosed
  have hr : (⋃ i : cw.cell n, cw.map n i '' K) = range f := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp hx
      exact ⟨(i, ⟨y, hy⟩), rfl⟩
    rintro ⟨⟨i, y⟩, rfl⟩
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ y.property⟩
  rw [hr]
  exact ⟨he.isClosed_range, inferInstance, inferInstance, ⟨he.isEmbedding.toHomeomorph⟩⟩

/-- A CW-complex is a countable union of closed subspaces, each a discrete
sum of copies of a compact Euclidean subspace. -/
theorem closed_layer_cover [T2Space X] [cw : Topology.CWComplex (univ : Set X)] :
    ∃ D : ℕ → Set X, univ ⊆ ⋃ k, D k ∧ ∀ k, IsClosed (D k) ∧
      ∃ (n : ℕ) (K : Set (Fin n → ℝ)), IsCompact K ∧
        ∃ _ : TopologicalSpace (cw.cell n), DiscreteTopology (cw.cell n) ∧
          Nonempty ((cw.cell n × K) ≃ₜ D k) := by
  have aux (n : ℕ) : IsSigmaCompact (Metric.ball (0 : Fin n → ℝ) 1) := by
    have : LocallyCompactSpace (Metric.ball (0 : Fin n → ℝ) 1) :=
      Metric.isOpen_ball.isOpenEmbedding_subtypeVal.locallyCompactSpace
    exact isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  choose K hk he using aux
  let L (p : ℕ × ℕ) := ⋃ i : cw.cell p.1, cw.map p.1 i '' K p.1 p.2
  refine ⟨fun k ↦ L (Nat.unpair k), ?_, ?_⟩
  · intro x _
    have hcov := Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, y, hy, rfl⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x)
    obtain ⟨k, hk⟩ := mem_iUnion.mp ((he n).symm.subset hy)
    refine mem_iUnion.mpr ⟨Nat.pair n k, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hk⟩
  intro k
  let p := Nat.unpair k
  obtain ⟨hc, he'⟩ := compact_layer (X := X) p.1 (K p.1 p.2) (hk _ _)
    ((subset_iUnion _ _).trans (he _).subset)
  exact ⟨hc, p.1, K p.1 p.2, hk _ _, he'⟩

/-- Compact exhaustions in all dimensions give countably many countable-dimensional
subspaces covering a CW-complex. -/
theorem countableDimensional [h : CWComplexSpace X] : CountableDimensionalSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hd, he⟩ := closed_layer_cover (X := X)
  apply CountableDimensionalSpace.of_cover D hd
  intro k
  obtain ⟨_, n, K, _, t, ht, ⟨e⟩⟩ := he k
  have : EuclideanEmbeddable K := ⟨Fin n, inferInstance, _, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace K := EuclideanEmbeddable.countableDimensional
  have : CountableDimensionalSpace (cw.cell n) := zeroDimensional_countableDimensional
  exact (Homeomorph.countableDimensionalSpace_iff e).mp prod_countableDimensional

end CWComplexes

end TopologyByExample
