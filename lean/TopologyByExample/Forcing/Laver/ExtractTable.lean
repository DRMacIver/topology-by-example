/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.Layer014

/-!
# Slalom selection from a ground-model relation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Choose a ground-model subset of the natural numbers for each natural number in
the extension. The relation is evaluated in the ground model by storing its table
before adjoining the generic. No absoluteness of its definition is needed. -/
theorem initial_slalom (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric Q K)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 M.carrier R)
    (h : ∀ n ∈ ZFSet.omega, ∃ s ∈ K, ∃ A ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega,
      R n s A) :
    ∃ F ∈ (M.extend Q hK).carrier, IsFunction F ∧ dom F = ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, ∃ s ∈ K, apply F n ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega ∧
        R n s (apply F n) := by
  let B := TransitiveModel.powersetIn M.carrier ZFSet.omega
  let Y := ZFSet.prod Q.P B
  let J (n y) := ∃ s ∈ Q.P, ∃ A ∈ B, y = ZFSet.pair s A ∧ R n s A
  let T := ZFSet.pairSep J ZFSet.omega Y
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hω : ZFSet.omega ∈ M.carrier := TransitiveModel.omega_mem
  have hB : B ∈ M.carrier := TransitiveModel.powersetIn_mem hω
  have hY : Y ∈ M.carrier := TransitiveModel.prod_mem Q.P_mem hB
  have hJ : Definable2 M.carrier J := by
    have hd := DefinablePred.bex_const ht Q.P_mem (DefinablePred.bex_const ht hB
      ((Delta0Pred.isPair ht hn 1 0 3).toDefinable.and
        (hR.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))
    exact hd.of_iff fun _ _ => Iff.rfl
  have hT : T ∈ M.carrier := TransitiveModel.pairSep_mem hJ hω hY
  let N := (M.extend Q hK).carrier
  have : TransitiveModel N := (M.extend Q hK).model
  have hTN : T ∈ N := subset_genericExtension Q hK.one_mem hT
  have hBN : B ∈ N := subset_genericExtension Q hK.one_mem hB
  have hYN : Y ∈ N := subset_genericExtension Q hK.one_mem hY
  have hKN : genericSet Q K ∈ N := genericSet_mem_genericExtension Q hK.toIsFilter
  let W (n A) := ∃ s ∈ genericSet Q K, ∃ y ∈ Y, y = ZFSet.pair s A ∧ ZFSet.pair n y ∈ T
  have hW : Definable2 N W := by
    have tt := TransitiveModel.trans (M := N)
    have nn := TransitiveModel.nonempty (M := N)
    exact (DefinablePred.bex_const tt hKN (DefinablePred.bex_const tt hYN
      ((Delta0Pred.isPair tt nn 1 3 0).toDefinable.and
        (Delta0Pred.pair_mem_const tt nn hTN 2 0).toDefinable))).of_iff fun _ _ => Iff.rfl
  have hex (n) (hno : n ∈ ZFSet.omega) : ∃ A ∈ B, W n A := by
    obtain ⟨s, hs, A, ha, hr⟩ := h n hno
    have hy : ZFSet.pair s A ∈ Y := ZFSet.pair_mem_prod.mpr ⟨hK.subset hs, ha⟩
    exact ⟨A, ha, s, (mem_genericSet hK.subset).mpr hs, _, hy, rfl,
      ZFSet.mem_pairSep.mpr ⟨n, hno, _, hy, rfl, s, hK.subset hs, A, ha, rfl, hr⟩⟩
  obtain ⟨F, hFN, hF, hall⟩ := exists_selector_of_definable TransitiveModel.omega_mem hBN hW hex
  refine ⟨F, hFN, isFunction_of_isFunc hF, dom_eq_of_isFunc hF, fun n hno => ?_⟩
  obtain ⟨s, hs, _, _, rfl, hh⟩ := hall n hno
  obtain ⟨_, _, _, _, heq, _, _, _, _, heq', hr⟩ := ZFSet.mem_pairSep.mp hh
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
  exact ⟨s, (mem_genericSet hK.subset).mp hs, apply_mem_codomain hF hno, hr⟩

end TopologyByExample.Forcing
