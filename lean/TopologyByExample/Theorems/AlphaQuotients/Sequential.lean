/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Lifting

/-!
# Sequentiality and proper images with first countable fibres

A sequentially closed set cuts each fibre in a compact set.
Separate a proposed point of non-closedness from the cut in
its own fibre, then project only the part in a closed neighbourhood
of the point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.FirstFibres

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] {f : X → Y}

theorem image (h : FirstFibres f) {A : Set X} (ha : IsSeqClosed A) :
    IsSeqClosed (f '' A) := by
  intro b y hb hy
  choose w hw he using hb
  obtain ⟨x, hx, r, _, hr⟩ := h.subsequence (w := w) (y := y) (by
    rwa [show f ∘ w = b from funext he])
  exact ⟨x, ha (fun i ↦ hw (r i)) hr, hx⟩

/-- A proper surjection with first countable fibres and Hausdorff
source preserves and reflects sequentiality. -/
theorem sequential_iff (h : FirstFibres f) : SequentialSpace X ↔ SequentialSpace Y := by
  constructor
  · intro _
    refine ⟨fun A ha ↦ ?_⟩
    rw [← image_preimage_eq A h.onto]
    exact h.proper.isClosedMap _ (ha.preimage h.proper.continuous.seqContinuous).isClosed
  intro _
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ by_contra fun hn ↦ ?_⟩
  let F := f ⁻¹' {f x}
  have : FirstCountableTopology F := h.first _
  have : CompactSpace F := isCompact_iff_compactSpace.mp
    (h.proper.isCompact_preimage isCompact_singleton)
  have hk := (ha.preimage (continuous_subtypeVal (p := (· ∈ F))).seqContinuous).isClosed.isCompact
  obtain ⟨U, V, hu, hv, hs, hm, hd⟩ := (hk.image continuous_subtypeVal).separation_of_notMem
    (x := x) (by rintro ⟨a, ha, he⟩; exact hn (he ▸ (show a.val ∈ A from ha)))
  have hc : x ∈ closure (A ∩ Uᶜ) := by
    refine mem_closure_iff.mpr fun W hw hxw ↦ ?_
    obtain ⟨a, ⟨hw', hv'⟩, ha⟩ := mem_closure_iff.mp hx (W ∩ V) (hw.inter hv) ⟨hxw, hm⟩
    exact ⟨a, hw', ha, disjoint_right.mp hd hv'⟩
  have he : IsSeqClosed (A ∩ Uᶜ) := fun _ _ hp ht ↦
    ⟨ha (fun i ↦ (hp i).1) ht, hu.isClosed_compl.isSeqClosed (fun i ↦ (hp i).2) ht⟩
  obtain ⟨a, ⟨ha, hn⟩, he⟩ := (h.image he).isClosed.closure_subset
    (mem_closure_image h.proper.continuous.continuousAt hc)
  exact hn (hs ⟨⟨a, he⟩, ha, rfl⟩)

end TopologyByExample.Alpha.FirstFibres
