/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.MrowkaBoundingNonEmbedding

/-!
# Dense embeddings of small-weight first-countable spaces (TBE-OP-1726)

The statement of TBE-OP-1726 asks that every first-countable Tychonoff space of weight less than
`𝔠` embed densely in a first-countable countably compact Tychonoff space. Bardyla, Nyikos and
Zdomskyy (Proposition 5.1) give an almost disjoint family of size `𝔟` whose Mrówka space embeds in
no first-countable countably compact Hausdorff space
(`TopologyByExample.MrowkaBounding.exists_mrowka_weight_le_boundingNumber`), so the statement fails
whenever `𝔟 < 𝔠`. Such a model is certified by
`TopologyByExample.Forcing.cohenAleph2VanDouwenConsistentWithZFC`. The other side (the statement
under `CH`) is `TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves.op1726`.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.BardylaNyikosZdomskyyMrowka

/-- TBE-OP-1726, negated whenever `𝔟 < 𝔠`. -/
theorem not_op1726_of_boundingNumber_lt
    (h : CardinalCharacteristics.boundingNumber < Cardinal.continuum.{0}) :
    ¬ SpmAndArxivSurveys.BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact := by
  intro hQ
  obtain ⟨𝒜, h𝒜, ⟨𝔅, h𝔅, hcard⟩, hne⟩ := MrowkaBounding.exists_mrowka_weight_le_boundingNumber
  have := PsiSpace.t2Space h𝒜
  have := PsiSpace.zeroDimensionalSpace h𝒜
  have hw : topWeight (PsiSpace 𝒜) < Cardinal.continuum.{0} :=
    lt_of_le_of_lt ((csInf_le' (show #𝔅 ∈ {κ : Cardinal.{0} | ∃ B : Set (Set (PsiSpace 𝒜)),
      IsTopologicalBasis B ∧ #B = κ} from ⟨𝔅, h𝔅, rfl⟩)).trans hcard) h
  obtain ⟨Y, _, _, _, _, e, he, -⟩ := hQ (PsiSpace 𝒜) hw
  exact hne Y e he

/-- TBE-OP-1726, negated in the Cohen model `𝔠 = ℵ₂`, `𝔟 = ℵ₁`: the hypothesis is certified by
`TopologyByExample.Forcing.cohenAleph2VanDouwenConsistentWithZFC`. -/
theorem not_op1726
    (h : Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
      CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 ∧
      CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
      ¬ CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1) :
    ¬ SpmAndArxivSurveys.BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact := by
  obtain ⟨hc, hb, -, -⟩ := h
  refine not_op1726_of_boundingNumber_lt ?_
  rw [hc, hb]
  exact Cardinal.aleph_lt_aleph.mpr (by norm_num)

end TopologyByExample.OpenProblems.Solutions.BardylaNyikosZdomskyyMrowka
