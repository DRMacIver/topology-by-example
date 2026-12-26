/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.Placement
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-!
# Blocking the large coefficients of a family

Given continuous majorants on every finite block with sum at most
two, put them at the labels specified by a code and fill absent
labels with zero. For each positive threshold, the large labels
avoid an entire term of every sequence assigned to any large label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach.Hyperplane

variable {I K : Type*} {A : Assignment I} [TopologicalSpace K]

/-- Continuous weights carrying a common bound on each assigned block. -/
structure Bounds (K : Type*) [TopologicalSpace K] where
  /-- Entries of the bounding functions. -/
  weight : Finset ℕ → ℕ → K → ℝ
  /-- Continuity in the compact parameter. -/
  continuous : ∀ F j, Continuous (weight F j)
  /-- Nonnegativity of each weight. -/
  nonneg : ∀ F j t, 0 ≤ weight F j t
  /-- The sum bound on the indicated finite set. -/
  sum_le : ∀ F t, ∑ j ∈ F, weight F j t ≤ 2

namespace Bounds

variable (w : Bounds K)

open Classical in
/-- At a missing label, use zero. -/
def read (m : Codes A) (t : K) (i : I) : ℝ :=
  if h : i ∈ range (labels m) then
    w.weight (m.val h.choose).block h.choose t else 0

theorem read_of_missing (m : Codes A) (t : K) {i : I} (hi : i ∉ range (labels m)) :
    w.read m t i = 0 := by
  simp [read, hi]

theorem read_label (m : Codes A) (t : K) (j : ℕ) :
    w.read m t (labels m j) = w.weight (m.val j).block j t := by
  have h : labels m j ∈ range (labels m) := mem_range_self _
  unfold read
  rw [dite_eq_left h, labels_injective m h.choose_spec]

theorem read_nonneg (m : Codes A) (t : K) (i : I) : 0 ≤ w.read m t i := by
  by_cases hi : i ∈ range (labels m)
  · obtain ⟨j, rfl⟩ := hi
    rw [w.read_label]
    exact w.nonneg _ _ _
  exact (w.read_of_missing m t hi).ge

theorem continuous_read_fixed (m : Codes A) (i : I) : Continuous fun t ↦ w.read m t i := by
  by_cases hi : i ∈ range (labels m)
  · obtain ⟨j, rfl⟩ := hi
    simp only [w.read_label]
    exact w.continuous _ _
  exact continuous_const.congr (fun _ ↦ (w.read_of_missing _ _ hi).symm)

/-- If all terms in a long captured string contain a large entry,
the common upper bound on the block is violated. -/
theorem admissible (m : Codes A) (t : K) {ε : ℝ} (hp : 0 < ε) :
    A.Admissible {i | ε ≤ w.read m t i} := by
  classical
  have active {i} (hi : ε ≤ w.read m t i) : i ∈ range (labels m) := by
    by_contra hn
    rw [w.read_of_missing _ _ hn] at hi
    exact hp.not_ge hi
  intro i hi L hL
  obtain ⟨a, rfl⟩ := active hi
  obtain ⟨k, hk⟩ := exists_nat_gt (2 / ε)
  obtain ⟨N, F, hcap⟩ := m.property.2.2 a L hL k
  by_contra! hn
  have h (b : Fin k) : ∃ j, labels m j ∈ L.val (N + b.val) ∧
      ε ≤ w.read m t (labels m j) := by
    obtain ⟨i, hi, hb⟩ := hn (N + b.val)
    obtain ⟨j, rfl⟩ := active hb
    exact ⟨j, hi, hb⟩
  choose z hz hlarge using h
  have hin : Function.Injective z := by
    intro b c hbc
    exact Fin.ext (Nat.add_left_cancel (show N + b.val = N + c.val from by_contra
      fun hne ↦ Finset.disjoint_left.mp (L.property hne) (hz b) (by rw [hbc]; exact hz c)))
  let e : Fin k ↪ ℕ := ⟨z, hin⟩
  have hs : Finset.univ.map e ⊆ F := by
    intro j hj
    obtain ⟨b, _, rfl⟩ := Finset.mem_map.mp hj
    exact (hcap b _ (hz b)).1
  have hle : k * ε ≤ ∑ j ∈ F, w.weight F j t := by
    refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg hs (fun j _ _ ↦ w.nonneg _ j _))
    rw [Finset.sum_map]
    have he : (k : ℝ) * ε = ∑ _i : Fin k, ε := by simp
    rw [he]
    refine Finset.sum_le_sum fun b _ ↦ ?_
    have hb := hlarge b
    have heq : (m.val (z b)).block = F := (hcap b _ (hz b)).2
    rw [w.read_label, heq] at hb
    exact hb
  exact ((div_lt_iff₀ hp).mp hk).not_ge (hle.trans (w.sum_le F t))

end Bounds

end TopologyByExample.Banach.Hyperplane
