/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/

import TopologyByExample.OpenProblems.Resolved.NonModuleProfiles
import TopologyByExample.OpenProblems.Resolved.UniversalFactor

/-!
# Kunen's problem and a simultaneous version

Combine the product argument with the component quotient from TBE-OP-0790.
This file imports the legacy NonModuleProfiles file for that implication.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.KunenUniversal

/-- TBE-OP-1022 and TBE-OP-0400 have the same answer. -/
theorem universal_iff_kunen :
    QagtPartQ1.ArhangelskiiUniversalHomogeneousZeroDimFactor ↔
      Opit1GeneralContinuaAlgCp.KunenEveryZdCompactumFactorOfHomogeneous :=
  universal_iff_individual.trans Solutions.AgyProfilesEquiv10.op0790_iff_op0400

end TopologyByExample.OpenProblems.Resolved.KunenUniversal
