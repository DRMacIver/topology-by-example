/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Applications

/-!
# The Fréchet Ramsey question in the ideal model

For a group of arbitrary cardinality the ranges of countably many
sequences together with their common limit are a separable subspace.
The ideal model gives a single sequence containing a tail of each
row. With infinite-range inputs this implies the required α₂ conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set
open TopologyByExample.Forcing.Malykhin
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.RamseyBoolean

/-- TBE-OP-3291. In the ideal model every Fréchet–Urysohn Hausdorff
group satisfies α₂, even without the Ramsey assumption. -/
public theorem frechet_two (h : Hypothesis) : ShakhmatovFrechetRamseyGroupIsAlpha2 := by
  intro G _ _ hg ht hf _ x s hs
  obtain ⟨u, hu, htail⟩ := (IdealModel.metrizable h).alpha1 x s fun n ↦ (hs n).1
  refine ⟨u, hu, fun n hfin ↦ (hs n).2 ?_⟩
  obtain ⟨N, hN⟩ := htail n
  refine (((finite_Iio N).image (s n)).union hfin).subset ?_
  rintro _ ⟨k, rfl⟩
  rcases lt_or_ge k N with hk | hk
  · exact Or.inl ⟨k, hk, rfl⟩
  exact Or.inr ⟨mem_range_self k, hN k hk⟩

end TopologyByExample.OpenProblems.Resolved.RamseyBoolean
