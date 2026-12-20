/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006

/-!
# Products of well-filtered determined sets

The generic-point product theorem used for TBE-OP-3866 applies directly to subsets
of the factors, without any assumption on other irreducible subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.WDSetProducts

open SpmAndArxivSurveys Solutions.GenericPoints

/-- TBE-OP-4139 holds for arbitrary products. -/
public theorem proved : XuZhaoProductWDSetsIsWD := by
  intro ι X _ _ A h
  have he (i : ι) := (h i).1
  choose a ha using he
  refine ⟨⟨a, fun i _ => ha i⟩, ?_⟩
  have hp (i : ι) : HasImageProp (fun Y t => @IsWellFilteredSpace Y t) (A i) := by
    intro Y _ hy f hf
    obtain ⟨z, hz⟩ := (h i).2 Y hy f hf
    exact ⟨z, isGen_iff_closure_eq.mpr hz⟩
  intro Y _ hy f hf
  obtain ⟨z, hz⟩ :=
    hasImageProp_pi directedGenerics_wellFiltered (fun i => (h i).1) hp Y hy f hf
  exact ⟨z, isGen_iff_closure_eq.mp hz⟩

end TopologyByExample.OpenProblems.Resolved.WDSetProducts
