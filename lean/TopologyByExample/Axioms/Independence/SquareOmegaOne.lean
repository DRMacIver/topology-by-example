/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Bridge.Universe
public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Generic
public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Sentence
public import TopologyByExample.Theorems.SquareSequence.Walk

/-!
# The closure-free square principle on `ω₂`: faithfulness and consistency

The forcing library states the closure-free square principle on `ω₂` by a closed first-order
sentence `squareOmegaOneSentence`, equivalent in every transitive model `M` to the internal
statement `SquareOmegaOneIn M`. Elsewhere the principle is the Lean proposition
`TopologyByExample.SquareSequence.SquareOmegaOne`: a sequence of subsets of
`Omega2` with cofinal members, countable proper initial segments, coherent at accumulation points.

This file proves that the two agree in the ambient universe `ZFSet.{0}`:
`SquareOmegaOneIn (Set.univ : Set ZFSet.{0}) ↔ SquareOmegaOne` (`squareOmegaOneIn_univ_iff`).
Together with a countable transitive model of the principle (obtained by forcing with the poset of
initial segments, see `Forcing/Examples/SquareOmegaOne/`) this gives the certificate
`squareOmegaOneConsistentWithZFC : ConsistentWithZFC SquareOmegaOne`.

The principle is a closure-free variant of Jensen's `□_{ω₁}`: the sets `C β` need not be closed,
and are defined at every `β`, successors included.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open TopologyByExample.SquareSequence TopologyByExample.DowkerAlephTwo

/-- The ordinal `ω₂` as the order type of `Omega2`. -/
abbrev omegaTwoOrd : Ordinal.{0} := (Order.succ ℵ₁ : Cardinal.{0}).ord

theorem aleph2In_univ_eq_omegaTwoOrd :
    aleph2In (Set.univ : Set ZFSet.{0}) = omegaTwoOrd.toZFSet := by
  rw [aleph2In_univ]
  congr 1
  have h : (Order.succ ℵ₁ : Cardinal.{0}) = Cardinal.aleph 2 := by
    rw [show (ℵ₁ : Cardinal.{0}) = Cardinal.aleph 1 from rfl, Cardinal.succ_aleph,
      one_add_one_eq_two]
  change Ordinal.omega 2 =(Order.succ ℵ₁ : Cardinal.{0}).ord
  rw [h, Cardinal.ord_aleph]

private theorem mem_omegaTwo_of_mem {x : ZFSet.{0}} (hx : x ∈ omegaTwoOrd.toZFSet)
    {y : ZFSet.{0}} (hy : y ∈ x) : y ∈ omegaTwoOrd.toZFSet :=
  (ZFSet.isOrdinal_toZFSet omegaTwoOrd).subset_of_mem hx hy

