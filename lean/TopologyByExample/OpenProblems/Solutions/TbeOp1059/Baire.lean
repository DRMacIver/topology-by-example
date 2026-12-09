/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.OpenProblems.Solutions.TbeOp1059.Basic

/-!
# Countable sums of nowhere separable compacta have no separable compact condensation

Let `K` be a nonempty compact space in which no nonempty open set is separable, and let `ι` be a
countable nonempty space (in the application, `ℕ` with the discrete topology, so that `ι × K` is
the sum of countably many copies of `K`). Then `ι × K` admits no continuous bijection onto a
separable compact Hausdorff space. By the Baire category theorem one copy of `K` would map onto a
set with nonempty interior; an open subset of a separable space is separable, and the copy of `K`
is embedded, so `K` would have a nonempty separable open subset.

This is the case of compact summands of Theorem 3.2(1) of I. Juhász, J. van Mill and L. Soukup,
*Condensations with extra properties*, arXiv:2511.13850v1 (2025), an unrefereed preprint, which
was read in full. The transfer of non-separability through the embedding is written out here.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- For a countable nonempty space `ι` (for instance a countable discrete one, giving a sum of
copies of `K`) and a nonempty, nowhere separable compact space `K`, the product `ι × K` admits no
continuous bijection onto a separable compact Hausdorff space. -/
theorem no_compact_separable_condensation {ι K C : Type*} [TopologicalSpace ι]
    [Countable ι] [Nonempty ι] [TopologicalSpace K] [CompactSpace K] [Nonempty K]
    (hK : NowhereSeparable K) [TopologicalSpace C] [CompactSpace C] [T2Space C]
    [SeparableSpace C] (g : ι × K → C) (hg : Continuous g) (hbij : Bijective g) :
    False := by
  have hφc : ∀ i : ι, Continuous fun k : K => g (i, k) := fun i =>
    hg.comp (Continuous.prodMk_right i)
  have hcl : ∀ i : ι, IsClosed (range fun k : K => g (i, k)) := fun i =>
    (isCompact_range (hφc i)).isClosed
  have hU : ⋃ i : ι, range (fun k : K => g (i, k)) = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨⟨i, k⟩, rfl⟩ := hbij.2 y
    exact mem_iUnion.mpr ⟨i, k, rfl⟩
  have : Nonempty C := ⟨g (Classical.arbitrary ι, Classical.arbitrary K)⟩
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hcl hU
  set φ : K → C := fun k => g (i, k) with hφdef
  set U := interior (range φ)
  have hφinj : Injective φ := fun a b h => (Prod.ext_iff.mp (hbij.1 h)).2
  have hemb : IsClosedEmbedding φ := (hφc i).isClosedEmbedding hφinj
  obtain ⟨c, hcc, hcd⟩ := exists_countable_dense C
  have hUc : U ⊆ closure (U ∩ c) := hcd.open_subset_closure_inter isOpen_interior
  have hUφ : U ⊆ range φ := interior_subset
  refine hK (φ ⁻¹' U) (isOpen_interior.preimage (hφc i)) ?_ ⟨φ ⁻¹' (U ∩ c), ?_, ?_⟩
  · obtain ⟨y, hy⟩ := hi
    obtain ⟨k, rfl⟩ := hUφ hy
    exact ⟨k, hy⟩
  · exact (hcc.mono inter_subset_right).preimage hφinj
  · intro v hv
    rw [hemb.isInducing.closure_eq_preimage_closure_image, mem_preimage,
      image_preimage_eq_of_subset (inter_subset_left.trans hUφ)]
    exact hUc hv

end TopologyByExample.OpenProblems.Solutions.TbeOp1059
