/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.OffIteration
public import TopologyByExample.Forcing.PartitionPromise.Avoid
public import TopologyByExample.Forcing.ProperIteration.Continuum
public import TopologyByExample.Forcing.ProperIteration.Souslin
import all TopologyByExample.Forcing.PartitionPromise.Avoid
import all TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.SmallFamilies
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.PartitionPromise.Catch
import TopologyByExample.Forcing.ProperIteration.Stages
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Iteration.Continuum

/-!
# Consequences of properness, the chain condition and CH at the stages

The last model of a countable support iteration of length `ω₂` whose iterands are proper, which has
the `ℵ₂`-chain condition and which forces the continuum hypothesis at every stage before the last.
Alephs are preserved, `𝔠 ≤ ℵ₂`, with equality if cofinally many iterands add reals, and a Souslin
tree of the last model is a Souslin tree at a stage. The proofs are those for iterands with the
isomorphism condition, which use only these three properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- An iteration of length `ω₂` with proper iterands and the `ℵ₂`-chain condition which forces the
continuum hypothesis at every stage before the last. -/
structure Tame (spec : CSIterSpec M (aleph2In M.carrier)) : Prop where
  /-- The iterands are proper. -/
  proper : CSIterAllProper M spec
  /-- The iteration has the `ℵ₂`-chain condition. -/
  aleph2CC : HasAleph2CC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _))
  /-- The continuum hypothesis holds at every stage before the last. -/
  ch : ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hα)) G),
      CHIn (M.extend _ hG).carrier

/-- An iteration whose iterands satisfy the isomorphism condition at the heights in a stationary
set. -/
theorem PicAt.tame {T x : ZFSet.{u}} (hAll : PicAt spec T x) (hCH : CHIn M.carrier) :
    Tame spec :=
  ⟨hAll.proper, (hasKappaCC_aleph2In_iff _).mp (hAll.hasAleph2CC hCH), hAll.ch hCH⟩

/-- An iteration whose iterands satisfy the isomorphism condition. -/
theorem AllPic.tame (hAll : AllPic spec) (hCH : CHIn M.carrier) : Tame spec :=
  ⟨hAll.proper, hAll.aleph2CC hCH, csIter_ch spec hCH hAll⟩

/-- Every stage is proper. -/
theorem Tame.isProper_stage (h : Tame spec) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    IsProperIn M.carrier (csIterPoset M spec hα) :=
  csIter_isProper_of_shelahIH spec hα (csIter_shelah_extension spec h.proper hα)

variable (hAll : Tame spec) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll

/-- The iteration preserves alephs. -/
theorem Tame.alephNatIn_eq (n : ℕ) :
    alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n :=
  proper_and_aleph2CC_preserves_alephNat M _ (hAll.isProper_stage (ZFSet.mem_insert _ _))
    (hAll.aleph2CC) hG n

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then this holds in the last model. -/
theorem Tame.not_powerset_aleph1_le (h : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ¬ HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier))
      (aleph2In (M.extend _ hG).carrier) := by
  let N := (M.extend _ hG).carrier
  intro hi
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1N : aleph1In N ∈ N := aleph1In_mem
  have h2N : aleph2In N ∈ N := aleph2In_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hG 1
  have e3 : alephNatIn N 3 = alephNatIn M.carrier 3 := hAll.alephNatIn_eq hG 3
  have hP : powersetIn M.carrier (aleph1In M.carrier) ∈ M.carrier := powersetIn_mem h1
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP
    (aleph2In_mem (M := M.carrier)) h
  have h3 : HasInjectionIn N (alephNatIn N 3) (powersetIn M.carrier (aleph1In M.carrier)) := by
    rw [e3]; exact ⟨f, hs hf, hfi⟩
  have hsub : powersetIn M.carrier (aleph1In M.carrier) ⊆ powersetIn N (aleph1In N) :=
    fun x hx ↦ by
      obtain ⟨hxM, hx⟩ := (mem_powersetIn h1).mp hx
      exact (mem_powersetIn h1N).mpr ⟨hs hxM, e1.symm ▸ hx⟩
  have h3N : alephNatIn N 3 ∈ N := cardSuccIn_mem h2N
  exact not_hasInjectionIn_cardSuccIn (M := N) h2N (hasInjectionIn_trans h3N (hs hP) h2N h3
    (hasInjectionIn_trans (hs hP) (powersetIn_mem h1N) h2N
      (hasInjectionIn_of_subset (hs hP) hsub) hi))

