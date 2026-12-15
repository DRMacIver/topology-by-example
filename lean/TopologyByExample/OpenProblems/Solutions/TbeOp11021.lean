/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CWDispersion

/-!
# CW-complexes with a countable dispersion set are Baire spaces (TBE-OP-11021)

A CW-complex in which the complement of a countable set is totally disconnected has no cells of
dimension two or more (`TopologyByExample.CWDispersion.isEmpty_cell_of_two_le`), and a CW-complex
of dimension at most one is Fréchet–Urysohn and a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.CWDispersion

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11021

/-- **TBE-OP-11021**: a CW-complex with a countable dispersion set is a Baire space. -/
theorem not_curated100Frontier11021 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11021 := by
  rintro ⟨X, _, hcw, ⟨D, hD, htd⟩, hb⟩
  have := hcw.t2
  obtain ⟨cw⟩ := hcw.cw
  exact hb (baireSpace_of_dim_le_one fun _ hn ↦ isEmpty_cell_of_two_le hD htd hn)

end TopologyByExample.OpenProblems.Solutions.TbeOp11021
