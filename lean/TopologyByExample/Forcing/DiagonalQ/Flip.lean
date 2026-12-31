/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Stages
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A complemented real

The Cohen decisions on the initial coordinate give a ground table for a real.
Translating the full generic filter moves the coordinate by the same permutation,
so the singleton change at each bit reverses its value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel Book Orbit

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {p : Plan M₀ M d}
  {B : Book M} {G : Set ZFSet.{u}} {i f : ZFSet.{u}}

local notation "ω" => ZFSet.omega
local notation "κ" => aleph2In M.carrier
local notation "Γ" => finSubsetsIn M.carrier ω
local notation "ℙ" => B.poset B.index_top

private theorem decisions {b : ZFSet.{u}} (hb : b ∈ M.carrier) :
    ∃ D ∈ M.carrier, ∀ G, IsGeneric ℙ G → ∀ n ∈ ω,
      (∃ q ∈ G, q ∈ apply D n) ↔ ∃ i ∈ B.coord G ∅, i ∈ apply b n := by
  let Q (n q : ZFSet.{u}) := ∃ i ∈ aleph1In M.carrier, ZFSet.pair ∅ i ∈ q ∧ i ∈ apply b n
  have hw := aleph1In_mem (M := M.carrier)
  have hq : Definable2 M.carrier Q := by unfold Q; zfdef
  have hp := (ℙ).P_mem
  obtain ⟨D, hd, _, ht⟩ := exists_selector_of_definable omega_mem (powersetIn_mem hp)
    (P := fun n X ↦ ∀ q ∈ (ℙ).P, q ∈ X ↔ Q n q) (by zfdef [hq]) fun n hn ↦ by
      have hn' := trans (omega_mem (M := M.carrier)) hn
      exact ⟨ZFSet.sep (Q n) (ℙ).P, (mem_powersetIn hp).mpr
        ⟨sep_mem_of_definable (by zfdef [hq]) hp, ZFSet.sep_subset⟩,
        fun q h ↦ by simp [ZFSet.mem_sep, h]⟩
  refine ⟨D, hd, fun G hg n hn ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨q, hq, h⟩
    obtain ⟨i, hi, hqi, hb⟩ := (ht n hn _ (hg.subset hq)).mp h
    exact ⟨_, mem_coord.mpr ⟨hi, q, hq, hqi⟩, hb⟩
  rintro ⟨i, hi, hb⟩
  obtain ⟨h, q, hq, hqi⟩ := mem_coord.mp hi
  exact ⟨_, hq, (ht n hn _ (hg.subset hq)).mpr ⟨_, h, hqi, hb⟩⟩

namespace Follows

variable (h : Follows p B)
include h

private theorem forward (hg : IsGeneric ℙ G) (hf : f ∈ Γ) (hi : i ∈ B.coord G ∅) :
    apply (apply p.ρ f) i ∈ B.coord (move ℙ p.A f G) ∅ := by
  obtain ⟨hw, q, hq, hqi⟩ := mem_coord.mp hi
  have hp : q ∈ fsDomain M.carrier κ := hg.subset hq
  have hd := mem_dom.mpr ⟨i, hqi⟩
  have hd' : ∅ ∈ dom (apply (apply p.A f) q) := by rwa [p.table.support hf hp]
  refine mem_coord.mpr ⟨p.coin.perm.mem hf hw, _, (h.action.back hf hp).mpr hq, ?_⟩
  have hm := pair_apply_mem ((mem_fsDomain aleph2In_mem).mp (p.table.point hf hp)).2.2.1 hd'
  rwa [p.table.value hf hp hd, slot_in p.lists.zero,
    apply_eq_of_mem ((mem_fsDomain aleph2In_mem).mp hp).2.2.1 hqi] at hm

theorem flip (hg : IsGeneric ℙ G) : ∃ D ∈ M.carrier, ∀ n ∈ ω,
    (∃ q ∈ G, q ∈ apply D n) ↔ ¬ ∃ q ∈ move ℙ p.A {n} G, q ∈ apply D n := by
  obtain ⟨D, hd, hD⟩ := decisions (B := B) p.coin.bits
  have h0 : ∅ ∈ κ := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hi := B.index_lt h0
  have hk := res_generic B.index_top hi (B.index_subset hi) hg
  have := ext_model hi hk
  have hH := coord_generic B.index_top hg h0 (h.good h0)
  rw [h.coin _ h0 p.lists.zero _ hk] at hH
  refine ⟨D, hd, fun n hn ↦ ?_⟩
  have hf : ({n} : ZFSet.{u}) ∈ Γ := singleton_mem_finSubsetsIn omega_mem hn
  have hg' := h.action.generic hf hg
  rw [hD _ hg _ hn, hD _ hg' _ hn,
    p.coin.flip _ (subset_ext hi hk) _ hH _ hn]
  refine not_congr ⟨fun ⟨i, hi, hi'⟩ ↦ ⟨_, h.forward hg hf hi, hi'⟩, ?_⟩
  rintro ⟨i, hi, hi'⟩
  have hi'' := h.forward hg' hf hi
  rw [h.action.move_mul hf hf, add_self, h.action.move_empty hg] at hi''
  exact ⟨_, hi'', by rwa [p.coin.perm.twice hf (mem_coord.mp hi).1]⟩

end Follows

end TopologyByExample.Forcing.DiagonalQ
