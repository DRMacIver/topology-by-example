/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CHStages
public import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.SmallFamilies

/-!
# The continuum after a countable-support iteration over CH

An `ω₂`-length countable-support iteration of proper forcings which satisfies the hypotheses of
Shelah's chain condition theorem gives `𝔠 ≤ ℵ₂` over any ground model of CH. No bound is
needed on `2^ℵ₁`, so the poset itself may have more than `ℵ₂` conditions.

Every real is read from countably many antichains, each of size at most `ℵ₁`. So it is read
from conditions supported below some `α < ω₂`, and lies in the extension at stage `α`. That
extension satisfies CH. In the final extension, the reals read below `α` form a
definable family of sets indexed by `α`, and each member of the family has size at most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- `x` is read, using `g`, from a sequence of sets of conditions with domains inside `α`. -/
private def ReadBelow (S C g α x : ZFSet.{u}) : Prop :=
  ∃ F ∈ S, (∀ n ∈ ZFSet.omega, ∀ A ∈ C, ZFSet.pair n A ∈ F → ∀ p ∈ A, ∀ γ ∈ dom p, γ ∈ α) ∧
    ∀ n ∈ ZFSet.omega, (n ∈ x → ∃ A ∈ C, ZFSet.pair n A ∈ F ∧ ∃ p ∈ A, p ∈ g) ∧
      ((∃ A ∈ C, ZFSet.pair n A ∈ F ∧ ∃ p ∈ A, p ∈ g) → n ∈ x)

private theorem pureDelta0_readBelow (x α w S C g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ F ∈ ρ S, (∀ n ∈ ρ w, ∀ A ∈ ρ C,
        ZFSet.pair n A ∈ F → ∀ p ∈ A, ∀ γ ∈ dom p, γ ∈ ρ α) ∧
      ∀ n ∈ ρ w, (n ∈ ρ x → ∃ A ∈ ρ C, ZFSet.pair n A ∈ F ∧ ∃ p ∈ A, p ∈ ρ g) ∧
        ((∃ A ∈ ρ C, ZFSet.pair n A ∈ F ∧ ∃ p ∈ A, p ∈ ρ g) → n ∈ ρ x)) := by
  have hr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ A ∈ ρ (C + 2), ZFSet.pair (ρ 0) A ∈ ρ 1 ∧
      ∃ p ∈ A, p ∈ ρ (g + 2)) :=
    .bex (C + 2) ((PureDelta0.pair_mem 1 0 2).and (.bex 0 (PureDelta0.mem 0 (g + 4))))
  exact .bex S ((PureDelta0.ball (w + 1) (.ball (C + 2) ((PureDelta0.pair_mem 1 0 2).imp
      (.ball 0 (.ball_dom 0 (PureDelta0.mem 0 (α + 5))))))).and
    (.ball (w + 1) (((PureDelta0.mem 0 (x + 2)).imp hr).and
      (hr.imp (PureDelta0.mem 0 (x + 2))))))

variable {M : CTM.{u}}

