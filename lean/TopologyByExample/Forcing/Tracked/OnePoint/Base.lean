/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Space
public import TopologyByExample.Forcing.OstaszewskiFull.Basic

/-!
# The one-point compactification of a system of neighbourhoods

Adjoin the first uncountable ordinal itself. A base consists of
finite unions of sets of the system and their complements. Over
the extra point, the prescribed decreasing sets are ordinal tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.OnePoint

open TransitiveModel SubOstaszewski

section

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- The first uncountable ordinal together with its predecessors. -/
def carrier := insert (aleph1In V) (aleph1In V)

/-- The union of the sets with indices in a finite code. -/
def block (H c : ZFSet.{u}) := ZFSet.sep (Cov V H c) (carrier V)

/-- The finite unions and their complements. -/
def base (H : ZFSet.{u}) := ZFSet.sep (fun b ↦ ∃ c ∈ codes V,
    (∀ x ∈ carrier V, x ∈ b ↔ Cov V H c x) ∨
      (∀ x ∈ carrier V, x ∈ b ↔ ¬ Cov V H c x))
  (powersetIn V (carrier V))

/-- The one-point compactification with the ordinal tails. -/
def space (H : ZFSet.{u}) : Space.{u} :=
  ⟨carrier V, aleph1In V, {aleph1In V}, base V H,
    ZFSet.pairSep (fun q x ↦ ∃ a ∈ x, q = ZFSet.pair (aleph1In V) a)
      (ZFSet.prod {aleph1In V} (aleph1In V)) (aleph1In V)⟩

end

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H b c a n x p : ZFSet.{u}}

theorem carrier_mem : carrier V ∈ V := insert_mem aleph1In_mem aleph1In_mem

theorem mem_carrier : x ∈ carrier V ↔ x = aleph1In V ∨ x ∈ aleph1In V :=
  ZFSet.mem_insert_iff

theorem extra : aleph1In V ∈ carrier V := ZFSet.mem_insert _ _

theorem sub : aleph1In V ⊆ carrier V := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx

theorem block_mem (hH : H ∈ V) (hc : c ∈ codes V) : block V H c ∈ V := by
  have hcV := trans codes_mem hc
  have h1 := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  exact sep_mem_of_definable (by unfold Cov Nb; zfdef) carrier_mem

theorem internal (hH : H ∈ V) : (space V H).Internal V := by
  have hc := codes_mem (N := V)
  have hK := carrier_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  refine ⟨carrier_mem, aleph1In_mem, singleton_mem aleph1In_mem, ?_, ?_⟩
  · dsimp only [space, base]
    refine sep_mem_of_definable ?_ (powersetIn_mem hK)
    unfold Cov Nb
    zfdef
  · dsimp only [space]
    refine pairSep_mem ?_ (prod_mem (singleton_mem h1) h1) h1
    zfdef

theorem mem_base (hH : H ∈ V) : b ∈ base V H ↔
    ∃ c ∈ codes V, b = block V H c ∨ b = carrier V \ block V H c := by
  rw [base, ZFSet.mem_sep, mem_powersetIn carrier_mem]
  constructor
  · rintro ⟨⟨-, hs⟩, c, hc, h⟩
    refine ⟨c, hc, ?_⟩
    rcases h with h | h
    · left
      ext x
      rw [block, ZFSet.mem_sep]
      exact ⟨fun hx ↦ ⟨hs hx, (h x (hs hx)).mp hx⟩,
        fun hx ↦ (h x hx.1).mpr hx.2⟩
    right
    ext x
    rw [ZFSet.mem_sdiff, block, ZFSet.mem_sep]
    exact ⟨fun hx ↦ ⟨hs hx, fun he ↦ (h x he.1).mp hx he.2⟩,
      fun hx ↦ (h x hx.1).mpr fun he ↦ hx.2 ⟨hx.1, he⟩⟩
  · rintro ⟨c, hc, rfl | rfl⟩
    · exact ⟨⟨block_mem hH hc, ZFSet.sep_subset⟩, c, hc, .inl fun x hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩
    exact ⟨⟨sdiff_mem carrier_mem (block_mem hH hc), fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
      c, hc, .inr fun x hx ↦ by simp only [ZFSet.mem_sdiff, block, ZFSet.mem_sep, hx, true_and]⟩

theorem block_basic (hH : H ∈ V) (hc : c ∈ codes V) : block V H c ∈ base V H :=
  (mem_base hH).mpr ⟨c, hc, .inl rfl⟩

theorem compl_basic (hH : H ∈ V) (hc : c ∈ codes V) :
    carrier V \ block V H c ∈ base V H :=
  (mem_base hH).mpr ⟨c, hc, .inr rfl⟩

theorem basic_sub (hb : b ∈ base V H) : b ⊆ carrier V :=
  ((mem_powersetIn carrier_mem).mp (ZFSet.mem_sep.mp hb).1).2

theorem at_iff : (space V H).At p a x ↔
    p = aleph1In V ∧ a ∈ aleph1In V ∧ x ∈ aleph1In V ∧ a ∈ x := by
  unfold Space.At space
  dsimp only
  rw [pair_mem_pairSep, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  exact ⟨fun ⟨⟨hp, ha⟩, hx, i, hi, he⟩ ↦ ⟨hp, ha, hx, (ZFSet.pair_inj.mp he).2.symm ▸ hi⟩,
    fun ⟨hp, ha, hx, h⟩ ↦ ⟨⟨hp, ha⟩, hx, a, h, hp ▸ rfl⟩⟩

/-- A basic set with a single index. -/
def unit (V : Set ZFSet.{u}) [TransitiveModel V] (H a n : ZFSet.{u}) :=
  block V H {ZFSet.pair a n}

theorem single_code (ha : a ∈ aleph1In V) (hn : n ∈ ZFSet.omega.{u}) :
    {ZFSet.pair a n} ∈ codes V :=
  singleton_mem_finSubsetsIn (prod_mem aleph1In_mem omega_mem) (ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩)

theorem unit_basic (hH : H ∈ V) (ha : a ∈ aleph1In V) (hn : n ∈ ZFSet.omega.{u}) :
    unit V H a n ∈ base V H :=
  block_basic hH (single_code ha hn)

end TopologyByExample.Forcing.Tracked.OnePoint
