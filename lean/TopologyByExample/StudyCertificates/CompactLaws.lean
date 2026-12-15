/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Implications used to complete partial compact Hausdorff profiles

The construction lemmas take the implications and the existence of their starting
spaces as hypotheses. The study tests check these hypotheses against the SAT projection
and the realised examples. No instance is postulated here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
namespace TopologyByExample.Slices.CompactHausdorff
open TopologicalSpace Set Cardinal

namespace Witnesses

/-- The properties used by the compact Hausdorff construction lemmas. -/
@[expose] def studyProperty (X : Type) [TopologicalSpace X] : Fin 28 → Prop :=
  ![Finite X, Countable X, Cardinal.mk X ≤ 𝔠, WeightAtMostContinuum X, MetrizableSpace X,
    SeparableSpace X,
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable,
    FirstCountableTopology X, FrechetUrysohnSpace X, SequentialSpace X, CountablyTightSpace X,
    RadialSpace X, SeqCompactSpace X, HasNontrivialConvergentSequence X, ContainsBetaNat X,
    PerfectlyNormalSpace X, HereditarilyParacompactSpace X, CompletelyNormalSpace X,
    HereditarilySeparableSpace X, ScatteredSpace X, ZeroDimensionalSpace X,
    ExtremallyDisconnected X, FSpace X, ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder,
    DyadicSpace X, EberleinCompactSpace X, CorsonCompactSpace X, PreconnectedSpace X]

/-- The truth values of the properties of a space. -/
@[expose] noncomputable def studyRow (X : Type) [TopologicalSpace X] (i : Fin 28) : Bool :=
  @decide (studyProperty X i) (Classical.propDecidable _)

/-- Profiles realised by compact Hausdorff spaces. -/
@[expose] def realisedRows : Set (Fin 28 → Bool) :=
  {r | ∃ (X : Type) (t : TopologicalSpace X), (CompactSpace X ∧ T2Space X) ∧ @studyRow X t = r}

/-- The specific starting examples used in the subsequent sum and product constructions. -/
inductive PartnerSpace where
  | circlesFranklin | bucketFranklin | duplicateFranklin | cantorFranklin
  | largeMeasurePair | measurePair | identifiedPair
  | fort | twoTori | cantor | star | interval

/-- The required properties of the starting examples, in low-bit-first order. -/
@[expose] def partnerWord : PartnerSpace → ℕ
  | .circlesFranklin => 13836
  | .bucketFranklin => 13932
  | .duplicateFranklin => 1062412
  | .cantorFranklin => 1062508
  | .largeMeasurePair => 1065024
  | .measurePair => 1065032
  | .identifiedPair => 1065064
  | .fort => 102448908
  | .twoTori => 117948412
  | .cantor => 127385596
  | .star => 235093772
  | .interval => 260554748

/-- Boolean profile required of a partner. -/
@[expose] def witnessRows (p : PartnerSpace) (i : Fin 28) := (partnerWord p).testBit i.val

end Witnesses
open Witnesses

