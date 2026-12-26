/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.GuideTransfer
public import TopologyByExample.Forcing.Capture.Iteration.Basic.RowTransfer
public import TopologyByExample.Forcing.Capture.Steps.Branch.Table

/-!
# Retaining tree tables over a closed extension

The labels that the enumeration must cover are countable, hence old.
The names appearing at the entries may be uncountable. They are only
required to stay in the pool and to give the same interpretation
of each covered label. This follows from the absoluteness of the
region tests in paired generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel CaptureStart CaptureWide CaptureGuides CaptureIteration
open RandomGuess (checks checks_mem)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {P : ForcingPoset M.carrier} {A X U : ZFSet.{u}}

/-- All the small labels already occur in the smaller ground. -/
theorem labels_eq (h : FixedCounts V W) (ha : A ∈ V) : labels W A = labels V A := by
  unfold labels
  rw [h.aleph1]
  exact h.countable_subsets (prod_mem (checks_mem (empty_mem V) (nodes_mem aleph1In_mem)) ha)

/-- The pool of name codes need only increase. -/
theorem pool_sub (h : FixedCounts V W) (ha : A ∈ V) : pool V A ⊆ pool W A := by
  have hm := prod_mem (checks_mem (empty_mem V) (nodes_mem aleph1In_mem)) ha
  unfold pool
  rw [h.aleph1]
  intro a ha
  obtain ⟨ha, hs⟩ := (mem_powersetIn hm).mp ha
  exact (mem_powersetIn (h.sub hm)).mpr ⟨h.sub ha, hs⟩

/-- The same record is a tree name over the larger model. -/
theorem TreeName.lift (H : TreeName P U) (h : ClosedOver M N) :
    TreeName (P.lift h.fixed.sub) U := by
  refine ⟨H.toName.lift h.fixed.sub, H.top, h.ccc H.ccc, fun G hg ↦ ?_⟩
  rw [h.fixed.aleph1]
  exact (H.data G hg.of_lift).lift (h.after H.ccc hg)

/-- The original table still realizes every label with the required marks. -/
theorem Table.lift (L : Table P U X) (h : ClosedOver M N) :
    Table (P.lift h.fixed.sub) U X := by
  have H := h.fixed
  have J := L.tree.lift h
  refine ⟨J, H.sub L.mem, ?_⟩
  change Indexes N.carrier P.P P.le U X
  unfold Indexes
  rw [entries_eq H.aleph1, labels_eq H P.P_mem, H.aleph1]
  refine ⟨⟨?_, L.indexes.1.2⟩, fun η hη ξ hξ ↦ ?_, fun η hη c hc ↦ ?_⟩
  · intro z hz
    obtain ⟨e, he, a, ha, rfl⟩ := ZFSet.mem_prod.mp (L.indexes.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨he, pool_sub H P.P_mem ha⟩
  · have ha := L.name (mem_entries.mpr ⟨hη, hξ⟩)
    refine (J.good_iff (H.aleph1.symm ▸ hη) (ha.lift H.sub)).mpr fun G hg ↦ ?_
    rw [H.aleph1]
    exact ((L.tree.data G hg.of_lift).valid_iff (h.fixed_after L.tree.ccc hg)).mpr
      ((L.tree.good_iff hη ha).mp (L.indexes.2.1 η hη ξ hξ) G hg.of_lift)
  obtain ⟨ξ, hξ, hu⟩ := L.indexes.2.2 η hη c hc
  have hn := label_name L.tree.top hc
  have ha := L.name (mem_entries.mpr ⟨hη, hξ⟩)
  refine ⟨ξ, hξ, (J.uses_iff (H.aleph1.symm ▸ hη) (hn.lift H.sub)
    (ha.lift H.sub)).mpr fun G hg ↦ ?_⟩
  rw [H.aleph1]
  exact ((L.tree.data G hg.of_lift).means_iff (h.fixed_after L.tree.ccc hg)).mpr
    ((L.tree.uses_iff hη hn ha).mp hu G hg.of_lift)

end TopologyByExample.Forcing.CaptureBranch
