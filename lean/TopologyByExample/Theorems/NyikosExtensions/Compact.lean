/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.TFAE
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.NyikosExtensions.Basic
import Mathlib.Tactic.TFAE
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.Theorems.PseudoIntersectionCompactness

/-!
# Compact first countable extensions and CH

Under CH the Hilbert cube suffices. If CH fails the initial Franklin–Rajagopalan
space is small and has no such embedding since it contains a copy of ω₁.
This is Theorem 3.1 of Bardyla, Nyikos and Zdomskyy, *Countably compact extensions
and cardinal characteristics of the continuum*.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open OpenProblems

/-- Embeddability in a compact Hausdorff first countable space. -/
def HasCompactExtension (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ FirstCountableTopology Y ∧
    CompactSpace Y ∧ ∃ e : X → Y, IsEmbedding e

/-- In a Hausdorff sequential space every sequentially compact set is closed. -/
theorem isClosed_of_isSeqCompact {Y : Type*} [TopologicalSpace Y]
    [SequentialSpace Y] [T2Space Y] {A : Set Y} (hA : IsSeqCompact A) : IsClosed A := by
  apply IsSeqClosed.isClosed
  intro u p hu hp
  obtain ⟨q, hq, φ, hφ, ht⟩ := hA hu
  exact tendsto_nhds_unique ht (hp.comp hφ.tendsto_atTop) ▸ hq

private theorem no_compact_extension : ¬ HasCompactExtension FranklinRajagopalanInitial := by
  rintro ⟨Y, _, _, _, _, e, he⟩
  have he' := he.comp FranklinRajagopalanInitial.isClosedEmbedding_indexPoint.isEmbedding
  have h := (isClosed_of_isSeqCompact (IsSeqCompact.range
    he'.continuous.seqContinuous)).isCompact
  apply OmegaOne.not_compactSpace
  rw [← isCompact_univ_iff, he'.isCompact_iff, image_univ]
  exact h

/-- CH characterizes the existence of compact first countable Hausdorff
extensions, both for small weight and for small cardinality. -/
theorem compact_tfae :
    List.TFAE [continuum.{0} = ℵ₁,
      ∀ (X : Type) [TopologicalSpace X] [T35Space X] [FirstCountableTopology X],
        topWeight X < 𝔠 → HasCompactExtension X,
      ∀ (X : Type) [TopologicalSpace X] [SeparableSpace X] [FirstCountableTopology X]
        [LocallyCompactSpace X] [T4Space X], #X < 𝔠 → HasCompactExtension X] := by
  tfae_have 1 → 2 := by
    intro h X _ _ _ hw
    have := secondCountableTopology (hw.trans_eq h)
    let := metrizableSpaceMetric X
    obtain ⟨F, hF⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
    exact ⟨ℕ → unitInterval, inferInstance, inferInstance, inferInstance, inferInstance, F, hF⟩
  tfae_have 2 → 3 := by
    intro H X _ _ _ _ _ h
    exact H X (topWeight_lt_of_mk_lt h)
  tfae_have 3 → 1 := by
    intro H
    refine le_antisymm (le_of_not_gt fun h ↦ no_compact_extension ?_) aleph_one_le_continuum
    exact H _ (FranklinRajagopalanInitial.mk_le_aleph_one.trans_lt h)
  tfae_finish

end TopologyByExample.Nyikos
