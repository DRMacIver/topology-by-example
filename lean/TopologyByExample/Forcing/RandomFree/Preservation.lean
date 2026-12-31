/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Large
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Keep
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Preserving an unbounded family by ultrafilter limits

Suppose every sequence of conditions has a cofinal subsequence admitting
a limit along each uniform ultrafilter concentrating on it. A limit is a
condition below which every extension is compatible with almost all the
terms. This suffices for the countable chain condition. Choosing the
ultrafilter after fixing a column of the unbounded family gives preservation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel Filter CanjarIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

/-- Every uniform ultrafilter on the chosen subsequence gives a limit condition. -/
@[expose] def Limits (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ q ∈ V, ZFSet.IsFunc (aleph1In V) Q.P q → ∀ J ∈ V, J ⊆ aleph1In V →
    IsCofinalAleph1In V J → ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧
      ∀ U, IsUniformUltrafilterIn V U → K ∈ U →
        ∃ 𝒰 : Ultrafilter ZFSet.{u}, (∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X) ∧
          ∃ r ∈ Q.P, ∀ t, Q.Le t r → ∀ᶠ ξ in 𝒰, Q.Compat t (apply q ξ)

variable {Q : ForcingPoset V}

/-- A uniform ultrafilter contains each final segment. -/
theorem tail {U γ : ZFSet.{u}} (hu : IsUniformUltrafilterIn V U) (hγ : γ ∈ W) :
    ZFSet.sep (fun ξ ↦ γ ∈ ξ) W ∈ U := by
  have hv := trans aleph1In_mem hγ
  refine (hu.ultra _ (sep_mem' (P := fun ξ ↦ γ ∈ ξ) aleph1In_mem
    (by zfdef)) ZFSet.sep_subset).resolve_right fun h ↦ ?_
  obtain ⟨ξ, hξ, hg⟩ := hu.unbounded _ h γ hγ
  exact (ZFSet.mem_sdiff.mp hξ).2 (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hξ).1, hg⟩)

/-- Two distinct terms of any uncountable sequence are compatible. -/
theorem Limits.hasCCC (hl : Limits V Q) : HasCCC V Q := by
  intro A hA ha
  by_contra h
  obtain ⟨q, hq, hf, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA h
  obtain ⟨K, hk, hs, hc, h⟩ := hl q hq (isFunc_mono hf ha.1) _ aleph1In_mem
    (fun _ h ↦ h) isCofinalAleph1In_aleph1In
  obtain ⟨U, hu, hku⟩ := exists_isUniformUltrafilterIn hc hk hs
  obtain ⟨𝒰, he, r, hr, hh⟩ := h U hu hku
  obtain ⟨ξ, hξ, t, ht, htr, htξ⟩ := ((he _ hku).and (hh r (Q.le_refl _ hr))).exists
  obtain ⟨η, hη, s, hsp, hst, hsη⟩ := ((he _ (tail hu (hs hξ))).and (hh t htr)).exists
  obtain ⟨hη, hξη⟩ := ZFSet.mem_sep.mp hη
  have hξa := apply_mem_codomain hf (hs hξ)
  refine ha.2 _ hξa _ (apply_mem_codomain hf hη) ?_ ⟨s, hsp, hst.trans htξ, hsη⟩
  intro heq
  have hp {ξ} (hξ : ξ ∈ W) := pair_apply_mem (isFunction_of_isFunc hf)
    (show ξ ∈ dom q by rwa [dom_eq_of_isFunc hf])
  have := hi ξ (hs hξ) η hη _ hξa (hp (hs hξ)) (heq ▸ hp hη)
  exact ZFSet.mem_irrefl ξ (this ▸ hξη)

/-- A sequence of conditions witnessing failure of preservation cannot have such limits. -/
theorem Limits.keeps (hl : Limits V Q) {B : ZFSet.{u}} (hb : B ∈ V) (hi : Increasing W B)
    (hu : Unbounded V W B) (hd : Downward B) : Forcing.KeepsFamily V Q B := by
  intro D hD ht
  by_contra! hno
  have hp := Q.P_mem
  have hw := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hc : Definable2 V Q.Compat := (Q.delta0_compat 0 1).toDefinable
  let Bad (ξ p m : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → ∀ r ∈ Q.P,
    ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair r (ZFSet.pair n v) ∈ D →
      ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ¬ Q.Compat r p
  have hd₃ : Definable3 V Bad := by
    unfold Bad
    zfdef [hc]
  have hd₂ : Definable2 V (fun ξ m ↦ ∃ p ∈ Q.P, Bad ξ p m) :=
    DefinablePred.bex' (P := fun p ρ ↦ Bad (ρ 0) p (ρ 1)) (.const hp)
      (hd₃.app (.var 1) (.var 0) (.var 2))
  obtain ⟨m, hm, hjc⟩ := isCofinalAleph1In_aleph1In.exists_fibre hw
    (fun _ h ↦ h) hω isCountableIn_omega hd₂ fun ξ hξ ↦ by
      obtain ⟨p, hp, m, hm, h⟩ := hno ξ hξ
      exact ⟨m, hm, p, hp, h⟩
  let J := ZFSet.sep (fun ξ ↦ ∃ p ∈ Q.P, Bad ξ p m) W
  have hmv := trans hω hm
  have hj : J ∈ V := sep_mem' hw (hd₂.app (.var 0) (.const hmv))
  obtain ⟨q, hq, hf, hbad⟩ := exists_selector_of_definable hw hp
    (P := fun ξ p ↦ ξ ∈ J → Bad ξ p m) (DefinablePred.imp (DefinablePred.mem' (.var 0)
      (.const hj)) (hd₃.app (.var 0) (.var 1) (.const hmv))) fun ξ _ ↦ by
        by_cases hx : ξ ∈ J
        · obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp hx
          exact ⟨p, hp, fun _ ↦ h⟩
        · exact ⟨_, Q.one_mem_P, fun h ↦ (hx h).elim⟩
  obtain ⟨K, hk, hs, hkc, h⟩ := hl q hq hf J hj ZFSet.sep_subset hjc
  have hks : K ⊆ W := fun _ hx ↦ ZFSet.sep_subset (hs hx)
  obtain ⟨n, hn, hmn, U, hU, hkU, hh⟩ := ultra_high hb hi hu hd hk hks hkc hm
  obtain ⟨𝒰, he, r, hr, hlim⟩ := h U hU hkU
  obtain ⟨t, htr, v, hv, htv⟩ := ht r hr n hn
  obtain ⟨ξ, hξ, hcomp⟩ := ((he _ (hh v hv)).and (hlim t htr)).exists
  obtain ⟨hξ, hx, hxv⟩ := ZFSet.mem_sep.mp hξ
  exact hbad ξ hξ (hs hx) n hn hmn t htr.mem_left v hv htv hxv hcomp

end TopologyByExample.Forcing.RandomFree
