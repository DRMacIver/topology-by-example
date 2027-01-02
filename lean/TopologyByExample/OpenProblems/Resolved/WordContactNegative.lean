/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactRigid.Groups.FinitaryWords
import TopologyByExample.OpenProblems.Resolved.ProjectiveMixedNegative

/-!
# An unswappable pair with discontinuous inversion

Use the same permutation groups as in TBE-OP-6396 and TBE-OP-6430. The escaping
projective transformations now give a different connected Hausdorff topology.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.FinitaryWords

open TopologyByExample.FinitaryWords

/-- TBE-OP-6378. Some homeomorphism has infinite order. -/
public theorem op6378 : HomeomorphismProfile00100010001110001101000 := by
  obtain ⟨D, hd, hf⟩ := sparse_fixed
  exact ProjectiveMixed.mixedQneg hd trans hf fixed unswappable

/-- TBE-OP-6414. Every homeomorphism has finite order. -/
public theorem op6414 : HomeomorphismProfile00101010001110001101000 := by
  obtain ⟨D, hd, hf⟩ := sparse_fixed
  exact ProjectiveMixed.mixedFneg hd trans hf fixed unswappable periodic

end TopologyByExample.OpenProblems.Resolved.FinitaryWords
