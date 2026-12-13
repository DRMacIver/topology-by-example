/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Comparisons
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Inductive

/-!
# The three classical dimensions of σ-compact topological groups

The covering dimension bound gives the inductive bound by passing to a map to the
countable cube and testing finite covers of compact pieces of successive frontiers.
The two converse implications only use general dimension comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- The three dimension bounds coincide on a regular Lindelöf space if the covering
dimension bound implies the large inductive dimension bound. -/
theorem coincide {X : Type} [TopologicalSpace X] [T2Space X] [RegularSpace X]
    [LindelofSpace X] {n : ℕ} (h : CoveringDimLe n X → LargeInductiveDimLe n X) :
    (CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X) :=
  ⟨⟨fun hd ↦ TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe (h hd), dim_of_small⟩,
    ⟨fun hi ↦ h (dim_of_small hi), TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe⟩⟩

/-- The dimension coincidence asked for by Arhangel'skii and Tkachenko (8.8.2). -/
theorem proved : ArhangelskiiTkachenkoGroups2.SigmaCompactGroupClassicalDimensionsCoincide := by
  intro G _ _ _ _ _ n
  rw [cozero_iff]
  exact coincide sigma_large

/-- The equivalent form of the σ-compact group question in Open Problems in Topology II. -/
theorem sigma_compact : Opit2Ch38To55.DikranjanShakhmatovSigmaCompactGroupIndEqDim := by
  intro G _ _ n hG ht hs
  obtain ⟨h, h'⟩ := proved G hG ht hs n
  exact ⟨h.symm, (h.trans h').symm⟩

/-- The countable compact cover in a kω-space gives σ-compactness. -/
theorem k_omega : Opit2Ch38To55.ChascoKOmegaGroupIndEqDim := by
  intro G _ _ n hG ht hK
  obtain ⟨K, hc, hcov, _⟩ := hK
  exact sigma_compact G n hG ht (isSigmaCompact_univ_iff.mp ⟨K, hc, hcov⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
