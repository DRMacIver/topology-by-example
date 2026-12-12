/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.FlatBounds

/-!
# Small roots of the limiting endpoint

Take an ultralimit of long powers that remain in a fixed compact ball.
For every positive integer n, dividing the exponents by n and discarding
the remainder yields an n-th root of the limit. Flatness guarantees that
each such root commutes with the given element.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace Flat.Control

variable {G : Type} [Group G] [TopologicalSpace G]
    {L : EscapeLength G} (D : Control L)

private theorem limit_power (U : Ultrafilter G) (N : G → ℕ)
    (hN : ∀ x, N x * L x ≤ D.r) :
    ∃ a : G, Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 a) := by
  let f (x : G) := x ^ N x
  have hm : ∀ x, L (f x) ≤ D.r :=
    fun x ↦ (length_pow L.one L.mul x _).trans (hN x)
  obtain ⟨a, _, ha⟩ := D.compact.ultrafilter_le_nhds (U.map f)
    (le_principal_iff.mpr (Ultrafilter.mem_map.mpr (univ_mem' hm)))
  exact ⟨a, ha⟩

variable [IsTopologicalGroup G]

private theorem commutes {U : Ultrafilter G} (hu : (U : Filter G) ≤ 𝓝 1)
    {z : G} (hz : FlatAt L z) {N : G → ℕ} (hN : ∀ x, N x * L x ≤ D.r)
    {a : G} (ha : Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 a)) :
    Commute z a := by
  let w := z * a * z⁻¹ * a⁻¹
  suffices he : w = 1 by
    exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp he) : z * a = a * z)
  by_contra he
  have hw := L.pos w he
  let ε := L w / 2 / (D.K * D.r)
  have hp := mul_pos D.kpos D.rpos
  have hε : 0 < ε := div_pos (half_pos hw) hp
  have ht := L.continuous.continuousAt.tendsto.comp
    (((ha.const_mul z).mul_const z⁻¹).mul ha.inv)
  have hl : L w ≤ ε * (D.K * D.r) := by
    apply le_of_tendsto ht
    filter_upwards [(hz ε hε).filter_mono hu] with x hx
    calc
      _ ≤ N x * (D.K * L (z * x * z⁻¹ * x⁻¹)) := D.commute_power z x (N x) (hN x)
      _ ≤ N x * (D.K * (ε * L x)) := mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hx D.kpos.le) (Nat.cast_nonneg _)
      _ = ε * (D.K * (N x * L x)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hN x) D.kpos.le) hε.le
  exact (half_lt_self hw).not_ge (by rwa [show ε * (D.K * D.r) = L w / 2 from
    div_mul_cancel₀ _ hp.ne'] at hl)

private theorem limit_div (L : EscapeLength G) {U : Ultrafilter G} (hu : (U : Filter G) ≤ 𝓝 1)
    {N : G → ℕ} {a b : G} (hb : Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 b))
    (n : ℕ) (hn : 0 < n) (ha : Tendsto (fun x ↦ x ^ (N x / n)) (U : Filter G) (𝓝 a)) :
    a ^ n = b := by
  suffices L (b * (a ^ n)⁻¹) ≤ 0 by
    exact (mul_inv_eq_one.mp (by_contra fun h ↦ (L.pos _ h).not_ge this)).symm
  have ht := L.continuous.continuousAt.tendsto.comp (hb.mul (ha.pow n).inv)
  have h0 : Tendsto (fun x ↦ (n : ℝ) * L x) (U : Filter G) (𝓝 0) := by
    have hl : Tendsto L (U : Filter G) (𝓝 (L 1)) :=
      L.continuous.continuousAt.mono_left hu
    simpa [L.one] using hl.const_mul (n : ℝ)
  apply le_of_tendsto_of_tendsto ht h0
  refine Eventually.of_forall fun x ↦ ?_
  have he : x ^ N x * ((x ^ (N x / n)) ^ n)⁻¹ = x ^ (N x % n) := by
    rw [mul_inv_eq_iff_eq_mul, ← pow_mul', ← pow_add, Nat.mod_add_div]
  change L (x ^ N x * ((x ^ (N x / n)) ^ n)⁻¹) ≤ _
  rw [he]
  exact (length_pow L.one L.mul x _).trans
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.mod_lt _ hn).le) (L.nonneg _))

/-- A limiting endpoint of bounded powers has arbitrarily small roots in the
centralizer. The roots can be chosen individually, one for each divisor. -/
theorem limit_roots {U : Ultrafilter G} (hu : (U : Filter G) ≤ 𝓝 1)
    {z : G} (hz : FlatAt L z) {N : G → ℕ} {δ : ℝ} (hd : δ ≤ D.r)
    (hN : ∀ x, N x * L x ≤ δ) :
    ∃ b : G, Tendsto (fun x ↦ x ^ N x) (U : Filter G) (𝓝 b) ∧
      ∀ n : ℕ, 0 < n → ∃ a : G, Commute z a ∧ n * L a ≤ δ ∧ a ^ n = b := by
  obtain ⟨b, hb⟩ := D.limit_power U _ fun x ↦ (hN x).trans hd
  refine ⟨b, hb, fun n hn ↦ ?_⟩
  let M (x : G) := N x / n
  have hm (x) : M x * L x ≤ D.r :=
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.div_le_self _ _))
      (L.nonneg x)).trans ((hN x).trans hd)
  obtain ⟨a, ha⟩ := D.limit_power U M hm
  refine ⟨a, D.commutes hu hz hm ha, ?_, limit_div L hu hb n hn ha⟩
  have ht := (L.continuous.continuousAt.tendsto.comp ha).const_mul (n : ℝ)
  apply le_of_tendsto ht
  refine Eventually.of_forall fun x ↦ ?_
  apply (mul_le_mul_of_nonneg_left (length_pow L.one L.mul x (M x)) (Nat.cast_nonneg n)).trans
  rw [← mul_assoc, ← Nat.cast_mul]
  exact (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.mul_div_le _ _))
    (L.nonneg _)).trans (hN x)

end Flat.Control

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
