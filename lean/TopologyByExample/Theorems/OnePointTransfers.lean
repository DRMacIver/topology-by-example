/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Separation.Regular

/-!
# Properties of the one-point compactification

Adding the point at infinity preserves separability and sequential compactness.
In a weakly locally compact, totally disconnected Hausdorff space, compact clopen
neighbourhoods separate the original points from every other point of the compactification.

The original proofs were written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver. This module was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTransfers

variable {Y : Type*} [TopologicalSpace Y]

/-- A countable dense subset together with the point at infinity is dense. -/
theorem separableSpace [SeparableSpace Y] : SeparableSpace (OnePoint Y) := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense Y
  refine ⟨⟨insert ∞ ((↑) '' D), (hDc.image _).insert _, ?_⟩⟩
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun z ↦ ?_)
  cases z with
  | infty => exact subset_closure (mem_insert _ _)
  | coe x =>
    refine closure_mono (subset_insert _ _) ?_
    exact image_closure_subset_closure_image continuous_coe ⟨x, hD.closure_eq ▸ mem_univ x, rfl⟩

/-- A sequence has a subsequence in the original space or a constant one at infinity. -/
theorem seqCompactSpace [SeqCompactSpace Y] : SeqCompactSpace (OnePoint Y) := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases h : ∃ᶠ n in atTop, x n = OnePoint.infty
  · obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop h
    exact ⟨OnePoint.infty, trivial, φ, hφ, tendsto_const_nhds.congr fun n ↦ (h n).symm⟩
  · rw [not_frequently] at h
    obtain ⟨N, hN⟩ := eventually_atTop.1 h
    choose y hy using fun n ↦ OnePoint.ne_infty_iff_exists.1 (hN (N + n) (Nat.le_add_right _ _))
    obtain ⟨a, -, φ, hφ, ha⟩ := isSeqCompact_univ (x := y) fun _ ↦ trivial
    refine ⟨a, trivial, fun n ↦ N + φ n, fun m n h ↦ Nat.add_lt_add_left (hφ h) N, ?_⟩
    exact ((OnePoint.continuous_coe.tendsto a).comp ha).congr fun n ↦ hy (φ n)

/-- Compact clopen neighbourhoods separate points of the compactification. -/
theorem totallySeparatedSpace [T2Space Y] [WeaklyLocallyCompactSpace Y]
    [TotallyDisconnectedSpace Y] : TotallySeparatedSpace (OnePoint Y) := by
  have key (a : Y) (b : OnePoint Y) (h : ↑a ≠ b) :
      ∃ U : Set (OnePoint Y), IsClopen U ∧ ↑a ∈ U ∧ b ∉ U := by
    obtain ⟨K, hK, haK⟩ := exists_compact_mem_nhds a
    have hb : IsOpen {y : Y | (y : OnePoint Y) ≠ b} :=
      isClosed_singleton.isOpen_compl.preimage OnePoint.continuous_coe
    obtain ⟨V, hV, haV, hVK⟩ := (isTopologicalBasis_isClopen (X := Y)).mem_nhds_iff.1
      (inter_mem haK (hb.mem_nhds h))
    have hVc : IsCompact V := hK.of_isClosed_subset hV.isClosed fun y hy ↦ (hVK hy).1
    refine ⟨(↑) '' V, ⟨(hVc.image OnePoint.continuous_coe).isClosed,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ hV.isOpen⟩, mem_image_of_mem _ haV, ?_⟩
    rintro ⟨y, hy, rfl⟩
    exact (hVK hy).2 rfl
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun a b h ↦ ?_
  induction a using OnePoint.rec with
  | coe a => exact key a b h
  | infty =>
    obtain ⟨b, rfl⟩ := OnePoint.ne_infty_iff_exists.1 h.symm
    obtain ⟨U, hU, h1, h2⟩ := key b _ h.symm
    exact ⟨Uᶜ, hU.compl, h2, not_not.2 h1⟩

end TopologyByExample.OnePointTransfers
