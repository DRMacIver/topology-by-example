/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Dense

/-!
# Pointwise approximation on the rational numbers

A finite family of rationals lies in a cyclic subgroup. Approximate the value at its
generator by a primary root and extend by divisibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {p : ℕ}

theorem common_generator (I : Finset ℚ) :
    ∃ a : ℚ, a ≠ 0 ∧ ∀ q ∈ I, ∃ m : ℤ, m • a = q := by
  let k := ∏ q ∈ I, q.den
  have hk : k ≠ 0 := Finset.prod_ne_zero_iff.mpr fun q _ ↦ q.den_ne_zero
  refine ⟨(k : ℚ)⁻¹, inv_ne_zero (Nat.cast_ne_zero.mpr hk), ?_⟩
  intro q hq
  obtain ⟨d, hd⟩ : q.den ∣ k := Finset.dvd_prod_of_mem Rat.den hq
  have hm : d ≠ 0 := by rintro rfl; simp [hd] at hk
  refine ⟨q.num * d, ?_⟩
  rw [zsmul_eq_mul, ← div_eq_mul_inv, Int.cast_mul, Int.cast_natCast, hd, Nat.cast_mul,
    mul_div_mul_right _ _ (Nat.cast_ne_zero.mpr hm), Rat.num_div_den]

theorem rational_approximation (hp : p.Prime) (f : ℚ →+ Angles) :
    ∃ g : ℕ → ℚ →+ roots p, ∀ q, Tendsto (fun n ↦ (g n q).val) atTop (𝓝 (f q)) := by
  classical
  let e (φ : ℚ →+ roots p) : ℚ → Angles := fun q ↦ (φ q).val
  have h : ⇑f ∈ closure (range e) := by
    rw [mem_closure_iff]
    intro U hU h
    obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hU _ h
    obtain ⟨a, ha, hq⟩ := common_generator I
    choose! m hm using hq
    let V := ⋂ q ∈ I, (fun z : Angles ↦ m q • z) ⁻¹' u q
    have hv : IsOpen V := isOpen_biInter_finset fun q hqi ↦
      (hu q hqi).1.preimage (continuous_const_smul _)
    have hv' : f a ∈ V := by
      apply mem_iInter₂.mpr
      intro q hqi
      change m q • f a ∈ u q
      rw [← map_zsmul, hm q hqi]
      exact (hu q hqi).2
    obtain ⟨z, hz', hz⟩ := (dense_roots hp).exists_mem_open hv ⟨_, hv'⟩
    obtain ⟨g, hg⟩ := rational_root hp ha ⟨z, hz'⟩
    refine ⟨e g, hs ?_, mem_range_self _⟩
    intro q hqi
    change (g q).val ∈ u q
    rw [show g q = m q • (⟨z, hz'⟩ : roots p) by rw [← hg, ← map_zsmul, hm q hqi]]
    exact mem_iInter₂.mp hz q hqi
  obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp h
  choose g hg using hv
  exact ⟨g, fun q ↦ by
    change Tendsto (fun n ↦ e (g n) q) _ _
    simp_rw [hg]
    exact tendsto_pi_nhds.mp ht q⟩

end TopologyByExample.MinimalPowers
