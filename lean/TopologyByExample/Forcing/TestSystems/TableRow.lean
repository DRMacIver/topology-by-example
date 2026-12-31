/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TestSystems.Basic

/-!
# Reading one row of a table of names

Restrict a table indexed by pairs of natural numbers to a fixed first
coordinate. Different rows may have different rates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {T : TestSystem.{u}} {D W ρ : ZFSet.{u}}

/-- The row `e` of a table of names of a double sequence. -/
@[expose] noncomputable def tableRow (P A D e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ P, ∃ m ∈ ZFSet.omega, ∃ a ∈ A, ∃ s ∈ ZFSet.prod ZFSet.omega A,
    ∃ x ∈ natPairs, s = ZFSet.pair m a ∧ x = ZFSet.pair e m ∧ z = ZFSet.pair p s ∧
      ZFSet.pair p (ZFSet.pair x a) ∈ D) (ZFSet.prod P (ZFSet.prod ZFSet.omega A))

theorem mem_tableRow {P A e p m a : ZFSet.{u}}
    (hD : D ⊆ ZFSet.prod P (ZFSet.prod natPairs A)) :
    ZFSet.pair p (ZFSet.pair m a) ∈ tableRow P A D e ↔
      ZFSet.pair p (ZFSet.pair (ZFSet.pair e m) a) ∈ D := by
  constructor
  · intro h
    obtain ⟨-, p', -, m', -, a', -, s, -, x, -, rfl, rfl, h1, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · intro h
    obtain ⟨hp, h1⟩ := ZFSet.pair_mem_prod.mp (hD h)
    obtain ⟨hx, ha⟩ := ZFSet.pair_mem_prod.mp h1
    have hm := (ZFSet.pair_mem_prod.mp hx).2
    have hs := ZFSet.pair_mem_prod.mpr ⟨hm, ha⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, p, hp, m, hm, a, ha, _, hs, _, hx,
      rfl, rfl, rfl, h⟩

/-- One row of a table with its own rate. -/
theorem table_row_of_rate (hD : Table Q natPairs T.A W D) (e : ℕ)
    (hρ : ∀ m a, ZFSet.pair (ZFSet.pair (zfNat e) m) a ∈ W → ZFSet.pair m a ∈ ρ) :
    Table Q ZFSet.omega T.A ρ (tableRow Q.P T.A D (zfNat e)) := by
  have hm {p m a : ZFSet.{u}} :=
    mem_tableRow (p := p) (m := m) (a := a) (e := zfNat e) hD.sub
  refine ⟨ZFSet.sep_subset, fun {p q x} hq h ↦ ?_, fun h h' ↦ hD.unique (hm.mp h) (hm.mp h'),
    fun h ↦ hρ _ _ (hD.small (hm.mp h)), fun p hp x hx ↦ ?_⟩
  · obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)
    obtain ⟨m, -, a, -, rfl⟩ := ZFSet.mem_prod.mp h1
    exact hm.mpr (hD.down hq (hm.mp h))
  obtain ⟨q, a, h1, h2⟩ := hD.dense p hp _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, hx⟩)
  exact ⟨q, a, h1, hm.mpr h2⟩

/-- Restrict a double sequence with a common rate to one row. -/
theorem table_row (hD : Table Q natPairs T.A (wide T.A T.W) D) (e : ℕ) :
    Table Q ZFSet.omega T.A T.W (tableRow Q.P T.A D (zfNat e)) :=
  table_row_of_rate hD e fun _ _ h ↦ (mem_wide.mp h).2.2.2

end TopologyByExample.Forcing.RandomGuess
