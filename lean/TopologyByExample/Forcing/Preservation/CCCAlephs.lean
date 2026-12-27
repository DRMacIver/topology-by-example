/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Forcing with the countable chain condition preserves the alephs

The cardinals `ℵ_n` and `ℵ_ω` are the same in the ground model and in an extension by a forcing
poset with the countable chain condition.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- CCC forcing preserves every finite aleph `ℵ_n`. -/
theorem ccc_alephNatIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  induction n with
  | zero => rfl
  | succ n ih =>
    have hCard := ccc_preserves_cardinals M poset hccc hG (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (M := M.carrier) (n + 1))
    rcases ZFSet.IsOrdinal.mem_trichotomous
        (isOrdinal_alephNatIn (M := (M.extend poset hG).carrier) (n + 1))
        (isOrdinal_alephNatIn (M := M.carrier) (n + 1)) with hlt | heq | hgt
    · exfalso
      obtain ⟨f, hfM, hfinj⟩ :=
        hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) (alephNatIn_mem n) hlt
      have hno := not_hasInjectionIn_cardSuccIn (M := (M.extend poset hG).carrier)
        (alephNatIn_mem n)
      exact hno ⟨f, subset_genericExtension poset hG.one_mem hfM, by
        simpa only [alephNatIn, ih] using hfinj⟩
    · exact heq
    · exfalso
      have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
        (alephNatIn_mem n) hgt
      rw [ih] at hinj
      exact hCard.2 (alephNatIn M.carrier n) (alephNatIn_mem_succ n) hinj

/-- CCC forcing preserves `ℵ_ω`. -/
theorem ccc_alephOmegaIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x
  rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by rw [ccc_alephNatIn_eq M poset hccc hG n]

/-- If `A ⊆ ω₁^M` is unbounded in `ω₁^M` and `HasCCC M P_α`, then
`A` is uncountable in `M[K]`; conversely if `A ∈ M[K]` is uncountable and `A ⊆ ω₁^M`, it is
unbounded in `ω₁^M`. -/
theorem unbounded_aleph1_iff_not_isCountableIn_ext (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hCCC : HasCCC M.carrier poset)
    {K : Set ZFSet.{u}} (hK : IsGeneric poset K) {A : ZFSet.{u}}
    (hAM : A ∈ (M.extend poset hK).carrier) (hASub : A ⊆ aleph1In M.carrier) :
    (∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ) ↔
      ¬ IsCountableIn (M.extend poset hK).carrier A := by
  let MK := (M.extend poset hK).carrier
  have hω1Eq : aleph1In MK = aleph1In M.carrier := by
    have h1 := ccc_alephNatIn_eq M poset hCCC hK 1
    simpa only [alephNatIn, aleph1In] using h1
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  constructor
  · intro hUnb hCnt
    have hSU : ZFSet.sUnion A ∈ MK := TransitiveModel.sUnion_mem hAM
    have hSUCnt : IsCountableIn MK (ZFSet.sUnion A) :=
      isCountableIn_sUnion_of_isCountableIn hAM hCnt fun ξ hξ =>
        isCountableIn_of_mem_aleph1In (hω1Eq.symm ▸ hASub hξ)
    have hNe : ZFSet.sUnion A ≠ aleph1In M.carrier := fun hEq =>
      not_isCountableIn_aleph1In (M := MK) (hω1Eq ▸ hEq ▸ hSUCnt)
    have hSub : ZFSet.sUnion A ⊆ aleph1In M.carrier := fun γ hγ => by
      obtain ⟨ξ, hξA, hγξ⟩ := ZFSet.mem_sUnion.mp hγ
      exact hω1Ord.isTransitive _ (hASub hξA) hγξ
    have hEx : ∃ γ ∈ aleph1In M.carrier, γ ∉ ZFSet.sUnion A := by
      by_contra hAll; push Not at hAll
      exact hNe (ZFSet.ext fun z => ⟨fun hz => hSub hz, fun hz => hAll z hz⟩)
    obtain ⟨γ, hγ1, hγNot⟩ := hEx
    obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ1
    exact hγNot (ZFSet.mem_sUnion.mpr ⟨ξ, hξA, hγξ⟩)
  · intro hUnc γ hγ1
    by_contra hNo; push Not at hNo
    have hSub : A ⊆ insert γ γ := fun ξ hξA => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem (hASub hξA)) (hω1Ord.mem hγ1) with
        hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact heq ▸ ZFSet.mem_insert _ _
      · exact (hNo ξ hξA hgt).elim
    have hγMK : γ ∈ MK :=
      subset_genericExtension poset hK.toIsFilter.one_mem (TransitiveModel.trans aleph1In_mem hγ1)
    have hInsCnt : IsCountableIn MK (insert γ γ) :=
      isCountableIn_insert hγMK hγMK (isCountableIn_of_mem_aleph1In (hω1Eq.symm ▸ hγ1))
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.insert_mem hγMK hγMK) hSub hInsCnt)

end TopologyByExample.Forcing
