/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Cofinal

/-!
# Adjoining a subset of the natural numbers to an algebra

The elements after adjoining `x` choose an old set on `x` and another off
`x`. Thus only a pair of old cuts is needed to determine any new cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B x y a b c d i : ZFSet.{u}}

/-- Use `a` on `x` and `b` off `x`. -/
def mix (x a b : ZFSet.{u}) := (a ∩ x) ∪ (b \ x)

theorem mem_mix : i ∈ mix x a b ↔ (i ∈ a ∧ i ∈ x) ∨ (i ∈ b ∧ i ∉ x) := by
  simp only [mix, ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_sdiff]

theorem mix_mem (hx : x ∈ subsets V) (ha : a ∈ subsets V) (hb : b ∈ subsets V) :
    mix x a b ∈ subsets V := by
  obtain ⟨hm, -⟩ := mem_subsets.mp hx
  obtain ⟨ha, has⟩ := mem_subsets.mp ha
  obtain ⟨hb, hbs⟩ := mem_subsets.mp hb
  exact mem_subsets.mpr ⟨union_mem (inter_mem ha hm) (sdiff_mem hb hm),
    fun _ h ↦ (mem_mix.mp h).elim (fun h ↦ has h.1) fun h ↦ hbs h.1⟩

@[simp] theorem mix_self (x a : ZFSet.{u}) : mix x a a = a := by
  ext i
  rw [mem_mix]
  tauto

theorem mix_self_of_sub (hx : x ⊆ ZFSet.omega) : mix x ZFSet.omega ∅ = x := by
  ext i
  rw [mem_mix]
  simp only [ZFSet.notMem_empty, false_and, or_false]
  exact ⟨And.right, fun h ↦ ⟨hx h, h⟩⟩

theorem mix_join (x a b c d : ZFSet.{u}) :
    mix x (a ∪ c) (b ∪ d) = mix x a b ∪ mix x c d := by
  ext i
  simp only [mem_mix, ZFSet.mem_union]
  tauto

theorem mix_compl (x a b : ZFSet.{u}) :
    mix x (ZFSet.omega \ a) (ZFSet.omega \ b) = ZFSet.omega \ mix x a b := by
  ext i
  simp only [mem_mix, ZFSet.mem_sdiff]
  tauto

theorem mix_compare (ha : a ⊆ ZFSet.omega) (hb : b ⊆ ZFSet.omega) :
    AlmostSubset (mix x a b) (mix x c d) ↔
      AlmostSubset (a \ c) (ZFSet.omega \ x) ∧ AlmostSubset (b \ d) x := by
  constructor
  · rintro ⟨k, hk, h⟩
    refine ⟨⟨k, hk, fun i hi hki ↦ ?_⟩, ⟨k, hk, fun i hi hki ↦ ?_⟩⟩
    · obtain ⟨hia, hnc⟩ := ZFSet.mem_sdiff.mp hi
      refine ZFSet.mem_sdiff.mpr ⟨ha hia, fun hix ↦ ?_⟩
      exact (mem_mix.mp (h i (mem_mix.mpr (.inl ⟨hia, hix⟩)) hki)).elim
        (fun h ↦ hnc h.1) (fun h ↦ h.2 hix)
    obtain ⟨hib, hnd⟩ := ZFSet.mem_sdiff.mp hi
    by_contra hix
    exact (mem_mix.mp (h i (mem_mix.mpr (.inr ⟨hib, hix⟩)) hki)).elim
      (fun h ↦ hix h.2) (fun h ↦ hnd h.1)
  rintro ⟨⟨k, hk, h⟩, l, hl, g⟩
  obtain ⟨m, hm, hkl⟩ := omega_max hk hl
  refine ⟨_, hm, fun i hi hmi ↦ mem_mix.mpr ?_⟩
  rcases mem_mix.mp hi with ⟨ha', hx⟩ | ⟨hb', hx⟩
  · refine .inl ⟨?_, hx⟩
    by_contra h'
    exact (ZFSet.mem_sdiff.mp
      (h _ (ZFSet.mem_sdiff.mpr ⟨ha', h'⟩) (hkl i (ha ha') hmi).1)).2 hx
  refine .inr ⟨?_, hx⟩
  by_contra h'
  exact hx (g _ (ZFSet.mem_sdiff.mpr ⟨hb', h'⟩) (hkl i (hb hb') hmi).2)

theorem mix_mono (ha : a ⊆ ZFSet.omega) (hb : b ⊆ ZFSet.omega) (hac : AlmostSubset a c)
    (hbd : AlmostSubset b d) : AlmostSubset (mix x a b) (mix x c d) := by
  obtain ⟨k, hk, h⟩ := hac
  obtain ⟨l, hl, g⟩ := hbd
  exact (mix_compare ha hb).mpr
    ⟨⟨_, hk, fun i hi hki ↦ by
      obtain ⟨hia, hnc⟩ := ZFSet.mem_sdiff.mp hi
      exact (hnc (h i hia hki)).elim⟩,
     ⟨_, hl, fun i hi hli ↦ by
      obtain ⟨hib, hnd⟩ := ZFSet.mem_sdiff.mp hi
      exact (hnd (g i hib hli)).elim⟩⟩

private theorem diff_union : AlmostSubset (a \ c) b ↔ AlmostSubset a (c ∪ b) := by
  constructor
  · rintro ⟨k, hk, h⟩
    refine ⟨k, hk, fun i hi hki ↦ ZFSet.mem_union.mpr (or_iff_not_imp_left.mpr fun h' ↦ ?_)⟩
    exact h i (ZFSet.mem_sdiff.mpr ⟨hi, h'⟩) hki
  rintro ⟨k, hk, h⟩
  refine ⟨k, hk, fun i hi hki ↦ ?_⟩
  obtain ⟨hia, hnc⟩ := ZFSet.mem_sdiff.mp hi
  exact (ZFSet.mem_union.mp (h i hia hki)).resolve_left hnc

theorem mix_cut (ha : a ⊆ ZFSet.omega) (hb : b ⊆ ZFSet.omega) :
    AlmostSubset (mix x a b) y ↔
      AlmostSubset a (y ∪ (ZFSet.omega \ x)) ∧ AlmostSubset b (y ∪ x) := by
  rw [← mix_self x y, mix_compare ha hb, diff_union, diff_union, mix_self]

end TopologyByExample.Forcing.TraceAut
