/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle003
import all TopologyByExample.Theorems.LeafBundle003

/-!
# Weak infinite dimension of subspaces of CW complexes

Restrict a closed layer of a CW complex to a subspace. The pieces lying
over individual cells are still Euclidean subspaces, and they form a
disjoint open cover of that layer. This allows a separate choice of
partitions on each piece before applying the closed cover theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {X Y Z ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A disjoint open sum of weakly infinite-dimensional spaces is weakly
infinite-dimensional, with no restriction on the size of the index set. -/
theorem weaklyInfiniteDimensional_of_open_fibres (p : Z → ι)
    (ho : ∀ i, IsOpen (p ⁻¹' {i}))
    (hw : ∀ i, WeaklyInfiniteDimensionalSpace (p ⁻¹' {i})) :
    WeaklyInfiniteDimensionalSpace Z := by
  constructor
  intro A B h
  let F (i : ι) := p ⁻¹' {i}
  choose U V hu hc using fun i ↦
    WeaklyInfiniteDimensionalSpace.split (X := F i)
      (fun n ↦ Subtype.val ⁻¹' A n) (fun n ↦ Subtype.val ⁻¹' B n)
      fun n ↦ ⟨(h n).1.preimage continuous_subtypeVal, (h n).2.1.preimage continuous_subtypeVal,
        (h n).2.2.preimage _⟩
  let merge (W : ∀ i, Set (F i)) := {z : Z | (⟨z, rfl⟩ : F (p z)) ∈ W (p z)}
  have hopen (W : ∀ i, Set (F i)) (hW : ∀ i, IsOpen (W i)) : IsOpen (merge W) := by
    have sub (i : ι) : Subtype.val '' W i ⊆ merge W := by
      rintro _ ⟨⟨y, hy⟩, h, rfl⟩
      change p y = i at hy
      subst i
      exact h
    exact isOpen_iff_forall_mem_open.mpr fun z hz ↦ ⟨_, sub (p z),
      (ho (p z)).isOpenEmbedding_subtypeVal.isOpenMap _ (hW (p z)), ⟨z, rfl⟩, hz, rfl⟩
  refine WeaklyInfiniteDimensionalSpace.gather A B (fun n ↦ merge (fun i ↦ U i n))
    (fun n ↦ merge (fun i ↦ V i n)) (fun n ↦ ⟨hopen _ (fun i ↦ (hu i n).1),
      hopen _ (fun i ↦ (hu i n).2.1), ?_, ?_, ?_⟩) fun z ↦ hc (p z) ⟨z, rfl⟩
  · exact disjoint_left.mpr fun {z} h₁ h₂ ↦ disjoint_left.mp (hu (p z) n).2.2.1 h₁ h₂
  · exact fun z hz ↦ (hu (p z) n).2.2.2.1 (show (⟨z, rfl⟩ : F (p z)).val ∈ A n from hz)
  · exact fun z hz ↦ (hu (p z) n).2.2.2.2 (show (⟨z, rfl⟩ : F (p z)).val ∈ B n from hz)

private theorem layer [TopologicalSpace ι] [DiscreteTopology ι]
    {n : ℕ} {K : Set (Fin n → ℝ)} {g : Z → ι × K} (hg : IsEmbedding g) :
    WeaklyInfiniteDimensionalSpace Z := by
  let p := Prod.fst ∘ g
  refine weaklyInfiniteDimensional_of_open_fibres p
    (fun i ↦ (isOpen_discrete {i}).preimage hg.continuous.fst) fun i ↦ ?_
  let F := p ⁻¹' {i}
  let e : F → K := fun z ↦ (g z.val).2
  have he : IsEmbedding e := by
    refine IsEmbedding.of_comp (f := e) (g := Prod.mk i)
      (hg.continuous.snd.comp continuous_subtypeVal) (continuous_const.prodMk continuous_id) ?_
    have h : Prod.mk i ∘ e = g ∘ Subtype.val := funext fun z ↦
      Prod.ext (show p z.val = i from z.property).symm rfl
    rw [h]
    exact hg.comp IsEmbedding.subtypeVal
  have : EuclideanEmbeddable F := ⟨Fin n, inferInstance, _, IsEmbedding.subtypeVal.comp he⟩
  have : CountableDimensionalSpace F := EuclideanEmbeddable.countableDimensional
  have := he.secondCountableTopology
  have := he.completelyNormalSpace
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- Every subspace of a CW complex is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensional_of_cw [h : CWComplexSpace X] {f : Y → X}
    (hf : IsEmbedding f) : WeaklyInfiniteDimensionalSpace Y := by
  have : T2Space X := h.t2
  have : PerfectlyNormalSpace X := CWComplexes.cw_perfectlyNormal
  have := hf.completelyNormalSpace
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hd, he⟩ := CWComplexes.closed_layer_cover (X := X)
  refine WeaklyInfiniteDimensionalSpace.of_closed_cover (fun k ↦ f ⁻¹' D k) ?_
    (fun k ↦ (he k).1.preimage hf.continuous) fun k ↦ ?_
  · rw [← preimage_iUnion]
    exact fun y _ ↦ hd (mem_univ (f y))
  · obtain ⟨_, n, K, _, t, ht, ⟨e⟩⟩ := he k
    exact layer (e.symm.isEmbedding.comp (hf.restrict (mapsTo_preimage f (D k))))

end TopologyByExample.Subspaces
