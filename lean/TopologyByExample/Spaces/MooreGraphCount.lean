/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphOpenCovers
public import TopologyByExample.Spaces.MooreGraphSize
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Countability, compactness and the chain condition

Finiteness and countability are both determined by the vertex set.
Separable graph spaces are countable because of their point-finite
open covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology TopologicalSpace Space

variable {V : Type} (A : Data V)

theorem finite_space [Finite V] : Finite A.Space := by
  let E := fun p : V × V ↦ ↥(A.pairs p.1 p.2)
  have (p : V × V) : Finite (E p) := (A.finite p.1 p.2).to_subtype
  let f (p : Σ j, E j) : A.Edge :=
    ⟨p.1.1, p.1.2, p.2.val.1, p.2.val.2, p.2.property⟩
  let g : V ⊕ (Σ j, E j) → A.Space := Sum.elim vertex (edge ∘ f)
  refine Finite.of_surjective g ?_
  rintro (x | e)
  · exact ⟨.inl x, rfl⟩
  exact ⟨.inr ⟨(e.left, e.right), ⟨(e.l, e.r), e.ok⟩⟩, rfl⟩

theorem compact_iff : CompactSpace A.Space ↔ Finite V := by
  constructor
  · intro _
    have := (A.isClosed_vertices.isCompact.finite A.isDiscrete_vertices).to_subtype
    exact Finite.of_injective (fun x : V ↦ (⟨vertex x, A.vertex_mem_vertices x⟩ : A.vertices))
      fun _ _ h ↦ vertex.inj (congrArg Subtype.val h)
  intro hf
  have := A.finite_space
  infer_instance

theorem countable_iff : Countable A.Space ↔ Countable V :=
  ⟨fun _ ↦ A.vertex_injective.countable,
    fun _ ↦ A.code_injective.countable⟩

theorem separable_iff : SeparableSpace A.Space ↔ Countable V := by
  constructor
  · intro _
    have hm := countable_nonempty_of_pointFinite
      (V := A.cell 0) (fun p ↦ (A.cell_open 0 p).1) (A.finite_cells 0)
    have ht : (univ : Set A.Space).Countable :=
      by
        apply hm.mono
        exact fun p _ ↦ ⟨p, (A.cell_open 0 p).2⟩
    exact A.countable_iff.mp (countable_univ_iff.mp ht)
  intro h
  have := A.countable_iff.mpr h
  infer_instance

theorem ccc_iff :
    (∀ S : Set (Set A.Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔ Countable V := by
  have := A.scattered
  refine ⟨fun h ↦ A.separable_iff.mp (CompactHausdorff.scattered_ccc_separable h), fun h ↦ ?_⟩
  have := A.separable_iff.mpr h
  exact countableChainCondition_of_separableSpace

end TopologyByExample.MooreGraphs.Data
