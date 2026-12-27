/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilesMultiPart02
public import TopologyByExample.Theorems.Banach.Unitary.Quotient
public import TopologyByExample.Theorems.Banach.Unitary.Neighborhood

/-!
# Unitary subgroup quotients of Polish groups

Apply the closed subgroup theorem to the variable-space formulation.
The equivalence already proved for the two questions passes to any
prescribed infinite-dimensional separable complex Hilbert space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologyByExample.Banach
open scoped TopologyByExample.Banach.Oscillation.Strong

namespace TopologyByExample.OpenProblems.Solutions.KechrisUnitary

/-- The variable-space formulation, TBE-OP-0227. -/
theorem op0227 : RecentProgress3Part2.KechrisPolishGroupQuotientOfUnitarySubgroup := by
  intro G _ _ _ _
  obtain ⟨E, _, _, _, _, S, p, _, hc, ho, hs⟩ := exists_closed_unitary_quotient G
  refine ⟨E, inferInstance, inferInstance, S, inferInstance, inferInstance,
    fun s x ↦ s.val x, p, inferInstance, inferInstance, inferInstance,
    fun s ↦ ⟨map_add s.val, map_smul s.val, s.val.norm_map, s.val.bijective⟩,
    fun _ ↦ rfl, fun _ _ _ ↦ rfl,
    fun x ↦ (Oscillation.Strong.continuous_eval x).comp continuous_subtypeVal,
    ?_, fun U hU h1 ↦ Oscillation.Strong.subgroup_test S (hU.mem_nhds h1), hc, ho, hs⟩
  intro s t he
  exact Subtype.ext (LinearIsometryEquiv.ext (congrFun he))

/-- Kechris's question for a fixed separable infinite-dimensional
complex Hilbert space, TBE-OP-0165. -/
theorem op0165 : Opit2Ch38To55.KechrisEveryPolishGroupQuotientOfUnitarySubgroup :=
  AgyProfilesEquiv8.op0227_iff_op0165.mp op0227

end TopologyByExample.OpenProblems.Solutions.KechrisUnitary
