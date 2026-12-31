/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Copies
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Transporting the product test

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitProduct

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I R S T X w i j : ZFSet.{u}} {P Q U : ForcingPoset V}

local notation "W" => aleph1In V

/-- Interchange the two coordinates of the test. -/
theorem Linked.swap (h : Linked V I R S) (hi : I ∈ V) : Linked V I S R := by
  intro f hf hall
  let F := ZFSet.pairSep (fun i p ↦ ∃ a ∈ I, ∃ b ∈ I, p = ZFSet.pair b a ∧
    ZFSet.pair i (ZFSet.pair a b) ∈ f) I (ZFSet.prod I I)
  have hF : F ∈ V := pairSep_mem (by zfdef) hi (prod_mem hi hi)
  have all (i) (h : i ∈ I) : ∃ a ∈ I, ∃ b ∈ I, ZFSet.pair i (ZFSet.pair a b) ∈ F := by
    obtain ⟨a, ha, b, hb, hh⟩ := hall i h
    exact ⟨b, hb, a, ha, pair_mem_pairSep.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hb, ha⟩,
      a, ha, b, hb, rfl, hh⟩⟩
  obtain ⟨i, h₁, j, h₂, hn, a, ha, b, hb, x, hx, y, hy, h₃, h₄, hr, hs⟩ := h _ hF all
  obtain ⟨-, -, u, -, v, -, eq, hp⟩ := pair_mem_pairSep.mp h₃
  obtain ⟨-, -, u', -, v', -, eq', hq⟩ := pair_mem_pairSep.mp h₄
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq'
  exact ⟨_, h₁, _, h₂, hn, _, hb, _, ha, _, hy, _, hx, hp, hq, hs, hr⟩

/-- Reflect the test along an incompatibility-preserving relation. -/
theorem Linked.pull (h : Linked V I R S) (hi : I ∈ V)
    {D : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V D)
    (ht : ∀ a ∈ I, ∃ b ∈ I, D a b)
    (he : ∀ a ∈ I, ∀ b ∈ I, ∀ i ∈ I, ∀ j ∈ I, D a i → D b j → Meet I R i j → Meet I T a b) :
    Linked V I T S := by
  intro f hf hall
  let F := ZFSet.pairSep (fun i p ↦ ∃ a ∈ I, ∃ b ∈ I, ∃ t ∈ I, p = ZFSet.pair t b ∧
    ZFSet.pair i (ZFSet.pair a b) ∈ f ∧ D a t) I (ZFSet.prod I I)
  have hF : F ∈ V := pairSep_mem (by zfdef [hd]) hi (prod_mem hi hi)
  have all (i) (h : i ∈ I) : ∃ a ∈ I, ∃ b ∈ I, ZFSet.pair i (ZFSet.pair a b) ∈ F := by
    obtain ⟨a, ha, b, hb, hh⟩ := hall i h
    obtain ⟨t, ht, he⟩ := ht a ha
    exact ⟨t, ht, b, hb, pair_mem_pairSep.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩,
      a, ha, b, hb, t, ht, rfl, hh, he⟩⟩
  obtain ⟨i, h₁, j, h₂, hn, a, ha, b, hb, x, hx, y, hy, h₃, h₄, hr, hs⟩ := h _ hF all
  obtain ⟨-, -, u, hu, v, -, t, -, eq, hp, hd⟩ := pair_mem_pairSep.mp h₃
  obtain ⟨-, -, u', hu', v', -, t', -, eq', hq, hd'⟩ := pair_mem_pairSep.mp h₄
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq'
  exact ⟨_, h₁, _, h₂, hn, _, hu, _, hb, _, hu', _, hy, hp, hq,
    he _ hu _ hu' _ ha _ hx hd hd' hr, hs⟩

theorem Linked.of_copy (h : Linked V I R (copy I w S)) (hi : I ∈ V)
    (hw : w ∈ V) (hl : Labels I w) : Linked V I R S := by
  apply Linked.swap _ hi
  refine (h.swap hi).pull hi (D := fun a i ↦ apply w i = a) (by zfdef) hl.onto ?_
  rintro _ _ _ _ _ _ _ _ rfl rfl ⟨t, ht, h₁, h₂⟩
  exact ⟨_, hl.value ht, (pair_copy.mp h₁).2.2, (pair_copy.mp h₂).2.2⟩

end TopologyByExample.Forcing.OrbitReserve
