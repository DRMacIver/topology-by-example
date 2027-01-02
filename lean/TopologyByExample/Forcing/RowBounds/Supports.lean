/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Conditions

/-!
# Supports and bounds for finite tables

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- The support contains both index coordinates. -/
def supp (p : ZFSet.{u}) := dom (dom p) ∪ ran (dom p)

variable {κ e p x y r a : ZFSet.{u}}

theorem supp_cell (h : cell x y r a ∈ p) : x ∈ supp p ∧ y ∈ supp p := by
  have hm : ZFSet.pair x y ∈ dom p := mem_dom.mpr ⟨_, h⟩
  exact ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨y, hm⟩)),
    ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨x, hm⟩))⟩

theorem Body.supp_sub (h : Body κ e p) : supp p ⊆ κ := by
  have hpair {x y : ZFSet.{u}} (hm : ZFSet.pair x y ∈ dom p) : x ∈ κ ∧ y ∈ κ := by
    obtain ⟨w, hw⟩ := mem_dom.mp hm
    exact ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.sub hw)).1
  intro z hz
  rcases ZFSet.mem_union.mp hz with hx | hy
  · obtain ⟨_, hx⟩ := mem_dom.mp hx
    exact (hpair hx).1
  · obtain ⟨_, hy⟩ := mem_ran.mp hy
    exact (hpair hy).2

theorem finite_range (h : {z | z ∈ p}.Finite) : {z | z ∈ ran p}.Finite := by
  refine finite_of_relation h (fun z b ↦ ∃ a, z = ZFSet.pair a b) ?_ ?_
  · rintro _ _ _ _ ⟨_, rfl⟩ ⟨_, he⟩
    exact (ZFSet.pair_inj.mp he).2
  intro b hb
  obtain ⟨a, ha⟩ := mem_ran.mp hb
  exact ⟨_, ha, a, rfl⟩

theorem supp_finite (h : {z | z ∈ p}.Finite) : {z | z ∈ supp p}.Finite :=
  ((finite_dom (finite_dom h)).union (finite_range (finite_dom h))).subset
    fun _ hz ↦ ZFSet.mem_union.mp hz

theorem supp_mem {V : Set ZFSet.{u}} [TransitiveModel V] (h : p ∈ V) : supp p ∈ V :=
  union_mem (dom_mem (dom_mem h)) (ran_mem (dom_mem h))

/-- Simultaneously bound every natural-number column and every value. -/
theorem table_bound (h : {z | z ∈ p}.Finite) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∀ ⦃x y r a⦄, cell x y r a ∈ p →
      (y ∈ ZFSet.omega → y ∈ n) ∧ (a ∈ ZFSet.omega → a ∈ n) := by
  let K : Set ZFSet.{u} := {z | z ∈ ZFSet.omega}
  have hf := (((supp_finite h).union (finite_range (finite_range h))).inter_of_left K).insert m
  obtain ⟨n, hn, h'⟩ := exists_omega_bound_finite hf fun _ hz ↦ by
    rcases hz with rfl | hz
    · exact hm
    exact hz.2
  refine ⟨n, hn, h' m (.inl rfl), fun x y r a ha ↦
    ⟨fun hy ↦ h' y (.inr ⟨.inl (supp_cell ha).2, hy⟩), fun hw ↦ ?_⟩⟩
  have hh : ZFSet.pair r a ∈ ran p := mem_ran.mpr ⟨_, ha⟩
  exact h' a (.inr ⟨.inr (mem_ran.mpr ⟨r, hh⟩), hw⟩)

end TopologyByExample.Forcing.RowBounds

end
