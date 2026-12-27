/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Bounds for countable powers in extensions

Under the generalized continuum hypothesis the number of countable sequences in an uncountable
cardinal `κ` is at most `κ⁺`. A forcing extension without new countable sequences keeps this bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

/-- In the intermediate models the power bound holds at every uncountable cardinal. -/
def OldBound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn M κ)

/-- In the final model restrict the bound to cardinals above the continuum. -/
def Bound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ¬ HasInjectionIn M κ (TransitiveModel.powersetIn M ZFSet.omega) →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn M κ)

theorem oldBound_of_gch (h : GCHIn M) : OldBound M := by
  intro κ hκ hc hω
  obtain ⟨hr, hs⟩ := isRegularCardinalIn_cardSuccIn hκ hc (hc.1.isTransitive _ hω)
  exact hasInjectionIn_funsIn_of_gch_regular h (cardSuccIn_mem hκ) hr hs hs hκ
    (hasInjectionIn_of_subset hκ
      (hr.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hc.1)))

theorem old_successor_subset (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    cardSuccIn M κ ⊆ cardSuccIn N κ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hκ)
      (isOrdinal_cardSuccIn (hMN hκ)) with h | he | h
  · exact (isOrdinal_cardSuccIn (hMN hκ)).isTransitive _ h
  · exact fun _ hx ↦ he ▸ hx
  exact (not_hasInjectionIn_cardSuccIn (hMN hκ)
    ((hasInjectionIn_of_mem_cardSuccIn hκ h).in_larger_model hMN)).elim

/-- An old bound still counts the old sequences in the extension. -/
theorem oldBound_extension (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (ho : OldBound M.carrier)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hc : IsCardinalIn (M.extend P hG).carrier κ)
    (hω : ZFSet.omega ∈ κ) :
    HasInjectionIn (M.extend P hG).carrier (TransitiveModel.funsIn M.carrier ZFSet.omega κ)
      (cardSuccIn (M.extend P hG).carrier κ) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hc' : IsCardinalIn M.carrier κ :=
    ⟨hc.1, fun α ha hi ↦ hc.2 α ha (hi.in_larger_model hMN)⟩
  exact hasInjectionIn_trans (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ))
    (hMN (cardSuccIn_mem hκ)) (cardSuccIn_mem (hMN hκ))
    ((ho κ hκ hc' hω).in_larger_model hMN)
    (hasInjectionIn_of_subset (hMN (cardSuccIn_mem hκ)) (old_successor_subset hMN hκ))

theorem oldBound_closed (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (ho : OldBound M.carrier) : OldBound (M.extend P hG).carrier := by
  intro κ hκ hcard hω
  have hκM := (isOrdinal_mem_genericExtension_iff hG hcard.1).mp hκ
  have hF := TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine hasInjectionIn_trans hF
    (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM)) (cardSuccIn_mem hκ)
    (hasInjectionIn_of_subset hF ?_) (oldBound_extension M P hG ho hκM hcard hω)
  intro f hf
  exact (TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mpr
    ⟨countablyClosed_no_new_funs_omega M P hc hG hκM _ hf,
      ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκ).mp hf).2⟩

assert_standard_axioms oldBound_of_gch
assert_standard_axioms oldBound_closed

end TopologyByExample.Forcing.Singular
