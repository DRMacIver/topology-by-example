/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Answers
public import TopologyByExample.OpenProblems.Resolved.CorsonSouslinQ.Selections
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A completely normal Corson compactum from a Souslin tree and a Q-set

If there are a Souslin tree and an uncountable `Q`-set of reals, then some completely normal
Corson compactum is not hereditarily paracompact. There is no hypothesis on the bounding number,
on Martin's axiom or on the size of the continuum. The two hypotheses are the external forms of
the properties `ExistsBinarySouslinTreeIn` and `ExistsQSetIn` of a model of set theory.

* `exists_corsonCompactum`: the theorem, in the form of TBE-OP-4813.
* `not_forall_hereditarilyParacompact`: the same as the failure of a universal statement.
* `op4813`: the earlier theorem under the hypotheses of Model 7a.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample.CorsonSouslinQ

open GruenhageKoszmider OpenProblems.FrontierMined SuslinLine

/-- If there are a Souslin tree and an uncountable `Q`-set, then there is a completely normal
Corson compactum which is not hereditarily paracompact. -/
theorem exists_corsonCompactum (hT : ExistsBinarySouslinTree)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    ChFrontier24NotHparAndT5AndCorson := by
  obtain ⟨G, hG⟩ := exists_system hT hQ
  exact ⟨OnePoint (Space G), inferInstance, inferInstance, inferInstance,
    not_hereditarilyParacompact G, completelyNormal G, corson G hG⟩

/-- If there are a Souslin tree and an uncountable `Q`-set, then it is false that every
completely normal Corson compactum is hereditarily paracompact. -/
theorem not_forall_hereditarilyParacompact (hT : ExistsBinarySouslinTree)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    ¬ ∀ (X : Type) [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X],
      HereditarilyParacompactSpace X := by
  obtain ⟨X, _, _, _, hn, _, _⟩ := exists_corsonCompactum hT hQ
  exact fun h ↦ hn (h X)

/-- Under Martin's axiom for `σ`-centred posets and the failure of CH there is an uncountable
`Q`-set. -/
theorem exists_isQSubset_of_martinsAxiom (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : ¬ (Cardinal.continuum.{0} = ℵ₁)) :
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q :=
  ⟨MrowkaQSetConstruction.cantorQ, MrowkaQSetConstruction.cantorQ_uncountable, fun _ hS ↦
    MrowkaQSetConstruction.exists_fSigma_cantor_of_maSigmaCentred_not_ch hMA hCH
      MrowkaQSetConstruction.cantorQ_card.le hS⟩

/-- The existing theorem on TBE-OP-4813 follows from the stronger one. -/
theorem op4813 (h : OpenProblems.Resolved.CorsonAnswers.Model) :
    ChFrontier24NotHparAndT5AndCorson :=
  exists_corsonCompactum h.1 (exists_isQSubset_of_martinsAxiom h.2.1 h.2.2.1)

assert_standard_axioms exists_corsonCompactum
assert_standard_axioms not_forall_hereditarilyParacompact
assert_standard_axioms op4813

end TopologyByExample.CorsonSouslinQ
