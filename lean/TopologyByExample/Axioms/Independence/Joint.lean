/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne

/-!
# `TopologyByExample.Axioms.Independence.Joint`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Axioms.Independence.ClubGuessingStar
section _Consolidated_001

/-!
# The club-guessing-star principle: faithfulness and independence

The forcing library expresses the club-guessing-star principle `♣*` by a first-order sentence
`clubGuessingStarSentence`, equivalent in every transitive model `M` to the internal statement
`ClubGuessingStarIn M`, and it constructs countable transitive models of ZFC in which
`ClubGuessingStarIn` holds (the constructible model) and in which it fails (a model of Martin's
axiom for `ℵ₁`). Elsewhere `♣*` is the Lean proposition `OrdinalCombinatorics.ClubGuessingStar`: a
ladder at every nonzero countable limit stage of `OmegaOne`, such that every uncountable subset
meets the ladders cofinally on a club of limit stages.

This file proves that the two agree in the ambient universe:
`ClubGuessingStarIn (Set.univ : Set ZFSet.{0})` holds iff `OrdinalCombinatorics.ClubGuessingStar`
(`clubGuessingStarIn_univ_iff`). The internal ladders are `ZFSet` functions on `ω` read with
`apply`; they correspond to the external `Ladder`s through `zfNat` and `toZFSetOrderIso`. The
internal limit stages (`IsLimitOrdinal`: nonzero and closed under successor) are exactly the
external ones (`Order.IsSuccLimit`); both include `ω`. With the library's models this gives
`clubGuessingStarIndependentOfZFC`.

What this bundle certifies is the independence of the set-theoretic sentence. It does not certify
the independence of any statement proved in Lean from `OrdinalCombinatorics.ClubGuessingStar`:
such a proof is a theorem of Lean's type theory, not a derivation from ZFC.

## Main results

