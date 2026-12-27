/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Iterations of length `ω₂` under `2^ℵ₁ = ℵ₂`

If `2^ℵ₁ = ℵ₂`, then there are only `ℵ₂` functions from `ω₁` to `ω₂`. Hence there are only `ℵ₂`
names for preorders on `ω₁`, and some sequence of length `ω₂` contains each of them cofinally often
(`exists_fsBookkeeping_of_pow1To2`). An extension by a poset of size at most `ℵ₂` with the countable
chain condition again satisfies `2^ℵ₁ = ℵ₂` (`ccc_aleph2_poset_pow1To2_of_pow1To2`).

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `2^{ℵ₁} = ℵ₂` (`𝒫^M(ω₁^M) ↪ ω₂^M`), `funsIn M ω₁^M ω₂^M ↪ ω₂^M`. -/
theorem hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPow1M := powersetIn_mem hω1M
  have hP11M := prod_mem hω1M hω1M
  exact hasInjectionIn_trans (funsIn_mem hω1M aleph2In_mem)
    (funsIn_mem hω1M hPow1M) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hω1M aleph2In_mem hPow1M
      (hasInjectionIn_cardSuccIn_powersetIn hω1M))
    (hasInjectionIn_trans (funsIn_mem hω1M hPow1M)
      (powersetIn_mem hP11M) aleph2In_mem
      (hasInjectionIn_funsIn_powersetIn hω1M hω1M)
      (hasInjectionIn_trans (powersetIn_mem hP11M) hPow1M aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hP11M hω1M
          (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
        hPow1To2))

/-- Under `2^{ℵ₁} = ℵ₂`, `funsIn M ω ω₂^M ↪ ω₂^M`. -/
theorem hasInjectionIn_funsIn_omega_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (funsIn M ZFSet.omega.{u} (aleph2In M)) (aleph2In M) :=
  hasInjectionIn_trans (funsIn_mem omega_mem aleph2In_mem)
    (funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_domain_inj omega_mem aleph1In_mem aleph2In_mem
      (omega_subset_alephNatIn 2 ZFSet.omega_zero)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2)

/-- Under `2^{ℵ₁} = ℵ₂`, `cntSubsetsIn M P ↪ ω₂^M` for any nonempty `P ∈ M` with `P ↪ ω₂^M`. -/
theorem hasInjectionIn_cntSubsets_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M))
    {P p₀ : ZFSet.{u}} (hPM : P ∈ M) (_hp₀ : p₀ ∈ P)
    (hPInj : HasInjectionIn M P (aleph2In M)) :
    HasInjectionIn M (cntSubsetsIn M P) (aleph2In M) :=
  hasInjectionIn_cntSubsets_aleph2 (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2) hPM
    hPInj

/-- Under `2^{ℵ₁} = ℵ₂`, `fsNicePreorders M ↪ ω₂^M`. -/
theorem hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (fsNicePreorders M) (aleph2In M) :=
  hasInjectionIn_fsNicePreorders_aleph2 (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2)

/-- Under `2^{ℵ₁} = ℵ₂`, there exists a Solovay–Tennenbaum bookkeeping function
`book : ω₂^M → fsNicePreorders M` in `M` hitting every `F ∈ fsNicePreorders M` cofinally. -/
theorem exists_fsBookkeeping_of_pow1To2
    (hPow1To2 : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F :=
  exists_fsBookkeeping (hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2 hPow1To2)

/-- Let `2^ℵ₁ = ℵ₂` in the countable transitive model `M`. In an extension of `M` by a poset of size
at most `ℵ₂` with the countable chain condition the sets `𝒫(ω)` and `𝒫(ω₁)` have size at most
`ℵ₂`. -/
theorem ccc_aleph2_poset_pow1To2_of_pow1To2 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset)
    (hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    (hPow1To2 : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (powersetIn MG ZFSet.omega) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) := by
  intro MG
  have hs : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hA : HasInjectionIn M.carrier (antichainsIn M.carrier poset) (aleph2In M.carrier) :=
    hasInjectionIn_trans (antichainsIn_mem poset) (cntSubsetsIn_mem poset.P_mem) aleph2In_mem
      (hasInjectionIn_of_subset (antichainsIn_mem poset) fun A hA ↦
        let ⟨hAM, hAa⟩ := (mem_antichainsIn poset).mp hA
        (mem_cntSubsetsIn poset.P_mem).mpr ⟨hAM, hAa.1, hccc A hAM hAa⟩)
      (hasInjectionIn_cntSubsets_aleph2_of_pow1To2 hPow1To2 poset.P_mem poset.one_mem_P hPInj)
  have key {a : ZFSet.{u}} (ha : a ∈ M.carrier) (hf : HasInjectionIn M.carrier
      (funsIn M.carrier a (aleph2In M.carrier)) (aleph2In M.carrier)) :
      HasInjectionIn MG (powersetIn MG a) (aleph2In MG) := by
    have hF := funsIn_mem ha (antichainsIn_mem poset)
    obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hF (funsIn_mem ha aleph2In_mem) aleph2In_mem
      (hasInjectionIn_funsIn_of_codomain ha (antichainsIn_mem poset) aleph2In_mem hA) hf
    exact hasInjectionIn_trans (powersetIn_mem (hs ha)) (hs hF) aleph2In_mem
      (ccc_powersetIn_injects_funsIn_antichains M poset hG ha)
      ⟨f, hs hf, ccc_aleph2In_eq M poset hccc hG ▸ hfi⟩
  exact ⟨key omega_mem (hasInjectionIn_funsIn_omega_aleph2_of_pow1To2 hPow1To2),
    ccc_aleph1In_eq M poset hccc hG ▸
      key aleph1In_mem (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2)⟩

end TopologyByExample.Forcing
