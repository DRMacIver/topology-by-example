/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Preservation.Cardinals
import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Power sets after adding subsets of `ω₁`

Under the generalized continuum hypothesis, and for a regular cardinal `κ` greater than `ℵ₁`, the
poset `Add(ω₁, κ)` has size at most `κ`, and in the extension every ordinal of the ground model
below `κ` has at most `κ` subsets. After forcing with `Add(ω₁, ℵ₃)` we have `2 ^ ℵ₂ ≤ ℵ₅`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The graph of a condition of Add(ω₁, κ) is countable. Under GCH this
bounds the number of conditions by κ when κ is regular uncountable. -/
theorem hasInjectionIn_addOmega1Poset_of_gch_regular (hGCH : GCHIn M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hReg : IsRegularCardinalIn M κ) (hωκ : ZFSet.omega ∈ κ)
    (h₁κ : aleph1In M ⊆ κ) :
    HasInjectionIn M (addOmega1Poset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h₂W : zfNat.{u} 2 ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  have hWκ : ZFSet.omega ⊆ κ := hReg.1.1.isTransitive _ hωκ
  have hD := TransitiveModel.prod_mem hκM h1
  have hA := TransitiveModel.prod_mem hD h2
  have hDκ := hasInjectionIn_prod_of_bounds hκM hReg.1 hWκ hκM h1 (hasInjectionIn_refl hκM)
    (hasInjectionIn_of_subset h1 h₁κ)
  have hAκ := hasInjectionIn_prod_of_bounds hκM hReg.1 hWκ hD h2 hDκ
    (hasInjectionIn_of_subset h2 fun _ h ↦ hWκ (h₂W h))
  have hP := (addOmega1Poset M κ hκM).P_mem
  refine hasInjectionIn_trans hP (cntSubsetsIn_mem hA) hκM
    (hasInjectionIn_of_subset hP fun p hp ↦ ?_)
    (hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH hκM hReg hωκ hA hAκ)
  obtain ⟨hpM, hsub, _, hdom⟩ := (mem_addOmega1Poset_P hκM).mp hp
  refine (mem_cntSubsetsIn hA).mpr ⟨hpM, hsub,
    isCountableIn_of_subset hpM (TransitiveModel.prod_mem (dom_mem hpM) h2) ?_
      (isCountableIn_prod (dom_mem hpM) h2 hdom (hasInjectionIn_of_subset h2 h₂W))⟩
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩

/-- Under GCH an ℵ₂-cc poset of size at most a regular cardinal κ greater
than ℵ₁ has at most κ antichains. -/
theorem hasInjectionIn_antichains_of_aleph2CC (hGCH : GCHIn M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hReg : IsRegularCardinalIn M κ) (hωκ : ZFSet.omega ∈ κ)
    (h₁κ : aleph1In M ∈ κ) (P : ForcingPoset M) (hcc : HasAleph2CC M P)
    (hP : HasInjectionIn M P.P κ) : HasInjectionIn M (antichainsIn M P) κ :=
  hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.funsIn_mem aleph1In_mem hκM) hκM
    (hasInjectionIn_antichainsIn_funsIn hκM (hReg.1.1.isTransitive _ hωκ) aleph1In_mem P hP hcc)
    (hasInjectionIn_funsIn_of_gch_regular hGCH hκM hReg hωκ h₁κ hκM (hasInjectionIn_refl hκM))

/-- After adding κ subsets of ℵ₁, every smaller ground ordinal has at most
κ subsets in the extension. -/
theorem addOmega1Poset_powerset_bound (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hReg : IsRegularCardinalIn M.carrier κ)
    (hωκ : ZFSet.omega ∈ κ) (h₁κ : aleph1In M.carrier ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G)
    {α : ZFSet.{u}} (hα : α ∈ κ) :
    let N := (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N α) κ := by
  let P := addOmega1Poset M.carrier κ hκM
  have hcc : HasAleph2CC M.carrier P :=
    addOmega1Poset_aleph2_cc_of_ch (gchIn_implies_chIn hGCH) hκM
  have hP := hasInjectionIn_addOmega1Poset_of_gch_regular hGCH hκM hReg hωκ
    (hReg.1.1.isTransitive _ h₁κ)
  have hAnti := hasInjectionIn_antichains_of_aleph2CC hGCH hκM hReg hωκ h₁κ P hcc hP
  have hαM := TransitiveModel.trans hκM hα
  have hNames := TransitiveModel.funsIn_mem hαM (antichainsIn_mem P)
  have hBound := hasInjectionIn_funsIn_of_gch_regular hGCH hκM hReg hωκ hα
    (antichainsIn_mem P) hAnti
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hαM)) (hMN hNames) (hMN hκM)
    (ccc_powersetIn_injects_funsIn_antichains M P hG hαM) (hBound.in_larger_model hMN)

