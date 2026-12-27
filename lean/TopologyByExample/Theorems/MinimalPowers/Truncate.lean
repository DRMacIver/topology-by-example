/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Subproducts

/-!
# Finite prefixes of convergent binary subproducts

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

/-- Stop after the indicated bit, prescribing its value. -/
def stop (b : ℕ → Bool) (c : Bool) (n i : ℕ) : Bool :=
  if i < n then b i else if i = n then c else false

theorem tendsto_stop (b : ℕ → Bool) (c : Bool) : Tendsto (stop b c) atTop (𝓝 b) := by
  apply tendsto_pi_nhds.mpr
  intro i
  exact tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun n hn ↦
    (ite_eq_left hn : stop b c n i = b i).symm)

omit [TopologicalSpace K] in
theorem part_stop (z : ℕ → K) (n : ℕ) (b : ℕ → Bool) (c : Bool)
    {k : ℕ} (hk : n < k) :
    part z k (stop b c n) = part z n b * (if c then z n else 1) := by
  have h : part z n (stop b c n) = part z n b := by
    apply Finset.prod_congr rfl
    intro i hi
    simp [stop, Finset.mem_range.mp hi]
  suffices part z k (stop b c n) = part z (n + 1) (stop b c n) by
    rw [this, part_succ, h]
    simp [stop]
  symm
  apply Finset.prod_subset (Finset.range_mono hk)
  intro i _ hi
  have hn : n < i := Nat.le_of_not_lt (mt Finset.mem_range.mpr hi)
  simp [stop, not_lt.mpr hn.le, hn.ne']

theorem Primary.mul {x y : K} (hx : Primary p x) (hy : Primary p y) : Primary p (x * y) := by
  intro χ
  obtain ⟨i, hi⟩ := hx χ
  obtain ⟨j, hj⟩ := hy χ
  exact ⟨max i j, by rw [map_mul, mul_pow, later_pow hi (le_max_left _ _),
    later_pow hj (le_max_right _ _), mul_one]⟩

theorem primary_part {z : ℕ → K} (hz : ∀ n, Primary p (z n)) (b : ℕ → Bool) (n) :
    Primary p (part z n b) := by
  induction n with
  | zero => simp [part, Primary]
  | succ n ih =>
    rw [part_succ]
    cases b n
    · simpa using ih
    · exact ih.mul (hz n)

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {z : ℕ → K}

theorem Vanishing.products (hz : Vanishing z) (he : ∀ n, Primary p (z n)) :
    ∃ f : (ℕ → Bool) → K, Continuous f ∧ (∀ b, Primary p (f b)) ∧
      ∀ b (c : Bool) n, f (stop b c n) = part z n b * (if c then z n else 1) := by
  obtain ⟨f, hf, hr⟩ := exists_subproduct hz
  refine ⟨f, hf, fun b χ ↦ ?_, fun b c n ↦ eq_of_chars fun χ ↦ ?_⟩
  · obtain ⟨n, hn⟩ := eventually_atTop.mp (hz χ)
    rw [hr χ n hn]
    exact primary_part he b n χ
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hz χ)
  rw [hr χ (max k (n + 1)) (fun i hi ↦ hk i ((le_max_left _ _).trans hi)),
    part_stop z n b c (le_max_right k (n + 1))]

end TopologyByExample.MinimalPowers
