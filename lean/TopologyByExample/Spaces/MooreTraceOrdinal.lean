/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceStandard
public import TopologyByExample.Spaces.MooreTraceClosedSets
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# The closed ordinal as a remainder

The closed ordinal [0, ω₁] is a scattered compact remainder. Its extension
is separable and retains the failure of first countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace Cardinals Topology _root_.OnePoint

theorem ordinal_size : #(OnePoint OmegaOne) = ℵ₁ := by
  change #(Option OmegaOne) = ℵ₁
  rw [mk_option, OrdinalCardinalities.omegaOne]
  exact add_eq_left aleph0_lt_aleph_one.le (one_le_aleph0.trans aleph0_lt_aleph_one.le)

theorem ordinal_weight : weight (OnePoint OmegaOne) ≤ ℵ₁ :=
  (Standard.weight_le_networkWeight_of_compact _).trans
    ((networkWeight_le_card _).trans ((card_le_iff aleph0_lt_aleph_one.le).mpr ordinal_size.le))

theorem ordinal_scattered : ScatteredSpace (OnePoint OmegaOne) := by
  have := OmegaOne.scatteredSpace
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : (S ∩ range ((↑) : OmegaOne → OnePoint OmegaOne)).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe h
  have ha : ∀ p ∈ S, p = ∞ := fun p hp ↦
    Classical.byContradiction fun hn ↦ h ⟨p, hp, OnePoint.ne_infty_iff_exists.mp hn⟩
  obtain ⟨p, hp⟩ := hs
  exact ⟨p, hp, univ, Filter.univ_mem, fun q hq ↦ (ha q hq.2).trans (ha p hp).symm⟩

/-- An integer extension with remainder [0, ω₁]. -/
def ordinalExtension := standard ordinal_weight

end TopologyByExample.MooreTraces
