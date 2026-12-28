/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Preservation.Antichains

/-!
# Cardinals equal to their countable power

Under the continuum hypothesis every cardinal `ℵ_n` with `n ≥ 1` equals its countable power, and a
set of size at most `ℵ_n` has at most `ℵ_n` countable subsets.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH` there are at most `ℵ₁` functions from `ω` to `ω`. -/
theorem hasInjectionIn_funsIn_omega_omega_of_ch (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega ZFSet.omega) (aleph1In M) :=
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hωω := prod_mem hω hω
  hasInjectionIn_trans (funsIn_mem hω hω) (powersetIn_mem hωω) aleph1In_mem
    (hasInjectionIn_funsIn_powersetIn_prod hω hω)
    (hasInjectionIn_trans (powersetIn_mem hωω) (powersetIn_mem hω) aleph1In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn hωω hω hasInjectionIn_omega_prod_omega) hCH)

/-- Under `CH` there are at most `ℵ₁` functions from `ω` to `ω₁`. -/
theorem hasInjectionIn_funsIn_omega_aleph1_of_ch (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) (aleph1In M) :=
  hasInjectionIn_funsIn_cardSuccIn omega_mem isCardinalIn_omega (fun _ h ↦ h) omega_mem_aleph1In
    (hasInjectionIn_funsIn_omega_omega_of_ch hCH)

/-- Under CH, every positive finite-index aleph is closed under countable powers. -/
theorem hasInjectionIn_funsIn_omega_alephNat_of_ch (hCH : CHIn M) (n : ℕ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (alephNatIn M (n + 1)))
      (alephNatIn M (n + 1)) := by
  induction n with
  | zero => exact hasInjectionIn_funsIn_omega_aleph1_of_ch hCH
  | succ n ih =>
    have hn := alephNatIn_mem (M := M) (n + 1)
    exact hasInjectionIn_funsIn_cardSuccIn hn (isCardinalIn_alephNatIn (n + 1))
      (omega_subset_alephNatIn (n + 1)) (isRegularCardinalIn_alephNatIn (n + 1)).2
      (hasInjectionIn_trans (funsIn_mem omega_mem hn) hn (cardSuccIn_mem hn) ih
        (hasInjectionIn_self_cardSuccIn hn))

/-- Under CH there are at most `ℵ₂` functions from `ω` to `ω₂`. -/
theorem hasInjectionIn_funsIn_omega_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)) (aleph2In M) :=
  hasInjectionIn_funsIn_omega_alephNat_of_ch hCH 1

/-- Under `CH`, if `|U|^M ≤ ℵ₁^M` then `|funsIn M ω U|^M ≤ ℵ₁^M`. -/
theorem hasInjectionIn_funsIn_omega_of_inj_aleph1 (hCH : CHIn M) {U : ZFSet.{u}} (hUM : U ∈ M)
    (hUInj : HasInjectionIn M U (aleph1In M)) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} U) (aleph1In M) :=
  hasInjectionIn_trans (funsIn_mem omega_mem hUM) (funsIn_mem omega_mem aleph1In_mem) aleph1In_mem
    (hasInjectionIn_funsIn_of_codomain omega_mem hUM aleph1In_mem hUInj)
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)

section CountableSubsets

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y : ZFSet.{u}}

/-- Product of two sets bounded by the same infinite cardinal. -/
theorem size_product (n : ℕ) (hX : X ∈ V) (hY : Y ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V n)) (hy : HasInjectionIn V Y (alephNatIn V n)) :
    HasInjectionIn V (ZFSet.prod X Y) (alephNatIn V n) :=
  hasInjectionIn_prod_of_bounds (alephNatIn_mem n) (isCardinalIn_alephNatIn n)
    (omega_subset_alephNatIn n) hX hY hx hy

/-- The same cardinal bound holds for countable subsets under CH. -/
theorem size_countable_subsets (n : ℕ) (hCH : CHIn V) (hX : X ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V (n + 1))) :
    HasInjectionIn V (cntSubsetsIn V X) (alephNatIn V (n + 1)) :=
  hasInjectionIn_cntSubsetsIn (alephNatIn_mem (n + 1)) (omega_subset_alephNatIn (n + 1))
    (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n) hX hx

/-- Under CH, a set of size at most `ℵ₁` has at most `ℵ₁` countable subsets. -/
theorem oca_ch_cntSubsets_inj (hCH : CHIn V) (hX : X ∈ V) (hx : HasInjectionIn V X (aleph1In V)) :
    HasInjectionIn V (cntSubsetsIn V X) (aleph1In V) := size_countable_subsets 0 hCH hX hx

/-- Under CH, there are at most `ℵ₁` countable subsets of `ω₁`. -/
theorem oca_ch_cntSubsets_aleph1_inj (hCH : CHIn V) :
    HasInjectionIn V (cntSubsetsIn V (aleph1In V)) (aleph1In V) :=
  oca_ch_cntSubsets_inj hCH aleph1In_mem (hasInjectionIn_refl aleph1In_mem)

end CountableSubsets

end TopologyByExample.Forcing
