/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Operators.SparseTwin001
import Mathlib.Tactic.TypeStar

/-!
# Compact extensions by a single point

In a compact extension by one point of an open subspace, a sigma-locally
finite π-base is equivalent to a countable π-base in that open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open subspaces inherit countable π-weight. -/
theorem CountablePiWeight.of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (h : CountablePiWeight Y) : CountablePiWeight X := by
  obtain ⟨B, hb, hc⟩ := h.out
  let D := {V ∈ B | V ⊆ range f}
  have hd : D.Countable := hc.mono fun _ hv ↦ hv.1
  refine ⟨_, ⟨?_, ?_⟩, hd.image (preimage f)⟩
  · rintro _ ⟨V, ⟨hv, hs⟩, rfl⟩
    obtain ⟨y, hy⟩ := (hb.1 _ hv).2
    obtain ⟨x, rfl⟩ := hs hy
    exact ⟨(hb.1 _ hv).1.preimage hf.continuous, x, hy⟩
  intro U ho hn
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hf.isOpenMap _ ho) (hn.image f)
  exact ⟨_, mem_image_of_mem _ (show V ∈ D from ⟨hv, hs.trans (image_subset_range _ _)⟩),
    (preimage_mono hs).trans (preimage_image_eq U hf.injective).subset⟩

namespace SigmaLocallyFinitePiBase

/-- A compact extension of an open copy by one point has a sigma-locally finite
π-base precisely when the original space has countable π-weight. -/
theorem extend_iff [CompactSpace Y] {f : X → Y} (hf : IsOpenEmbedding f)
    (y : Y) (hy : ∀ z, z = y ∨ z ∈ range f) :
    SigmaLocallyFinitePiBase Y ↔ CountablePiWeight X := by
  have : WeaklyLindelofSpace Y := WeaklyLindelofSpace.of_lindelof
  refine ⟨fun h ↦ h.countable_of_weaklyLindelof.of_isOpenEmbedding hf, fun h ↦ ?_⟩
  have : CountablePiWeight Y := CountablePiWeight.extend hf y hy
  exact of_countable

/-- Countable π-weight in the base is the exact criterion for the one-point compactification. -/
theorem onePoint_iff : SigmaLocallyFinitePiBase (OnePoint X) ↔ CountablePiWeight X := by
  refine extend_iff OnePoint.isOpenEmbedding_coe OnePoint.infty fun z ↦ ?_
  cases z using OnePoint.rec with
  | infty => exact .inl rfl
  | coe x => exact .inr ⟨x, rfl⟩

/-- The same criterion applies to the open extension. -/
theorem openExtension_iff :
    SigmaLocallyFinitePiBase (OpenExtension X) ↔ CountablePiWeight X := by
  refine extend_iff OpenExtension.isOpenEmbedding_some OpenExtension.point fun z ↦ ?_
  cases z with
  | point => exact .inl rfl
  | coe x => exact .inr ⟨x, rfl⟩

/-- In the closed extension the new point alone supplies a π-base. -/
theorem closedExtension : SigmaLocallyFinitePiBase (ClosedExtension X) := by
  have : CountablePiWeight (ClosedExtension X) :=
    CountablePiWeight.of_isolated (countable_singleton ClosedExtension.point) fun U ho hn ↦ by
      obtain ⟨x, hx, rfl⟩ := ClosedExtension.dense_singleton_point.inter_open_nonempty U ho hn
      exact ⟨_, mem_singleton _, hx, ClosedExtension.isOpen_singleton_point⟩
  exact of_countable

end SigmaLocallyFinitePiBase

end TopologyByExample
