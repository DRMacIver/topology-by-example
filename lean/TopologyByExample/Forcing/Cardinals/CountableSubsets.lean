/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable subsets inside a model

The set of countable subsets of a set in the model. If `X` has size at most `κ`, then it has at most
`κ ^ ω` countable subsets.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- The set of countable subsets of `P` in `M`. -/
def cntSubsetsIn (M : Set ZFSet.{u}) [TransitiveZF M] (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A => IsCountableIn M A) (TransitiveModel.powersetIn M P)

theorem mem_cntSubsetsIn {P A : ZFSet.{u}} (hPM : P ∈ M) :
    A ∈ cntSubsetsIn M P ↔ A ∈ M ∧ A ⊆ P ∧ IsCountableIn M A := by
  unfold cntSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hPM]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem cntSubsetsIn_mem {P : ZFSet.{u}} (hPM : P ∈ M) : cntSubsetsIn M P ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isCountableIn (TransitiveModel.powersetIn_mem hPM)

end

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every nonempty countable `S ∈ M` with `S ⊆ B` is the range of some `f ∈ funsIn M ω B`. -/
theorem exists_funsIn_ran_eq_of_isCountableIn {S B : ZFSet.{u}}
    (hSM : S ∈ M) (hBM : B ∈ M) (hSB : S ⊆ B) (hCnt : IsCountableIn M S)
    {s₀ : ZFSet.{u}} (hs₀ : s₀ ∈ S) :
    ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega.{u} B, ran g = S := by
  obtain ⟨g, hg, hgn, hs⟩ := hasSurjectionIn_of_hasInjectionIn hSM omega_mem hs₀ hCnt
  refine ⟨g, (mem_funsIn omega_mem hBM).mpr ⟨hg, isFunc_mono hgn hSB⟩, ZFSet.ext fun y ↦
    mem_ran.trans ⟨fun ⟨x, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hgn.1 h)).2, fun hy ↦ ?_⟩⟩
  exact (hs y hy).imp fun _ h ↦ h.2

/-- There are at most `κ ^ ω` countable subsets of a set of size at most `κ`. -/
theorem hasInjectionIn_cntSubsetsIn_funsIn {κ : ZFSet.{u}} (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ)
    {P : ZFSet.{u}} (hP : P ∈ M) (hPκ : HasInjectionIn M P κ) :
    HasInjectionIn M (cntSubsetsIn M P) (funsIn M ZFSet.omega κ) :=
  have hi := insert_mem hP hP
  hasInjectionIn_trans (cntSubsetsIn_mem hP) (funsIn_mem omega_mem hi) (funsIn_mem omega_mem hκ)
    (hasInjectionIn_subsets_funsIn (cntSubsetsIn_mem hP) hP omega_mem
      (fun _ h ↦ ((mem_cntSubsetsIn hP).mp h).2.1) fun _ h ↦ ((mem_cntSubsetsIn hP).mp h).2.2)
    (hasInjectionIn_funsIn_of_codomain omega_mem hi hκ (hasInjectionIn_insert_of_infinite hκ
      (hasInjectionIn_of_subset omega_mem hωκ) hP hP hPκ))

/-- There are at most `κ` countable subsets of a set of size at most `κ` if `κ ^ ω = κ`. -/
theorem hasInjectionIn_cntSubsetsIn {κ : ZFSet.{u}} (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ)
    (hκω : HasInjectionIn M (funsIn M ZFSet.omega κ) κ) {P : ZFSet.{u}} (hP : P ∈ M)
    (hPκ : HasInjectionIn M P κ) : HasInjectionIn M (cntSubsetsIn M P) κ :=
  hasInjectionIn_trans (cntSubsetsIn_mem hP) (funsIn_mem omega_mem hκ) hκ
    (hasInjectionIn_cntSubsetsIn_funsIn hκ hωκ hP hPκ) hκω

end TopologyByExample.Forcing