/-- If `M₀` satisfies GCH, then `2 ^ ℵ₂ ≤ ℵ₅` in the extension of `M₀` by `Add(ω₁, ℵ₃)`. -/
theorem addOmega1_aleph3_pow2_le_aleph5 (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier)
    {G₁ : Set ZFSet.{u}}
    (hG₁ : IsGeneric (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
      (aleph3In_mem (M := M₀.carrier))) G₁) :
    HasInjectionIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
      (aleph3In_mem (M := M₀.carrier))) hG₁).carrier
      (TransitiveModel.powersetIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
        (aleph3In_mem (M := M₀.carrier))) hG₁).carrier
        (aleph2In (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
          (aleph3In_mem (M := M₀.carrier))) hG₁).carrier))
      (alephNatIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
        (aleph3In_mem (M := M₀.carrier))) hG₁).carrier 5) := by
  let P := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) aleph3In_mem
  have hMN : M₀.carrier ⊆ (M₀.extend P hG₁).carrier := subset_genericExtension P hG₁.one_mem
  have hcl : IsCountablyClosedIn M₀.carrier P := addOmega1Poset_isCountablyClosed aleph3In_mem
  have hcc : HasAleph2CC M₀.carrier P :=
    addOmega1Poset_aleph2_cc_of_ch (gchIn_implies_chIn hGCH₀) aleph3In_mem
  have h3 := isRegularCardinalIn_alephNatIn (M := M₀.carrier) 2
  have h4 := alephNatIn_mem (M := M₀.carrier) 4
  have h34 : aleph3In M₀.carrier ⊆ alephNatIn M₀.carrier 4 :=
    (isOrdinal_alephNatIn 4).isTransitive _ (alephNatIn_mem_succ 3)
  have h24 : aleph2In M₀.carrier ⊆ alephNatIn M₀.carrier 4 :=
    (isOrdinal_alephNatIn 4).isTransitive _ (alephNatIn_mem_of_lt (m := 2) (n := 4) (by omega))
  have hP : HasInjectionIn M₀.carrier P.P (alephNatIn M₀.carrier 4) :=
    hasInjectionIn_trans P.P_mem aleph3In_mem h4
      (hasInjectionIn_addOmega1Poset_of_gch_regular hGCH₀ aleph3In_mem h3.1 h3.2
        ((isOrdinal_alephNatIn 3).isTransitive _
          (alephNatIn_mem_of_lt (m := 1) (n := 3) (by omega))))
      (hasInjectionIn_of_subset aleph3In_mem h34)
  have e (n : ℕ) := aleph2CC_and_countablyClosed_preserves_alephNat M₀ P hcl hcc hG₁ n
  rw [show aleph2In (M₀.extend P hG₁).carrier = aleph2In M₀.carrier from e 2, e 5]
  -- the subsets of `ω₂` are subsets of `ω₄`, and the forcing has size at most `ℵ₄`
  have hPow {κ : ZFSet.{u}} (hκ : κ ∈ M₀.carrier) :=
    TransitiveModel.powersetIn_mem (M := (M₀.extend P hG₁).carrier) (hMN hκ)
  exact hasInjectionIn_trans (hPow aleph2In_mem) (hPow h4) (hMN (alephNatIn_mem 5))
    (hasInjectionIn_powersetIn_of_hasInjectionIn (hMN aleph2In_mem) (hMN h4)
      (hasInjectionIn_of_subset (hMN aleph2In_mem) h24))
    (hasInjectionIn_trans (hPow h4) (hMN (TransitiveModel.powersetIn_mem h4))
      (hMN (alephNatIn_mem 5)) (forcing_powersetIn_bound_of_small M₀ P hG₁ h4
        (isCardinalIn_alephNatIn 4) (omega_subset_alephNatIn 4) hP)
      ((hGCH₀ _ h4 (isCardinalIn_alephNatIn 4) (omega_subset_alephNatIn 4)).mono hMN))

assert_standard_axioms addOmega1Poset_powerset_bound

end TopologyByExample.Forcing
