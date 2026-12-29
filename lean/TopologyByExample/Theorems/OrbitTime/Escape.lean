/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitTime.Time
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Recognising compact sets without a trapped forward orbit

The step equation rules out an entire half-orbit, by boundedness.
A finite subcover makes escape uniform in the opposite direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.OrbitTime

variable {X : Type*} [TopologicalSpace X] {K : Set X} {f : X ≃ₜ X}

/-- Compactness bounds the number of consecutive visits. -/
theorem uniform_escape [T2Space X] (hk : IsCompact K)
    (h : ∀ x : X, ∃ i : ℕ, (f ^ i) x ∉ K) : ∃ n, Leaves f K n := by
  let V (i : ℕ) := (f ^ i) ⁻¹' Kᶜ
  have ho (i : ℕ) : IsOpen (V i) := hk.isClosed.isOpen_compl.preimage (f ^ i).continuous
  have hv : K ⊆ ⋃ i, V i := fun x _ ↦ mem_iUnion.mpr (h x)
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover V ho hv
  refine ⟨s.sup id, fun x ↦ ?_⟩
  by_cases hx : x ∈ K
  · obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hs hx)
    exact ⟨i, Finset.le_sup (f := id) hi, hy⟩
  exact ⟨0, Nat.zero_le _, by simpa⟩

/-- Exact continuous time on a neighbourhood of a compact set
is equivalent to the absence of an orbit staying there forever. -/
theorem time_iff [T4Space X] (hk : IsCompact K) :
    (∃ (U : Set X) (r : C(X, ℝ)), IsOpen U ∧ K ⊆ U ∧
      ∀ x ∈ U, r (f x) = r x + 1) ↔ ∀ x : X, ∃ i : ℕ, (f ^ i) x ∉ K := by
  constructor
  · rintro ⟨U, r, _, hu, h⟩ x
    by_contra! hx
    obtain ⟨c, hc⟩ := (hk.image r.continuous).bddAbove
    have he (n : ℕ) : r ((f ^ n) x) = r x + n := by
      induction n with
      | zero => simp
      | succ n ih =>
        rw [pow_succ', Homeomorph.mul_apply, h _ (hu (hx n)), ih, Nat.cast_succ, add_assoc]
    obtain ⟨n, hn⟩ := exists_nat_gt (c - r x)
    have hle : r ((f ^ n) x) ≤ c := hc (mem_image_of_mem _ (hx n))
    rw [he, add_comm] at hle
    exact hn.not_ge (le_sub_iff_add_le.mpr hle)
  rintro h
  obtain ⟨n, hn⟩ := uniform_escape hk h
  obtain ⟨U, r, hu, hU, _, hr⟩ := hn.time hk.isClosed
  exact ⟨U, r, hu, hU, hr⟩

assert_standard_axioms time_iff

end TopologyByExample.FixedPointIndex.OrbitTime
