/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Making the continuum `ℵ_n`

Adding `ℵ_(n+1)` Cohen reals to a model of the continuum hypothesis gives an extension with
`𝔠 = ℵ_(n+1)`. The cases of `ℵ₂` and `ℵ₇` are stated separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Over CH, adding ℵ_(n+1) Cohen reals makes the continuum exactly ℵ_(n+1). -/
theorem cohenPoset_alephNat_continuumEqAlephNat_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    (n : ℕ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) hG).carrier
    HasInjectionIn N (alephNatIn N (n + 1)) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N (n + 1)) := by
  have hκM := alephNatIn_mem (M := M.carrier) (n + 1)
  have hκ := isCardinalIn_alephNatIn (M := M.carrier) (n + 1)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) (n + 1)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 1)) hκM
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκM
  have hPow := hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n
  have hAnt := hasInjectionIn_antichains_of_countable_power hκM hκ hωκ hPow P hccc
    (hasInjectionIn_cohenPoset_card hκM hκ hωκ)
  have hNames := TransitiveModel.funsIn_mem hW (antichainsIn_mem P)
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_trans hNames (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW (antichainsIn_mem P) hκM hAnt) hPow
  have hUpper := ccc_powersetIn_injects_funsIn_antichains M P hG hW
  have hLower := cohenPoset_hasInjectionIn_powersetIn_omega M hκM hG
  have hEq := ccc_alephNatIn_eq M P hccc hG (n + 1)
  dsimp only
  rw [hEq]
  exact ⟨hLower, hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    (subset_genericExtension P hG.one_mem hNames) (subset_genericExtension P hG.one_mem hκM)
    hUpper ⟨f, subset_genericExtension P hG.one_mem hfM, hfInj⟩⟩

/-- Over CH, adding `ℵ₂` Cohen reals makes the continuum `ℵ₂`. -/
theorem cohenPoset_aleph2_continuumEqAleph2_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ContinuumEqAleph2In
      (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier :=
  cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH 1 hG

/-- The ℵ₇ case used for the large power of the continuum. -/
theorem cohenPoset_aleph7_continuumEqAleph7_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier 7)
      (alephNatIn_mem 7)) hG).carrier
    HasInjectionIn N (alephNatIn N 7) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N 7) :=
  cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH 6 hG

assert_standard_axioms cohenPoset_aleph7_continuumEqAleph7_of_ch

end TopologyByExample.Forcing
