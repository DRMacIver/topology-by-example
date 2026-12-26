/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.Independence.Witnesses
public import TopologyByExample.Theorems.TopologicalAlternatives
import TopologyByExample.Forcing.Sacks.Model

/-!
# Opposite topological conclusions at the same continuum

Keep both powers 2^ℵ₀ and 2^ℵ₁ fixed at ℵ₂. Two joint hypotheses give opposite answers
to seven questions. Even fixing three cardinal characteristics and a Souslin tree,
the answers about Rothberger spaces and meagreness vary independently.

Each certificate concerns the set-theoretic hypothesis. The implications from those
hypotheses are theorems in the ambient theory, as in `SplitByConsistentHypotheses`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing

open CardinalCharacteristics SetTheory TopologicalAlternatives
open scoped Cardinal

/-- Model 4 witnesses the common arithmetic and Martin's axiom at ℵ₁ together. -/
public def maTopologicalHypotheses :
    ConsistentWithZFC (((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
      MartinsAxiomKappa ℵ₁) :=
  Classical.choice (by
    obtain ⟨M, -, hc, -, -, -, hp, -, -, -, -, -, -, h⟩ := exists_ctm_model4_ma_aleph1_profile.{0}
    exact ((CTM.Witnesses.arithmetic (M := M) hc hp).and
      ⟨martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC,
        satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩).consistent)

/-- Model B witnesses the same arithmetic and the hypotheses for eight failures together. -/
public def sacksTopologicalHypotheses :
    ConsistentWithZFC (((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
      dominatingNumber = ℵ₁ ∧ ExistsLuzinSet ∧ SuslinLine.ExistsBinarySouslinTree) :=
  Classical.choice (by
    obtain ⟨M, -, hc, hp, -, hd, -, -, -, -, -, hl, -, hs⟩ := exists_ctm_modelB_sacks.{0}
    exact (CTM.Witnesses.and (M := M) (.arithmetic hc hp)
      (.and (.dominating_eq hd) (.and ⟨existsLuzinSetIndependentOfZFC.toConsistentWithZFC,
        satisfies_existsLuzinSetSentence_iff.mpr hl⟩ (.souslinTree hs)))).consistent)

/-- The same arithmetic permits opposite answers about compact Hausdorff spaces of
cardinality at most the continuum. -/
public def continuumSizeSequencesSplit : SplitByConsistentHypotheses ContinuumSizeSequences where
  pos := ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    MartinsAxiomKappa ℵ₁
  neg := ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    dominatingNumber = ℵ₁ ∧ ExistsLuzinSet ∧ SuslinLine.ExistsBinarySouslinTree
  posConsistent := maTopologicalHypotheses
  negConsistent := sacksTopologicalHypotheses
  of_pos := by
    rintro ⟨⟨hc, -⟩, h⟩
    obtain ⟨-, -, -, -, -, -, ht⟩ := of_maAlephOne_continuum h hc
    exact ht
  not_of_neg := by
    rintro ⟨⟨-, hp⟩, hd, hl, hs⟩
    obtain ⟨-, -, -, -, -, -, -, ht, -⟩ := of_dominatingNumber_eq_luzin hd hl hp hs
    exact ht

/-- The common arithmetic and small cardinal characteristics of the four category models.
The two parameters specify whether the covering and uniformity numbers should be large. -/
@[expose] public def CategoryHypotheses (coveringLarge uniformityLarge : Bool) : Prop :=
  ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
  boundingNumber = ℵ₁ ∧ splittingNumber = ℵ₁ ∧ towerNumber = ℵ₁ ∧
  SuslinLine.ExistsBinarySouslinTree ∧
  (if coveringLarge then meagreCoveringNumber ≠ ℵ₁ else meagreCoveringNumber = ℵ₁) ∧
  (if uniformityLarge then meagreUniformityNumber ≠ ℵ₁ else meagreUniformityNumber = ℵ₁)

private theorem category_witness {M : CTM.{0}} {r m : Bool}
    (hc : ContinuumEqAleph2In M.carrier) (hp : PowerAleph1EqContinuumIn M.carrier)
    (hs : SplittingNumberEqAleph1In M.carrier) (hb : BoundingNumberEqAleph1In M.carrier)
    (ht : TowerNumberEqAleph1In M.carrier) (ho : ExistsBinarySouslinTreeIn M.carrier)
    (hr : if r then ¬MeagreCoveringEqAleph1In M.carrier else MeagreCoveringEqAleph1In M.carrier)
    (hm : if m then ¬MeagreUniformityEqAleph1In M.carrier
      else MeagreUniformityEqAleph1In M.carrier) :
    Nonempty (ConsistentWithZFC (CategoryHypotheses r m)) := by
  refine (CTM.Witnesses.and (M := M) (.arithmetic hc hp) (.and (.bounding_eq hb) (.and
    (.splitting_eq hs) (.and (.tower_eq ht) (.and (.souslinTree ho) (.and ?_ ?_)))))).consistent
  · cases r
    exacts [.covering_eq hr, .covering_ne hr]
  · cases m
    exacts [.uniformity_eq hm, .uniformity_ne hm]

/-- Cohen, random, the finite-support random iteration and the Sacks iteration supply
the four combinations of the two hypotheses at the same cardinal arithmetic. -/
public def categoryHypothesesConsistent (r m : Bool) :
    ConsistentWithZFC (CategoryHypotheses r m) :=
  Classical.choice (by
    obtain ⟨cohen, random, fs, sacks⟩ := four_models_diagonal_regrouping.{0}
    cases r <;> cases m
    · obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, -, hv, hn, -⟩ := sacks
      exact category_witness (M := M) hc hp hs hb ht ho hv hn
    · obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, -, hv, hn, -⟩ := random
      exact category_witness (M := M) hc hp hs hb ht ho hv hn
    · obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, -, hv, hn, -⟩ := cohen
      exact category_witness (M := M) hc hp hs hb ht ho hv hn
    obtain ⟨M, -, hc, hp, -, hs, hb, ht, ho, -, hv, hn, -⟩ := fs
    exact category_witness (M := M) hc hp hs hb ht ho hv hn)

/-- Each combination has the same six negative conclusions and the dyadic metrization
theorem. The two category conclusions take exactly the specified values. -/
public theorem CategoryHypotheses.topology {r m : Bool} (h : CategoryHypotheses r m) :
    DyadicMetrizability ∧ ¬SmallWeightSequences ∧ ¬SmallNormalCompactness ∧
      ¬HereditarilySeparablePerfectlyNormal ∧ ¬OrderedSeparable ∧ ¬ContinuumSizeSequences ∧
      ¬MetrizableRothbergerCountable ∧ (SmallLindelofRothberger ↔ r = true) ∧
      (SmallCrowdedMeagre ↔ m = true) := by
  obtain ⟨⟨-, hp⟩, hb, hs, -, ho, hr, hm⟩ := h
  obtain ⟨d, w, c, k, o, t⟩ := of_small_characteristics hb hs hp ho
  refine ⟨d, w, c, k, o, t, not_metrizableRothbergerCountable_of_bounding hb, ?_, ?_⟩
  · rw [smallLindelofRothberger_iff]
    cases r
    · exact iff_of_false (fun hn ↦ hn hr) (by decide)
    exact iff_of_true hr rfl
  rw [smallCrowdedMeagre_iff]
  cases m
  · exact iff_of_false (fun hn ↦ hn hm) (by decide)
  exact iff_of_true hm rfl

end TopologyByExample.Forcing
