/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MovingMarks
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import TopologyByExample.Theorems.InteriorStability

/-!
# Compact marked loci as the point moves

Use properness of the filled graph and persistence of marked returns
for the two opposite semicontinuities. Together they imply simultaneous
continuity whenever the interior is stable, in particular when empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {z : ℂ}

/-- Every marked boundary is nonempty. -/
theorem nonempty_frontier_markedMandelbrotSet (z : ℂ) :
    (frontier (markedMandelbrotSet z)).Nonempty :=
  nonempty_frontier_iff.mpr
    ⟨nonempty_markedMandelbrotSet z, (isCompact_markedMandelbrotSet z).ne_univ⟩

/-- The marked parameter locus in the hyperspace of nonempty compact sets. -/
noncomputable def markedMandelbrotCompact (z : ℂ) : NonemptyCompacts ℂ :=
  ⟨⟨markedMandelbrotSet z, isCompact_markedMandelbrotSet z⟩, nonempty_markedMandelbrotSet z⟩

/-- The marked boundary as a point in the hyperspace. -/
noncomputable def markedBoundaryCompact (z : ℂ) : NonemptyCompacts ℂ :=
  ⟨⟨frontier (markedMandelbrotSet z),
    (isCompact_markedMandelbrotSet z).of_isClosed_subset isClosed_frontier
      (isClosed_markedMandelbrotSet z).frontier_subset⟩,
    nonempty_frontier_markedMandelbrotSet z⟩

/-- Upper semicontinuity of marked loci. -/
theorem isOpen_setOf_markedMandelbrotSet_subset {U : Set ℂ} (hu : IsOpen U) :
    IsOpen {z : ℂ | markedMandelbrotSet z ⊆ U} := by
  have he : {z : ℂ | markedMandelbrotSet z ⊆ U} =
      ((fun p : quadraticFilledJuliaGraph ↦ p.val.2) ''
        ((fun p : quadraticFilledJuliaGraph ↦ p.val.1) ⁻¹' Uᶜ))ᶜ := by
    ext z
    refine ⟨fun hs ↦ ?_, fun h c hc ↦ not_not.mp fun hn ↦ h ⟨⟨(c, z), hc⟩, hn, rfl⟩⟩
    rintro ⟨p, hp, rfl⟩
    exact hp (hs p.property)
  rw [he]
  exact (isProperMap_snd_quadraticFilledJuliaGraph.isClosedMap _
    (hu.isClosed_compl.preimage continuous_subtypeVal.fst)).isOpen_compl

/-- Both compacta vary continuously wherever the interior consists
entirely of points in the interior of the total graph. -/
theorem continuousAt_markedCompacts_of_stable_interior
    (hi : ∀ c ∈ interior (markedMandelbrotSet z),
      (c, z) ∈ interior quadraticFilledJuliaGraph) :
    ContinuousAt markedBoundaryCompact z ∧ ContinuousAt markedMandelbrotCompact z := by
  refine continuousAt_nonemptyCompacts_of_stable_interior (fun _ ↦ rfl)
    (fun _ ho hs ↦ (isOpen_setOf_frontier_markedMandelbrotSet_inter_nonempty ho).mem_nhds hs)
    (fun _ ho hs ↦ (isOpen_setOf_markedMandelbrotSet_subset ho).mem_nhds hs) ?_
  intro c hc
  exact preimage_interior_subset_interior_preimage
    (t := quadraticFilledJuliaGraph) continuous_swap (hi c hc)

/-- At a mark whose parameter set has empty interior both hyperspace
maps are continuous. -/
theorem continuousAt_markedCompacts_of_empty_interior
    (hi : interior (markedMandelbrotSet z) = ∅) :
    ContinuousAt markedBoundaryCompact z ∧ ContinuousAt markedMandelbrotCompact z :=
  continuousAt_markedCompacts_of_stable_interior fun _ h ↦ (hi ▸ h : _ ∈ (∅ : Set ℂ)).elim

end TopologyByExample