/-- If cofinally many iterands add reals, then the continuum hypothesis fails in the last
model. -/
theorem Tame.not_chIn (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
      AddsRealAt spec β) : ¬ CHIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  rintro ⟨e, he, hei⟩
  replace he : e ∈ N := he
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hG 1
  have ha := prod_mem h1 hw
  have hPw : powersetIn N ZFSet.omega ∈ N := powersetIn_mem hwN
  let X := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, z = ZFSet.pair ξ n ∧
    ∃ x ∈ powersetIn N ZFSet.omega, ZFSet.pair x ξ ∈ e ∧ n ∈ x)
    (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
  have hX : X ∈ N := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2,
        ρ 0 = ZFSet.pair ξ n ∧ ∃ x ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 4 ∧ n ∈ x) :=
      .bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
        (.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.mem 1 0)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := N)
      [aleph1In M.carrier, ZFSet.omega, powersetIn N ZFSet.omega, e]
      (by simp [hs h1, hwN, hPw, he])).of_iff fun _ _ ↦ Iff.rfl) (hs ha)
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset (hAll.aleph2CC) hG ha
    (hasInjectionIn_trans ha (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 hw h1 h1 (hasInjectionIn_refl h1)
        (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hX ZFSet.sep_subset
  obtain ⟨β, hβ, hαβ, hadd⟩ := hr α hα
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨x, hx, hxw, hxn⟩ := hadd hβ _ (generic_upTo hG hβ) H hH
  have : TransitiveModel (M.extend _ (generic_upTo hG hβ)).carrier :=
    (M.extend _ (generic_upTo hG hβ)).model
  have hXβ := hαX β hβ hαβ
  have hxP : x ∈ powersetIn N ZFSet.omega := (mem_powersetIn hwN).mpr ⟨hsub hx, hxw⟩
  obtain ⟨ξ, hξ, -⟩ := hei.1.2 x hxP
  have hξ1 : ξ ∈ aleph1In M.carrier := e1 ▸ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
  have hMK : M.carrier ⊆ (M.extend _ (generic_upTo hG hβ)).carrier :=
    subset_genericExtension _ (generic_upTo hG hβ).one_mem
  apply hxn
  have hxe : x = ZFSet.sep (fun n ↦ ZFSet.pair ξ n ∈ X) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep]
    constructor
    · intro hn
      exact ⟨hxw hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hxw hn⟩, ξ, hξ1, n, hxw hn,
        rfl, x, hxP, hξ, hn⟩⟩
    · rintro ⟨-, h⟩
      obtain ⟨-, _, -, _, -, h, y, hy, hyξ, hny⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hei.2 x hxP y hy ξ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2 hξ hyξ ▸ hny
  rw [hxe]
  exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 [ξ, X]
    (by simp [hMK (trans h1 hξ1), hXβ])).of_iff fun _ _ ↦ Iff.rfl) omega_mem

