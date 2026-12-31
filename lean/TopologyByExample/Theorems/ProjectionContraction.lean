/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible

/-!
# Contractions fixing a point

For an attachment at a point, the homotopy from the constant map to the
identity must fix that point throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.IndependentProjection.Tag

variable {X : Type*} [TopologicalSpace X]

/-- A contraction relative to the attachment point, starting at the constant map. -/
abbrev Contraction (x : X) :=
  (ContinuousMap.const X x).HomotopyRel (ContinuousMap.id X) {x}

/-- Forget the fixed point and reverse the homotopy. -/
theorem Contraction.contractibleSpace {x : X} (H : Contraction x) : ContractibleSpace X :=
  (contractible_iff_id_nullhomotopic X).mpr ⟨x, ⟨H.toHomotopy.symm⟩⟩

end TopologyByExample.IndependentProjection.Tag
