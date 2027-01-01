/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Supports

/-!
# Completing a union of finite tables

At a new comparison one can choose a delay after every test in
the union, provided the corresponding delay entry is still free.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

variable {κ e p q : ZFSet.{u}}

/-- When combining two tables, this is all that has to hold before
filling in any missing delays. -/
def Ready (κ e p : ZFSet.{u}) :=
  ∀ i ∈ κ, ∀ n ∈ ZFSet.omega, ∀ s ∈ κ, ∀ k ∈ ZFSet.omega,
    ∀ a ∈ ZFSet.omega, ∀ c ∈ ZFSet.omega,
      cell i n (zfNat 0) a ∈ p → cell s k (zfNat 1) c ∈ p →
        c ∈ a → Outside e i s → ∀ w, cell i s (zfNat 2) w ∈ p → Excused e p i n s k

/-- Add just the missing delays outside the lists. -/
private def fill (κ e p w : ZFSet.{u}) :=
  p ∪ ZFSet.sep (fun z ↦ ∃ i ∈ κ, ∃ s ∈ κ, z = cell i s (zfNat 2) w ∧
    Outside e i s ∧ ∀ a, cell i s (zfNat 2) a ∉ p)
    (ZFSet.prod (ZFSet.prod (supp p) (supp p)) {ZFSet.pair (zfNat 2) w})

private theorem fill_finite (hf : {z | z ∈ p}.Finite) (κ e w : ZFSet.{u}) :
    {z | z ∈ fill κ e p w}.Finite := by
  have h := supp_finite hf
  refine (hf.union ((h.prod h).image fun bs ↦ cell bs.1 bs.2 (zfNat 2) w)).subset ?_
  intro z hz
  rcases ZFSet.mem_union.mp hz with h | h
  · exact .inl h
  obtain ⟨hd, i, _, s, _, rfl, _⟩ := ZFSet.mem_sep.mp h
  exact .inr ⟨(i, s), ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hd).1, rfl⟩

private theorem fill_cell {i s r a w : ZFSet.{u}} (h : cell i s r a ∈ fill κ e p w) :
    cell i s r a ∈ p ∨ (r = zfNat 2 ∧ a = w ∧ Outside e i s ∧
      ∀ b, cell i s (zfNat 2) b ∉ p) := by
  rcases ZFSet.mem_union.mp h with h | h
  · exact .inl h
  obtain ⟨_, x, _, y, _, he, ho⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl, rfl, rfl⟩ := cell_inj.mp he
  exact .inr ⟨rfl, rfl, ho⟩

theorem Ready.complete (h : Ready κ e p) (hs : p ⊆ entries κ) (hf : {z | z ∈ p}.Finite)
    (hu : Single κ p) (hd : Delayed κ e p) :
    ∃ q, Body κ e q ∧ p ⊆ q := by
  obtain ⟨w, hw, -, hb⟩ := table_bound hf ZFSet.omega_zero
  have sub : p ⊆ fill κ e p w := fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)
  refine ⟨_, ⟨?_, fill_finite hf κ e w, ?_, ?_, ?_⟩, sub⟩
  · intro z hz
    rcases ZFSet.mem_union.mp hz with hy | hy
    · exact hs hy
    obtain ⟨_, i, hi, s, hs', rfl, _⟩ := ZFSet.mem_sep.mp hy
    exact cell_mem.mpr ⟨hi, hs', zfNat_mem_omega 2, hw⟩
  · intro x hx y hy r hr a ha b h' ha' hb'
    rcases fill_cell ha' with ha₀ | ⟨rfl, rfl, -, na⟩
    · rcases fill_cell hb' with hb₀ | ⟨rfl, rfl, -, nb⟩
      · exact hu _ hx _ hy _ hr _ ha _ h' ha₀ hb₀
      exact (nb _ ha₀).elim
    rcases fill_cell hb' with hb₀ | ⟨-, he, -⟩
    · exact (na _ hb₀).elim
    exact he.symm
  · intro i hi s hs' a ha ha'
    rcases fill_cell ha' with ha₀ | ⟨-, -, hout, -⟩
    · exact hd _ hi _ hs' _ ha ha₀
    exact .inl hout
  intro i hi n hn s hs' k hk a ha c hc ht hg hlt hout
  rcases fill_cell ht with ht₀ | ⟨he, -⟩
  case inr => have := zfNat_injective he; omega
  rcases fill_cell hg with hg₀ | ⟨he, -⟩
  case inr => have := zfNat_injective he; omega
  by_cases hx : ∃ b, cell i s (zfNat 2) b ∈ p
  · obtain ⟨b, hb'⟩ := hx
    exact (h i hi n hn s hs' k hk a ha c hc ht₀ hg₀ hlt hout b hb').mono sub
  refine .inl ⟨w, hw, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨?_,
    i, hi, s, hs', rfl, hout, fun b hm ↦ hx ⟨b, hm⟩⟩)), (hb ht₀).1 hn⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨(supp_cell ht₀).1, (supp_cell hg₀).1⟩, ZFSet.mem_singleton.mpr rfl⟩

end TopologyByExample.Forcing.RowBounds

end