/-- The iteration gives `𝔠 ≤ ℵ₂`. -/
theorem Tame.continuum_le :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph2In (M.extend _ hG).carrier) := by
  let P := csIterPoset M spec (ZFSet.mem_insert _ _)
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hG 1
  have e2 : aleph2In N = aleph2In M.carrier := hAll.alephNatIn_eq hG 2
  have hcc : HasAleph2CC M.carrier P :=
    hAll.aleph2CC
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
    obtain ⟨e, hem, hei⟩ := hAll.ch hα hk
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
theorem Tame.continuumEqAleph2In
    (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ AddsRealAt spec β) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    (hAll.not_chIn hG hr), hAll.continuum_le hG⟩

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then `2^ℵ₁ > 𝔠` in
the last model. -/
theorem Tame.not_powerAleph1EqContinuumIn (h : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier := fun hi ↦
  hAll.not_powerset_aleph1_le hG h (hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    (powersetIn_mem omega_mem) aleph2In_mem hi (hAll.continuum_le hG))

/-- A Souslin tree of the last model is a Souslin tree in the models of all late enough stages. -/
theorem Tame.exists_stage_souslinTree {T : ZFSet.{u}} (hTN : T ∈ (M.extend _ hG).carrier)
    (hT : IsBinarySouslinTreeIn (M.extend _ hG).carrier T) :
    ∃ β ∈ aleph2In M.carrier, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ⊆ α →
      T ∈ (M.extend _ (generic_upTo hG hα)).carrier ∧
      IsBinarySouslinTreeIn (M.extend _ (generic_upTo hG hα)).carrier T := by
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  let w := aleph1In M.carrier
  have hw : w ∈ M.carrier := aleph1In_mem
  have hsN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In N = w := hAll.alephNatIn_eq hG 1
  have h2w : zfNat.{u} 2 ⊆ w := fun x hx ↦ omega_subset_aleph1In
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have hdd : ZFSet.prod w (zfNat 2) ∈ M.carrier :=
    prod_mem hw (trans omega_mem (zfNat_mem_omega 2))
  -- code the entries of the nodes by countable ordinals
  obtain ⟨c, hc, hcf, hci⟩ : HasInjectionIn M.carrier (ZFSet.prod w (zfNat 2)) w :=
    hasInjectionIn_trans hdd (prod_mem hw hw) hw
      (hasInjectionIn_of_subset hdd fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, h2w hb⟩)
      (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨h0, hTi⟩ := souslinTree_empty_and_inj hTN hT
  obtain ⟨π, hπ, hπf, hπs⟩ := hasSurjectionIn_of_hasInjectionIn hTN aleph1In_mem h0 hTi
  rw [h1] at hπf hπs
  have hπi := isFunction_of_isFunc hπf
  have hTw {t : ZFSet.{u}} (ht : t ∈ T) : t ⊆ ZFSet.prod w (zfNat 2) := fun z hz ↦ by
    obtain ⟨α, hα, htf⟩ := hT.1 t ht
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨
      isOrdinal_aleph1In.isTransitive _ (show α ∈ w from h1 ▸ hα) ha, hb⟩
  let R (ξ η : ZFSet.{u}) := ∃ t ∈ T, ZFSet.pair ξ t ∈ π ∧ ∃ z ∈ t, ZFSet.pair z η ∈ c
  have hR : Definable2 N R :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.bex 0
      (PureDelta0.pair_mem 0 3 6)))).toDefinable2 (M := N) [T, π, c]
      (by simp [show T ∈ N from hTN, show π ∈ N from hπ, hsN hc])).of_iff fun _ _ ↦ Iff.rfl
  let X := ZFSet.pairSep R w w
  have hXmem {ξ η : ZFSet.{u}} : ZFSet.pair ξ η ∈ X ↔ ξ ∈ w ∧ η ∈ w ∧ R ξ η := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, η, hb, rfl, h⟩⟩
  obtain ⟨β, hβ, hβX⟩ := exists_stage_of_subset (hAll.aleph2CC) hG (prod_mem hw hw)
    (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)
    (pairSep_mem (M := N) hR (hsN hw) (hsN hw)) fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  refine ⟨β, hβ, fun α hα hβα ↦ ?_⟩
  have hK := generic_upTo hG hα
  let K := (M.extend _ hK).carrier
  have hKT : TransitiveModel K := (M.extend _ hK).model
  have hsK : M.carrier ⊆ K := subset_genericExtension _ hK.one_mem
  have hKN : K ⊆ N := upTo_subset hG hα
  have hXK : X ∈ K := hβX α hα hβα
  -- recover the nodes from their codes
  let S (t ξ : ZFSet.{u}) := ∀ z ∈ ZFSet.prod w (zfNat 2),
    z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X
  have hnode {ξ t z : ZFSet.{u}} (ht : ZFSet.pair ξ t ∈ π) (hz : z ∈ ZFSet.prod w (zfNat 2)) :
      z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X := by
    obtain ⟨hξ, htT⟩ := ZFSet.pair_mem_prod.mp (hπf.1 ht)
    constructor
    · intro hzt
      obtain ⟨η, hη, -⟩ := hcf.2 z hz
      have hηw := (ZFSet.pair_mem_prod.mp (hcf.1 hη)).2
      exact ⟨η, hηw, hη, hXmem.mpr ⟨hξ, hηw, t, htT, ht, z, hzt, hη⟩⟩
    · rintro ⟨η, hηw, hη, h⟩
      obtain ⟨-, -, t', ht'T, ht', z', hz', hη'⟩ := hXmem.mp h
      obtain rfl := hπi.2 _ _ _ ht ht'
      exact hci z hz z' (hTw ht'T hz') η hηw hη hη' ▸ hz'
  have hTK : T ∈ K := by
    have hpow := powersetIn_mem (M := K) (hsK hdd)
    have he : T = ZFSet.sep (fun t ↦ ∃ ξ ∈ w, S t ξ)
        (powersetIn K (ZFSet.prod w (zfNat 2))) := by
      ext t
      rw [ZFSet.mem_sep, mem_powersetIn (hsK hdd)]
      constructor
      · intro ht
        obtain ⟨ξ, hξ, hξt⟩ := hπs t ht
        have hn := fun z hz ↦ hnode (z := z) hξt hz
        refine ⟨⟨?_, hTw ht⟩, ξ, hξ, hn⟩
        have he : t = ZFSet.sep (fun z ↦ ∃ η ∈ w, ZFSet.pair z η ∈ c ∧ ZFSet.pair ξ η ∈ X)
            (ZFSet.prod w (zfNat 2)) := ZFSet.ext fun z ↦ by
          rw [ZFSet.mem_sep]
          exact ⟨fun h ↦ ⟨hTw ht h, (hn z (hTw ht h)).mp h⟩, fun h ↦ (hn z h.1).mpr h.2⟩
        rw [he]
        exact sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.pair_mem 4 0 5))).toDefinable1 (M := K) [w, c, ξ, X]
          (by simp [hsK hw, hsK hc, hsK (trans hw hξ), hXK])).of_iff fun _ _ ↦ Iff.rfl) (hsK hdd)
      · rintro ⟨⟨-, ht⟩, ξ, hξ, h⟩
        obtain ⟨t', ht', -⟩ := hπf.2 ξ hξ
        have ht'T := (ZFSet.pair_mem_prod.mp (hπf.1 ht')).2
        have : t = t' := ZFSet.ext fun z ↦
          ⟨fun hz ↦ (hnode ht' (ht hz)).mpr ((h z (ht hz)).mp hz),
            fun hz ↦ (h z (hTw ht'T hz)).mpr ((hnode ht' (hTw ht'T hz)).mp hz)⟩
        exact this ▸ ht'T
    rw [he]
    have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∀ z ∈ ρ 2, z ∈ ρ 0 ↔
        ∃ η ∈ ρ 1, ZFSet.pair z η ∈ ρ 3 ∧ ZFSet.pair ξ η ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.mem 0 2).iff (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.pair_mem 2 0 7)))))
    exact sep_mem_of_definable ((hS.toDefinable1 (M := K) [w, ZFSet.prod w (zfNat 2), c, X]
      (by simp [hsK hw, hsK hdd, hsK hc, hXK])).of_iff fun _ _ ↦ Iff.rfl) hpow
  have h1K : aleph1In K = w := iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) hK
  exact ⟨hTK, IsBinarySouslinTreeIn.anti hKN (h1.trans h1K.symm) hT⟩

