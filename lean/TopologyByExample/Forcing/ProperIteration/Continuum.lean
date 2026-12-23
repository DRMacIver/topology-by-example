/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Stages
import all TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.SmallFamilies
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The continuum after the iteration

Over a model of the continuum hypothesis, let the iterands of a countable support iteration of
length `ω₂` satisfy the isomorphism condition. Then `𝔠 ≤ ℵ₂` in the last model, and `𝔠 = ℵ₂` if
cofinally many iterands add reals.

The first proof repeats that of `csIter_continuum_le`, where the iterands have few conditions: the
reals read below a stage form a definable family of sets of size at most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hAll : AllPic spec) (hCH : CHIn M.carrier)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll hCH

/-- The iteration gives `𝔠 ≤ ℵ₂`. -/
theorem AllPic.continuum_le :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph2In (M.extend _ hG).carrier) := by
  let P := csIterPoset M spec (ZFSet.mem_insert _ _)
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hCH hG 1
  have e2 : aleph2In N = aleph2In M.carrier := hAll.alephNatIn_eq hCH hG 2
  have hcc : HasAleph2CC M.carrier P :=
    hAll.aleph2CC hCH
  let C := antichainsIn M.carrier P
  have hC : C ∈ M.carrier := antichainsIn_mem P
  let S := funsIn M.carrier ZFSet.omega C
  have hS : S ∈ M.carrier := funsIn_mem hw hC
  let g := genericSet P G
  have hg : g ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hPw := powersetIn_mem hwN
  have hPP := powersetIn_mem hPw
  -- a real read below `α` lies in the extension at stage `α`
  have small (α) (hα : α ∈ aleph2In M.carrier) (B) (hB : B ∈ N)
      (hr : ∀ x ∈ B, x ⊆ ZFSet.omega ∧ ReadBelow S C g α x) :
      HasInjectionIn N B (aleph1In N) := by
    have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    let Q := csIterPoset M spec hα'
    have hk := csIter_generic_restrict spec hα' (ZFSet.mem_insert _ _)
      (isOrdinal_aleph2In.isTransitive _ hα) hG
    let A := (M.extend Q hk).carrier
    have hMA : M.carrier ⊆ A := subset_genericExtension Q hk.one_mem
    have hAN : A ⊆ N := by
      have h := (csIterInclEmbedding M spec hα' (ZFSet.mem_insert _ _)
        (isOrdinal_aleph2In.isTransitive _ hα)).genericExtension_subset G
      rw [csIterInclEmbedding_preimage] at h
      exact h
    have he : aleph1In A = aleph1In N := (proper_preserves_aleph1 M Q
      (hAll.isProper_stage hα') hk).trans
      e1.symm
    obtain ⟨e, hem, hei⟩ := csIter_ch spec hCH hAll hα hk
    have hsub : B ⊆ powersetIn A ZFSet.omega := fun x hx ↦ by
      obtain ⟨hxw, F, hF, hd, hx⟩ := hr x hx
      obtain ⟨hFm, hFf⟩ := (mem_funsIn hw hC).mp hF
      have hap {n} (h : n ∈ ZFSet.omega) := pair_apply_mem (isFunction_of_isFunc hFf)
        ((dom_eq_of_isFunc hFf).symm ▸ h)
      refine (mem_powersetIn omega_mem).mpr ⟨mem_of_nice_support omega_mem (hMA hFm) hFf
        (genericSet_mem_genericExtension Q hk.toIsFilter) hxw (G := G) (fun n hn ↦ ?_) ?_, hxw⟩
      · constructor
        · intro h
          obtain ⟨A', -, hA', p, hpA, hpg⟩ := (hx n hn).1 h
          exact ⟨p, (apply_eq_of_mem (isFunction_of_isFunc hFf) hA').symm ▸ hpA,
            (mem_genericSet hG.subset).mp hpg⟩
        · rintro ⟨p, hpA, hpG⟩
          exact (hx n hn).2 ⟨_, apply_mem_codomain hFf hn, hap hn, p, hpA,
            (mem_genericSet hG.subset).mpr hpG⟩
      · intro p hpU
        obtain ⟨A', hA', hpA⟩ := ZFSet.mem_sUnion.mp hpU
        obtain ⟨n, hn⟩ := mem_ran.mp hA'
        have hnA := ZFSet.pair_mem_prod.mp (hFf.1 hn)
        have hpP : p ∈ P.P := ((mem_antichainsIn P).mp hnA.2).2.1 hpA
        rw [mem_genericSet hk.subset]
        refine ⟨fun h ↦ ⟨?_, h⟩, And.right⟩
        have hpS := (mem_csIterP spec (ZFSet.mem_insert _ _)).mp hpP
        have he : restrict p α = p := by
          ext z
          rw [mem_restrict]
          exact ⟨And.left, fun hz ↦ let ⟨γ, v, e⟩ := hpS.2.1.1 z hz
            ⟨hz, γ, hd n hnA.1 _ hnA.2 hn p hpA γ (mem_dom.mpr ⟨v, e ▸ hz⟩), v, e⟩⟩
        exact he ▸ csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hα) (trans h2 hα) h2 hpP
    exact hasInjectionIn_trans hB (hAN (powersetIn_mem omega_mem)) aleph1In_mem
      (hasInjectionIn_of_subset hB hsub) (he ▸ ⟨e, hAN hem, hei⟩)
  -- the family of these sets of reals
  have hdef : Definable2 N (fun α B ↦ ∀ x ∈ powersetIn N ZFSet.omega,
      (x ∈ B → ReadBelow S C g α x) ∧ (ReadBelow S C g α x → x ∈ B)) :=
    ((PureDelta0.ball 6 (((PureDelta0.mem 0 2).imp (pureDelta0_readBelow 0 1 3 4 5 6)).and
      ((pureDelta0_readBelow 0 1 3 4 5 6).imp (PureDelta0.mem 0 2)))).toDefinable2 (M := N)
      [ZFSet.omega, S, C, g, powersetIn N ZFSet.omega] (by
        simp [hwN, hs hS, hs hC, hg, hPw])).of_iff fun _ _ ↦ by
      simp only [ReadBelow, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
  have hread {α} (hα : α ∈ N) : Definable1 N (ReadBelow S C g α) :=
    ((pureDelta0_readBelow 0 1 2 3 4 5).toDefinable1 (M := N) [α, ZFSet.omega, S, C, g] (by
      simp [hα, hwN, hs hS, hs hC, hg])).of_iff fun _ _ ↦ by
      simp only [ReadBelow, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
  obtain ⟨R, hR, hRf, hRs⟩ := exists_selector_of_definable (hs h2) hPP hdef fun α hα ↦ by
    let B := ZFSet.sep (ReadBelow S C g α) (powersetIn N ZFSet.omega)
    have hB : B ∈ N := sep_mem_of_definable (hread (hs (trans h2 hα))) hPw
    exact ⟨B, (mem_powersetIn hPw).mpr ⟨hB, ZFSet.sep_subset⟩, fun x hx ↦
      ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩
  have hU := sUnion_mem (ran_mem hR)
  refine hasInjectionIn_trans hPw hU aleph2In_mem (hasInjectionIn_of_subset hPw fun x hx ↦ ?_)
    (hasInjectionIn_sUnion_of_indexed_card aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2) (hs h2) (e2.symm ▸ hasInjectionIn_refl (hs h2)) hR
      (isFunction_of_isFunc hRf) (dom_eq_of_isFunc hRf) fun α hα ↦ ?_)
  · obtain ⟨hxN, hxw⟩ := (mem_powersetIn hwN).mp hx
    obtain ⟨σ, hσ, hσn, rfl⟩ := hxN
    obtain ⟨F, hF, -, hv⟩ := ccc_nice_antichain_map M P hw hσ hσn
    obtain ⟨hFm, hFf⟩ := (mem_funsIn hw hC).mp hF
    have hA {n} (h : n ∈ ZFSet.omega) := (mem_antichainsIn P).mp (apply_mem_codomain hFf h)
    have hUm := sUnion_mem (ran_mem hFm)
    obtain ⟨α, hα, hαs⟩ := csIter_exists_stage_containing spec hUm (fun p hpU ↦ by
      obtain ⟨A, hA', hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨n, hn⟩ := mem_ran.mp hA'
      exact ((mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hFf.1 hn)).2).2.1 hpA)
      (hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1) hw (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))
        hFm (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf)
        fun n hn ↦ hcc _ (hA hn).1 (hA hn).2)
    have hap {n} (h : n ∈ ZFSet.omega) := pair_apply_mem (isFunction_of_isFunc hFf)
      ((dom_eq_of_isFunc hFf).symm ▸ h)
    refine ZFSet.mem_sUnion.mpr ⟨apply R α, mem_ran.mpr ⟨α, pair_apply_mem
      (isFunction_of_isFunc hRf) ((dom_eq_of_isFunc hRf).symm ▸ hα)⟩,
      (hRs α hα _ hx).2 ⟨F, hF, fun n hn A _ hnA p hpA γ hγ ↦ ?_, fun n hn ↦ ⟨fun h ↦ ?_, ?_⟩⟩⟩
    · have hpα := hαs (ZFSet.mem_sUnion.mpr ⟨A, mem_ran.mpr ⟨n, hnA⟩, hpA⟩)
      exact ((mem_csIterP spec (ZFSet.mem_insert_of_mem _ hα)).mp hpα).2.2.1 hγ
    · obtain ⟨q, hq, hqG⟩ := (hv n hn G hG).mp h
      exact ⟨_, apply_mem_codomain hFf hn, hap hn, q, hq, (mem_genericSet hG.subset).mpr hqG⟩
    · rintro ⟨A, -, hnA, q, hq, hqg⟩
      exact (hv n hn G hG).mpr ⟨q, (apply_eq_of_mem (isFunction_of_isFunc hFf) hnA).symm ▸ hq,
        (mem_genericSet hG.subset).mp hqg⟩
  · have hB := (mem_powersetIn hPw).mp (apply_mem_codomain hRf hα)
    exact hasInjectionIn_trans hB.1 aleph1In_mem aleph2In_mem
      (small α hα _ hB.1 fun x hx ↦ ⟨((mem_powersetIn hwN).mp (hB.2 hx)).2,
        (hRs α hα x (hB.2 hx)).1 hx⟩)
      (hasInjectionIn_of_subset aleph1In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))

/-- If cofinally many iterands add reals, then `𝔠 = ℵ₂` in the last model. -/
theorem AllPic.continuumEqAleph2In
    (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ AddsRealAt spec β) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    (hAll.not_chIn hCH hG hr), hAll.continuum_le hCH hG⟩

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then `2^ℵ₁ > 𝔠` in
the last model. -/
theorem AllPic.not_powerAleph1EqContinuumIn (h : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier := fun hi ↦
  hAll.not_powerset_aleph1_le hCH hG h (hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    (powersetIn_mem omega_mem) aleph2In_mem hi (hAll.continuum_le hCH hG))

end TopologyByExample.Forcing.ProperIteration
