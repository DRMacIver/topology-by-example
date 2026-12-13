/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Descent
public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Tree

/-!
# Self-maps of tree-like continua and indecomposable subcontinua

Roman Mańka, *Results and Problems in Fixed Point Theory for Tree-Like Continua*,
Topology Proceedings 39 (2012), 113–130, Theorem 1.4, states the contrapositive
and identifies it as Bellamy's Conjecture 1. Mańka indicates a modification
of his earlier argument in *Association and fixed points* (1976). We give
a self-contained proof using maximal rooted continua and minimal continua
meeting their images. Only hereditary unicoherence is needed after the
tree-nerve argument.

The catalogue treats a fixed point separately because its indecomposable
continua are nondegenerate. An intersection with the image does not assert
invariance of the subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X]

/-- Lift a proper subcontinuum from a subtype into the ambient space. -/
private theorem lift_part [T2Space X] {W : Set X} (A : Set W)
    (ha : IsCompact A) (hc : IsConnected A) (hn : A ≠ univ) :
    Cont (Subtype.val '' A) ∧ Subtype.val '' A ⊂ W := by
  refine ⟨⟨(ha.image continuous_subtypeVal).isClosed,
    hc.image _ continuous_subtypeVal.continuousOn⟩,
    image_subset_iff.mpr (fun x _ ↦ x.property), ?_⟩
  intro he
  apply hn
  apply eq_univ_of_forall
  intro x
  obtain ⟨y, hy, hxy⟩ := he x.property
  exact Subtype.val_injective hxy ▸ hy

/-- A fixed-point-free self-map of a hereditarily unicoherent continuum
maps some point of a nondegenerate indecomposable subcontinuum back into it. -/
public theorem hit_or_fixed (hu : IsHereditarilyUnicoherent X) {f : X → X} (hf : Continuous f) :
    (∃ x : X, f x = x) ∨
    ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ IsIndecomposableContinuum ↥W ∧
      (f '' W ∩ W).Nonempty := by
  have : CompactSpace X := hu.1.2.1
  have : T2Space X := hu.1.2.2.2
  by_cases hp : ∃ x, f x = x
  · exact .inl hp
  right
  by_contra hn
  apply not_splits hu hf
  intro W hw hh
  obtain ⟨x, hx, hfx⟩ := hh
  have hne := nontrivial_of_mem_mem_ne hfx hx (fun he ↦ hp ⟨x, he⟩)
  have hcw : IsContinuum W := ⟨hne.coe_sort, isCompact_iff_compactSpace.mp hw.closed.isCompact,
    isConnected_iff_connectedSpace.mp hw.conn, inferInstance⟩
  have hd : IsDecomposableContinuum W := by
    by_contra hnd
    exact hn ⟨W, hw.closed.isCompact, hw.conn, ⟨hcw, hnd⟩, f x, mem_image_of_mem f hx, hfx⟩
  obtain ⟨_, A, B, ha, hca, hna, hb, hcb, hnb, he⟩ := hd
  obtain ⟨hA, hsA⟩ := lift_part A ha hca hna
  obtain ⟨hB, hsB⟩ := lift_part B hb hcb hnb
  refine ⟨_, _, hA, hB, hsA, hsB, ?_⟩
  rw [← image_union, he, image_univ, Subtype.range_coe]

/-- TBE-OP-0250, Bellamy's conjecture for tree-like metric continua. -/
public theorem proved : Opit2Ch18To37.BellamyTreeLikeMapHitsIndecomposableSubcontinuum :=
  fun _ _ ht _ hf ↦ hit_or_fixed (hereditary ht) hf

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