/-- The closure-free square principle computed in the universe `ZFSet.{0}` is
`SquareOmegaOne`. -/
theorem squareOmegaOneIn_univ_iff :
    SquareOmegaOneIn (Set.univ : Set ZFSet.{0}) ↔ SquareOmegaOne := by
  rw [SquareOmegaOneIn, aleph2In_univ_eq_omegaTwoOrd, powersetIn_univ]
  constructor
  · rintro ⟨C, -, hF, hAll⟩
    have hFun := isFunction_of_isFunc hF
    have hval (a : Omega2) : apply C (toZFSetOrderIso omegaTwoOrd a) ⊆ omegaTwoOrd.toZFSet := by
      have h := pair_apply_mem hFun (by
        rw [dom_eq_of_isFunc hF]; exact (toZFSetOrderIso omegaTwoOrd a).property)
      exact ZFSet.mem_powerset.mp (ZFSet.pair_mem_prod.mp (hF.1 h)).2
    let C' (a : Omega2) : Set Omega2 :=
      (setEquivSubset omegaTwoOrd).symm ⟨apply C (toZFSetOrderIso omegaTwoOrd a), hval a⟩
    have hC' (a : Omega2) : (setEquivSubset omegaTwoOrd (C' a) : ZFSet.{0}) =
        apply C (toZFSetOrderIso omegaTwoOrd a) :=
      congrArg Subtype.val ((setEquivSubset omegaTwoOrd).apply_symm_apply _)
    have hmem (a b : Omega2) : b ∈ C' a ↔
        (toZFSetOrderIso omegaTwoOrd b : ZFSet.{0}) ∈ apply C (toZFSetOrderIso omegaTwoOrd a) := by
      rw [← hC' a, toZFSetOrderIso_mem_setEquivSubset_iff]
    have hcl (a : Omega2) := hAll _ (toZFSetOrderIso omegaTwoOrd a).property
    refine ⟨C', ?_, ?_, ?_, ?_⟩
    · intro β b hb
      exact toZFSetOrderIso_mem_iff.mp ((hcl β).1 ((hmem β b).mp hb))
    · intro ξ β hξβ
      obtain ⟨c, hc, hξc⟩ := (hcl β).2.1 _ (toZFSetOrderIso_mem_iff.mpr hξβ)
      obtain ⟨c0, rfl⟩ := exists_toZFSetOrderIso_eq (hval β hc)
      exact ⟨c0, (hmem β c0).mpr hc, toZFSetOrderIso_subset_iff.mp hξc⟩
    · intro β c hc
      have h1 := (hcl β).2.2.1 _ ((hmem β c).mp hc)
      rw [isCountableIn_univ_iff, ← hC' β, ← setEquivSubset_inter_Iio,
        card_setEquivSubset] at h1
      exact Cardinal.le_aleph0_iff_set_countable.mp h1
    · intro β μ hμβ hacc
      have h1 : IsAccIn (apply C (toZFSetOrderIso omegaTwoOrd β))
          (toZFSetOrderIso omegaTwoOrd μ) := by
        intro ν hν
        obtain ⟨ν0, rfl⟩ := exists_toZFSetOrderIso_eq
          (mem_omegaTwo_of_mem (toZFSetOrderIso omegaTwoOrd μ).property hν)
        obtain ⟨c0, hc0, hνc, hcμ⟩ := hacc ν0 (toZFSetOrderIso_mem_iff.mp hν)
        exact ⟨_, (hmem β c0).mp hc0, toZFSetOrderIso_mem_iff.mpr hνc,
          toZFSetOrderIso_mem_iff.mpr hcμ⟩
      have h2 := (hcl β).2.2.2 _ (toZFSetOrderIso_mem_iff.mpr hμβ) h1
      apply (setEquivSubset omegaTwoOrd).injective
      refine Subtype.ext ?_
      rw [hC', setEquivSubset_inter_Iio, hC', h2]
  · rintro ⟨C', hC'⟩
    let f : omegaTwoOrd.toZFSet → ZFSet.{0} := fun x =>
      setEquivSubset omegaTwoOrd (C' ((toZFSetOrderIso omegaTwoOrd).symm x))
    have happ (a : Omega2) : apply (funGraph _ f) (toZFSetOrderIso omegaTwoOrd a) =
        setEquivSubset omegaTwoOrd (C' a) := by
      rw [apply_funGraph f (toZFSetOrderIso omegaTwoOrd a).property]
      simp only [f, Subtype.coe_eta, OrderIso.symm_apply_apply]
    have hmem (a b : Omega2) : (toZFSetOrderIso omegaTwoOrd b : ZFSet.{0}) ∈
        apply (funGraph _ f) (toZFSetOrderIso omegaTwoOrd a) ↔ b ∈ C' a := by
      rw [happ, toZFSetOrderIso_mem_setEquivSubset_iff]
    refine ⟨funGraph _ f, Set.mem_univ _,
      isFunc_funGraph fun _ => ZFSet.mem_powerset.2 (setEquivSubset _ _).property, ?_⟩
    intro β hβ
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.mp (happ a ▸ hx)
      exact toZFSetOrderIso_mem_iff.mpr (hC'.subset a hb)
    · intro ξ hξ
      obtain ⟨ξ0, rfl⟩ := exists_toZFSetOrderIso_eq
        (mem_omegaTwo_of_mem (toZFSetOrderIso omegaTwoOrd a).property hξ)
      obtain ⟨c, hc, hξc⟩ := hC'.cofinal ξ0 a (toZFSetOrderIso_mem_iff.mp hξ)
      exact ⟨_, (hmem a c).mpr hc, toZFSetOrderIso_subset_iff.mpr hξc⟩
    · intro c hc
      rw [happ] at hc
      obtain ⟨c0, hc0, rfl⟩ := mem_setEquivSubset.mp hc
      rw [happ, isCountableIn_univ_iff, ← setEquivSubset_inter_Iio, card_setEquivSubset]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hC'.countable a c0 hc0)
    · intro μ hμ hacc
      obtain ⟨m, rfl⟩ := exists_toZFSetOrderIso_eq
        (mem_omegaTwo_of_mem (toZFSetOrderIso omegaTwoOrd a).property hμ)
      have hma : m < a := toZFSetOrderIso_mem_iff.mp hμ
      have hAcc : IsAcc (C' a) m := by
        intro ν0 hν0
        obtain ⟨c, hc, hνc, hcm⟩ := hacc (toZFSetOrderIso omegaTwoOrd ν0)
          (toZFSetOrderIso_mem_iff.mpr hν0)
        rw [happ] at hc
        obtain ⟨c0, hc0, rfl⟩ := mem_setEquivSubset.mp hc
        exact ⟨c0, hc0, toZFSetOrderIso_mem_iff.mp hνc, toZFSetOrderIso_mem_iff.mp hcm⟩
      rw [happ, happ, hC'.coherent a m hma hAcc, setEquivSubset_inter_Iio]

/-- The closure-free square principle on `ω₂` is consistent with ZFC: it holds in the extension of
a countable transitive model by the poset of initial segments of such a sequence. -/
def squareOmegaOneConsistentWithZFC : ConsistentWithZFC SquareOmegaOne where
  sentence := squareOmegaOneSentence
  isSentence := isSentence_squareOmegaOneSentence
  faithful := satisfies_squareOmegaOneSentence_iff.trans squareOmegaOneIn_univ_iff
  model :=
    let ⟨M, h⟩ := exists_ctm_squareOmegaOne
    ⟨M, satisfies_squareOmegaOneSentence_iff.mpr h⟩

end TopologyByExample.Forcing
