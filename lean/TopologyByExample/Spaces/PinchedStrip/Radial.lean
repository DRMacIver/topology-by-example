/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedStrip.Base
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Pseudoradiality of the pinched strip

A radially closed set in the product with the interval has closed horizontal
sections. If a point is in its closure, sequential compactness in the first
coordinate gives points of the corresponding section in every closed
neighbourhood of the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PinchedStrip
open Space RadialMore

/-- Sequential compactness in one factor lets a countable local base in the
other factor detect the closures of horizontal sections. -/
theorem pseudo_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [RegularSpace X] [SeqCompactSpace X] [h : Pseudo X] [FirstCountableTopology Y] :
    Pseudo (X × Y) := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset ?_⟩
  rintro ⟨x, y⟩ hx
  have hs : IsClosed {z | (z, y) ∈ A} :=
    h.out _ (ha.preimage (continuous_id.prodMk continuous_const))
  apply hs.closure_subset
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
  have hy : y ∈ closure {w | ∃ z ∈ K, (z, w) ∈ A} := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, ha'⟩ := mem_closure_iff_nhds.mp hx (K ×ˢ V)
      (prod_mem_nhds hk hv)
    exact ⟨w, hw, z, hz, ha'⟩
  obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hy
  choose u hu' ha' using hv
  obtain ⟨a, f, hf, ht'⟩ := SeqCompactSpace.tendsto_subseq u
  exact ⟨a, hku (hc.mem_of_tendsto ht' (Eventually.of_forall fun n ↦ hu' (f n))),
    ha.mem (fun n ↦ ha' (f n)) (ht'.prodMk_nhds (ht.comp hf.tendsto_atTop))⟩

private theorem pseudo_core : Pseudo Core := by
  have : WellBased (OnePoint LongRay) := closedLong
  have : RadialSpace (OnePoint LongRay) := radial
  have : Pseudo (OnePoint LongRay) := pseudo_radial
  have : SeqCompactSpace (OnePoint LongRay) := CompactHausdorff.radial_compact_t2_seqCompact
  refine ⟨fun A ha ↦ quotient_q.isClosed_preimage.mp ?_⟩
  exact (pseudo_prod (X := OnePoint LongRay) (Y := unitInterval)).out _
    (ha.preimage continuous_q)

/-- Radial closure tests both pieces and the specialization pairs between them. -/
theorem pseudoradial : Pseudo Space := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (isOpen_iff.mpr ?_)⟩
  refine ⟨(pseudo_core.out _ (ha.preimage continuous_base)).isOpen_compl,
    (pseudo_seq.out _ (ha.preimage continuous_tip)).isOpen_compl, ?_⟩
  exact fun t ht h ↦ ht (ha.mem (fun _ : ℕ ↦ h)
    (tendsto_const_nhds.mono_right (specializes_proj (tip t))))

end TopologyByExample.PinchedStrip
