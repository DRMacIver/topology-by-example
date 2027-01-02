/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Cylinders
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProductsHalf
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The first two α-properties coincide on branch compacta

An α₁.₅ witness for the rows of refined cylinders yields a single
eventual bound for any lower semicontinuous coordinates. Conversely,
the last hit of each branch by each row gives lower semicontinuous
coordinates. Bounding these provides an α₁ witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal CardinalCharacteristics

variable {T : Set Bits}

/-- Encode the coordinates into disjoint rows and use a cofinite
capture of infinitely many rows to bound all the coordinates. -/
theorem bounded_of_half (h : Space .half (branches T).compactum)
    (g : T → ℕ → ℕ) (hg : ∀ i, LowerSemicontinuous fun x ↦ g x i) :
    IsEventuallyBounded (range g) := by
  obtain ⟨S, hd, ha, he⟩ := encode hg
  let A := range (branches T).trace
  have ham : ∃ B, Avoids A B ∧ ∀ i, ∃ j ≥ i, (S j \ B).Finite := by
    let := topology A
    obtain ⟨I, -, hi, B, hb, hc⟩ := half_rows ((Psi.space_iff
      (branches T).almostDisjoint).mp h) 0 S
      (fun j ↦ ⟨to_countable _, (converges_iff A _).mpr (ha j)⟩) hd infinite_univ
    refine ⟨B, (converges_iff A _).mp hb, fun i ↦ ?_⟩
    obtain ⟨j, hj, h'⟩ := hi.exists_gt i
    exact ⟨j, h'.le, hc j hj⟩
  obtain ⟨B, hb, hj⟩ := ham
  choose j hle hfin using hj
  let d (p : ℕ) := (FullTree.repr p).2
  choose b hb' using fun i ↦ ((hfin i).image d).bddAbove
  refine ⟨fun i ↦ max (b i + 1) i, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨N, hN⟩ := ((hb _ (mem_range_self x)).image d).bddAbove
  filter_upwards [eventually_gt_atTop N] with i hi
  apply le_of_not_gt
  intro h'
  obtain ⟨k, hk, hp⟩ := he i _ (hle i) x _ h'
  have hlen : d (prefixCode x.val k) = k := FullTree.repr_length _ _
  by_cases hm : prefixCode x.val k ∈ B
  · have hnk := hN (mem_image_of_mem d ⟨hm, mem_range_self k⟩)
    rw [hlen] at hnk
    exact hi.not_ge ((le_max_right _ _).trans (hk.trans hnk))
  have hbk := hb' i (mem_image_of_mem d ⟨hp, hm⟩)
  rw [hlen] at hbk
  exact (Nat.not_succ_le_self _) ((le_max_left _ _).trans (hk.trans hbk))

/-- Lower semicontinuous coordinates suffice to test α₁ on any
family of branches. No regularity of the set of labels is assumed. -/
theorem one_of_bounded (h : ∀ g : T → ℕ → ℕ,
    (∀ i, LowerSemicontinuous fun x ↦ g x i) → IsEventuallyBounded (range g)) :
    Space .one (branches T).compactum := by
  let A := range (branches T).trace
  apply (Psi.space_iff_selects (branches T).almostDisjoint (converges_iff A)).mpr
  intro s hs _
  have ha (n) : Avoids A (s n) := (converges_iff A _).mp (hs n).2.2
  let R (x : T) (n : ℕ) := insert 0 (s n ∩ (branches T).trace x)
  have hr (x n) : BddAbove (R x n) := ((ha n _ (mem_range_self x)).insert 0).bddAbove
  let g (x : T) (n : ℕ) := sSup (R x n)
  have hg (n) : LowerSemicontinuous fun x ↦ g x n := by
    refine lowerSemicontinuous_iff_isOpen_preimage.mpr fun m ↦
      isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨p, hp, hmp⟩ := (lt_csSup_iff (hr x n) (insert_nonempty _ _)).mp hx
    rcases hp with rfl | ⟨hp, k, rfl⟩
    · exact (Nat.not_lt_zero _ hmp).elim
    have ho := branches.isOpen_codes (X := T) (s n ∩ Ioi m) k
    refine mem_of_superset (ho.mem_nhds (show _ from ⟨hp, hmp⟩)) fun y hy ↦ ?_
    exact hy.2.trans_le (le_csSup (hr y n) (.inr ⟨hy.1, mem_range_self k⟩))
  obtain ⟨b, hb⟩ := h g hg
  let B := ⋃ n, s n \ Iic (b n)
  have hfin (n) : (s n \ B).Finite :=
    (finite_Iic (b n)).subset fun _ h' ↦ by_contra fun hn ↦
      h'.2 (mem_iUnion.mpr ⟨n, h'.1, hn⟩)
  refine ⟨B, iUnion_mono fun _ ↦ sdiff_subset, to_countable _,
    fun h' ↦ (hs 0).2.1 (.of_sdiff (hfin 0) h'), (converges_iff A _).mpr ?_, hfin⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hb _ (mem_range_self x))
  refine ((finite_Iio N).biUnion fun n _ ↦ ha n _ (mem_range_self x)).subset fun p hp ↦ ?_
  obtain ⟨n, hn, h'⟩ := mem_iUnion.mp hp.1
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hi ↦
    h' ((le_csSup (hr x n) (.inr ⟨hn, hp.2⟩)).trans (hN n hi)), hn, hp.2⟩

/-- No family of ordinary binary branches gives the first gap. -/
theorem half_iff_one :
    Space .half (branches T).compactum ↔ Space .one (branches T).compactum :=
  ⟨fun h ↦ one_of_bounded (bounded_of_half h), one_half⟩

end TopologyByExample.Alpha.Branch
