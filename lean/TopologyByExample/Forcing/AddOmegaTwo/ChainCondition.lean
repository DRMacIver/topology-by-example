/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.Poset
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The chain condition of `Add(ω₂, κ)`

If `2^ℵ₁ = ℵ₂` in the ground model, then every antichain of `Add(ω₂, κ)` has size at most `ℵ₂`. The
file also counts the subsets of size at most `ℵ₁` of a set of size `κ`, where `κ^ℵ₁ = κ`; for
example `κ` can be the size of the power set of an uncountable cardinal.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Subsets of size at most ℵ₁, computed in M. -/
def smallSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (SmallIn M) (TransitiveModel.powersetIn M a)

theorem smallSubsetsIn_mem {a : ZFSet.{u}} (ha : a ∈ M) :
    smallSubsetsIn M a ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_smallIn (TransitiveModel.powersetIn_mem ha)

theorem mem_smallSubsetsIn {a x : ZFSet.{u}} (ha : a ∈ M) :
    x ∈ smallSubsetsIn M a ↔ x ∈ M ∧ x ⊆ a ∧ SmallIn M x := by
  unfold smallSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn ha, and_assoc]

/-- If `κ^ℵ₁ = κ`, then a set of size at most `κ` has at most `κ` subsets of size at most `ℵ₁`. -/
theorem hasInjectionIn_smallSubsetsIn {κ X : ZFSet.{u}} (hκM : κ ∈ M) (_ : IsCardinalIn M κ)
    (hWκ : ZFSet.omega ⊆ κ) (hpow : HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ)
    (hX : X ∈ M) (hXκ : HasInjectionIn M X κ) : HasInjectionIn M (smallSubsetsIn M X) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hXM := TransitiveModel.insert_mem hX hX
  have h := fun A hA ↦ (mem_smallSubsetsIn (x := A) hX).mp hA
  exact hasInjectionIn_trans (smallSubsetsIn_mem hX) (TransitiveModel.funsIn_mem h1 hXM) hκM
    (hasInjectionIn_subsets_funsIn (smallSubsetsIn_mem hX) hX h1 (fun A hA ↦ (h A hA).2.1)
      fun A hA ↦ (h A hA).2.2)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hXM) (TransitiveModel.funsIn_mem h1 hκM)
      hκM (hasInjectionIn_funsIn_of_codomain h1 hXM hκM (hasInjectionIn_insert_of_infinite hκM
        (hasInjectionIn_of_subset TransitiveModel.omega_mem hWκ) hX hX hXκ)) hpow)

/-- The power of ℵ₁ is at most ℵ₂, inside the model. -/
abbrev PowerOneLeTwoIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)

theorem powerOneLeTwoIn_of_gch (hGCH : GCHIn M) : PowerOneLeTwoIn M :=
  hGCH _ aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)

/-- A power set of any infinite cardinal at least ℵ₁ absorbs the ℵ₁ power. -/
theorem powerSet_absorbs_aleph1 {δ κ : ZFSet.{u}}
    (hδ : δ ∈ M) (hc : IsCardinalIn M δ) (h1δ : aleph1In M ⊆ δ)
    (hκ : κ ∈ M) (hL : HasInjectionIn M κ (TransitiveModel.powersetIn M δ))
    (hU : HasInjectionIn M (TransitiveModel.powersetIn M δ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem hδ
  have hD := TransitiveModel.prod_mem h1 hδ
  have hProd := hasInjectionIn_prod_of_bounds hδ hc
    (fun _ h ↦ h1δ (omega_subset_alephNatIn 1 h)) h1 hδ
    (hasInjectionIn_of_subset h1 h1δ) (hasInjectionIn_refl hδ)
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hκ)
    (TransitiveModel.funsIn_mem h1 hP) hκ (hasInjectionIn_funsIn_of_codomain h1 hκ hP hL)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hP)
      (TransitiveModel.powersetIn_mem hD) hκ (hasInjectionIn_funsIn_powersetIn h1 hδ)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hD) hP hκ
        (hasInjectionIn_powersetIn_of_hasInjectionIn hD hδ hProd) hU))

/-- If `2^ℵ₁ = ℵ₂` in `M`, then `Add(ω₂, κ)` has the `ℵ₃`-chain condition inside `M`. -/
theorem addOmega2Poset_hasKappaCC_of_power (hpower : PowerOneLeTwoIn M)
    {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasKappaCC M (addOmega2Poset M κ hκM) (cardSuccIn M (aleph2In M)) :=
  hasKappaCC_of_partial_functions aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
    hpower (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    (hasInjectionIn_of_subset (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
      ((isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)).trans (omega_subset_alephNatIn 2)))
    (mem_addOmega2Poset_P hκM) (addOmega2Poset_le_iff hκM)

assert_standard_axioms addOmega2Poset_hasKappaCC_of_power

end TopologyByExample.Forcing
