/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CoreDeletions

/-!
# Comparing canonical closed cores in subspaces

The intrinsic core of each good subspace is uncountable and lies in
the trace of the ambient core. If the missing points form a closed
countable subset, then the intrinsic core is exactly that trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Kernels

open Conj5Restoration Conj5ClosedCoreObstruction

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X] {Y : Set X}

/-- The canonical core computed inside the subspace, as a set of ambient points. -/
def relativeCore (hn : NoCore X) (hY : Good Y) : Set X :=
  have := hY.1.polishSpace
  have := biconnectedSpace_of_isPreconnected hY.2.1
  Subtype.val '' canonicalCore (good_univ hY) (hn.subspace hY)

theorem relativeCore_def [PolishSpace Y] [BiconnectedSpace Y] (hn : NoCore X) (hY : Good Y) :
    relativeCore hn hY = Subtype.val '' canonicalCore (good_univ hY) (hn.subspace hY) := rfl

theorem relativeCore_uncountable (hn : NoCore X) (hY : Good Y) :
    ¬ (relativeCore hn hY).Countable := by
  have := hY.1.polishSpace
  have := biconnectedSpace_of_isPreconnected hY.2.1
  intro hc
  apply not_countable_canonicalCore (good_univ hY) (hn.subspace hY)
  rw [relativeCore_def] at hc
  exact (hc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)

variable (hX : Good (univ : Set X)) (hn : NoCore X) (hY : Good Y)

theorem relativeCore_subset : relativeCore hn hY ⊆ Y ∩ canonicalCore hX hn := by
  have := hY.1.polishSpace
  have := biconnectedSpace_of_isPreconnected hY.2.1
  rw [relativeCore_def]
  rintro _ ⟨y, hy, rfl⟩
  refine ⟨y.property, mem_iInter.mpr fun S ↦ ?_⟩
  have hs : Subtype.val '' (trace Y S).valᶜ ⊆ S.valᶜ := by
    rintro _ ⟨_, h, rfl⟩
    exact h
  apply closure_mono (survivor_image_subset hX hn hY S (trace Y S) hs)
  exact closure_subtype.mp
    (canonicalCore_subset_closure (good_univ hY) (hn.subspace hY) (trace Y S) hy)

/-- The trace formula for closed countable deletions preserving goodness. -/
theorem relativeCore_eq (h : IsClosed Yᶜ) (hc : Yᶜ.Countable) :
    relativeCore hn hY = Y ∩ canonicalCore hX hn := by
  have := hY.1.polishSpace
  have := biconnectedSpace_of_isPreconnected hY.2.1
  apply Subset.antisymm (relativeCore_subset hX hn hY)
  rw [relativeCore_def]
  rintro x ⟨hx, hk⟩
  refine ⟨⟨x, hx⟩, mem_iInter.mpr fun T ↦ ?_, rfl⟩
  apply closure_subtype.mpr
  rw [survivor_image_eq hX hn hY (augment h hc T) T (augment_compl h hc T).symm]
  exact canonicalCore_subset_closure hX hn _ hk

/-- A deletion outside the core leaves it unchanged. -/
theorem relativeCore_preserved (h : IsClosed Yᶜ) (hc : Yᶜ.Countable)
    (ho : Yᶜ ⊆ (canonicalCore hX hn)ᶜ) : relativeCore hn hY = canonicalCore hX hn := by
  rw [relativeCore_eq hX hn hY h hc, inter_eq_right.mpr (compl_subset_compl.mp ho)]

end Kernels

end TopologyByExample.ConnectedCuts
