/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Solutions.TbeOp1672.Bottom
import TopologyByExample.OpenProblems.Solutions.TbeOp1672.FiniteStrips
import TopologyByExample.OpenProblems.Solutions.TbeOp1672.OpenMap
import TopologyByExample.OpenProblems.Solutions.TbeOp1672.NoSection
import Mathlib.Tactic

/-!
# An open map from a Peano continuum onto the interval without a section

Problem TBE-OP-1672 (E. V. Shchepin, recorded by D. Repovš and P. V. Semenov in *Recent
Progress in General Topology II*, Ch. 16, Problem 5.12) asks whether every open mapping of a
locally connected continuum onto an arc has a continuous section. The answer is no, already for
Peano continua. The space is a compact subset of the cylinder `[0, 1] × ℝ/ℤ`: the bottom circle
together with, in the `n`-th strip between heights `1/(n + 2)` and `1/(n + 1)`, `n + 1` narrow
closed panels each of which turns through the angle `2/(n + 1)` as the height crosses the strip.
Each seam circle is covered by the ends of the panels, and the panels shrink towards the bottom
circle, so the space is a Peano continuum and the height projection is an open surjection onto
`[0, 1]`. A section would have to follow one panel through each strip, and a lift of its angle
to `ℝ` would then increase by at least `1/(n + 1)` across the `n`-th strip; the harmonic series
diverges, so no continuous section exists.

For the question as printed the answer is elementary. The question is stated among problems
related to the bundle problem; no condition on the fibres appears in the printed wording, and
the fibres here are finite unions of arcs and circles.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- The height projection of the winding space refutes Shchepin's section assertion. -/
theorem disproved :
    ¬ RecentProgress2.ShchepinOpenMapLocallyConnectedContinuumOntoArcHasSection := by
  let f (p : spaceSet) : I := p.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have : ConnectedSpace spaceSet := isConnected_iff_connectedSpace.mp connected_spaceSet
  have : CompactSpace spaceSet := isCompact_iff_compactSpace.mp compact_spaceSet
  have : LocallyConnectedSpace spaceSet := by
    apply locallyConnectedSpace_iff_connected_subsets.mpr
    intro p U hU
    rcases eq_or_lt_of_le p.val.1.property.1 with h | h
    · exact bottom_nhds p (Subtype.ext h.symm) U hU
    · exact positive_connected_nhds p h U hU
  have h₀ : (0 : I) ∈ range f := ⟨⟨(0, 0), Or.inl rfl⟩, rfl⟩
  obtain ⟨i, z, hz⟩ := seam_coverage 0 0 (Or.inl rfl) 0
  have h₁ : (1 : I) ∈ range f :=
    ⟨⟨point 0 i (0, z), panel_subset 0 i (mem_range_self _)⟩, seam_zero⟩
  have hsurj : Function.Surjective f := fun x ↦
    (isConnected_range hf).isPreconnected.Icc_subset h₀ h₁ ⟨bot_le, le_top⟩
  have : Nontrivial spaceSet := hsurj.nontrivial
  intro hall
  obtain ⟨s, hs, hsec⟩ := hall spaceSet f
    ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩, inferInstance⟩
    hf isOpenMap_height_projection hsurj
  apply no_section (fun t ↦ (s t).val.2) (continuous_snd.comp (continuous_subtypeVal.comp hs))
  intro n v hv hv'
  apply interior_angle hv hv'
  have he : (s (height n v)).val.1 = height n v := hsec _
  have hp : ((s (height n v)).val.1, (s (height n v)).val.2) ∈ spaceSet := (s _).property
  rwa [he] at hp

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
