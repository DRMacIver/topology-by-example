/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SakaiCut
public import TopologyByExample.OpenProblems.Solutions.CpLindelof
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Sakai's counterexample to five function-space embedding statements

The split interval is first countable and Tychonoff. Sakai's theorem excludes both
arbitrary and closed embeddings in a pointwise function space over a Lindelöf domain.
If the function space has countable tightness then its Tychonoff domain is Lindelöf.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval

open Topology CompactHausdorff

/-- The split interval has countable tightness but cannot embed in a pointwise
function space on a Lindelöf space. -/
theorem disproved : ¬ TkachukCpOpenProblems.CountablyTightEmbedsInCpOfLindelof := by
  intro h
  obtain ⟨X, _, f, _, _, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  exact SakaiCut.not_embedding f hf

/-- The same counterexample for the second catalogue formulation. -/
theorem disproved_coLindelof : ¬ Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCpOfLindelof :=
  disproved

/-- In particular a closed embedding in a pointwise function space on a Lindelöf
space cannot exist. -/
theorem disproved_closed : ¬ CpTheoryAndFunctionSpaces.CountableTightnessClosedInCpOfLindelof := by
  intro h
  obtain ⟨X, _, f, _, _, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  exact SakaiCut.not_embedding f hf.isEmbedding

/-- Countable tightness of the function space forces its domain to be Lindelöf. -/
theorem disproved_tight :
    ¬ Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightCp := by
  intro h
  obtain ⟨X, _, f, _, ht, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  have := lindelofSpace_of_countablyTight_cp ht
  exact SakaiCut.not_embedding f hf

/-- Requiring the embedding to be closed also fails for countably tight function spaces. -/
theorem disproved_closed_tight :
    ¬ CpTheoryAndFunctionSpaces.CountableTightnessClosedInCountablyTightCp := by
  intro h
  obtain ⟨X, _, f, _, ht, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  have := lindelofSpace_of_countablyTight_cp ht
  exact SakaiCut.not_embedding f hf.isEmbedding

end TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval
