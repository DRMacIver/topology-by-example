/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Sparse
public import TopologyByExample.Theorems.OrbitTime.Relative
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Consecutive visits to a finite union of images

For the union of the first m images, including the original set,
3m + 1 consecutive visits would force four visits to the set itself
in a window of length 3m.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns

open OrbitTime

variable {X : Type} [MetricSpace X] {D : Set X} {f : X ≃ₜ X} {N m : ℕ}

/-- The region swept out by the first `m` iterates, starting at time zero. -/
def band (f : X ≃ₜ X) (D : Set X) (m : ℕ) : Set X :=
  ⋃ i ∈ Iio m, (f ^ i) '' D

theorem compact_band (f : X ≃ₜ X) (hd : IsCompact D) (m : ℕ) : IsCompact (band f D m) :=
  (finite_Iio m).isCompact_biUnion fun i _ ↦ hd.image (f ^ i).continuous

theorem Sparse.leaves (h : Sparse f D N) (hm : 3 * m ≤ N) : Leaves f (band f D m) (3 * m) := by
  intro y
  by_contra! hy
  have hy' : y ∈ band f D m := by simpa using hy 0 (Nat.zero_le _)
  obtain ⟨i, hi, x, hx, rfl⟩ := mem_iUnion₂.mp hy'
  change i < m at hi
  have step (j : ℕ) (hj : j ≤ 2 * m) : ∃ k, j < k ∧ k ≤ j + m ∧ (f ^ k) x ∈ D := by
    have he := hy (j + m - i) (by omega)
    rw [← Homeomorph.mul_apply, ← pow_add, Nat.sub_add_cancel (by omega)] at he
    obtain ⟨r, hr, z, hz, heq⟩ := mem_iUnion₂.mp he
    change r < m at hr
    have hk : (f ^ (j + m - r)) x = z := by
      apply (f ^ r).injective
      rw [← Homeomorph.mul_apply, ← pow_add, Nat.add_sub_of_le (by omega)]
      exact heq.symm
    exact ⟨_, by omega, by omega, hk.symm ▸ hz⟩
  obtain ⟨a, ha, ha', h₁⟩ := step 0 (by omega)
  obtain ⟨b, hb, hb', h₂⟩ := step a (by omega)
  obtain ⟨c, hc, hc', h₃⟩ := step b (by omega)
  exact h.no_four ha hb hc (by omega) (by simpa using hx) h₁ h₂ h₃

assert_standard_axioms Sparse.leaves

end TopologyByExample.FixedPointIndex.PlaneReturns
