/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.NSVTower.Definitions
public import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Finite bounds and bounded formulas for the NSV argument

Both alternatives of open colouring use finite bounds on the entries of the
tower and bounded formulas for membership in a value and for coding triples.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem oca_omega_max {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hb : b ∈ ZFSet.omega.{u}) :
    ∃ c ∈ ZFSet.omega.{u}, (a ∈ c ∨ a = c) ∧ (b ∈ c ∨ b = c) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ha) (isOrdinal_omega.mem hb) with
    hlt | rfl | hgt
  · exact ⟨b, hb, Or.inl hlt, Or.inr rfl⟩
  · exact ⟨a, ha, Or.inr rfl, Or.inr rfl⟩
  · exact ⟨a, ha, Or.inr rfl, Or.inl hgt⟩

private theorem oca_omega_trans {a b c : ZFSet.{u}} (hc : c ∈ ZFSet.omega.{u})
    (hab : a ∈ b ∨ a = b) (hbc : b ∈ c) : a ∈ c :=
  hab.elim (fun h => (isOrdinal_omega.mem hc).isTransitive _ hbc h) (fun h => h ▸ hbc)

private theorem oca_tower_mem_omega {A α n : ZFSet.{u}} (hATower : IsIncOmega1TowerIn M A)
    (hα : α ∈ aleph1In M) (hn : n ∈ apply A α) : n ∈ ZFSet.omega.{u} := by
  have hPr := pair_apply_mem (isFunction_of_isFunc hATower.1)
    ((dom_eq_of_isFunc hATower.1).symm ▸ hα)
  exact ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp
    (ZFSet.pair_mem_prod.mp (hATower.1.1 hPr)).2).2 hn

private theorem oca_nsv_memApp_pd (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
  PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
    (PureDelta0.mem (nI + 1) 0))

/-- Bounded form of membership in a value, even for an arbitrary relation. -/
theorem oca_nsv_appIff (B α n : ZFSet.{u}) :
    (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ n ∈ a) ↔ n ∈ apply B α := by
  simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
  exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
    fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩

private theorem oca_nsv_isTrip_pd (tI aI bI cI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    ∃ q ∈ ρ tI, ∃ u ∈ q, ρ tI = ZFSet.pair u (ρ cI) ∧ u = ZFSet.pair (ρ aI) (ρ bI)) :=
  PureDelta0.bex tI (PureDelta0.bex 0
    ((PureDelta0.isPair 0 (cI + 2) (tI + 2)).and (PureDelta0.isPair (aI + 2) (bI + 2) 0)))

private theorem oca_nsv_isTrip_iff (t a b c : ZFSet.{u}) :
    (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u c ∧ u = ZFSet.pair a b) ↔
      t = ZFSet.pair (ZFSet.pair a b) c :=
  ⟨fun ⟨_, _, _, _, ht, hu⟩ => hu ▸ ht,
   fun ht => ⟨{ZFSet.pair a b}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair a b,
     ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩

end TopologyByExample.Forcing
