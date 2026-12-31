/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalCoin.Point
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading flips from the Cohen coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Coin

open TransitiveModel OrbitTree Hechler

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {c e π H i n : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V ZFSet.omega

theorem table (h : Labels V rndBinSeqs c e) :
    ∃ b ∈ V, ∀ n ∈ ZFSet.omega, ∀ i ∈ W, i ∈ apply b n ↔
      ZFSet.pair n (zfNat 1) ∈ apply e i := by
  have he := h.decoding
  have h1 := zfNat_mem (M := V) 1
  have hw := aleph1In_mem (M := V)
  let R (n I : ZFSet.{u}) :=
    ∀ i ∈ W, i ∈ I ↔ ZFSet.pair n (zfNat 1) ∈ apply e i
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨b, hb, -, hh⟩ := exists_selector_of_definable omega_mem (powersetIn_mem hw) hr (by
    intro n hn
    have hm := trans (M := V) omega_mem hn
    let I := ZFSet.sep (fun i ↦ ZFSet.pair n (zfNat 1) ∈ apply e i) W
    exact ⟨I, (mem_powersetIn hw).mpr
      ⟨sep_mem_of_definable (by zfdef) hw, ZFSet.sep_subset⟩, fun _ hi ↦
      ZFSet.mem_sep.trans (and_iff_right hi)⟩)
  exact ⟨b, hb, hh⟩

theorem flip_bit {b : ZFSet.{u}} (a : LabelAction V rndBinSeqs c e π)
    (hb : ∀ n ∈ ZFSet.omega, ∀ i ∈ W, i ∈ apply b n ↔ ZFSet.pair n (zfNat 1) ∈ apply e i)
    (hsub : V ⊆ N) (hh : IsGenericSet N W (order W e) H) (hn : n ∈ ZFSet.omega) :
    (∃ i ∈ H, i ∈ apply b n) ↔ ¬ ∃ i ∈ H, apply (apply π {n}) i ∈ apply b n := by
  have hg := singleton_mem_finSubsetsIn (M := V) aleph1In_mem (omega_subset_aleph1In hn)
  have he (i) (hi : i ∈ H) :
      apply (apply π {n}) i ∈ apply b n ↔
        ZFSet.pair n (zfNat 1) ∈ OrbitTree.flip {n} (apply e i) := by
    rw [hb _ hn _ (apply_mem_codomain (a.func_action _ hg) (hh.sub hi)),
      a.decode hg (hh.sub hi)]
  constructor
  · rintro ⟨i, hi, hi'⟩ ⟨j, hj, hj'⟩
    obtain ⟨k, hk, hki, hkj⟩ := hh.dir i hi j hj
    have h1 := (pair_order.mp hki).2.2 ((hb n hn i (hh.sub hi)).mp hi')
    have h2 := flip_mono (a.binary (apply_mem_codomain a.func (hh.sub hj)))
      (a.binary (apply_mem_codomain a.func (hh.sub hk))) (pair_order.mp hkj).2.2 {n}
      ((he j hj).mp hj')
    exact ((one_flip (mem_dom.mpr ⟨_, h1⟩)).mp h2).mp (ZFSet.mem_singleton.mpr rfl) h1
  intro h
  obtain ⟨i, hi, he'⟩ := above a.toLabels hsub hh hn
  refine ⟨i, hi, (hb n hn i (hh.sub hi)).mpr ?_⟩
  by_contra h'
  exact h ⟨_, hi, (he i hi).mpr ((one_flip he').mpr
    ⟨fun _ ↦ h', fun _ ↦ ZFSet.mem_singleton.mpr rfl⟩)⟩

end TopologyByExample.Forcing.DiagonalQ.Coin
