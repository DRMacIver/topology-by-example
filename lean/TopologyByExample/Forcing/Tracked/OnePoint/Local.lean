/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.OnePoint.Base
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect

/-!
# The original local bases and the extra point

A finite union of sets of the system is compact. Any point outside
it therefore has a neighbourhood disjoint from it. The original
local bases suffice at every point of the dense space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.OnePoint

open TransitiveModel SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H a n c b x : ZFSet.{u}}
  (h : IsDenseSystemIn V H)

include h

theorem cov_sub (hc : Cov V H c x) : x ∈ aleph1In V := by
  obtain ⟨_, _, _, _, _, hx⟩ := hc
  exact (h.nb_mem hx).2

theorem mem_block : x ∈ block V H c ↔ Cov V H c x :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun hc ↦ sub (cov_sub h hc))

theorem block_sub : block V H c ⊆ aleph1In V :=
  fun _ hx ↦ cov_sub h (ZFSet.mem_sep.mp hx).2

theorem mem_unit (ha : a ∈ aleph1In V) (hn : n ∈ ZFSet.omega.{u}) :
    x ∈ unit V H a n ↔ Nb H a n x := by
  rw [unit, mem_block h]
  refine ⟨?_, fun hx ↦ ⟨a, ha, n, hn, ZFSet.mem_singleton.mpr rfl, hx⟩⟩
  rintro ⟨a', -, n', -, hp, hx⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hp)
  exact hx

theorem center (ha : a ∈ aleph1In V) (hn : n ∈ ZFSet.omega.{u}) :
    a ∈ unit V H a n :=
  (mem_unit h ha hn).mpr (h.2.1 a ha n hn)

theorem extra_compl : aleph1In V ∈ carrier V \ block V H c :=
  ZFSet.mem_sdiff.mpr ⟨extra, fun hx ↦ ZFSet.mem_irrefl _ (block_sub h hx)⟩

theorem extra_basic (hH : H ∈ V) (hb : b ∈ base V H) (hp : aleph1In V ∈ b) :
    ∃ c ∈ codes V, b = carrier V \ block V H c := by
  obtain ⟨c, hc, hbc | hbc⟩ := (mem_base hH).mp hb
  · exact (ZFSet.mem_irrefl _ (block_sub h (hbc ▸ hp))).elim
  exact ⟨c, hc, hbc⟩

theorem tail (hH : H ∈ V) (hb : b ∈ base V H) (hp : aleph1In V ∈ b) :
    ∃ a ∈ aleph1In V, ∀ x ∈ aleph1In V, a ∈ x → x ∈ b := by
  obtain ⟨c, hc, rfl⟩ := extra_basic h hH hb hp
  obtain ⟨a, ha, ht⟩ := exists_bound_cov (fun _ _ _ hn _ he ↦ h.nb_le hn he) hc
  exact ⟨a, ha, fun x hx hax ↦ ZFSet.mem_sdiff.mpr ⟨sub hx,
    fun he ↦ ZFSet.mem_asymm hax (ht x ((mem_block h).mp he))⟩⟩

/-- The original neighbourhoods suffice at each point below the extra point. -/
theorem local_base (hH : H ∈ V) (hx : x ∈ aleph1In V) (hb : b ∈ base V H) (hxb : x ∈ b) :
    ∃ m : ℕ, ∀ y, Nb H x (zfNat m) y → y ∈ b := by
  obtain ⟨c, hc, rfl | rfl⟩ := (mem_base hH).mp hb
  · obtain ⟨a, ha, n, hn, hp, hnx⟩ := (mem_block h).mp hxb
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, hm⟩ := h.exists_nb_subset hnx
    exact ⟨m, fun y hy ↦ (mem_block h).mpr ⟨a, ha, _, hn, hp, hm y hy⟩⟩
  obtain ⟨m, hm⟩ := h.exists_nb_disjoint (h.cpt_cov (mem_codes.mp hc).2) hx
    (fun he ↦ (ZFSet.mem_sdiff.mp hxb).2 ((mem_block h).mpr he))
  exact ⟨m, fun y hy ↦ ZFSet.mem_sdiff.mpr ⟨sub (h.nb_mem hy).2,
    fun he ↦ hm y ((mem_block h).mp he) hy⟩⟩

theorem open_subspace (hH : H ∈ V) (x) (hx : x ∈ aleph1In V) :
    ∃ b ∈ base V H, x ∈ b ∧ b ⊆ aleph1In V :=
  ⟨_, unit_basic hH hx (zfNat_mem_omega 0), center h hx (zfNat_mem_omega 0), block_sub h⟩

theorem adh_iff {D : ZFSet.{u}} (hH : H ∈ V) (hx : x ∈ aleph1In V) :
    (space V H).Adh D x ↔ ∀ n ∈ ZFSet.omega.{u}, ∃ y ∈ D, Nb H x n y := by
  constructor
  · intro had n hn
    obtain ⟨y, hy, hm⟩ := had _ (unit_basic hH hx hn) (center h hx hn)
    exact ⟨y, hy, (mem_unit h hx hn).mp hm⟩
  intro had b hb hxb
  obtain ⟨m, hm⟩ := local_base h hH hx hb hxb
  obtain ⟨y, hy, hm'⟩ := had _ (zfNat_mem_omega m)
  exact ⟨y, hy, hm y hm'⟩

/-- A subset adheres to the extra point exactly when no finite union
of the original neighbourhoods covers it. -/
theorem adh_extra_iff {D : ZFSet.{u}} (hH : H ∈ V) (hs : D ⊆ aleph1In V) :
    (space V H).Adh D (aleph1In V) ↔ ∀ c ∈ codes V, ∃ y ∈ D, ¬ Cov V H c y := by
  constructor
  · intro had c hc
    obtain ⟨y, hy, hm⟩ := had _ (compl_basic hH hc) (extra_compl h)
    exact ⟨y, hy, fun he ↦ (ZFSet.mem_sdiff.mp hm).2 ((mem_block h).mpr he)⟩
  intro had b hb hp
  obtain ⟨c, hc, rfl⟩ := extra_basic h hH hb hp
  obtain ⟨y, hy, hm⟩ := had c hc
  exact ⟨y, hy, ZFSet.mem_sdiff.mpr ⟨sub (hs hy), fun he ↦ hm ((mem_block h).mp he)⟩⟩

end TopologyByExample.Forcing.Tracked.OnePoint
