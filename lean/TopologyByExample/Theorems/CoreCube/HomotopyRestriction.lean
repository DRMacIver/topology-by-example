/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import Mathlib.Topology.Homotopy.Equiv
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.ProjectionTag

/-!
# Keeping an Alexandrov homotopy type

Any change of the time axis or of the attachments preserving the original
homotopy type also preserves semilocal contractibility. No specific
contraction of the auxiliary fibres is needed for this conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.CoreCube

open LocalHomotopy

/-- This applies, in particular, to any space retaining the homotopy type of
the countable Alexandrov vertex in the original construction. -/
theorem semiContractible_of_alexandrov_type {X F : Type} [TopologicalSpace X]
    [TopologicalSpace F] [AlexandrovDiscrete F] (e : X ≃ₕ F) : SemiContractible X :=
  IndependentProjection.semiContractible_of_equiv e
    (semi_of_lc (lc_of_local local_of_alexandrov))

end TopologyByExample.CoreCube
