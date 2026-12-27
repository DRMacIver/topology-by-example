/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Clubs in extensions with a small chain condition

Let `κ` be a regular uncountable cardinal of the ground model. In a generic extension by a poset
with the `κ`-chain condition every club of `κ` contains a club of the ground model
(`HasKappaCC.club_contains_ground_club`). The case `κ = ω₁` is `ccc_club_contains_ground_club`.

This file was written by Gemini (Google's AI model), refactored by Antigravity (Google's AI model)
and by Claude (Anthropic's AI model), working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If a poset has the `κ`-chain condition and `κ` is regular and uncountable, then every club of
`κ` in the extension contains a club of the ground model. -/
theorem HasKappaCC.club_contains_ground_club (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hr : IsRegularUncountableIn M.carrier κ)
    (hP : HasKappaCC M.carrier P κ) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {C : ZFSet.{u}}
    (hC : C ∈ (M.extend P hG).carrier) (hCc : IsClubInAt κ C) :
    ∃ C₀ ∈ M.carrier, IsClubInAt κ C₀ ∧ C₀ ⊆ C := by
  have hκN : κ ∈ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem hκ
  have hκo := hr.1.1.1
  -- `f γ` is a member of `C` above `γ`, and `F γ` is a small set of the ground model containing it
  obtain ⟨f, hf, hff, hfC⟩ := exists_selector_of_definable hκN hκN
    (P := fun γ β ↦ β ∈ C ∧ γ ∈ β) (by zfdef) fun γ hγ ↦ by
      obtain ⟨β, hβ, h⟩ := hCc.2.1 γ hγ
      exact ⟨β, hCc.1 hβ, hβ, h⟩
  obtain ⟨F, hF, hFn, hFd, hFb, hfF⟩ := hasKappaCC_approx M P hκ hP hG hκ hκ hf hff
  obtain ⟨C₀, hC₀, hc, hcl⟩ := exists_club_closed_at hκ hr
    (R := fun γ β ↦ apply F γ ⊆ β) (by zfdef) fun γ hγ ↦ by
      have hFγ := M.model.trans (ran_mem hF) ((mem_ran_iff hFn).mpr ⟨γ, hFd.symm ▸ hγ, rfl⟩)
      obtain ⟨β, hβ, h⟩ := exists_bound_of_regular hκ hr hFγ (hFb γ hγ).2
        (R := fun ξ η ↦ η = ξ) (by zfdef) fun ξ hξ ↦ ⟨ξ, (hFb γ hγ).1 hξ, rfl⟩
      exact ⟨β, hβ, fun ξ hξ ↦ by obtain ⟨_, h, rfl⟩ := h ξ hξ; exact h⟩
  refine ⟨C₀, hC₀, hc, fun δ hδ ↦ hCc.2.2 δ (hc.1 hδ) (fun h ↦ ?_) fun γ hγ ↦ ?_⟩
  · exact ZFSet.notMem_empty _ (h ▸ (hcl δ hδ).1)
  · have hδo := hκo.mem (hc.1 hδ)
    have hγκ := hκo.isTransitive _ (hc.1 hδ) hγ
    obtain ⟨β, hβ, -, β', hβ', hs⟩ := (hcl δ hδ).2 γ hγ
    exact ⟨apply f γ, (hfC γ hγκ).1, (hfC γ hγκ).2,
      hδo.isTransitive _ (hδo.isTransitive _ hβ hβ') (hs (hfF γ hγκ))⟩

/-- In an extension by a ccc poset every club of `ω₁` contains a club of the ground model. -/
theorem ccc_club_contains_ground_club (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {C : ZFSet.{u}}
    (hCMG : C ∈ (M.extend poset hG).carrier) (hClub : IsClubIn (M.extend poset hG).carrier C) :
    ∃ C₀ ∈ M.carrier, IsClubIn M.carrier C₀ ∧ C₀ ⊆ C :=
  hccc.hasKappaCC.club_contains_ground_club M poset aleph1In_mem isRegularUncountableIn_aleph1In hG
    hCMG (ccc_aleph1In_eq M poset hccc hG ▸ hClub)

end TopologyByExample.Forcing
