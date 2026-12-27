/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Preservation.AddSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cohen forcing adds many reals

After forcing with `Add(ω, κ)` there is an injection of `κ` into the power set of `ω` in the
extension.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For distinct `α ≠ β ∈ κ`, the set of Cohen conditions distinguishing the `α`-th and `β`-th
Cohen reals is in `M` and dense in `cohenPoset M κ hκM`. -/
theorem cohenPoset_dense_diff {κ α β : ZFSet.{u}} (hκM : κ ∈ M)
    (hα : α ∈ κ) (hβ : β ∈ κ) (hne : α ≠ β) :
    let D := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) (cohenPoset M κ hκM).P
    D ∈ M ∧ (cohenPoset M κ hκM).IsDense D := by
  have hαM := TransitiveModel.trans hκM hα
  have hβM := TransitiveModel.trans hκM hβ
  have h0 := TransitiveModel.zfNat_mem (M := M) 0
  have h1 := TransitiveModel.zfNat_mem (M := M) 1
  refine ⟨TransitiveModel.sep_mem_of_definable (by zfdef) (cohenPoset M κ hκM).P_mem,
    fun p hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_notMem_pair_dom ((mem_cohenPoset_P hκM).mp hp).2.2.2 α β
  obtain ⟨q, hq, h⟩ := exists_split_of_insert (cohenPoset_le_iff hκM)
    (fun _ hp _ hx hxp _ hb ↦ insert_mem_cohenPoset hκM hp hx hxp hb)
    ⟨_, zfNat_mem_omega n, hn⟩ hp hα hβ hne
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, h⟩, hq⟩

/-- Forcing with `Add(ω, κ)` over a CTM `M` produces an injection `κ ↪ 𝒫^{M[G]}(ω)` in `M[G]`. -/
theorem cohenPoset_hasInjectionIn_powersetIn_omega (M : CTM.{u})
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega) :=
  hasInjectionIn_powersetIn_of_partial_functions M hκM TransitiveModel.omega_mem
    (fun _ hp ↦ ((mem_cohenPoset_P hκM).mp hp).2.2.1) (cohenPoset_le_iff hκM)
    (fun _ hp _ hx hxp _ hb ↦ insert_mem_cohenPoset hκM hp hx hxp hb) (fun _ hp ξ _ ξ' _ ↦
      let ⟨n, hn⟩ := exists_nat_notMem_pair_dom ((mem_cohenPoset_P hκM).mp hp).2.2.2 ξ ξ'
      ⟨_, zfNat_mem_omega n, hn⟩) hG

end TopologyByExample.Forcing
