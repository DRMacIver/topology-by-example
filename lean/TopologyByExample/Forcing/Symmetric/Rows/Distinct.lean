/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Basic

/-!
# Reading a generic binary matrix

A condition decides every bit in its domain. Given two rows we can find
a fresh column and force different values there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] (R : RowForcing M)
  {G : Set ZFSet.{u}} {i j n p : ZFSet.{u}}

theorem read_bit (hG : IsGeneric R.poset G) (hp : p ∈ G)
    (hi : i ∈ R.I) (hn : n ∈ R.J) {b : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair i n) b ∈ p) :
    n ∈ val G (R.row i) ↔ b = zfNat 1 := by
  rw [R.mem_val_row hG]
  constructor
  · rintro ⟨-, hb⟩
    obtain ⟨r, hr, hrp, hrb⟩ := hG.directed hp hb
    have hf := (R.mem_iff.mp (hG.subset hr)).2.2.1
    exact hf.2 _ _ _ ((R.le_iff.mp hrp).2.2 h)
      ((R.le_iff.mp hrb).2.2 (ZFSet.mem_singleton.mpr rfl))
  · rintro rfl
    exact ⟨hn, hG.upward hp (R.bit_mem hi hn) (R.le_iff.mpr
      ⟨hG.subset hp, R.bit_mem hi hn, fun _ hz ↦ (ZFSet.mem_singleton.mp hz).symm ▸ h⟩)⟩

/-- There is a column completely untouched by a condition. -/
theorem fresh_column (hp : p ∈ R.poset.P) :
    ∃ n ∈ R.J, ∀ i, ZFSet.pair i n ∉ dom p := by
  obtain ⟨hm, _, _, hc⟩ := R.mem_iff.mp hp
  have hd := dom_mem hm
  obtain ⟨n, hn, he⟩ := R.conditions.fresh R.cols_mem (ran_mem hd)
    R.wide (R.conditions.ran hd hc)
  exact ⟨n, hn, fun i h ↦ he (mem_ran.mpr ⟨i, h⟩)⟩

/-- Distinct rows give distinct subsets in every generic. -/
theorem row_ne (hG : IsGeneric R.poset G) (hi : i ∈ R.I)
    (hj : j ∈ R.I) (hne : i ≠ j) : val G (R.row i) ≠ val G (R.row j) := by
  have him := trans R.rows_mem hi
  have hjm := trans R.rows_mem hj
  have hJ := R.cols_mem
  have h0 := zfNat_mem (M := M) 0
  have h1 := zfNat_mem (M := M) 1
  obtain ⟨p, hp, ⟨n, hn, h, k⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ ∃ n ∈ R.J, ZFSet.pair (ZFSet.pair i n) (zfNat 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair j n) (zfNat 0) ∈ p) (by zfdef) (by
      intro p hp _
      obtain ⟨n, hn, he⟩ := R.fresh_column hp
      obtain ⟨q, hq, h⟩ := exists_split_of_insert R.le_iff
        (fun _ hp _ hx hxp _ hb ↦ R.extend hp hx hxp hb)
        ⟨n, hn, he i, he j⟩ hp hi hj hne
      exact ⟨q, hq.mem_left, hq, h⟩)
  intro e
  have h' := (R.read_bit hG hp hi hn h).mpr rfl
  rw [e] at h'
  exact Nat.zero_ne_one (zfNat_injective ((R.read_bit hG hp hj hn k).mp h'))

theorem row_inj (hG : IsGeneric R.poset G) (hi : i ∈ R.I)
    (hj : j ∈ R.I) (h : R.row i = R.row j) : i = j :=
  by_contra fun hn ↦ R.row_ne hG hi hj hn (congrArg (val G) h)

end TopologyByExample.Forcing.Symmetric.RowForcing
