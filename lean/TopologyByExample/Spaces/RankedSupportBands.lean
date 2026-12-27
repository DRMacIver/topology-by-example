/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportModel
public import TopologyByExample.Theorems.SparseCubeFiniteLevels

/-!
# Two-level obstructions in products of ranked supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

open Cardinal

namespace Mixed

variable {J : Type} [Countable J] [Nonempty J] (k : J → Bool)

theorem not_complete : ¬CompletelyNormalSpace (Mixed k) := by
  have : Uncountable (Index k) :=
    aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq (index_card k).symm)
  exact (model k).not_complete

theorem not_hereditary : ¬HereditarilyRealcompactSpace (Mixed k) := by
  have : Uncountable (Index k) :=
    aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq (index_card k).symm)
  exact (model k).not_hereditary

end Mixed

end TopologyByExample.RankedSupports
