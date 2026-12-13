/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Columns
import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Sequences
import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Consequences

/-!
# A Fréchet–Urysohn α₁ group whose square has uncountable o-tightness

The group is a direct sum of binary planes indexed by the countable ordinals.
A column of Moore's oscillation coloring now gives a separate linear test at each
earlier ordinal. The resulting neighborhoods are strong enough to exclude countable
families of open rectangles in the square. Prescribing just one color per row in
finite blocks suffices for countable tightness. This allows the test columns to have
only countably many restrictions to each countable initial segment, so closure
witnesses in the group can be chosen to be sequences.

The construction answers Shakhmatov's questions 6.7(ii) and 6.14 from *Recent Progress
in General Topology II* as well as the product questions of Arhangel'skii and Tkachenko.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open TbeOp0326 ArhangelskiiTkachenkoGroups1 RecentProgress2

/-- One group witnesses all the failures of productivity below. -/
public theorem example_group :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧ IsAlpha1Space G ∧
    ¬ IsCountablyOTight (G × G) := by
  obtain ⟨d, c, hp, hc⟩ := exists_coloring
  let := (kernelBasis d c).topology
  have : IsTopologicalAddGroup Rows := (kernelBasis d c).isTopologicalAddGroup
  exact ⟨Multiplicative Rows, inferInstance, inferInstance, inferInstance, kernelBasis_t2 d c,
    frechet_kernel hp hc, alpha1_of_countable_neighborhoods (countable_neighborhoods d hc),
    not_o_tight_square hp⟩

/-- Shakhmatov's Question 6.7(ii), TBE-OP-0473. -/
public theorem square_uncountable_tightness :
    ShakhmatovZfcFrechetGroupSquareUncountableTightness := by
  obtain ⟨G, g, t, hG, hT, hf, -, hn⟩ := example_group
  exact ⟨G, g, t, hG, hT, hf, fun ht ↦ hn (o_tight_of_tight ht)⟩

/-- Shakhmatov's Question 6.14, TBE-OP-0893. -/
public theorem alpha1_nonfrechet_square :
    ShakhmatovZfcFrechetAlpha1GroupNonFrechetSquare := by
  obtain ⟨G, g, t, hG, hT, hf, ha, hn⟩ := example_group
  exact ⟨G, g, t, hG, hT, hf, ha, fun h ↦ hn (o_tight_of_tight (tight_of_frechet h))⟩

/-- Arhangel'skii's question, TBE-OP-0240. -/
public theorem nonfrechet_square :
    TopologicalGroups.ArhangelskiiFrechetGroupNonFrechetSquareZFC := by
  obtain ⟨G, g, t, hG, hT, hf, -, hn⟩ := alpha1_nonfrechet_square
  exact ⟨G, g, t, hG, hT, hf, hn⟩

/-- Arhangel'skii and Tkachenko, Problem 6.4.2, first part, TBE-OP-2799. -/
public theorem not_countably_tight_group_square :
    ¬ ArhangelskiiTkachenkoGroups2.CountablyTightGroupSquareCountableOTightness := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  exact hn (h G hG hT (tight_of_frechet hf))

/-- Arhangel'skii, Problem 10.6(b), TBE-OP-4188. -/
public theorem not_product_countably_tight_groups :
    ¬ ArhangelskiiProductCountablyTightGroupsCountableOTightness := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  have hp := h (Fin 2) (fun _ ↦ G) (fun _ ↦ ⟨hG, hT, tight_of_frechet hf⟩)
  exact hn (o_tight_image Homeomorph.finTwoArrow fun U x hu hx ↦ hp U hu x hx)

/-- Arhangel'skii and Tkachenko, Problem 5.5.3, TBE-OP-3234. -/
public theorem not_product_with_k_group : ¬ At553ProductOTightAndKGroupOTight := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  exact hn (h G G hG hT (o_tight_of_tight (tight_of_frechet hf)) hG hT (kSpace_of_frechet hf))

/-- Arhangel'skii and Tkachenko, Problem 5.5.4, TBE-OP-2792. -/
public theorem not_product_k_groups : ¬ At554ArbitraryProductKGroupsOTight := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  have hp := h (Fin 2) (fun _ ↦ G) (fun _ ↦ ⟨hG, hT, kSpace_of_frechet hf⟩)
  exact hn (o_tight_image Homeomorph.finTwoArrow hp)

/-- Arhangel'skii and Tkachenko, Problem 5.5.5, TBE-OP-1507. -/
public theorem not_o_tightness_formula : ¬ At555ProductOTightnessFormulaGroups := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  have he := ot_eq_aleph0_iff.mpr (o_tight_of_tight (tight_of_frechet hf))
  apply hn
  rw [← ot_eq_aleph0_iff, h G G hG hT hG hT, he, Cardinal.aleph0_mul_aleph0]

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
