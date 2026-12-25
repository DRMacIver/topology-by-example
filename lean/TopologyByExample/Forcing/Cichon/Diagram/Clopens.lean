/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Coin
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Small clopens in Cantor space

The clopen subsets of a given open set that are decided by a fixed number
of bits increase to the whole set. For clopen sets compactness gives a single
length, so the numerical measure bound is enough to obtain a code.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

namespace Preparation.Random

open Set

/-- The largest union of length-n cylinders in U. -/
def inside (U : Set Bits) (n : ℕ) : Set Bits :=
  {x | PiNat.cylinder x n ⊆ U}

theorem inside_subset (U : Set Bits) (n : ℕ) : inside U n ⊆ U :=
  fun x hx => hx (PiNat.self_mem_cylinder x n)

theorem inside_mono (U : Set Bits) : Monotone (inside U) :=
  fun _ _ h x hx => (PiNat.cylinder_anti x h).trans hx

/-- Encode the length-n approximation by a finite set of words. -/
def words (U : Set Bits) (n : ℕ) : ClopenPiece := by
  classical
  exact ⟨n, Finset.univ.filter fun w => {x : Bits | (fun j : Fin n => x j) = w} ⊆ U⟩

theorem region_words (U : Set Bits) (n : ℕ) : region (words U n) = inside U n := by
  ext x
  classical
  change (fun j : Fin n => x j) ∈ (Finset.univ.filter fun w =>
    {x : Bits | (fun j : Fin n => x j) = w} ⊆ U) ↔ PiNat.cylinder x n ⊆ U
  rw [Finset.mem_filter, and_iff_right (Finset.mem_univ _)]
  suffices {y : Bits | (fun j : Fin n => y j) = fun j : Fin n => x j} = PiNat.cylinder x n by
    rw [this]
  ext y
  exact ⟨fun h i hi => congrFun h ⟨i, hi⟩,
    fun h => funext fun j => h j.val j.isLt⟩

theorem inside_clopen (U : Set Bits) (n : ℕ) : IsClopen (inside U n) :=
  region_words U n ▸ region_clopen (words U n)

theorem iUnion_inside {U : Set Bits} (hU : IsOpen U) : ⋃ n, inside U n = U := by
  refine Subset.antisymm (iUnion_subset (inside_subset U)) fun x hx => ?_
  obtain ⟨n, hn⟩ := PiNat.exists_disjoint_cylinder hU.isClosed_compl (notMem_compl_iff.mpr hx)
  exact mem_iUnion.mpr ⟨n, fun _ hy => notMem_compl_iff.mp fun hz => disjoint_left.mp hn hz hy⟩

theorem exists_region {C : Set Bits} (hc : IsClopen C) : ∃ c, region c = C := by
  obtain ⟨n, hn⟩ := hc.isClosed.isCompact.elim_directed_cover (inside C)
    (fun i => (inside_clopen C i).isOpen) (iUnion_inside hc.isOpen).ge (inside_mono C).directed_le
  exact ⟨words C n, (region_words C n).trans (Subset.antisymm (inside_subset _ _) hn)⟩

theorem exists_piece (n : ℕ) (C : Set Bits) (hc : IsClopen C)
    (hμ : μ.real C ≤ (2⁻¹ : ℝ) ^ n) : ∃ k, region (piece n k).val = C := by
  obtain ⟨c, rfl⟩ := exists_region hc
  rw [region_measure, inv_pow, inv_pow, ← div_eq_mul_inv, ← one_div,
    div_le_div_iff₀ (by positivity) (by positivity), one_mul] at hμ
  have hc' : c.2.card * 2 ^ n ≤ 2 ^ c.1 := by exact_mod_cast hμ
  obtain ⟨k, hk⟩ := piece_onto n ⟨c, hc'⟩
  exact ⟨k, by rw [hk]⟩

end Preparation.Random

end TopologyByExample.Forcing
