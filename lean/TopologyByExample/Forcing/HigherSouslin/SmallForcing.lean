/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Extension.Decisions
public import TopologyByExample.Forcing.HigherSouslin.Sentence
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Small forcings and higher Souslin trees

A forcing of size at most `λ` preserves the `κ⁺`-Souslin trees for `κ ≥ λ`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Any forcing poset `poset` in `M` with `|poset.P| ≤ lam` (where `lam` is an infinite cardinal in
`M` and `cardSuccIn M[G] lam = cardSuccIn M lam`) preserves any normal binary `lam⁺`-Souslin tree
`S ∈ M`. -/
theorem small_poset_preserves_higherSouslinTree (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {lam S : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam) (hPlam : HasInjectionIn M.carrier poset.P lam)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hSuccEq : cardSuccIn (M.extend poset hG).carrier lam = cardSuccIn M.carrier lam)
    (hSM : S ∈ M.carrier) (hS : IsHigherBinarySouslinTreeIn M.carrier lam S) :
    IsHigherBinarySouslinTreeIn (M.extend poset hG).carrier lam S := by
  have hMN := subset_genericExtension poset hG.one_mem
  obtain ⟨hNodes, hNe, hInit, hSplit, hNorm, hAnti⟩ := hS
  refine ⟨hSuccEq ▸ hNodes, hNe, hInit, hSplit, hSuccEq ▸ hNorm, fun A hA hAS ha ↦ ?_⟩
  -- the nodes which a condition puts into `A` are an antichain of the ground model
  obtain ⟨E, hE, -, hEA⟩ := exists_decisions M poset hG hA hSM
  have hP := poset.P_mem
  let R (p s : ZFSet.{u}) := ZFSet.pair p s ∈ E ∧ ∀ s₁ ∈ S, ∀ s₂ ∈ S, ZFSet.pair p s₁ ∈ E →
    ZFSet.pair p s₂ ∈ E → s₁ ≠ s₂ → ¬ s₁ ⊆ s₂
  have hR : Definable2 M.carrier R := by zfdef
  have hB : ZFSet.sep (fun s ↦ ∃ p ∈ poset.P, R p s) S ∈ M.carrier :=
    TransitiveModel.sep_mem_of_definable (by zfdef [hR]) hSM
  refine hasInjectionIn_trans hA (hMN hB) (hMN hlamM)
    (hasInjectionIn_of_subset hA fun s hs ↦ ?_)
    ((hasInjectionIn_of_cover hlamM hlamCard hWlam hB hP hPlam hR
      (fun s hs ↦ (ZFSet.mem_sep.mp hs).2) fun p hp ↦ ?_).mono hMN)
  · obtain ⟨p, hp, hps⟩ := (hEA s (hAS hs)).mp hs
    exact ZFSet.mem_sep.mpr ⟨hAS hs, p, hG.subset hp, hps, fun s₁ h₁ s₂ h₂ hp₁ hp₂ ↦
      ha s₁ ((hEA s₁ h₁).mpr ⟨p, hp, hp₁⟩) s₂ ((hEA s₂ h₂).mpr ⟨p, hp, hp₂⟩)⟩
  · have hpM := TransitiveModel.trans hP hp
    refine hAnti _ (TransitiveModel.sep_mem_of_definable (by zfdef [hR]) hB)
      (fun s hs ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hs).1).1) fun s₁ h₁ s₂ h₂ ↦ ?_
    obtain ⟨h₁, hp₁, h⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨h₂, hp₂, -⟩ := ZFSet.mem_sep.mp h₂
    exact h s₁ (ZFSet.mem_sep.mp h₁).1 s₂ (ZFSet.mem_sep.mp h₂).1 hp₁ hp₂

end TopologyByExample.Forcing