/-- Necessary conditions on the 28 flags used in these constructions. -/
@[expose] def Compatible (r : Fin 28 → Bool) : Prop :=
  ∃ a : Fin 24 → Prop,
    -- basically-disconnected-connected-implies-strongly-connected
    (a 0 → r 27 = true → a 17) ∧
    -- cech-complete-perfectly-normal-implies-first-countable
    (a 1 → r 15 = true → r 7 = true) ∧
    -- closed-retracts-implies-t1
    (a 2 → a 20) ∧
    -- compact-hausdorff-implies-realcompact
    (a 3 → a 21 → a 12) ∧
    -- compact-implies-countably-compact
    (a 3 → a 5) ∧
    -- compact-implies-paracompact
    (a 3 → a 11) ∧
    -- compact-implies-sigma-compact
    (a 3 → a 16) ∧
    -- compact-implies-weakly-locally-compact
    (a 3 → a 23) ∧
    -- compact-scattered-implies-sequentially-compact
    (a 3 → r 19 = true → r 12 = true) ∧
    -- compact-t2-cardinality-at-most-c-implies-weight-at-most-c
    (a 3 → a 21 → r 2 = true → r 3 = true) ∧
    -- compact-t2-countable-implies-scattered
    (a 3 → a 21 → r 1 = true → r 19 = true) ∧
    -- compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c
    (a 3 → a 21 → r 8 = true → r 6 = true → r 2 = true) ∧
    -- compact-t2-hereditarily-paracompact-implies-frechet-urysohn
    (a 3 → a 21 → r 16 = true → r 8 = true) ∧
    -- compact-t2-metrizable-zero-dimensional-implies-linearly-orderable
    (a 3 → a 21 → r 4 = true → r 20 = true → r 23 = true) ∧
    -- compact-t2-scattered-first-countable-implies-countable
    (a 3 → a 21 → r 19 = true → r 7 = true → r 1 = true) ∧
    -- completely-normal-connected-scattered-implies-strongly-connected
    (r 17 = true → r 27 = true → r 19 = true → a 17) ∧
    -- completely-regular-countable-chain-condition-implies-cozero-complemented
    (a 4 → r 6 = true → a 6) ∧
    -- completely-regular-implies-regular
    (a 4 → a 13) ∧
    -- completely-regular-t0-implies-functionally-hausdorff
    (a 4 → a 19 → a 7) ∧
    -- connected-zero-dimensional-implies-indiscrete
    (r 27 = true → r 20 = true → a 9) ∧
    -- contains-beta-nat-implies-not-cardinality-at-most-c
    (r 14 = true → r 2 = false) ∧
    -- contains-beta-nat-implies-not-completely-normal
    (r 14 = true → r 17 = false) ∧
    -- contains-beta-nat-implies-not-countable-tightness
    (r 14 = true → r 10 = false) ∧
    -- contains-beta-nat-implies-not-hereditarily-paracompact
    (r 14 = true → r 16 = false) ∧
    -- contains-beta-nat-implies-not-radial
    (r 14 = true → r 11 = false) ∧
    -- contains-beta-nat-implies-not-scattered
    (r 14 = true → r 19 = false) ∧
    -- contains-beta-nat-t2-implies-not-sequentially-compact
    (r 14 = true → a 21 → r 12 = false) ∧
    -- corson-compact-connected-linearly-orderable-implies-separable
    (r 26 = true → r 27 = true → r 23 = true → r 5 = true) ∧
    -- corson-compact-implies-frechet-urysohn
    (r 26 = true → r 8 = true) ∧
    -- corson-compact-separable-implies-metrizable
    (r 26 = true → r 5 = true → r 4 = true) ∧
    -- countable-implies-separable
    (r 1 = true → r 5 = true) ∧
    -- dyadic-countable-tightness-implies-metrizable
    (r 24 = true → r 10 = true → r 4 = true) ∧
    -- dyadic-implies-ccc
    (r 24 = true → r 6 = true) ∧
    -- dyadic-infinite-implies-has-nontrivial-convergent-sequence
    (r 24 = true → r 0 = false → r 13 = true) ∧
    -- eberlein-compact-ccc-implies-metrizable
    (r 25 = true → r 6 = true → r 4 = true) ∧
    -- eberlein-compact-implies-corson-compact
    (r 25 = true → r 26 = true) ∧
    -- extremally-disconnected-implies-f-space
    (r 21 = true → r 22 = true) ∧
    -- extremally-disconnected-semiregular-implies-zero-dimensional
    (r 21 = true → a 14 → r 20 = true) ∧
    -- extremally-disconnected-t2-implies-sequentially-discrete
    (r 21 = true → a 21 → a 15) ∧
    -- f-space-compact-t2-infinite-implies-contains-beta-nat
    (r 22 = true → a 3 → a 21 → r 0 = false → r 14 = true) ∧
    -- f-space-cozero-complemented-implies-basically-disconnected
    (r 22 = true → a 6 → a 0) ∧
    -- finite-implies-hereditarily-paracompact
    (r 0 = true → r 16 = true) ∧
    -- finite-t0-implies-scattered
    (r 0 = true → a 19 → r 19 = true) ∧
    -- finite-t1-implies-linearly-orderable
    (r 0 = true → a 20 → r 23 = true) ∧
    -- finite-t2-implies-dyadic
    (r 0 = true → a 21 → r 24 = true) ∧
    -- first-countable-ccc-hausdorff-cardinality
    (a 21 → r 6 = true → r 7 = true → r 2 = true) ∧
    -- first-countable-implies-frechet-urysohn
    (r 7 = true → r 8 = true) ∧
    -- first-countable-lindelof-cardinality
    (a 21 → r 7 = true → a 10 → r 2 = true) ∧
    -- frechet-urysohn-implies-radial
    (r 8 = true → r 11 = true) ∧
    -- frechet-urysohn-implies-sequential
    (r 8 = true → r 9 = true) ∧
    -- hereditarily-lindelof-implies-countable-chain-condition
    (a 8 → r 6 = true) ∧
    -- hereditarily-paracompact-t2-implies-completely-normal
    (r 16 = true → a 21 → r 17 = true) ∧
    -- hereditarily-separable-implies-countable-tightness
    (r 18 = true → r 10 = true) ∧
    -- hereditarily-separable-implies-separable
    (r 18 = true → r 5 = true) ∧
    -- indiscrete-implies-sequentially-compact
    (a 9 → r 12 = true) ∧
    -- lindelof-metrizable-implies-separable
    (r 4 = true → a 10 → r 5 = true) ∧
    -- lindelof-perfectly-normal-implies-hereditarily-lindelof
    (a 10 → r 15 = true → a 8) ∧
    -- linearly-orderable-implies-completely-normal
    (r 23 = true → r 17 = true) ∧
    -- linearly-orderable-implies-radial
    (r 23 = true → r 11 = true) ∧
    -- mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable
    (a 3 → a 21 → r 1 = true → r 23 = true) ∧
    -- metrizable-implies-first-countable
    (r 4 = true → r 7 = true) ∧
    -- metrizable-implies-hereditarily-paracompact
    (r 4 = true → r 16 = true) ∧
    -- paracompact-perfectly-normal-implies-hereditarily-paracompact
    (a 11 → r 15 = true → r 16 = true) ∧
    -- perfectly-normal-implies-completely-normal
    (r 15 = true → r 17 = true) ∧
    -- radial-countable-tightness-implies-frechet-urysohn
    (r 11 = true → r 10 = true → r 8 = true) ∧
    -- realcompact-implies-completely-regular
    (a 12 → a 4) ∧
    -- regular-implies-semiregular
    (a 13 → a 14) ∧
    -- scattered-weight-at-most-c-implies-cardinality-at-most-c
    (r 19 = true → r 3 = true → r 2 = true) ∧
    -- separable-implies-countable-chain-condition
    (r 5 = true → r 6 = true) ∧
    -- separable-regular-implies-weight-at-most-c
    (r 5 = true → a 13 → r 3 = true) ∧
    -- sequential-countably-compact-implies-sequentially-compact
    (r 9 = true → a 5 → r 12 = true) ∧
    -- sequential-implies-countable-tightness
    (r 9 = true → r 10 = true) ∧
    -- sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence
    (r 12 = true → r 0 = false → r 13 = true) ∧
    -- sequentially-discrete-implies-not-has-nontrivial-convergent-sequence
    (a 15 → r 13 = false) ∧
    -- sequentially-discrete-sequentially-compact-implies-finite
    (a 15 → r 12 = true → r 0 = true) ∧
    -- sigma-compact-implies-lindelof
    (a 16 → a 10) ∧
    -- strongly-connected-functionally-hausdorff-implies-subsingleton
    (a 17 → a 7 → a 18) ∧
    -- t1-implies-t0
    (a 20 → a 19) ∧
    -- t2-implies-closed-retracts
    (a 21 → a 2) ∧
    -- t2-sequential-weight-at-most-c-implies-cardinality-at-most-c
    (a 21 → r 9 = true → r 3 = true → r 2 = true) ∧
    -- ultraparacompact-connected-t1-implies-subsingleton
    (a 22 → r 27 = true → a 20 → a 18) ∧
    -- weakly-locally-compact-t2-implies-cech-complete
    (a 23 → a 21 → a 1) ∧
    -- zero-dimensional-lindelof-implies-ultraparacompact
    (r 20 = true → a 10 → a 22) ∧
    -- subsingleton-characterisation
    (a 18 → r 2 = true) ∧
    -- subsingleton-characterisation
    (a 18 → r 17 = true) ∧
    -- subsingleton-characterisation
    (a 18 → r 14 = false) ∧
    -- subsingleton-characterisation
    (a 18 → r 6 = true) ∧
    -- ambient:compact
    (a 3) ∧
    -- ambient:t2
    (a 21)

