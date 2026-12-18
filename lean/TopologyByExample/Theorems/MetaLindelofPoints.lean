/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ClosedPointCovering
public import TopologyByExample.Theorems.SparseTwin044

/-!
# Closed points from countable metacompactness and the meta-Lindelöf property

The decreasing closed-set criterion makes every point closure countably compact.
In a meta-Lindelöf space these closed sets are then compact, so we can apply the
closed point criteria.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countably metacompact space the closure of every singleton is countably compact. -/
public theorem isCountablyCompact_closure_singleton_of_countablyMetacompact
    [CountablyMetacompactSpace X] (x : X) : IsCountablyCompact (closure ({x} : Set X)) := by
  refine isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc => ?_
  let F : ℕ → Set X := fun n => closure ({x} : Set X) \ (⋃ i ∈ Finset.range n, U i)
  have hFc : ∀ n, IsClosed (F n) := fun _ =>
    isClosed_closure.sdiff (isOpen_iUnion fun i => isOpen_iUnion fun _ => ho i)
  have hFa : Antitone F := by
    intro m n hmn y hy
    refine ⟨hy.1, fun hym => hy.2 ?_⟩
    obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp hym
    exact mem_iUnion₂.mpr ⟨i, Finset.range_mono hmn hi, hiy⟩
  have hF : ⋂ n, F n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_iInter.mp hy 0).1)
    exact (mem_iInter.mp hy (i + 1)).2
      (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_self i), hi⟩)
  obtain ⟨G, hGo, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace F hFc hFa hF
  obtain ⟨n, hn⟩ : ∃ n, x ∉ G n := by
    by_contra! h
    exact (show x ∉ ⋂ i, G i by rw [hG]; simp) (mem_iInter.mpr h)
  refine ⟨Finset.range n, fun y hy => ?_⟩
  by_contra h
  exact hn ((specializes_iff_mem_closure.mpr hy).mem_open (hGo n) (hFG n ⟨hy, h⟩))

/-- Meta-Lindelöfness upgrades the countably compact point closures to compact sets. -/
public theorem isCompact_closure_singleton_of_meta_countablyMetacompact
    [MetaLindelofSpace X] [CountablyMetacompactSpace X] (x : X) :
    IsCompact (closure ({x} : Set X)) :=
  compact_of_meta isClosed_closure (isCountablyCompact_closure_singleton_of_countablyMetacompact x)

/-- A nonempty T₀ meta-Lindelöf countably metacompact space has a closed point. -/
public theorem hasClosedPoint_of_t0_meta_countablyMetacompact
    [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X]
    (hne : ¬ IsEmpty X) : HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨y, _, hy⟩ := closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x)
  exact ⟨y, hy⟩

/-- A limit point compact T₀ meta-Lindelöf countably metacompact space is compact. -/
public theorem compact_of_limitPointCompact_t0_meta_countablyMetacompact
    [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CompactSpace X := by
  have : CountablyCompactSpace X :=
    countablyCompact_of_limitPointCompact_closedPoints finite_empty (fun x => by
      obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
        (isCompact_closure_singleton_of_meta_countablyMetacompact x)
      exact ⟨y, hxy, Or.inl hy⟩) hl
  exact compactSpace_of_meta

/-- The meta-Lindelöf form of the countable extent criterion with exceptional points. -/
public theorem lindelof_of_meta_countableExtent_closedPoints
    [h : MetaLindelofSpace X] {E : Set X} (he : E.Countable)
    (hc : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ E)
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  refine lindelof_of_countableStages_countableExtent_closedPoints ?_ he hc hl
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  exact ⟨V, hv, fun x => ⟨0, hp x⟩⟩

/-- A T₀ meta-Lindelöf countably metacompact space of countable extent is Lindelöf. -/
public theorem lindelof_of_countableExtent_t0_meta_countablyMetacompact
    [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints countable_empty (fun x => by
    obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
      (isCompact_closure_singleton_of_meta_countablyMetacompact x)
    exact ⟨y, hxy, Or.inl hy⟩) hl

/-- For a locally relatively compact T₀ space, a point-countable refinement suffices
to turn countable extent into the Lindelöf property. -/
public theorem lindelof_of_countableExtent_t0_meta_locallyRelativelyCompact
    [T0Space X] [MetaLindelofSpace X] [LocallyRelativelyCompactSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints countable_empty (fun x => by
    obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
      (isCompact_closure_singleton_of_locallyRelativelyCompact x)
    exact ⟨y, hxy, Or.inl hy⟩) hl

end TopologyByExample
