/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IndependentSplitting.Universe
public import TopologyByExample.Theorems.ConvergentCompacta.Traces

/-!
# Node systems without convergent sequences refute `I`

If `ℵ₁ < 𝔠` and the space of some node system has no nontrivial convergent sequence, then `I` fails.
The independent splitting principle implies the hypothesis on node systems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open IndependentSplitting

/-- The principle says that the space of some node system has no nontrivial convergent sequence. -/
theorem sequenceFreeNodes_iff_exists : SequenceFreeNodes ↔
    ∃ N : NodeSystem, ¬HasNontrivialConvergentSequence N.Space := by
  refine exists_congr fun N ↦ ⟨?_, fun h x f hf ht ↦ ?_⟩
  · rintro h ⟨f, x, hf, ht⟩
    obtain ⟨f, h1, h2⟩ := NodeSystem.exists_injective_tendsto_iff.mp ⟨f, hf, ht⟩
    exact h x f h1 h2
  · obtain ⟨f, h1, h2⟩ := NodeSystem.exists_injective_tendsto_iff.mpr ⟨f, hf, ht⟩
    exact h ⟨f, x, h1, h2⟩

/-- The independent splitting principle gives a node system whose space has no nontrivial convergent
sequence. -/
theorem IS_imp_sequenceFreeNodes (h : IS) : SequenceFreeNodes :=
  sequenceFreeNodes_iff_exists.mpr
    (h.imp fun _ ↦ NodeSystem.not_hasNontrivialConvergentSequence)

/-- If `ℵ₁ < 𝔠` and the space of some node system has no nontrivial convergent sequence, then `I`
fails. -/
theorem sequenceFreeNodes_imp_not_I (h : SequenceFreeNodes) (hc : ℵ₁ < (𝔠 : Cardinal.{0})) :
    ¬UniverseProperty.I := by
  obtain ⟨N, hN⟩ := sequenceFreeNodes_iff_exists.mp h
  intro hI
  rcases hI N.Space inferInstance inferInstance inferInstance with h | ⟨x, h⟩ | h
  · exact NodeSystem.not_containsBetaNat hc h
  · exact (NodeSystem.aleph0_lt_topPiCharacterAt x).not_ge h
  · exact hN h

end TopologyByExample.UniversePrinciple
