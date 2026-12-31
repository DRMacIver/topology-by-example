/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Theorems.TinyBundle019
import TopologyByExample.Theorems.Paracompactness

/-!
# Full normality of the countable box power of the real line

The point-star refinement condition gives paracompactness. In the converse direction
Hausdorffness makes a paracompact space normal, so it admits open point-star refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.RealBoxNormal

open FrontierMined

/-- TBE-OP-4880 and TBE-OP-0095 ask the same question. -/
public theorem fullyNormal_iff :
    RealBoxProductFullyNormal ↔ RealBoxProductParacompact := by
  constructor
  · rintro ⟨_, _⟩
    exact FullyT4Space.paracompactSpace
  · intro h
    have : ParacompactSpace BoxRealPower.Space := h
    have : T2Space BoxRealPower.Space := T2Space.of_injective_continuous
      (fun _ _ hxy ↦ BoxRealPower.Space.ext hxy) BoxRealPower.continuous_toProduct
    have : NormalSpace BoxRealPower.Space := normalSpace_of_paracompactSpace_of_t2Space
    exact ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.RealBoxNormal
