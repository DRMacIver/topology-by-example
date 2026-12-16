/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Compact generation and ω-boundedness at the point at infinity

Compact generation ensures that the one-point compactification of a KC space is KC.
For an ω-bounded space, every countable subset of the old space stays away from
infinity. This both preserves sequential discreteness and obstructs countable
tightness if the old space is noncompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact generation allows one to test closedness on the compact subsets of the old space. -/
theorem kcSpace_onePoint_of_compactlyGeneratedSpace [CompactlyGeneratedSpace X] [KCSpace X] :
    KCSpace (OnePoint X) where
  isClosed_of_isCompact K hK := by
    by_cases h : ∞ ∈ K
    · apply (isClosed_iff_of_mem h).mpr
      apply CompactlyGeneratedSpace.isClosed
      intro C hC
      have hc : IsClosed (((↑) : X → OnePoint X) '' C) :=
        isClosed_image_coe.mpr ⟨KCSpace.isClosed_of_isCompact _ hC, hC⟩
      have ht := isOpenEmbedding_coe.isInducing.isCompact_preimage'
        (hK.inter_right hc) (inter_subset_right.trans (image_subset_range _ _))
      rw [preimage_inter, preimage_image_eq _ coe_injective] at ht
      exact KCSpace.isClosed_of_isCompact _ ht
    · have ht := isOpenEmbedding_coe.isInducing.isCompact_preimage' hK
        (show K ⊆ range ((↑) : X → OnePoint X) from fun z hz ↦ by
          induction z using OnePoint.rec with
          | infty => exact (h hz).elim
          | coe x => exact mem_range_self x)
      exact (isClosed_iff_of_notMem h).mpr ⟨KCSpace.isClosed_of_isCompact _ ht, ht⟩

variable (hb : ∀ s : Set X, s.Countable → IsCompact (closure s))

include hb in
/-- A countable subset of an ω-bounded space cannot accumulate at infinity. -/
theorem infty_notMem_closure_of_omegaBounded {s : Set (OnePoint X)}
    (hs : s.Countable) (h : ∞ ∉ s) : ∞ ∉ closure s := by
  let C : Set X := ((↑) : X → OnePoint X) ⁻¹' s
  have hc : IsClosed (((↑) : X → OnePoint X) '' closure C) :=
    isClosed_image_coe.mpr ⟨isClosed_closure, hb C (hs.preimage coe_injective)⟩
  refine fun hx ↦ infty_notMem_image_coe (closure_minimal ?_ hc hx)
  intro z hz
  induction z using OnePoint.rec with
  | infty => exact (h hz).elim
  | coe x => exact mem_image_of_mem _ (subset_closure (show x ∈ C from hz))

include hb in
/-- The one-point compactification of a noncompact ω-bounded space fails countable
tightness at infinity. -/
theorem not_countablyTightSpace_onePoint_of_omegaBounded (hn : ¬CompactSpace X) :
    ¬CountablyTightSpace (OnePoint X) := by
  have : NoncompactSpace X := not_compactSpace_iff.mp hn
  intro ht
  obtain ⟨s, hs, hc, hcl⟩ := ht.out _ _ (denseRange_coe (∞ : OnePoint X))
  exact infty_notMem_closure_of_omegaBounded hb hc (fun hi ↦ infty_notMem_range_coe (hs hi)) hcl

/-- Sequential discreteness persists at infinity if each sequence in the old space
visits a closed compact subset infinitely often. -/
theorem sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact
    [SequentiallyDiscreteSpace X]
    (h : ∀ v : ℕ → X, ∃ K : Set X, IsClosed K ∧ IsCompact K ∧ ∃ᶠ n in atTop, v n ∈ K) :
    SequentiallyDiscreteSpace (OnePoint X) where
  eventually_eq_of_tendsto u z hu := by
    induction z using OnePoint.rec with
    | infty =>
      by_contra hn
      obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
      choose v hv using fun n ↦ show u (φ n) ∈ range ((↑) : X → OnePoint X) from
        not_not.mp (fun ha ↦ hne n (notMem_range_coe_iff.mp ha))
      obtain ⟨K, hcl, hc, hf⟩ := h v
      have ho := isOpen_compl_image_coe.mpr ⟨hcl, hc⟩
      obtain ⟨n, hnv, hnot⟩ := (hf.and_eventually
        ((hu.comp hφ.tendsto_atTop).eventually (ho.eventually_mem infty_notMem_image_coe))).exists
      exact hnot ⟨v n, hnv, hv n⟩
    | coe x =>
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (hu.eventually (isOpen_range_coe.eventually_mem (mem_range_self x)))
      choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
      have ht : Tendsto v atTop (𝓝 x) :=
        isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr
          ((hu.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hv n).symm)
      obtain ⟨M, hM⟩ := eventually_atTop.mp
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x ht)
      refine eventually_atTop.mpr ⟨M + N, fun n hn ↦ ?_⟩
      have he := hv (n - N)
      rw [hM _ (by omega), Nat.sub_add_cancel (by omega)] at he
      exact he.symm

include hb in
/-- One-point compactification preserves sequential discreteness for ω-bounded spaces. -/
theorem sequentiallyDiscreteSpace_onePoint_of_omegaBounded [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (OnePoint X) :=
  sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact fun v ↦
    ⟨closure (range v), isClosed_closure, hb _ (countable_range v),
      (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n)).frequently⟩

end TopologyByExample
