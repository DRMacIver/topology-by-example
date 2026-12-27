/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Transfer
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Square.Closure

/-!
# A model of 𝔱 = 𝔠 = 2^ℵ₂ = ℵ₃

The filter principle for the Cohen order gives `𝔠 > ℵ₂`, and for the Mathias–Prikry order it gives
pseudointersections, so that `𝔱 = 𝔠`.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Tall

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A directed set on a Cohen order can be required to disagree with any ℵ₂ given reals. -/
theorem Meet.continuum (h : Meet N) : ContinuumGtAleph2In N := by
  intro hsmall
  have hW : aleph2In N ∈ N := aleph2In_mem
  have hw := omega_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In N := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hz := empty_mem N
  have h₀ := trans hw (zfNat_mem_omega 0)
  have h₁ := trans hw (zfNat_mem_omega 1)
  let Q := cohenPoset N (aleph2In N) hW
  let D (a p : ZFSet.{u}) := ∃ n ∈ ZFSet.omega,
    (n ∈ a ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat 0) ∈ p) ∨
    (n ∉ a ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p)
  have hd : Definable2 N D := by zfdef
  obtain ⟨H, hH, hs, hdir, hmeet⟩ := h Q (cohenPoset_hasCCC hW)
    (hasInjectionIn_cohenPoset_card hW isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    _ (powersetIn_mem hw) hsmall D hd fun a _ p hp ↦ by
      obtain ⟨hpm, hps, hpf, hpd⟩ := (mem_cohenPoset_P hW).mp hp
      obtain ⟨k, hk, -⟩ := exists_nat_notMem_pair_dom hpd ∅ ∅
      let n := zfNat.{u} k
      let v := ZFSet.pair ∅ n
      have hn : n ∈ ZFSet.omega := zfNat_mem_omega k
      have hu := pair_mem hz (trans hw hn)
      have add (b : ZFSet.{u}) (hb : b ∈ zfNat 2) : insert (ZFSet.pair v b) p ∈ Q.P := by
        have hbN := trans (trans hw (zfNat_mem_omega 2)) hb
        refine (mem_cohenPoset_P hW).mpr ⟨insert_mem (pair_mem hu hbN) hpm,
          fun z h ↦ ?_, isFunction_insert_pair hpf hk, ?_⟩
        · rcases ZFSet.mem_insert_iff.mp h with rfl | h
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0, hn⟩, hb⟩
          exact hps h
        · rw [dom_insert_pair]
          exact isFiniteIn_insert hu (dom_mem hpm) hpd
      by_cases han : n ∈ a
      · have hq := add _ zfNat_zero_mem_two
        exact ⟨_, hq, ⟨n, hn, Or.inl ⟨han, ZFSet.mem_insert _ _⟩⟩,
          (cohenPoset_le_iff hW).mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩⟩
      have hq := add _ zfNat_one_mem_two
      exact ⟨_, hq, ⟨n, hn, Or.inr ⟨han, ZFSet.mem_insert _ _⟩⟩,
        (cohenPoset_le_iff hW).mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩⟩
  let X := ZFSet.sep (fun n ↦ ∃ p ∈ H, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p) ZFSet.omega
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) hw
  obtain ⟨p, hp, n, hn, hh⟩ := hmeet X ((mem_powersetIn hw).mpr ⟨hX, ZFSet.sep_subset⟩)
  rcases hh with ⟨hnX, h₀⟩ | ⟨hnX, h₁⟩
  · obtain ⟨-, q, hq, h₁⟩ := ZFSet.mem_sep.mp hnX
    obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
    exact zfNat_zero_ne_zfNat_one (((mem_cohenPoset_P hW).mp (hs hr)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hW).mp hrp).2.2 h₀) (((cohenPoset_le_iff hW).mp hrq).2.2 h₁))
  exact hnX (ZFSet.mem_sep.mpr ⟨hn, p, hp, h₁⟩)

/-- Families of the size of `W` with the strong finite intersection property have infinite
pseudointersections. -/
theorem MeetFor.pseudo {W : ZFSet.{u}} (h : MeetFor N W (IsSigmaCentredIn N))
    (hW : W ∈ N) (hc : IsCardinalIn N W) (hw2 : ZFSet.omega ⊆ W)
    {𝓕 : ZFSet.{u}} (hf : 𝓕 ∈ N) (hfi : HasInjectionIn N 𝓕 W) (hsf : HasSFIPIn N 𝓕) :
    ∃ X ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega X ∧ ∀ a ∈ 𝓕, AlmostSubset X a :=
  exists_pseudointersection_of_sigmaCentred hW hc hw2 (fun _ ↦ h.hasFiltersFor) hf hfi hsf

/-- A tower of length ω₁ would have a pseudointersection. -/
theorem MeetFor.not_tower (h : MeetFor N (aleph1In N) (IsSigmaCentredIn N)) :
    ¬ TowerNumberEqAleph1In N :=
  MartinAxiomAleph1SigmaCentredIn.not_towerNumberEqAleph1In fun _ ↦ h.hasFiltersFor

assert_standard_axioms MeetFor.not_tower

/-- With the upper bound on the continuum this gives the tower number. -/
theorem Meet.tower (h : Meet N)
    (hp : HasInjectionIn N (powersetIn N (aleph2In N)) (aleph3In N)) :
    TowerNumberEqContinuumIn N := by
  apply pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
  intro κ hκ _ hlt 𝓕 hf hi hsf
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  have hw := omega_mem (M := N)
  have hc := hasInjectionIn_trans (powersetIn_mem hw) (powersetIn_mem h₂) h₃
    (hasInjectionIn_powersetIn_of_hasInjectionIn hw h₂
      (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 2))) hp
  have hsmall : HasInjectionIn N κ (aleph2In N) := by
    by_contra hn
    exact hlt (hasInjectionIn_trans (powersetIn_mem hw) h₃ hκ hc
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hκ h₂ hn))
  have hsc : MeetFor N (aleph2In N) (IsSigmaCentredIn N) :=
    fun Q hQ ↦ h Q (isSigmaCentredIn_implies_hasCCC Q hQ)
  exact hsc.pseudo h₂ isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hf
    (hasInjectionIn_trans hf hκ h₂ hi hsmall) hsf

end Tall

end TopologyByExample.Forcing
