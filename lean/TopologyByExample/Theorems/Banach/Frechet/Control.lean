/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Interleaving
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Tactic.Linarith

/-!
# Continuous tests for sufficiently long prefixes

For each open neighbourhood of the diagonal in the square of real sequence
space, choose a continuous nonnegative test on each space of finite prefixes.
A positive score means that all continuations are close. Each real sequence
eventually passes such a test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Metric

namespace TopologyByExample.Banach.Frechet

/-- The first n terms of a real sequence. -/
def prefixOf (n : ℕ) (x : Lines) : Fin n → ℝ := fun i ↦ x i

theorem continuous_prefixOf (n : ℕ) : Continuous (prefixOf n) :=
  continuous_pi fun i ↦ continuous_apply i.val

private theorem exists_good_prefix {U : Set (Lines × Lines)}
    (ho : IsOpen U) (x : Lines) (hx : (x, x) ∈ U) :
    ∃ n : ℕ, prefixOf n x ∈ interior
      {s | ∀ y z : Lines, prefixOf n y = s → prefixOf n z = s → (y, z) ∈ U} := by
  obtain ⟨V, W, hv, hw, hxv, hxw, hu⟩ := isOpen_prod_iff.mp ho x x hx
  obtain ⟨D, u, hd, hs⟩ := isOpen_pi_iff.mp (hv.inter hw) x ⟨hxv, hxw⟩
  let n := D.sup id + 1
  have hi (i : ℕ) (h : i ∈ D) : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) h)
  let S := {s : Fin n → ℝ | ∀ i : D, s ⟨i, hi i i.property⟩ ∈ u i}
  have hso : IsOpen S := by
    unfold S
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦
      (hd i i.property).1.preimage (continuous_apply (⟨i, hi i i.property⟩ : Fin n))
  have hm (s : Fin n → ℝ) (h : s ∈ S) (y : Lines) (he : prefixOf n y = s) : y ∈ V ∩ W := by
    apply hs
    intro i hi'
    rw [show y i = _ from congrFun he ⟨i, hi i hi'⟩]
    exact h ⟨i, hi'⟩
  exact ⟨n, mem_interior_iff_mem_nhds.mpr
    (mem_of_superset (hso.mem_nhds (show prefixOf n x ∈ S from fun i ↦ (hd i i.property).2))
      (fun s h y z hy hz ↦ hu ⟨(hm s h y hy).1, (hm s h z hz).2⟩))⟩

/-- A continuous scalar test for membership in an open set in a metric space. -/
theorem exists_positive_test {X : Type*} [MetricSpace X] {s : Set X} (hs : IsOpen s) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, 0 ≤ f x) ∧ ∀ x, 0 < f x ↔ x ∈ s := by
  rcases eq_empty_or_nonempty sᶜ with h | h
  · rw [compl_empty_iff] at h
    exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, by simp [h]⟩
  refine ⟨fun x ↦ infDist x sᶜ, continuous_infDist_pt _, fun _ ↦ infDist_nonneg, fun x ↦ ?_⟩
  rw [← hs.isClosed_compl.notMem_iff_infDist_pos h, mem_compl_iff, not_not]

/-- A family of continuous tests determining when preserving the prefix is
enough to meet a prescribed error. -/
theorem exists_prefix_tests {U : Set (Lines × Lines)} (ho : IsOpen U)
    (hd : ∀ x, (x, x) ∈ U) :
    ∃ f : (n : ℕ) → (Fin n → ℝ) → ℝ, (∀ n, Continuous (f n)) ∧
      (∀ n s, 0 ≤ f n s) ∧ (∀ x, ∃ n, 0 < f n (prefixOf n x)) ∧
      ∀ n x y, 0 < f n (prefixOf n x) → prefixOf n y = prefixOf n x → (x, y) ∈ U := by
  let S (n : ℕ) := {s | ∀ y z : Lines, prefixOf n y = s → prefixOf n z = s → (y, z) ∈ U}
  choose f hc hn hp using fun n ↦ exists_positive_test (isOpen_interior (s := S n))
  refine ⟨f, hc, hn, fun x ↦ ?_, fun n x y h he ↦ ?_⟩
  · obtain ⟨n, hn⟩ := exists_good_prefix ho x (hd x)
    exact ⟨n, (hp n _).mpr hn⟩
  exact (interior_subset ((hp n _).mp h) : prefixOf n x ∈ S n) x y rfl he

end TopologyByExample.Banach.Frechet
