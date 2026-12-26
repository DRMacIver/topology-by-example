/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.CH
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.SmallFamilies
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Cardinal preservation for iterations with common labels

Adapted from the proof in `Forcing.ProperIteration.Stages`, written by Claude
under the direction of David R. MacIver. We only assume the isomorphism
condition for pairs fixing their common ground labels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {A : ZFSet.{u}}

variable (hAll : AllPicOn spec A) (hCH : CHIn M.carrier)

include hAll hCH

/-- The `ℵ₂`-chain condition in terms of antichains of size at most `ℵ₁`. -/
theorem AllPicOn.aleph2CC : HasAleph2CC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) :=
  (hasKappaCC_aleph2In_iff _).mp (csIter_hasAleph2CC_on spec hCH hAll)

variable (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

/-- The iteration preserves alephs. -/
theorem AllPicOn.alephNatIn_eq (n : ℕ) :
    alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n :=
  proper_and_aleph2CC_preserves_alephNat M _ (hAll.isProper_stage (ZFSet.mem_insert _ _))
    (hAll.aleph2CC hCH) hG n

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then this holds in the last model. -/
theorem AllPicOn.not_powerset_aleph1_le (h : ¬ HasInjectionIn M.carrier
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
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hCH hG 1
  have e3 : alephNatIn N 3 = alephNatIn M.carrier 3 := hAll.alephNatIn_eq hCH hG 3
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
theorem AllPicOn.not_chIn (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
      AddsRealAt spec β) : ¬ CHIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  rintro ⟨e, he, hei⟩
  replace he : e ∈ N := he
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hCH hG 1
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
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset (hAll.aleph2CC hCH) hG ha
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

end TopologyByExample.Forcing.ProperIteration
