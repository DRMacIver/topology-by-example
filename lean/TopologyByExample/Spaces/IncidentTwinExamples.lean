/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinCases

/-!
# Incidence graphs on the reserved codes

Use all reserved codes or a prescribed subsample. Complete graphs,
stars and graphs restricted to the sample separate the two
continuous Urysohn conditions and the two sequential orders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins

open Set Cardinal TwinPatches IsolatedTwins

/-- A countable dense-in-itself sample from the reserved codes. -/
def sample : Set Code := (sample_exists (uncountable_of_full reserve_size)).choose

theorem sample_sub : sample ⊆ range reserve :=
  (sample_exists (uncountable_of_full reserve_size)).choose_spec.1

theorem sample_spec : Sample sample :=
  (sample_exists (uncountable_of_full reserve_size)).choose_spec.2

theorem sample_infinite : sample.Infinite := by
  intro hf
  exact sample_spec.2.1 (hf.isClosed.closure_eq.symm ▸ hf.countable)

theorem sample_size : #(sample : Set Code) = ℵ₀ :=
  le_antisymm sample_spec.1.le_aleph0 (aleph0_le_mk_iff.mpr sample_infinite.to_subtype)

/-- A common choice of centre for the two stars. -/
def centre : sample := sample_infinite.nonempty.to_subtype.some

/-- Complete graph on the first uncountable number of codes. -/
abbrev initial := complete (before first_sub)

/-- Star on the entire reserve. -/
abbrev largeStar := star allBefore (⟨centre.val, sample_sub centre.property⟩ : range reserve)

/-- Star on the sample alone. -/
abbrev smallStar := star (before sample_sub) centre

/-- Complete graph on the sample, leaving the remaining codes isolated. -/
abbrev largeSample := sparse allBefore sample

/-- Complete graph on the sample, keeping only those twin pairs. -/
abbrev smallSample := sparse (before sample_sub) sample

theorem large_star : largeStar.IsStar := ⟨_, _, rfl⟩

theorem small_star : smallStar.IsStar := ⟨_, _, rfl⟩

theorem large_sample : largeSample.OnSample := ⟨_, _, sample_sub, sample_spec, rfl⟩

theorem small_sample : smallSample.OnSample := ⟨_, _, Subset.rfl, sample_spec, rfl⟩

theorem universal_edges : ¬Countable universal.Edge :=
  universal.full_edges (full _) (uncountable_of_full reserve_size)

theorem initial_edges : ¬Countable initial.Edge :=
  initial.full_edges (full _) (uncountable_of_first first_size)

theorem large_star_edges : ¬Countable largeStar.Edge :=
  star_edges allBefore _ (uncountable_of_full reserve_size)

end TopologyByExample.IncidentTwins
