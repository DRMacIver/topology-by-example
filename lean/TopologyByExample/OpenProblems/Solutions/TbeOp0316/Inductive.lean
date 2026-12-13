/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Projections
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Separator
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Separation
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Inductive dimension from the countable cube projection

The countable map supplied by the group lemma restricts to each closed frontier.
This suffices to lift covering dimension bounds to large inductive dimension bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- The large inductive dimension bound for a σ-compact space mapping to the
countable cube without collapsing any nondegenerate continuum. -/
theorem large_of_countable_map {X : Type} [TopologicalSpace X] [T2Space X]
    [NormalSpace X] [SigmaCompactSpace X] {n : ℕ} (hdim : CoveringDimLe n X)
    (p : X → (ℕ → unitInterval)) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton) :
    LargeInductiveDimLe n X := by
  induction n generalizing X with
  | zero => exact TbeOp1242.largeInductiveDimLe_zero_of_coveringDimLe_zero hdim
  | succ n ih =>
    intro A O hA hO hAO
    obtain ⟨V, hv, hav, hvo, hd⟩ := light_separator hdim p hp hlight A O hA hO hAO
    let : NormalSpace (frontier V) := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
    let : SigmaCompactSpace (frontier V) := isClosed_frontier.sigmaCompactSpace
    refine ⟨V, hv, hav, hvo, ih hd (p ∘ Subtype.val) (hp.comp continuous_subtypeVal) ?_⟩
    intro C hc hconn he
    have h := hlight (Subtype.val '' C) (hc.image continuous_subtypeVal)
      (hconn.image _ continuous_subtypeVal.continuousOn) (by
        rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
        exact he x hx y hy)
    intro x hx y hy
    exact Subtype.ext (h ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- A covering dimension bound implies the corresponding large inductive dimension
bound for σ-compact Hausdorff topological groups. -/
theorem sigma_large {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [SigmaCompactSpace G] {n : ℕ} (h : CoveringDimLe n G) :
    LargeInductiveDimLe n G := by
  obtain ⟨p, hp, hl⟩ := light_map h
  exact large_of_countable_map h p hp hl

/-- The compact second-countable case, used on metric factors. -/
theorem compact_large {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [SecondCountableTopology M] {n : ℕ} (h : CoveringDimLe n M) :
    LargeInductiveDimLe n M := by
  let := TopologicalSpace.metrizableSpaceMetric M
  obtain ⟨p, hp⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := M)
  exact large_of_countable_map h p hp.continuous fun _ _ _ he x hx y hy ↦
    hp.injective (he x hx y hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
