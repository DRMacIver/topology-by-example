/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.AddSubsets
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.Preservation.PartialFunctions
public import TopologyByExample.Forcing.Poset.Superset

/-!
# Countable partial functions

The poset of countable partial functions from `κ × ω₁` to `2` is countably closed, and under CH it
has the `ℵ₂`-chain condition. It adds `κ` subsets of `ω₁`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The countably closed forcing poset `Add(ω₁, κ)` of countable partial functions
`κ × ω₁^M ⇀ 2` inside `M`, ordered by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def addOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M :=
  supersetPoset (cntPartialFunsIn_mem (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.zfNat_mem 2)) (empty_mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM
      aleph1In_mem) (TransitiveModel.zfNat_mem 2)) fun _ _ ↦ ZFSet.empty_subset _

theorem mem_addOmega1Poset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (addOmega1Poset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn (TransitiveModel.prod_mem hκM aleph1In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem addOmega1Poset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (addOmega1Poset M κ hκM).Le p q ↔
      p ∈ (addOmega1Poset M κ hκM).P ∧ q ∈ (addOmega1Poset M κ hκM).P ∧ q ⊆ p :=
  supersetPoset_le

/-- Union of two agreeing conditions in `Add(ω₁, κ)` witnesses compatibility. -/
theorem addOmega1Poset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (addOmega1Poset M κ hκM).P) (hp₂ : p₂ ∈ (addOmega1Poset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (addOmega1Poset M κ hκM).Compat p₁ p₂ :=
  compat_of_partial_functions TransitiveModel.omega_mem isCardinalIn_omega subset_rfl
    (mem_addOmega1Poset_P hκM) (addOmega1Poset_le_iff hκM) hp₁ hp₂ hAgree

/-- Under CH the poset `Add(ω₁, κ)` has the `ℵ₂`-chain condition inside `M`. -/
theorem addOmega1Poset_aleph2_cc_of_ch (hCH : CHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasAleph2CC M (addOmega1Poset M κ hκM) :=
  (hasKappaCC_aleph2In_iff _).mp (hasKappaCC_of_partial_functions TransitiveModel.omega_mem
    isCardinalIn_omega subset_rfl hCH (TransitiveModel.zfNat_mem 2) (hasInjectionIn_of_subset
      (TransitiveModel.zfNat_mem 2) ((isOrdinal_omega.isTransitive _
        (zfNat_mem_omega 2)).trans omega_subset_aleph1In))
    (mem_addOmega1Poset_P hκM) (addOmega1Poset_le_iff hκM))

/-- `Add(ω₁, κ)` is countably closed inside `M`. -/
theorem addOmega1Poset_isCountablyClosed {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    IsCountablyClosedIn M (addOmega1Poset M κ hκM) :=
  (isCountablyClosedIn_iff_isSigmaClosed _).mpr ((ClosedBelow.of_partial_functions
    TransitiveModel.omega_mem
    isCardinalIn_omega subset_rfl (mem_addOmega1Poset_P hκM) (addOmega1Poset_le_iff hκM)).sigma
      omega_mem_aleph1In)

/-- Forcing over `M : CTM` with `Add(ω₁, κ)` produces an injection `κ ↪ 𝒫^{M[G]}(ω₁^{M[G]})` in
`M[G]`. -/
theorem addOmega1Poset_adds_kappa_subsets (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G) :
    let MG := (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG (aleph1In MG)) := by
  intro MG
  rw [countablyClosed_aleph1In_eq M _ (addOmega1Poset_isCountablyClosed hκM) hG]
  exact hasInjectionIn_powersetIn_of_small_partial_functions M hκM aleph1In_mem
    TransitiveModel.omega_mem isCardinalIn_omega subset_rfl not_isCountableIn_aleph1In
    (mem_addOmega1Poset_P hκM) (addOmega1Poset_le_iff hκM) hG

end

end

end TopologyByExample.Forcing
