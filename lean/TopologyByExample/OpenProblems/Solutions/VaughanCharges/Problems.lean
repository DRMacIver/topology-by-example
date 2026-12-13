/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.VaughanCharges.Compact
public import TopologyByExample.OpenProblems.Solutions.VaughanCharges.Dirac

/-!
# Countable and sequential compactness in a nonnormal locally connected space

The convex space of charges with bounded support on Vaughan's space is locally
path connected. Every sequence lies in a compact face, and the point masses form
a closed nonnormal subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.VaughanCharges

open FrontierMined TopologyByExample.VaughanCharges

/-- The charge space witnesses the countably compact frontier question. -/
theorem op5206 :
    OtherPropertiesRowMUA5x072CompletelyRegularAndNotNormalAndLocallyConnecteH835956 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- The same space witnesses the sequentially compact frontier question. -/
theorem op5218 :
    OtherPropertiesRowMUA5x087RegularAndNotNormalAndLocallyConnectedAndFirstCH300F82 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_normal, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.VaughanCharges
