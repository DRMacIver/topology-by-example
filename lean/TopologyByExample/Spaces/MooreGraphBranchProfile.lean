/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphBranches
public import TopologyByExample.Spaces.MooreGraphSize

/-!
# A fixed graph whose normality is independent

Its vertices are the tips of a fixed branch space of size ℵ₁. They
never have disjoint open expansions. The graph is normal under Martin's
axiom at ℵ₁ and nonnormal if there are fewer reals than subsets of ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Branches

open Set Cardinal TopologicalSpace MrowkaQSetConstruction CardinalCharacteristics SetTheory

/-- The label type of the fixed example. -/
abbrev Labels := ↥(tips cantorQ)

/-- The graph is defined independently of any additional set-theoretic hypothesis. -/
def exampleGraph : Data Labels := graph cantorQ

theorem size : #Labels = ℵ₁ := (mk_tips cantorQ).trans cantorQ_card

theorem no_cutoffs : ¬exampleGraph.Separated univ :=
  unseparated cantorQ cantorQ_uncountable

theorem normal_of_ma (h : MartinsAxiomKappa ℵ₁) :
    NormalSpace exampleGraph.Space := by
  apply (normal_iff cantorQ).mpr
  exact isQSubset_of_lt_pseudoIntersectionNumber
    (cantorQ_card.trans_lt (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne h))

theorem not_normal_of_gap (h : 𝔠 < (2 : Cardinal.{0}) ^ aleph 1) :
    ¬NormalSpace exampleGraph.Space := by
  intro hn
  exact smallNormalExtent_iff.mp (smallNormalExtent_of_continuum_lt_two_pow_aleph_one h)
    ⟨cantorQ, cantorQ_uncountable, (normal_iff cantorQ).mp hn⟩

theorem not_normal_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) : ¬NormalSpace exampleGraph.Space :=
  not_normal_of_gap (h.trans_lt (Cardinal.cantor _))

/-- A nonmetrizable, perfectly normal, metacompact Moore space of size ℵ₁
with a point-countable basis. -/
theorem example_of_ma (h : MartinsAxiomKappa ℵ₁) :
    #exampleGraph.Space = ℵ₁ ∧ PerfectlyNormalSpace exampleGraph.Space ∧
      Develop.Moore exampleGraph.Space ∧ MetacompactSpace exampleGraph.Space ∧
      ¬CollectionwiseHausdorffSpace exampleGraph.Space ∧ ¬MetrizableSpace exampleGraph.Space ∧
      ∃ B : Set (Set exampleGraph.Space), IsTopologicalBasis B ∧
        ∀ p, {U ∈ B | p ∈ U}.Countable := by
  have : Infinite Labels := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq size.symm)
  exact ⟨exampleGraph.mk_space.trans size, exampleGraph.perfectlyNormal (normal_of_ma h),
    exampleGraph.moore, exampleGraph.metacompact,
    mt exampleGraph.collectionwiseHausdorff_iff.mp no_cutoffs,
    mt exampleGraph.metrizable_iff.mp no_cutoffs, exampleGraph.point_countable⟩

end TopologyByExample.MooreGraphs.Branches
