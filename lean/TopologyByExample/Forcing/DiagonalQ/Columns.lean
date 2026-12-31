/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Table

/-!
# Finite supports and the action on the iteration domain

The change of labels commutes with restriction. Finitely many label stabilisers
give an open stabiliser for each condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Table

open TransitiveModel Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {μ : ZFSet.{u} → ZFSet.{u}}
  {A g h p q α β : ZFSet.{u}}

local notation "ω" => ZFSet.omega
local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V ω
local notation "κ" => aleph2In V

theorem label (hp : p ∈ fsDomain V κ) (hβ : β ∈ dom p) : apply p β ∈ W :=
  have h := (mem_fsDomain aleph2In_mem).mp hp
  (ZFSet.pair_mem_prod.mp (h.2.1 (pair_apply_mem h.2.2.1 hβ))).2

private theorem byValues (hp : p ∈ fsDomain V κ) (hq : q ∈ fsDomain V κ) (hd : dom q = dom p)
    (he : ∀ β ∈ dom p, apply q β = apply p β) : q = p := by
  have f := ((mem_fsDomain aleph2In_mem).mp hq).2.2.1.isFunc_dom_ran
  rw [hd] at f
  exact isFunc_ext f ((mem_fsDomain aleph2In_mem).mp hp).2.2.1.isFunc_dom_ran he

variable (t : Table V μ A)

include t

theorem point (hg : g ∈ Γ) (hp : p ∈ fsDomain V κ) : apply (apply A g) p ∈ fsDomain V κ :=
  (t.map g hg p hp).1

theorem support (hg : g ∈ Γ) (hp : p ∈ fsDomain V κ) : dom (apply (apply A g) p) = dom p :=
  (t.map g hg p hp).2.1

theorem value (hg : g ∈ Γ) (hp : p ∈ fsDomain V κ) (hβ : β ∈ dom p) :
    apply (apply (apply A g) p) β = apply (apply (μ β) g) (apply p β) :=
  (t.map g hg p hp).2.2 β hβ

theorem prefix_mem (hg : g ∈ Γ) (ha : α ∈ V) (hs : α ⊆ κ) (hp : p ∈ fsDomain V α) :
    apply (apply A g) p ∈ fsDomain V α := by
  obtain ⟨h, hd⟩ := (mem_fsDomain_iff_dom_subset ha aleph2In_mem hs).mp hp
  exact (mem_fsDomain_iff_dom_subset ha aleph2In_mem hs).mpr
    ⟨t.point hg h, by rwa [t.support hg h]⟩

theorem cut (hg : g ∈ Γ) (hp : p ∈ fsDomain V κ) (ha : α ∈ V) (hs : α ⊆ κ) :
    restrict (apply (apply A g) p) α = apply (apply A g) (restrict p α) := by
  have hr {q} (h : q ∈ fsDomain V κ) : restrict q α ∈ fsDomain V κ :=
    fsDomain_mono ha aleph2In_mem hs (restrict_mem_fsDomain aleph2In_mem ha hs h)
  have hm := t.point hg hp
  refine byValues (t.point hg (hr hp)) (hr hm) ?_ ?_
  · rw [t.support hg (hr hp), dom_restrict, t.support hg hp, dom_restrict]
  intro β hβ
  rw [t.support hg (hr hp)] at hβ
  rw [t.value hg (hr hp) hβ]
  rw [dom_restrict] at hβ
  obtain ⟨hd, hb⟩ := ZFSet.mem_inter.mp hβ
  have hd' : β ∈ dom (apply (apply A g) p) := by rwa [t.support hg hp]
  rw [apply_restrict ((mem_fsDomain aleph2In_mem).mp hm).2.2.1 hd' hb, t.value hg hp hd,
    apply_restrict ((mem_fsDomain aleph2In_mem).mp hp).2.2.1 hd hb]

private theorem fix (hg : g ∈ Γ) (hp : p ∈ fsDomain V κ)
    (hfix : ∀ β ∈ dom p, apply (apply (μ β) g) (apply p β) = apply p β) :
    apply (apply A g) p = p :=
  byValues hp (t.point hg hp) (t.support hg hp) fun _ hb ↦ (t.value hg hp hb).trans (hfix _ hb)

theorem one (hg : g ∈ Γ) : apply (apply A g) ∅ = ∅ :=
  t.fix hg (empty_mem_fsDomain aleph2In_mem) fun _ hb ↦
    (ZFSet.notMem_empty _ (dom_empty ▸ hb)).elim

theorem id (hp : p ∈ fsDomain V κ) : apply (apply A ∅) p = p :=
  t.fix (empty_mem_finSubsetsIn omega_mem) hp fun β hβ ↦ (t.perms β).id _ (label hp hβ)

theorem mul (hg : g ∈ Γ) (hh : h ∈ Γ) (hp : p ∈ fsDomain V κ) :
    apply (apply A g) (apply (apply A h) p) = apply (apply A (add g h)) p := by
  have hk := add_fin omega_mem hg hh
  refine byValues (t.point hk hp) (t.point hg (t.point hh hp)) ?_ ?_
  · rw [t.support hg (t.point hh hp), t.support hh hp, t.support hk hp]
  intro β hβ
  rw [t.support hk hp] at hβ
  have hβ' : β ∈ dom (apply (apply A h) p) := by rwa [t.support hh hp]
  rw [t.value hg (t.point hh hp) hβ', t.value hh hp hβ, t.value hk hp hβ,
    (t.perms β).mul _ hg _ hh _ (label hp hβ)]

theorem fixed (hp : p ∈ fsDomain V κ) : ∃ m ∈ ω, ∀ g ∈ Γ, g ∩ m = ∅ →
    apply (apply A g) p = p := by
  have hfin := ((mem_fsDomain aleph2In_mem).mp hp).2.2.2.finite
  obtain ⟨m, hm, h⟩ := finite_fixed hfin («Γ» := Γ)
    (P := fun g β ↦ apply (apply (μ β) g) (apply p β) = apply p β)
    fun β hb ↦ (t.perms β).fixed _ (label hp hb)
  exact ⟨m, hm, fun g hg hd ↦ t.fix hg hp (h g hg hd)⟩

theorem fixed_singletons (hp : p ∈ fsDomain V κ) : ∃ m ∈ ω, ∀ n ∈ ω, m ∈ n →
    apply (apply A {n}) p = p := by
  obtain ⟨m, hm, h⟩ := t.fixed hp
  refine ⟨m, hm, fun n hn hmn ↦ h _ (singleton_mem_finSubsetsIn omega_mem hn) ?_⟩
  refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  obtain ⟨hxn, hxm⟩ := ZFSet.mem_inter.mp hx
  obtain rfl := ZFSet.mem_singleton.mp hxn
  exact (ZFSet.mem_irrefl _ ((isOrdinal_omega.mem hn).isTransitive.mem_trans hxm hmn)).elim

end TopologyByExample.Forcing.DiagonalQ.Table