* `clubGuessingStarIn_univ_iff`, `satisfies_clubGuessingStarSentence_univ_iff`,
  `clubGuessingStarIndependentOfZFC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-! ### Ladders -/

/-- The external ladder read off an internal ladder at the stage corresponding to `a`. -/
private def ladderOfIsLadder {a : OrdinalCombinatorics.OmegaOne} {L : ZFSet.{0}}
    (h : IsLadder (toZFSetOrderIso omegaOneOrd a) L) : Ladder a where
  point n := (toZFSetOrderIso omegaOneOrd).symm ⟨apply L (zfNat n),
    toZFSetOrderIso_subset a (apply_mem_codomain h.2.1 (zfNat_mem_omega n))⟩
  below n := by
    rw [← toZFSetOrderIso_mem_iff, coe_toZFSetOrderIso_symm]
    exact apply_mem_codomain h.2.1 (zfNat_mem_omega n)
  strictMono := strictMono_nat_of_lt_succ fun n => by
    rw [← toZFSetOrderIso_mem_iff, coe_toZFSetOrderIso_symm, coe_toZFSetOrderIso_symm]
    exact h.2.2.1 _ (zfNat_mem_omega n)
  cofinal b hb := by
    obtain ⟨m, hm, hbm⟩ := h.2.2.2 _ (toZFSetOrderIso_mem_iff.2 hb)
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hm
    refine ⟨n, ?_⟩
    rw [← toZFSetOrderIso_mem_iff, coe_toZFSetOrderIso_symm]
    exact hbm

private theorem coe_ladderOfIsLadder_point {a : OrdinalCombinatorics.OmegaOne} {L : ZFSet.{0}}
    (h : IsLadder (toZFSetOrderIso omegaOneOrd a) L) (n : ℕ) :
    (toZFSetOrderIso omegaOneOrd ((ladderOfIsLadder h).point n) : ZFSet.{0}) =
      apply L (zfNat n) :=
  coe_toZFSetOrderIso_symm _

/-- The internal ladder coding an external ladder: the graph on `ω` of its points. -/
private def ladderZF {a : OrdinalCombinatorics.OmegaOne} (L : Ladder a) : ZFSet.{0} :=
  funGraph ZFSet.omega fun x =>
    toZFSetOrderIso omegaOneOrd (L.point (Classical.choose (mem_omega_iff.1 x.property)))

private theorem apply_ladderZF {a : OrdinalCombinatorics.OmegaOne} (L : Ladder a) (n : ℕ) :
    apply (ladderZF L) (zfNat n) = toZFSetOrderIso omegaOneOrd (L.point n) := by
  rw [ladderZF, apply_funGraph _ (zfNat_mem_omega n)]
  have h := Classical.choose_spec (mem_omega_iff.1 (zfNat_mem_omega.{0} n))
  rw [← zfNat_injective h]

private theorem isLadder_ladderZF {a : OrdinalCombinatorics.OmegaOne}
    (ha : Order.IsSuccLimit a) (L : Ladder a) :
    IsLadder (toZFSetOrderIso omegaOneOrd a) (ladderZF L) := by
  refine ⟨isLimitOrdinal_toZFSetOrderIso_iff.2 ha,
    isFunc_funGraph fun _ => toZFSetOrderIso_mem_iff.2 (L.below _), fun m hm => ?_,
    fun β hβ => ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.1 hm
    change apply (ladderZF L) (zfNat n) ∈ apply (ladderZF L) (zfNat (n + 1))
    rw [apply_ladderZF, apply_ladderZF]
    exact toZFSetOrderIso_mem_iff.2 (L.strictMono (Nat.lt_succ_self n))
  · obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
    obtain ⟨n, hn⟩ := L.cofinal b hb
    exact ⟨zfNat n, zfNat_mem_omega n, by rw [apply_ladderZF]; exact toZFSetOrderIso_mem_iff.2 hn⟩

/-! ### The principle -/

/-- `♣*` computed in the universe `ZFSet.{0}` is `OrdinalCombinatorics.ClubGuessingStar`. -/
theorem clubGuessingStarIn_univ_iff :
    ClubGuessingStarIn (Set.univ : Set ZFSet.{0}) ↔ ClubGuessingStar := by
  rw [ClubGuessingStarIn, aleph1In_univ_eq_omegaOneOrd, powersetIn_univ]
  constructor
  · rintro ⟨L, -, hLad, hG⟩
    have hlad (a : LimitStage) :
        IsLadder (toZFSetOrderIso omegaOneOrd a.val)
          (apply L (toZFSetOrderIso omegaOneOrd a.val)) :=
      hLad _ (toZFSetOrderIso omegaOneOrd a.val).property
        (isLimitOrdinal_toZFSetOrderIso_iff.2 a.property)
    refine ⟨⟨fun a => ladderOfIsLadder (hlad a), fun A hA => ?_⟩⟩
    obtain ⟨C, -, hC, hCA⟩ := hG _ (ZFSet.mem_powerset.2 (setEquivSubset _ A).property)
      (by rwa [isCountableIn_univ_iff, card_setEquivSubset_le_aleph0_iff])
    obtain ⟨hsub, hC₀⟩ := isClubIn_univ_iff_exists.1 hC
    refine ⟨_, hC₀, fun a ha => ?_⟩
    obtain ⟨hlim, hhit⟩ := hCA _ (mem_setEquivSubset_symm.1 ha)
    refine ⟨isLimitOrdinal_toZFSetOrderIso_iff.1 hlim, fun b hb => ?_⟩
    obtain ⟨m, hm, hbm, hmA⟩ := hhit _ (toZFSetOrderIso_mem_iff.2 hb)
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hm
    refine ⟨n, ?_, ?_⟩
    · rw [← toZFSetOrderIso_mem_iff, coe_ladderOfIsLadder_point]
      exact hbm
    · rw [← toZFSetOrderIso_mem_setEquivSubset_iff, coe_ladderOfIsLadder_point]
      exact hmA
  · rintro ⟨G⟩
    classical
    let ladderAt (a : OrdinalCombinatorics.OmegaOne) : ZFSet.{0} :=
      if h : Order.IsSuccLimit a then ladderZF (G.ladder ⟨a, h⟩) else ∅
    let F : omegaOneOrd.toZFSet → ZFSet.{0} := fun x =>
      ladderAt ((toZFSetOrderIso omegaOneOrd).symm x)
    have happ (a : OrdinalCombinatorics.OmegaOne) (h : Order.IsSuccLimit a) :
        apply (funGraph _ F) (toZFSetOrderIso omegaOneOrd a) = ladderZF (G.ladder ⟨a, h⟩) := by
      rw [apply_funGraph F (toZFSetOrderIso omegaOneOrd a).property]
      simp only [F, ladderAt, Subtype.coe_eta, OrderIso.symm_apply_apply, h, dite_true]
      have key : ∀ (b : OrdinalCombinatorics.OmegaOne) (hb : Order.IsSuccLimit b), b = a →
          ladderZF (G.ladder ⟨b, hb⟩) = ladderZF (G.ladder ⟨a, h⟩) := by
        rintro b hb rfl
        rfl
      exact key _ _ (OrderIso.symm_apply_apply _ a)
    refine ⟨funGraph _ F, Set.mem_univ _, fun α hα hlim => ?_, fun A hA hA' => ?_⟩
    · obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
      have h := isLimitOrdinal_toZFSetOrderIso_iff.1 hlim
      rw [happ a h]
      exact isLadder_ladderZF h _
    · obtain ⟨A₀, rfl⟩ : ∃ A₀, (setEquivSubset omegaOneOrd A₀ : ZFSet.{0}) = A :=
        ⟨_, coe_setEquivSubset_symm ⟨A, ZFSet.mem_powerset.1 hA⟩⟩
      rw [isCountableIn_univ_iff, card_setEquivSubset_le_aleph0_iff] at hA'
      obtain ⟨C₀, hC₀, hguess⟩ := G.guesses A₀ hA'
      refine ⟨_, Set.mem_univ _, isClubIn_univ_iff.2 hC₀, fun α hα => ?_⟩
      obtain ⟨a, ha, rfl⟩ := mem_setEquivSubset.1 hα
      obtain ⟨h, hhit⟩ := hguess a ha
      refine ⟨isLimitOrdinal_toZFSetOrderIso_iff.2 h, fun β hβ => ?_⟩
      obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
      obtain ⟨n, hbn, hnA⟩ := hhit b hb
      refine ⟨zfNat n, zfNat_mem_omega n, ?_⟩
      rw [happ a h, apply_ladderZF]
      exact ⟨toZFSetOrderIso_mem_iff.2 hbn, toZFSetOrderIso_mem_setEquivSubset_iff.2 hnA⟩

/-- The sentence `clubGuessingStarSentence`, read in the universe `ZFSet.{0}`, says
`OrdinalCombinatorics.ClubGuessingStar`. -/
theorem satisfies_clubGuessingStarSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) clubGuessingStarSentence ↔ ClubGuessingStar :=
  satisfies_clubGuessingStarSentence_iff.trans clubGuessingStarIn_univ_iff

/-- The sentence `clubGuessingStarSentence`, which in the universe `ZFSet.{0}` says
`OrdinalCombinatorics.ClubGuessingStar`, is independent of ZFC: it holds in a countable transitive
model (the constructible model) and fails in another (a model of Martin's axiom for `ℵ₁`). -/
def clubGuessingStarIndependentOfZFC : IndependentOfZFC ClubGuessingStar where
  sentence := clubGuessingStarSentence
  isSentence := isSentence_clubGuessingStarSentence
  faithful := satisfies_clubGuessingStarSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_clubGuessingStar.{0}
    ⟨M, satisfies_clubGuessingStarSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_clubGuessingStar.{0}
    ⟨M, fun hs => h (satisfies_clubGuessingStarSentence_iff.mp hs)⟩

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Axioms.Independence.Joint
section _Consolidated_002

/-!
# Joint consistency certificates

The forcing library decides many of its internal axioms simultaneously in single countable
transitive models (`exists_ctm_constructible_profile`, `exists_ctm_ma_aleph1_profile`). Combined
with the faithfulness bridges for the continuum hypothesis, diamond and club-guessing-star, this
file certifies two combinations of the Lean propositions as consistent with ZFC, in the sense of
`ConsistentWithZFC`: a conjunction of sentences, each faithful to its proposition in the universe
`ZFSet.{0}`, holds in one countable transitive model of ZFC.

* `model1ConsistentWithZFC`: `𝔠 = ℵ₁`, `OrdinalCombinatorics.Diamond` and
  `OrdinalCombinatorics.ClubGuessingStar` together (the constructible model).
* `model4ConsistentWithZFC`: their three negations together (a model of Martin's axiom for `ℵ₁`
  with `𝔠 = ℵ₂`).

As an illustration of `SplitByConsistentHypotheses`, `cofiniteRightRayCardinalityContinuumSplit`
packages the existing Lean theorems that the cofinite right ray topology on `ω₁ + 1` has
cardinality `𝔠` under the continuum hypothesis and does not without it. As for every split, this
is not a proof that a sentence expressing the conclusion is independent of ZFC: the implications
are theorems of Lean's type theory, not derivations from ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- The constructible model satisfies the sentences for the continuum hypothesis, diamond and
club-guessing-star. -/
theorem exists_ctm_ch_diamond_clubGuessingStar :
    ∃ M : CTM.{0}, Satisfies M.carrier chSentence ∧ Satisfies M.carrier diamondSentence ∧
      Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, _⟩ := exists_ctm_constructible_profile.{0}
  exact ⟨M, satisfies_chSentence_iff.mpr hCH, satisfies_diamondSentence_iff.mpr hD,
    satisfies_clubGuessingStarSentence_iff.mpr hC⟩

/-- A model of Martin's axiom for `ℵ₁` refutes the sentences for the continuum hypothesis,
diamond and club-guessing-star. -/
theorem exists_ctm_not_ch_not_diamond_not_clubGuessingStar :
    ∃ M : CTM.{0}, ¬ Satisfies M.carrier chSentence ∧ ¬ Satisfies M.carrier diamondSentence ∧
      ¬ Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, _⟩ :=
    exists_ctm_ma_aleph1_profile.{0}
  exact ⟨M, fun hs => hCH (satisfies_chSentence_iff.mp hs),
    fun hs => hD (satisfies_diamondSentence_iff.mp hs),
    fun hs => hC (satisfies_clubGuessingStarSentence_iff.mp hs)⟩

/-- The conjunction of the sentences for the continuum hypothesis, diamond and club-guessing-star,
which in the universe `ZFSet.{0}` says `𝔠 = ℵ₁ ∧ Diamond ∧ ClubGuessingStar`, holds in a countable
transitive model of ZFC (the constructible model). -/
def model1ConsistentWithZFC :
    ConsistentWithZFC
      (Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ Diamond ∧ ClubGuessingStar) :=
  chIndependentOfZFC.toConsistentWithZFC.and
    (diamondIndependentOfZFC.toConsistentWithZFC.and
      clubGuessingStarIndependentOfZFC.toConsistentWithZFC
      (let ⟨M, _, hD, hC⟩ := exists_ctm_ch_diamond_clubGuessingStar; ⟨M, hD, hC⟩))
    exists_ctm_ch_diamond_clubGuessingStar

/-- The conjunction of the negated sentences for the continuum hypothesis, diamond and
club-guessing-star, which in the universe `ZFSet.{0}` says
`¬ 𝔠 = ℵ₁ ∧ ¬ Diamond ∧ ¬ ClubGuessingStar`, holds in a countable transitive model of ZFC (a model
of Martin's axiom for `ℵ₁`). -/
def model4ConsistentWithZFC :
    ConsistentWithZFC
      (¬ Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ ¬ Diamond ∧ ¬ ClubGuessingStar) :=
  chIndependentOfZFC.consistentNot.and
    (diamondIndependentOfZFC.consistentNot.and clubGuessingStarIndependentOfZFC.consistentNot
      (let ⟨M, _, hD, hC⟩ := exists_ctm_not_ch_not_diamond_not_clubGuessingStar; ⟨M, hD, hC⟩))
    exists_ctm_not_ch_not_diamond_not_clubGuessingStar

/-- The cofinite right ray topology on `ω₁ + 1` has cardinality `𝔠` under the continuum
hypothesis (`CofiniteRightRayOmegaOnePlusOne.continuum_of_ch`) and does not have it when the
continuum hypothesis fails (`CofiniteRightRayOmegaOnePlusOne.not_continuum_of_not_ch`); both
hypotheses are certified consistent with ZFC by `chIndependentOfZFC`.

This is not a proof that a sentence expressing the conclusion is independent of ZFC: the two
implications are theorems of Lean's type theory. -/
def cofiniteRightRayCardinalityContinuumSplit :
    SplitByConsistentHypotheses (CardinalityContinuum CofiniteRightRayOmegaOnePlusOne) :=
  .ofIndependent chIndependentOfZFC CofiniteRightRayOmegaOnePlusOne.continuum_of_ch
    CofiniteRightRayOmegaOnePlusOne.not_continuum_of_not_ch

end TopologyByExample.Forcing

end
end _Consolidated_002
