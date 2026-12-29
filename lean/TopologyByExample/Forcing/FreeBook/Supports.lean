/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Levels
public import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.QSetIteration.Lift

/-!
# Reflection of finite support orders and decision tables

The finite support domains are absolute. Before the last stage each of
them has size at most the first uncountable cardinal in the ground model.
This bounds the supports of names for their orders and decision tables in
the preparatory iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel ProperIteration StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {H : Set ZFSet.{u}}
  {α : ZFSet.{u}} (hCH : CHIn M.carrier) (ha : AllPic S) (hh : IsGeneric (full S) H)

include hCH ha hh

/-- Every order on a bounded finite support domain appears at a stage at least
as late as the bound. -/
theorem stage_of_order (hα : α ∈ aleph2In M.carrier)
    {P : ForcingPoset (finalModel hh).carrier} (hP : P.P = fsDomain (finalModel hh).carrier α) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ P.le ∈ (stage hh hβ).carrier := by
  have h₁ : aleph1In (finalModel hh).carrier = aleph1In M.carrier :=
    ha.alephNatIn_eq hCH hh 1
  have hαM := trans aleph2In_mem hα
  have hdom := hP.trans (fsDomain_eq_of_subset (ground_subset hh) h₁ hαM)
  have hm := fsDomain_mem hαM
  have hi := hasInjectionIn_fsDomain_aleph1 hα
  have hle := P.le_subset
  rw [hdom] at hle
  obtain ⟨δ, hδ, he⟩ := exists_stage_of_subset (ha.aleph2CC hCH) hh (prod_mem hm hm)
    (hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hm hm hi hi) P.le_mem hle
  rcases (isOrdinal_aleph2In.mem hα).mem_trichotomous (isOrdinal_aleph2In.mem hδ) with h | h | h
  · exact ⟨δ, hδ, (isOrdinal_aleph2In.mem hδ).isTransitive _ h, he _ hδ (fun _ h ↦ h)⟩
  · subst δ
    exact ⟨α, hα, fun _ h ↦ h, he _ hα (fun _ h ↦ h)⟩
  · exact ⟨α, hα, fun _ h ↦ h, he _ hα ((isOrdinal_aleph2In.mem hα).isTransitive _ h)⟩

/-- A sequence of levels which eventually contains every bounded decision table,
and whose entries live in the corresponding stages and all later ones. -/
theorem exists_tables :
    let V := (finalModel hh).carrier
    ∃ D ∈ V,
      (∀ α ∈ aleph2In V, ∀ x ∈ V,
        x ⊆ ZFSet.prod (fsDomain V α) (ZFSet.prod (aleph1In V) (aleph1In V)) →
        ∃ δ ∈ aleph2In V, ∀ β ∈ aleph2In V, δ ∈ β → x ∈ apply D β) ∧
      ∀ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
        ∀ x ∈ apply D α, x ∈ (stage hh hβ).carrier := by
  let V := (finalModel hh).carrier
  have h₁ : aleph1In V = aleph1In M.carrier := ha.alephNatIn_eq hCH hh 1
  have h₂ : aleph2In V = aleph2In M.carrier := ha.alephNatIn_eq hCH hh 2
  have hw := aleph1In_mem (M := M.carrier)
  have hκ := aleph2In_mem (M := M.carrier)
  have hb := prod_mem hw hw
  obtain ⟨D, hD, he⟩ := exists_levels hh (prod_mem (fsDomain_mem hκ) hb)
  refine ⟨D, hD, ?_, fun α hα ↦ (he α hα).2⟩
  rw [h₂]
  intro α hα x hx hsub
  have hαM := trans hκ hα
  have hm := fsDomain_mem hαM
  rw [h₁, fsDomain_eq_of_subset (ground_subset hh) h₁ hαM] at hsub
  have hi := hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In hm hb
    (hasInjectionIn_fsDomain_aleph1 hα)
    (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨δ, hδ, hs⟩ := exists_stage_of_subset (ha.aleph2CC hCH) hh (prod_mem hm hb) hi hx hsub
  refine ⟨δ, hδ, fun β hβ hd ↦ (he β hβ).1 x ?_
    (hs _ hβ ((isOrdinal_aleph2In.mem hβ).isTransitive _ hd))⟩
  intro z hz
  obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ZFSet.pair_mem_prod.mpr
    ⟨fsDomain_mono hαM hκ (isOrdinal_aleph2In.isTransitive _ hα) hp, ht⟩

end TopologyByExample.Forcing.FreeBook