/-- If cofinally many iterands destroy all Souslin trees of their models, then the last model has
no Souslin tree. -/
theorem Tame.not_existsBinarySouslinTreeIn
    (hd : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
      DestroysSouslinTreesAt spec β) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hTN, hT⟩
  obtain ⟨α, hα, h⟩ := hAll.exists_stage_souslinTree hG hTN hT
  obtain ⟨β, hβ, hαβ, hdβ⟩ := hd α hα
  obtain ⟨hTK, hTS⟩ := h β hβ hαβ
  have hK := generic_upTo hG hβ
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have : TransitiveModel ((M.extend _ hK).extend _ hH).carrier :=
    ((M.extend _ hK).extend _ hH).model
  have h1 := proper_preserves_aleph1 (M.extend _ hK) _ (hAll.proper β hβ _ hK) hH
  have h2 := iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK
  have h3 := iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  exact hdβ hβ _ hK H hH T hTK hTS
    (IsBinarySouslinTreeIn.anti hsub (h3.trans (h1.trans h2).symm) hT)

end TopologyByExample.Forcing.ProperIteration

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {E : ZFSet.{u}}

/-- **No partition.** After a countable support iteration which uses the forcing with promises
cofinally often, point-countable families of `ℵ₁` closed sets omit points. -/
theorem PromiseStages.avoiding_of_tame (hE : PromiseStages S E) (hAll : Tame S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  let W := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W : aleph1In W = aleph1In M.carrier :=
    ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hB1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans hB omega_mem h1 isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset omega_mem hsub)
  have hZ := prod_mem h1 hB
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  have hcc := hAll.aleph2CC
  -- Only the pairs of an index and a node matter.
  let R' := ZFSet.sep (· ∈ R) (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
  have hR' : R' ∈ W := sep_mem_of_definable (by zfdef)
    (subset_genericExtension _ hG.one_mem hZ)
  have hRi {i t} (hi : i ∈ aleph1In W) (ht : t ∈ rndBinSeqs.{u}) :
      ZFSet.pair i t ∈ R' ↔ ZFSet.pair i t ∈ R :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨h1W ▸ hi, ht⟩))
  have hc' : PointCountable W (aleph1In W) R' := hc.down subset_rfl rfl fun i hi t ht ↦ hRi hi ht
  have hT' : IsThin W (aleph1In W) R' T := ⟨hT.1, fun i hi t ht ↦ by
    obtain ⟨s, hs, hts, hn⟩ := hT.2 i hi t ht
    exact ⟨s, hs, hts, fun h ↦ hn ((hRi hi (hT.1.2.1 hs)).mp h)⟩⟩
  obtain ⟨α₀, hα₀, h₀⟩ := exists_stage_of_subset hcc hG hZ hZ1 hR' ZFSet.sep_subset
  obtain ⟨α₁, hα₁, h₁⟩ := exists_stage_of_subset hcc hG hB hB1 hT.1.1 hT.1.2.1
  obtain ⟨α, hα, hα', hα''⟩ : ∃ δ ∈ aleph2In M.carrier, α₀ ⊆ δ ∧ α₁ ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα₀).mem_trichotomous (ho.mem hα₁) with h | rfl | h
    · exact ⟨α₁, hα₁, (ho.mem hα₁).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α₀, hα₀, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α₀, hα₀, fun _ h ↦ h, (ho.mem hα₀).isTransitive _ h⟩
  let N := (M.extend _ (ProperIteration.generic_upTo hG hα)).carrier
  have hRN : R' ∈ N := h₀ α hα hα'
  have hTN : T ∈ N := h₁ α hα hα''
  have h1N : aleph1In N = aleph1In W :=
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) _).trans h1W.symm
  have hNW : N ⊆ W := ProperIteration.upTo_subset hG hα
  -- The rows are the same in the intermediate model.
  have he : rowSets N R' = rowSets W R' := by
    refine ZFSet.ext fun a ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨ha, i, hi, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨ha, hs⟩ := mem_nodeSets.mp ha
      exact ZFSet.mem_sep.mpr ⟨mem_nodeSets.mpr ⟨hNW ha, hs⟩, i, h1N ▸ hi, h⟩
    · obtain ⟨ha, i, hi, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨b, hb, h'⟩ := exists_row hRN (h1N.symm ▸ hi)
      exact h'.unique (mem_nodeSets.mp (ZFSet.mem_sep.mp hb).1).2 (mem_nodeSets.mp ha).2 h ▸ hb
  obtain ⟨y, hy, hyp, hn⟩ := hE.exists_point hAll.proper hG hα (rowSets_mem_conds hR' hc' hT')
    (he ▸ pair_mem hTN (rowSets_mem hRN))
  refine ⟨y, hy, hyp, fun i hi hr ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := exists_row hR' hi
  exact hn a ha fun t ht hty ↦ (h t ht).mpr ((hRi hi ht).mpr (hr t ht hty))

end TopologyByExample.Forcing.PartitionPromise
