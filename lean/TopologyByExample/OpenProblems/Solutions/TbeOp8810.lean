/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.LutzerGDeltaDiagonal

/-!
# Submetrizable linearly ordered spaces are metrizable (TBE-OP-8810)

A submetrizable space has a `Gδ` diagonal, and a linearly ordered space with a `Gδ` diagonal is
metrizable (`TopologyByExample.LutzerGDeltaDiagonal.metrizableSpace`). So no submetrizable linearly
ordered space fails to be metrizable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8810

/-- `Curated100Frontier8810` fails: a submetrizable linearly ordered space is metrizable. -/
theorem not_curated100Frontier8810 : ¬ OpenProblems.FrontierMined.Curated100Frontier8810 := by
  rintro ⟨X, t, ⟨o, ho⟩, hsub, hnm⟩
  let := o
  exact hnm (LutzerGDeltaDiagonal.metrizableSpace (gdeltaDiagonal_of_submetrizable))

end TopologyByExample.OpenProblems.Solutions.TbeOp8810