/-- External premises of the constructions. There is deliberately no global instance. -/
class StudyInputs : Prop where
  /-- The implications hold for every compact Hausdorff space. -/
  compatible (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    Compatible (studyRow X)
  /-- There is a partner with each of the required profiles. -/
  witnessRows_realised (p : PartnerSpace) : witnessRows p ∈ realisedRows

export StudyInputs (compatible witnessRows_realised)

/-- Completing a profile amounts to proving its coordinates. -/
theorem ext {r s : Fin 28 → Bool}
    (h : r 0 = s 0 ∧
      r 1 = s 1 ∧
      r 2 = s 2 ∧
      r 3 = s 3 ∧
      r 4 = s 4 ∧
      r 5 = s 5 ∧
      r 6 = s 6 ∧
      r 7 = s 7 ∧
      r 8 = s 8 ∧
      r 9 = s 9 ∧
      r 10 = s 10 ∧
      r 11 = s 11 ∧
      r 12 = s 12 ∧
      r 13 = s 13 ∧
      r 14 = s 14 ∧
      r 15 = s 15 ∧
      r 16 = s 16 ∧
      r 17 = s 17 ∧
      r 18 = s 18 ∧
      r 19 = s 19 ∧
      r 20 = s 20 ∧
      r 21 = s 21 ∧
      r 22 = s 22 ∧
      r 23 = s 23 ∧
      r 24 = s 24 ∧
      r 25 = s 25 ∧
      r 26 = s 26 ∧
      r 27 = s 27) : r = s := by
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14,
    h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27⟩ := h
  funext i
  fin_cases i <;> assumption

end TopologyByExample.Slices.CompactHausdorff
