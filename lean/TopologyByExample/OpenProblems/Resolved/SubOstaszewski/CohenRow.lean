/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.CompactRow
public import TopologyByExample.Forcing.OstaszewskiFull.CohenRow

/-!
# The properties `K` and `N` fail without CH and without Souslin trees

It is consistent with ZFC that CH fails, that there are no Souslin trees, that some hereditarily
separable compact Hausdorff space is not perfectly normal and that some perfectly normal countably
compact space is not compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.SubOstaszewski

open Forcing

/-- The hypothesis whose consistency is certified by
`compactDenseSystemNotCHSouslinHypothesisConsistent` refutes the properties `K` and `N`. -/
theorem not_K_and_not_N_of_notCH (h : ExistsCompactDenseSystem ∧
    ¬ Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ ¬ SuslinLine.ExistsBinarySouslinTree) :
    ¬ UniverseProperty.K ∧ ¬ UniverseProperty.N :=
  ⟨fun hK ↦ by
    obtain ⟨X, _, _, _, hn, _⟩ := op4997_of_compactDenseSystem h.1
    exact hn (hK X),
    fun hN ↦ UniverseProperty.N_iff_catalogue.mp hN (op4864_of_compactDenseSystem h.1)⟩

end TopologyByExample.OpenProblems.SubOstaszewski