/-- A set of at most `ℵ₁` conditions in a countable-support iteration of length `ω₂` has all its
supports inside one ordinal below `ω₂`. -/
theorem csIter_exists_stage_containing (spec : CSIterSpec M (aleph2In M.carrier))
    {C : ZFSet.{u}} (hC : C ∈ M.carrier)
    (hs : C ⊆ (csIterPoset M spec (ZFSet.mem_insert _ _)).P)
    (hc : HasInjectionIn M.carrier C (aleph1In M.carrier)) :
    ∃ α ∈ aleph2In M.carrier, C ⊆ csIterP M spec α := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := powersetIn_mem h2
  have hp {p} (h : p ∈ C) := (mem_csIterP spec (ZFSet.mem_insert _ _)).mp (hs h)
  have hd {p} (h : p ∈ C) : dom p ∈ powersetIn M.carrier (aleph2In M.carrier) :=
    (mem_powersetIn h2).mpr ⟨dom_mem (hp h).1, (hp h).2.2.1⟩
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable
    (P := fun p d ↦ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d) hC hP
    ((((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))).toDefinable2 [] (by simp)).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ])
    fun p h ↦ ⟨dom p, hd h, fun _ h ↦ h, fun _ h ↦ h⟩
  have hap {p} (h : p ∈ C) : apply D p = dom p :=
    ZFSet.ext fun γ ↦ ⟨(hDs p h).1 γ, (hDs p h).2 γ⟩
  have hran {γ p} (h : p ∈ C) (hγ : γ ∈ dom p) : γ ∈ ZFSet.sUnion (ran D) :=
    ZFSet.mem_sUnion.mpr ⟨apply D p, mem_ran.mpr ⟨p, pair_apply_mem (isFunction_of_isFunc hDf)
      ((dom_eq_of_isFunc hDf).symm ▸ h)⟩, (hap h).symm ▸ hγ⟩
  have hsub : ZFSet.sUnion (ran D) ⊆ aleph2In M.carrier := fun γ hγ ↦ by
    obtain ⟨d, hdr, hγ⟩ := ZFSet.mem_sUnion.mp hγ
    obtain ⟨p, hpd⟩ := mem_ran.mp hdr
    exact ((mem_powersetIn h2).mp (ZFSet.pair_mem_prod.mp (hDf.1 hpd)).2).2 hγ
  obtain ⟨α, hα, hb⟩ := exists_bound_lt_of_regular h2
    (isRegularCardinalIn_cardSuccIn h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hw isOrdinal_omega)) (sUnion_mem (ran_mem hD)) hsub
    ⟨_, aleph1In_mem_aleph2In, hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hC hc hD (isFunction_of_isFunc hDf) (dom_eq_of_isFunc hDf)
      fun p h ↦ by
        rw [hap h]
        exact hasInjectionIn_trans (dom_mem (hp h).1) hw h1 (hp h).2.2.2.1
          (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))⟩
  refine ⟨α, hα, fun p h ↦ ?_⟩
  have he : restrict p α = p := by
    ext z
    rw [mem_restrict]
    exact ⟨And.left, fun hz ↦ let ⟨γ, v, e⟩ := (hp h).2.1.1 z hz
      ⟨hz, γ, hb γ (hran h (mem_dom.mpr ⟨v, e ▸ hz⟩)), v, e⟩⟩
  exact he ▸ csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hα) (trans h2 hα) h2 (hs h)

section CHStages

variable {spec : CSIterSpec M (aleph2In M.carrier)} (h : ProperIteration.CHStages spec)
  {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include h

/-- The iteration preserves alephs. -/
theorem ProperIteration.CHStages.alephNatIn_eq (n : ℕ) :
    alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n :=
  proper_and_aleph2CC_preserves_alephNat M _ (csIter_isProper spec h.proper) h.aleph2CC hG n

/-- The iteration gives `𝔠 ≤ ℵ₂`. -/
theorem ProperIteration.CHStages.continuum_le :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph2In (M.extend _ hG).carrier) := by
  let P := csIterPoset M spec (ZFSet.mem_insert _ _)
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have e1 : aleph1In N = aleph1In M.carrier := h.alephNatIn_eq hG 1
  have e2 : aleph2In N = aleph2In M.carrier := h.alephNatIn_eq hG 2
  have hcc : HasAleph2CC M.carrier P := h.aleph2CC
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
      (h.isProper_stage hα') hk).trans
      e1.symm
    obtain ⟨e, hem, hei⟩ := h.ch hα hk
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

end CHStages

section StageIso

variable (spec : CSIterSpec M (aleph2In M.carrier)) (hCH : CHIn M.carrier)
  (hp : CSIterAllProper M spec) (hi : CSIterStageIsoFixed M spec) {G : Set ZFSet.{u}}
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hCH hp hi

/-- Alephs are preserved by a proper countable-support iteration of length `ω₂` over CH. -/
theorem csIter_alephNatIn_eq (n : ℕ) :
    alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n :=
  (csIter_chStages spec hCH hp hi).alephNatIn_eq hG n

/-- A proper countable-support iteration of length `ω₂` over CH gives `𝔠 ≤ ℵ₂`. -/
theorem csIter_continuum_le :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph2In (M.extend _ hG).carrier) :=
  (csIter_chStages spec hCH hp hi).continuum_le hG

end StageIso

end TopologyByExample.Forcing
