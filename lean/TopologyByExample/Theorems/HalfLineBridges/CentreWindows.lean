/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.FirstCircle
import Mathlib.Tactic.Linarith

/-!
# An interval and two sides at each centre

Use the curve for the first basic set at a centre. The sides meet the
initial chart near the two marks at the ends of the curve.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf] (x : X)

/-- Curve for the first neighbourhood. -/
def run : ℝ → Space T := ((supply T).tiles x 0).path.run

theorem run_inj : InjOn (run T x) (Icc 0 1) := ((supply T).tiles x 0).path.inj

theorem run_mid : run T x (1 / 2) = embed T x := (supply T).centre x 0

theorem run_nhds (t : ℝ) (ht : t ∈ Ioo (0 : ℝ) 1) :
    map (run T x) (𝓝 t) = 𝓝 (run T x t) := by
  rw [nhds_eq]
  exact (supply T).follows (fits T) x 0 t ht

theorem start_anchor :
    (run T x '' Ioo 0 (1 / 2) ∩ (root T).set).Nonempty := by
  have hh : (root T).set ∈ ((supply T).tiles x 0).path.fromFirst := by
    rw [((supply T).tiles x 0).starts]
    change {t : ℝ | blocks T (block (((supply T).tiles x 0).source, false) t) ∈ (root T).set} ∈
      𝓝[≤] 1
    exact mem_of_superset univ_mem fun t _ ↦ block_mem T _ t
  have hr : run T x ⁻¹' (root T).set ∈ 𝓝[>] (0 : ℝ) :=
    nhdsWithin_mono _ Ioi_subset_Ici_self hh
  obtain ⟨t, ht, hm⟩ := Filter.nonempty_of_mem
    (inter_mem (Ioo_mem_nhdsGT (show (0 : ℝ) < 1 / 2 by norm_num)) hr)
  exact ⟨_, ⟨t, ht, rfl⟩, hm⟩

theorem end_anchor :
    (run T x '' Ioo (1 / 2) 1 ∩ (root T).set).Nonempty := by
  have hh : (root T).set ∈ ((supply T).tiles x 0).path.toLast := by
    rw [((supply T).tiles x 0).ends]
    change {t : ℝ | blocks T (block (((supply T).tiles x 0).target, true) t) ∈ (root T).set} ∈
      𝓝[≤] 1
    exact mem_of_superset univ_mem fun t _ ↦ block_mem T _ t
  have hr : run T x ⁻¹' (root T).set ∈ 𝓝[<] (1 : ℝ) :=
    nhdsWithin_mono _ Iio_subset_Iic_self hh
  obtain ⟨t, ht, hm⟩ := Filter.nonempty_of_mem
    (inter_mem (Ioo_mem_nhdsLT (show (1 : ℝ) / 2 < 1 by norm_num)) hr)
  exact ⟨_, ⟨t, ht, rfl⟩, hm⟩

/-- Whole open interval of the curve. -/
def patch {a b : ℝ} (h : a < b) (hs : Ioo a b ⊆ Ioo (0 : ℝ) 1) :=
  Patch.window (Ioo a b) isOpen_Ioo (convex_Ioo _ _) (nonempty_Ioo.mpr h) (run T x)
    ((run_inj T x).mono (hs.trans Ioo_subset_Icc_self)) (fun t ht ↦ run_nhds T x t (hs ht))

theorem start_subset : Ioo (0 : ℝ) (1 / 2) ⊆ Ioo 0 1 :=
  Ioo_subset_Ioo_right (by norm_num)

theorem end_subset : Ioo ((1 : ℝ) / 2) 1 ⊆ Ioo 0 1 :=
  Ioo_subset_Ioo_left (by norm_num)

/-- Add a centre in the prescribed interval. -/
def centre : Addition (root T).set where
  body := patch T x zero_lt_one Subset.rfl
  left := patch T x (by norm_num) start_subset
  right := patch T x (by norm_num) end_subset
  disjoint := by
    apply disjoint_left.mpr
    rintro _ ⟨s, hs, rfl⟩ ⟨t, ht, he⟩
    have h := run_inj T x (Ioo_subset_Icc_self (end_subset ht))
      (Ioo_subset_Icc_self (start_subset hs)) he
    exact hs.2.not_ge (h ▸ ht.1.le)
  includes := union_subset (image_mono start_subset) (image_mono end_subset)
  meets_left := start_anchor T x
  meets_right := end_anchor T x

theorem centre_mem : embed T x ∈ (centre T x).body.set :=
  ⟨1 / 2, by norm_num, run_mid T x⟩

theorem centre_sides {y : Space T} (hy : y ∈ (centre T x).body.set) :
    y ≠ embed T x ↔ y ∈ (centre T x).left.set ∨ y ∈ (centre T x).right.set := by
  obtain ⟨t, ht, rfl⟩ := hy
  rw [← run_mid]
  constructor
  · intro h
    rcases lt_or_gt_of_ne (show t ≠ 1 / 2 from fun he ↦ h (congrArg _ he)) with h | h
    · exact Or.inl ⟨t, ⟨ht.1, h⟩, rfl⟩
    exact Or.inr ⟨t, ⟨h, ht.2⟩, rfl⟩
  have hh : (1 : ℝ) / 2 ∈ Icc (0 : ℝ) 1 := by norm_num
  rintro (⟨s, hs, he⟩ | ⟨s, hs, he⟩) hm
  · exact hs.2.ne (run_inj T x (Ioo_subset_Icc_self (start_subset hs)) hh (he.trans hm))
  exact hs.1.ne' (run_inj T x (Ioo_subset_Icc_self (end_subset hs)) hh (he.trans hm))

end Bands

end TopologyByExample.HalfLineBridges
