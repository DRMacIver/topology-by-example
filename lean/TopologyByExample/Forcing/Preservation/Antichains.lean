/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The set of antichains

The antichains of a forcing poset which belong to a model `M` form a set in `M`. Every set of
conditions contains an antichain which is maximal in it. If all antichains have size at most `ν`
and the poset has size at most `κ`, then there are at most `κ ^ ν` antichains; in particular there
are at most `κ` antichains if the poset has the countable chain condition and `κ ^ ω = κ`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set of antichains of `poset` belonging to `M`. -/
def antichainsIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : ZFSet.{u} :=
  ZFSet.sep (fun A => poset.IsAntichain A) (TransitiveModel.powersetIn M poset.P)

theorem mem_antichainsIn {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {A : ZFSet.{u}} :
    A ∈ antichainsIn M poset ↔ A ∈ M ∧ poset.IsAntichain A := by
  unfold antichainsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn poset.P_mem]
  exact ⟨fun ⟨⟨hAM, _⟩, hA⟩ => ⟨hAM, hA⟩, fun ⟨hAM, hA⟩ => ⟨⟨hAM, hA.1⟩, hA⟩⟩

theorem antichainsIn_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M) :
    antichainsIn M poset ∈ M :=
  sep_mem_of_definable (poset.delta0_isAntichain 0).toDefinable (powersetIn_mem poset.P_mem)

/-- Every subset `S ∈ M` of `poset.P` contains a maximal antichain `A ∈ antichainsIn M poset`
(built by transfinite greedy recursion along a well-ordering of `poset.P` inside `M`). -/
theorem exists_max_antichain_in_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {S : ZFSet.{u}} (hSM : S ∈ M) (hSP : S ⊆ poset.P) :
    ∃ A ∈ antichainsIn M poset, A ⊆ S ∧ ∀ p ∈ S, ∃ q ∈ A, poset.Compat p q := by
  have hP := poset.P_mem
  have hle := definable_le poset
  have hne : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  obtain ⟨A, hA, -, hAS, hAa, hAm⟩ := exists_maximal_pairwise hSM hne
    (R := fun p q ↦ ¬ ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q) (by zfdef [hle])
    (fun p q h ⟨r, hr, h1, h2⟩ ↦ h ⟨r, hr, h2, h1⟩) (ZFSet.empty_subset S)
    fun p hp ↦ (ZFSet.notMem_empty p hp).elim
  refine ⟨A, (mem_antichainsIn poset).mpr ⟨hA, hAS.trans hSP, hAa⟩, hAS, fun p hp ↦ ?_⟩
  rcases hAm p hp with h | ⟨q, hq, h⟩
  · exact ⟨p, h, .refl (hSP hp)⟩
  · exact ⟨q, hq, not_not.mp h⟩

/-- If all antichains have size at most `ν`, and the poset has size at most `κ`, then there are at
most `κ ^ ν` antichains. -/
theorem hasInjectionIn_antichainsIn_funsIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ν : ZFSet.{u}} (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hν : ν ∈ M) (P : ForcingPoset M)
    (hP : HasInjectionIn M P.P κ) (h : ∀ A ∈ M, P.IsAntichain A → HasInjectionIn M A ν) :
    HasInjectionIn M (antichainsIn M P) (funsIn M ν κ) := by
  have hi := insert_mem P.P_mem P.P_mem
  have hA {A : ZFSet.{u}} := (mem_antichainsIn P (A := A)).mp
  exact hasInjectionIn_trans (antichainsIn_mem P) (funsIn_mem hν hi) (funsIn_mem hν hκ)
    (hasInjectionIn_subsets_funsIn (antichainsIn_mem P) P.P_mem hν (fun _ h' ↦ (hA h').2.1)
      fun _ h' ↦ h _ (hA h').1 (hA h').2)
    (hasInjectionIn_funsIn_of_codomain hν hi hκ (hasInjectionIn_insert_of_infinite hκ
      (hasInjectionIn_of_subset omega_mem hωκ) P.P_mem P.P_mem hP))

/-- A ccc poset of size at most κ has at most κ antichains when κ^ω = κ. -/
theorem hasInjectionIn_antichains_of_countable_power {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (_ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ)
    (P : ForcingPoset M) (hccc : HasCCC M P) (hP : HasInjectionIn M P.P κ) :
    HasInjectionIn M (antichainsIn M P) κ :=
  hasInjectionIn_trans (antichainsIn_mem P) (funsIn_mem omega_mem hκM) hκM
    (hasInjectionIn_antichainsIn_funsIn hκM hωκ omega_mem P hP hccc) hPow

end TopologyByExample.Forcing
