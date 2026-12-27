/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.DendroidObstructions

/-!
# The two kernel questions for dendroids

The existence of a proper nonempty homotopically fixed set excludes
contractibility. A point in the kernel supplies a singleton steady set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Conditional

open Opit2Ch18To37 Dendroids
open scoped unitInterval

/-- An affirmative answer to TBE-OP-1618 implies one to TBE-OP-4008. -/
theorem steady_of_kernel :
    CharatonikIllanesNonContractibleDendroidNonemptyKernelOfSteadiness →
      CharatonikIllanesHomotopicallyFixedImpliesSteadyInDendroid := by
  rintro h X _ hX ⟨A, ha, hp, hi⟩
  have hn : ¬ IsContractibleSpace X := by
    rintro ⟨x, H, hc, h0, h1⟩
    apply not_contractible_of_invariant ha hp (invariant_iff.mp hi)
    exact (contractible_iff_id_nullhomotopic X).mpr
      ⟨x, ⟨⟨⟨_, hc.comp continuous_swap⟩, h0, h1⟩⟩⟩
  obtain ⟨p, hq⟩ := h X hX hn
  refine ⟨{p}, singleton_nonempty p, ?_⟩
  rintro H hc h0 b (rfl : b = p)
  exact hq H hc h0

end TopologyByExample.OpenProblems.Conditional
