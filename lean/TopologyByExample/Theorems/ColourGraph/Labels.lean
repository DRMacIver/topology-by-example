/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Clopen

/-!
# Countable labels on a nowhere dense set

The clopen neighbourhood condition permits simultaneous disjoint
clopen neighbourhoods for countably many classes of a nowhere
dense set. Each class can be given its own prescribed open bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {X ι : Type*} [TopologicalSpace X] [T1Space X] [PSpace X] [Countable ι]

/-- Separate countably many labels on a nowhere dense subset by disjoint
clopen neighbourhoods with clopen union. -/
theorem ClopenOnNowhereDense.labels (h : ClopenOnNowhereDense X)
    (E U : ι → Set X) (hn : IsNowhereDense (⋃ i, E i))
    (hd : Pairwise fun i j ↦ Disjoint (E i) (E j)) (ho : ∀ i, IsOpen (U i))
    (hs : ∀ i, E i ⊆ U i) :
    ∃ C : ι → Set X, (∀ i, IsClopen (C i)) ∧ (∀ i, E i ⊆ C i) ∧
      (∀ i, C i ⊆ U i) ∧ (Pairwise fun i j ↦ Disjoint (C i) (C j)) ∧
      IsClopen (⋃ i, C i) := by
  let D (i : ι) := (⋃ j, E j) \ E i
  have hc (i : ι) : IsClosed (D i) := h.closed (IsNowhereDense.mono sdiff_subset hn)
  have hx (i : ι) : E i ⊆ U i \ D i := fun _ hy ↦ ⟨hs i hy,fun hz ↦ hz.2 hy⟩
  choose V hv hv' hv'' using fun i ↦ h (E i) (U i \ D i)
    (IsNowhereDense.mono (subset_iUnion E i) hn) ((ho i).sdiff (hc i)) (hx i)
  let T (i : ι) := ⋃ j : {j // j ≠ i}, V j.val
  let C (i : ι) := V i \ T i
  have ht (i : ι) : IsClopen (T i) := clopen_union fun j ↦ hv j.val
  have hC (i : ι) : IsClopen (C i) := (hv i).inter (ht i).compl
  refine ⟨C,hC,?_,fun i _ hy ↦ (hv'' i hy.1).1,?_,clopen_union hC⟩
  · intro i x hi
    refine ⟨hv' i hi,fun ht' ↦ ?_⟩
    obtain ⟨j,hj⟩ := mem_iUnion.mp ht'
    exact (hv'' j.val hj).2 ⟨mem_iUnion.mpr ⟨i,hi⟩,
      fun hj' ↦ disjoint_left.mp (hd j.property) hj' hi⟩
  intro i j hij
  exact disjoint_left.mpr fun _ hi hj ↦ hi.2 (mem_iUnion.mpr ⟨⟨j,hij.symm⟩,hj.1⟩)

end TopologyByExample.ColourGraph
