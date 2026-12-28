/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.Club
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Cohen.AlephTwoModel
public import TopologyByExample.Forcing.Sentences.Reals

/-!
# The diamond principle: faithfulness and independence

The forcing library expresses Jensen's diamond principle on `ω₁` by a first-order sentence
`diamondSentence`, equivalent in every transitive model `M` to the internal statement
`DiamondIn M`, and it constructs countable transitive models of ZFC in which `DiamondIn` holds
(the constructible model) and in which it fails (a Cohen model). Elsewhere diamond is the Lean
proposition `OrdinalCombinatorics.Diamond`: a sequence of guesses on `OmegaOne` guessing every
subset correctly on a stationary set, in Mathlib's sense of stationarity.

This file proves that the two agree in the ambient universe: `DiamondIn (Set.univ : Set ZFSet.{0})`
holds iff `OrdinalCombinatorics.Diamond` (`diamondIn_univ_iff`). With the library's models this
gives `diamondIndependentOfZFC`: the sentence `diamondSentence`, which says exactly
`OrdinalCombinatorics.Diamond` when read in `ZFSet.{0}`, is independent of ZFC.

What this bundle certifies is the independence of the set-theoretic sentence. It does not certify
the independence of any statement proved in Lean from `OrdinalCombinatorics.Diamond`: such a proof
is a theorem of Lean's type theory, not a derivation from ZFC.

## Main results

* `diamondIn_univ_iff`, `satisfies_diamondSentence_univ_iff`, `diamondIndependentOfZFC`.
* `diamond_of_satisfies_axL_univ`: if the axiom of constructibility holds in the universe
  `ZFSet.{0}`, then `OrdinalCombinatorics.Diamond` holds, by specialising the library's proof of
  diamond in every transitive model of `V = L`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- Diamond computed in the universe `ZFSet.{0}` is `OrdinalCombinatorics.Diamond`. -/
theorem diamondIn_univ_iff : DiamondIn (Set.univ : Set ZFSet.{0}) ↔ Diamond := by
  rw [DiamondIn, aleph1In_univ_eq_omegaOneOrd, powersetIn_univ]
  constructor
  · rintro ⟨D, -, -, hDsub, hDst⟩
    have hval (a : OmegaOne) :
        apply D (toZFSetOrderIso omegaOneOrd a) ⊆ omegaOneOrd.toZFSet :=
      (hDsub _ (toZFSetOrderIso omegaOneOrd a).property).trans (toZFSetOrderIso_subset a)
    let guess (a : OmegaOne) : Set OmegaOne :=
      (setEquivSubset omegaOneOrd).symm ⟨apply D (toZFSetOrderIso omegaOneOrd a), hval a⟩
    have hguess (a : OmegaOne) : (setEquivSubset omegaOneOrd (guess a) : ZFSet.{0}) =
        apply D (toZFSetOrderIso omegaOneOrd a) :=
      coe_setEquivSubset_symm _
    refine ⟨⟨guess, fun a b hb => ?_, fun A => ?_⟩⟩
    · exact toZFSetOrderIso_mem_iff.1
        (hDsub _ (toZFSetOrderIso omegaOneOrd a).property (mem_setEquivSubset_symm.1 hb))
    · have hst := hDst _ (ZFSet.mem_powerset.2 (setEquivSubset omegaOneOrd A).property)
      rw [sep_toZFSet_eq_setEquivSubset, isStationaryIn_univ_iff] at hst
      refine hst.mono fun a ha => ?_
      change apply D _ = _ at ha
      change guess a = A ∩ Set.Iio a
      rw [← coe_setEquivSubset_inj, setEquivSubset_inter_Iio, hguess, ha]
  · rintro ⟨d⟩
    let f : omegaOneOrd.toZFSet → ZFSet.{0} := fun x =>
      setEquivSubset omegaOneOrd (d.guess ((toZFSetOrderIso omegaOneOrd).symm x))
    have happ (a : OmegaOne) : apply (funGraph _ f) (toZFSetOrderIso omegaOneOrd a) =
        setEquivSubset omegaOneOrd (d.guess a) := by
      rw [apply_funGraph f (toZFSetOrderIso omegaOneOrd a).property]
      simp only [f, Subtype.coe_eta, OrderIso.symm_apply_apply]
    refine ⟨funGraph _ f, Set.mem_univ _,
      isFunc_funGraph fun _ => ZFSet.mem_powerset.2 (setEquivSubset _ _).property,
      fun α hα => ?_, fun A hA => ?_⟩
    · obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
      rw [happ]
      intro x hx
      obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.1 hx
      exact toZFSetOrderIso_mem_iff.2 (d.below a hb)
    · obtain ⟨A₀, rfl⟩ : ∃ A₀, (setEquivSubset omegaOneOrd A₀ : ZFSet.{0}) = A :=
        ⟨_, coe_setEquivSubset_symm ⟨A, ZFSet.mem_powerset.1 hA⟩⟩
      rw [sep_toZFSet_eq_setEquivSubset, isStationaryIn_univ_iff]
      refine (d.stationary A₀).mono fun a ha => ?_
      change apply _ _ = _
      rw [happ, ← setEquivSubset_inter_Iio, coe_setEquivSubset_inj]
      exact ha

/-- The sentence `diamondSentence`, read in the universe `ZFSet.{0}`, says
`OrdinalCombinatorics.Diamond`. -/
theorem satisfies_diamondSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) diamondSentence ↔ Diamond :=
  satisfies_diamondSentence_iff.trans diamondIn_univ_iff

/-- The sentence `diamondSentence`, which in the universe `ZFSet.{0}` says
`OrdinalCombinatorics.Diamond`, is independent of ZFC: it holds in a countable transitive model
(the constructible model) and fails in another (a Cohen model). -/
def diamondIndependentOfZFC : IndependentOfZFC Diamond where
  sentence := diamondSentence
  isSentence := isSentence_diamondSentence
  faithful := satisfies_diamondSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_diamond.{0}; ⟨M, satisfies_diamondSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_diamond.{0}
    ⟨M, fun hs => h (satisfies_diamondSentence_iff.mp hs)⟩

/-- If the axiom of constructibility holds in the universe `ZFSet.{0}`, then
`OrdinalCombinatorics.Diamond` holds. This specialises the library's proof of diamond in every
transitive model of `V = L` to the universe. -/
theorem diamond_of_satisfies_axL_univ (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    Diamond :=
  diamondIn_univ_iff.1 (diamondIn_of_satisfies_axL hL)

end TopologyByExample.Forcing
