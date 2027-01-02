/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.Groups.FinitaryWords
import TopologyByExample.OpenProblems.Resolved.ProjectiveMixed

/-!
# Homogeneous spaces with a discrete homeomorphism group and an unswappable pair

A word coordinate prevents interchange, while a projective coordinate controls
periodicity. Every element of either permutation group fixes some point.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.FinitaryWords

open TopologyByExample.FinitaryWords

/-- TBE-OP-6396. A projective translation has infinite order. -/
public theorem op6396 : HomeomorphismProfile00100110001110001101000 := by
  obtain ⟨D, hd, hf⟩ := sparse_fixed
  exact ProjectiveMixed.mixedQ hd trans hf fixed unswappable

/-- TBE-OP-6430. Both factors are periodic. -/
public theorem op6430 : HomeomorphismProfile00101110001110001101000 := by
  obtain ⟨D, hd, hf⟩ := sparse_fixed
  exact ProjectiveMixed.mixedF hd trans hf fixed unswappable periodic

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
