/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.DisjointCover
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Dimension at most one from two ultraparacompact subspaces

In a completely normal space a finite disjoint relative open partition
lifts to disjoint ambient opens. Two such families have order at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X]

/-- Lift a disjoint refinement on a subspace to disjoint ambient open
sets subordinate to a given finite open cover. -/
theorem lift_partition {S : Set X} [UltraparacompactSpace S] {ι : Type*} [Finite ι]
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ G : ι → Set X, (∀ i, IsOpen (G i)) ∧ (∀ i, G i ⊆ U i) ∧
      (Pairwise fun i j ↦ Disjoint (G i) (G j)) ∧ S ⊆ ⋃ i, G i := by
  let V (i : ι) := (Subtype.val : S → X) ⁻¹' U i
  have hv : ⋃ i, V i = univ := by simp only [V,← preimage_iUnion,hc,preimage_univ]
  obtain ⟨W,hw,hs,hd,ht⟩ := PartitionOn.of_ultra
    (fun i ↦ (ho i).preimage continuous_subtypeVal) hv
  choose H hh he using fun i ↦ isOpen_induced_iff.mp (hw i)
  let A (i : ι) := Subtype.val '' W i
  let B (i : ι) := ⋃ j, ⋃ (_ : j ≠ i), A j
  have ha (i : ι) : A i ⊆ H i := by
    rintro _ ⟨x,hx,rfl⟩
    exact (he i).symm.subset hx
  have hdis {i j : ι} (hne : i ≠ j) : Disjoint (H i) (A j) := by
    refine disjoint_left.mpr ?_
    rintro _ hx ⟨y,hy,rfl⟩
    exact disjoint_left.mp (hd hne) ((he i).subset hx) hy
  have sep (i : ι) : SeparatedNhds (A i) (B i) := by
    apply separatedNhds_iff_disjoint.mpr
    refine CompletelyNormalSpace.completely_normal (disjoint_left.mpr fun x hx hy ↦ ?_)
      (disjoint_left.mpr fun x hx hy ↦ ?_)
    · obtain ⟨j,hne,hj⟩ := mem_iUnion₂.mp hy
      obtain ⟨_,h₁,h₂⟩ := mem_closure_iff.mp hx _ (hh j) (ha j hj)
      exact disjoint_left.mp (hdis hne) h₁ h₂
    obtain ⟨_,h₁,h₂⟩ := mem_closure_iff.mp hy _ (hh i) (ha i hx)
    obtain ⟨j,hne,hj⟩ := mem_iUnion₂.mp h₂
    exact disjoint_left.mp (hdis hne.symm) h₁ hj
  choose P Q hp hq hA hB hPQ using sep
  let G (i : ι) := U i ∩ P i ∩ ⋂ j : {j // j ≠ i}, Q j.val
  refine ⟨G,fun i ↦ ((ho i).inter (hp i)).inter (isOpen_iInter_of_finite fun j ↦ hq j.val),
    fun i _ hx ↦ hx.1.1,fun i j hij ↦ disjoint_left.mpr fun x hx hy ↦ ?_,fun x hx ↦ ?_⟩
  · exact disjoint_left.mp (hPQ i) hx.1.2 (mem_iInter.mp hy.2 ⟨i,hij⟩)
  obtain ⟨i,hi⟩ := mem_iUnion.mp (ht (mem_univ (⟨x,hx⟩ : S)))
  have hm : x ∈ A i := ⟨_,hi,rfl⟩
  exact mem_iUnion.mpr ⟨i,⟨(hs i hi).1,hA i hm⟩,mem_iInter.mpr fun j ↦
    hB _ (mem_iUnion₂.mpr ⟨i,j.property.symm,hm⟩)⟩

/-- A completely normal space which is the union of two
ultraparacompact subspaces has covering dimension at most one. -/
theorem dimension_of_two_pieces (S T : Set X) [UltraparacompactSpace S]
    [UltraparacompactSpace T] (h : S ∪ T = univ) : DimAtMostOneSpace X := by
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨A,ha,hs,hd,ht⟩ := lift_partition (S := S) U ho hc
  obtain ⟨B,hb,hs',hd',ht'⟩ := lift_partition (S := T) U ho hc
  refine ⟨fun i ↦ A i ∪ B i,fun i ↦ (ha i).union (hb i),
    fun i ↦ union_subset (hs i) (hs' i),eq_univ_of_forall fun x ↦ ?_,fun x ↦ ?_⟩
  · rcases h.symm.subset (mem_univ x) with hx | hx
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (ht hx)
      exact mem_iUnion.mpr ⟨i,Or.inl hi⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp (ht' hx)
    exact mem_iUnion.mpr ⟨i,Or.inr hi⟩
  have one (F : Fin m → Set X) (hf : Pairwise fun i j ↦ Disjoint (F i) (F j)) :
      {i | x ∈ F i}.ncard ≤ 1 :=
    (ncard_le_one_iff (toFinite _)).mpr fun hi hj ↦
      Classical.byContradiction fun hne ↦ disjoint_left.mp (hf hne) hi hj
  exact (ncard_union_le {i | x ∈ A i} {i | x ∈ B i}).trans
    (Nat.add_le_add (one A hd) (one B hd'))

end TopologyByExample.ColourGraph
