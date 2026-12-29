/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Codes

/-!
# A lower bound on the densities of a code

For a stable code the densities are eventually nonincreasing, since adding
the levels before its determining level makes it a tree. Approximation by
a stable code then gives a uniform positive lower bound at late levels for
every code that fails a fixed smallness test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S T : ZFSet.{u}} {r n m k : ℕ}

/-- Fill every level strictly below `k`. -/
def fill (k S : ZFSet.{u}) := ZFSet.sep (fun s ↦ k ⊆ dom s → s ∈ S) rndBinSeqs

theorem Reads.tree {k : ZFSet.{u}} (h : Reads k S) : rndIsTree (fill k S) := by
  refine ⟨ZFSet.sep_subset, fun s hs l hl hle ↦ ?_⟩
  obtain ⟨hs, ht⟩ := ZFSet.mem_sep.mp hs
  refine ZFSet.mem_sep.mpr ⟨prefix_mem hs hl hle, fun hkl ↦ ?_⟩
  rw [prefix_dom hs hl hle] at hkl
  exact (h.raise hl hkl s hs hle).mp (ht fun _ hx ↦ hle (hkl hx))

theorem density_fill (hr : r ≤ n) (S : ZFSet.{u}) :
    rndDensity (fill (zfNat r) S) n = rndDensity S n := by
  have he : rndLevelSet (fill (zfNat r) S) n = rndLevelSet S n := by
    ext v
    rw [mem_rndLevelSet, mem_rndLevelSet, fill, ZFSet.mem_sep, dom_eq_of_isFunc
      (rndOfFinBool_isFunc v)]
    exact ⟨fun h ↦ h.2 (zfNat_subset_iff.mpr hr), fun h ↦ ⟨node_mem v, fun _ ↦ h⟩⟩
  rw [rndDensity, rndDensity, he]

theorem Reads.antitone (h : Reads (zfNat r) S) (hr : r ≤ n) (hn : n ≤ m) :
    rndDensity S m ≤ rndDensity S n := by
  rw [← density_fill (hr.trans hn), ← density_fill hr S]
  exact rndDensity_antitone h.tree hn

theorem Code.lower_bound (h : Code V T) (hn : ¬ Tiny (zfNat k) T) :
    ∃ N : ℕ, ∀ n ≥ N, dyad (k + 1) ≤ rndDensity T n := by
  obtain ⟨S, hs, ht⟩ := h.approx _ (zfNat_mem_omega (k + 2))
  obtain ⟨_, r, hr, hr'⟩ := mem_blocks.mp hs
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
  obtain ⟨L, hL⟩ := tiny_iff.mp ht
  refine ⟨max r L, fun n hn' ↦ le_of_not_gt fun hlt ↦ hn (tiny_iff.mpr ⟨n, fun m hnm ↦ ?_⟩)⟩
  have hs' := hr'.antitone (le_of_max_le_left hn') hnm
  have hu := density_gap S T n
  rw [gap_swap] at hu
  have hv := density_gap T S m
  have hnL := hL n (le_of_max_le_right hn')
  have hmL := hL m ((le_of_max_le_right hn').trans hnm)
  rw [dyad_succ] at hlt
  rw [dyad_succ, dyad_succ] at hnL hmL
  linarith

end TopologyByExample.Forcing.LabelCovers.Build
