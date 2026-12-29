/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Numbers
public import TopologyByExample.Forcing.Orbit.LocalAction
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Permuting the change recorded on a label

An ordinal above the height on the label is ignored if it belongs to
the prescribed set. All other changed coordinates act by translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e r g C T d : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

/-- The part of a change which acts at a specified height. -/
@[expose] def active (g H ξ : ZFSet.{u}) := g \ (H \ insert ξ ξ)

theorem active_mem (hg : g ∈ Γ) (H ξ : ZFSet.{u}) : active g H ξ ∈ Γ :=
  mem_finSubsetsIn_of_subset aleph1In_mem hg fun _ h ↦ (ZFSet.mem_sdiff.mp h).1

/-- The law at a single stage. -/
@[expose] def Adjusts (V : Set ZFSet.{u}) [TransitiveModel V] (e H g f : ZFSet.{u}) : Prop :=
  apply f ∅ = ∅ ∧
    ∀ a ∈ aleph1In V, ∀ ξ ∈ aleph1In V, ∀ d ∈ finSubsetsIn V (aleph1In V),
      apply f (apply e (ZFSet.pair a (ZFSet.pair ξ d))) =
        apply e (ZFSet.pair a (ZFSet.pair ξ (add d (active g H ξ))))

namespace Numbers

variable (n : Numbers V e r)
include n

private theorem perm {H : ZFSet.{u}} (hm : H ∈ V) (hg : g ∈ Γ) :
    ∃ f ∈ funsIn V W W, Adjusts V e H g f := by
  have hw := aleph1In_mem (M := V)
  have hd := finSubsetsIn_mem hw
  have hgm := trans hd hg
  have he := n.mem
  have hr := n.read
  let P (i j : ZFSet.{u}) := (i = ∅ → j = ∅) ∧ (i ≠ ∅ →
    ∀ a ∈ W, ∀ ξ ∈ W, ∀ d ∈ Γ, apply r i = ZFSet.pair a (ZFSet.pair ξ d) →
      j = apply e (ZFSet.pair a (ZFSet.pair ξ (add d (active g H ξ)))))
  have hp : Definable2 V P := by
    unfold P add active
    zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff]
  have hex (i) (hi : i ∈ W) : ∃ j ∈ W, P i j := by
    by_cases h : i = ∅
    · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
    obtain ⟨a, ha, ξ, hξ, t, ht, rfl⟩ := n.dec _ hi h
    have ht' := add_fin hw ht (active_mem hg H ξ)
    refine ⟨_, (n.enc _ ha _ hξ _ ht').1, fun h' ↦ (h h').elim, ?_⟩
    intro _ a' _ ξ' _ t' _ he'
    obtain ⟨rfl, he''⟩ := ZFSet.pair_inj.mp ((n.enc _ ha _ hξ _ ht).2.2.symm.trans he')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
    rfl
  obtain ⟨f, hf, hff, hf'⟩ := exists_selector_of_definable hw hw hp hex
  refine ⟨f, (mem_funsIn hw hw).mpr ⟨hf, hff⟩,
    (hf' _ (omega_subset_aleph1In ZFSet.omega_zero)).1 rfl, fun a ha ξ hξ t ht ↦ ?_⟩
  obtain ⟨hi, hn, he'⟩ := n.enc _ ha _ hξ _ ht
  exact (hf' _ hi).2 hn _ ha _ hξ _ ht he'

theorem table (hc : C ∈ V) (ht : T ∈ V) :
    ∃ Y ∈ V, dom Y = T ∧ ∀ β ∈ T, ∀ g ∈ Γ, ZFSet.IsFunc W W (apply (apply Y β) g) ∧
      Adjusts V e (apply C β) g (apply (apply Y β) g) := by
  have hw := aleph1In_mem (M := V)
  have hg := finSubsetsIn_mem hw
  have hf := funsIn_mem hw hw
  have he := n.mem
  have hd : Definable2 V (fun β y ↦
      ∀ g ∈ Γ, Adjusts V e (apply C β) g (apply y g)) := by
    unfold Adjusts add active
    zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff]
  obtain ⟨Y, hy, hyf, hy'⟩ := exists_selector_of_definable ht (funsIn_mem hg hf) hd
    fun β hb ↦ by
      have hm := apply_mem hc (trans ht hb)
      have h : Definable2 V (Adjusts V e (apply C β)) := by
        unfold Adjusts add active
        zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff]
      obtain ⟨y, h', hf', he'⟩ := exists_selector_of_definable hg hf h fun _ ↦ n.perm hm
      exact ⟨y, (mem_funsIn hg hf).mpr ⟨h', hf'⟩, he'⟩
  exact ⟨Y, hy, dom_eq_of_isFunc hyf, fun β hb g h ↦ ⟨((mem_funsIn hw hw).mp
    (apply_mem_codomain ((mem_funsIn hg hf).mp (apply_mem_codomain hyf hb)).2 h)).2,
      hy' β hb g h⟩⟩

end Numbers

end TopologyByExample.Forcing.OrbitTower
