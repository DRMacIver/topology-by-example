/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Model
public import TopologyByExample.Theorems.Consolidated.TbeOp0879

/-!
# Finite oscillation stability for the strong orthogonal group

The diagonal action on many copies of a finite-dimensional space converts
pointwise tests on the large group into averaged squared distances.
Concentration on powers of the compact orthogonal group then applies.

The concentration estimate is from Deklan Webster's solution of TBE-OP-0879.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open scoped Strong
open TopologyByExample.OpenProblems.Solutions.PestovUnitary

variable {X : Type*} [MetricSpace X]

/-- Left uniform continuity for the strong topology, expressed as finite
vector tests. -/
def StrongUniform {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
    (f : (H ≃ₗᵢ[ℝ] H) → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ F : Finset H, ∃ δ : ℝ, 0 < δ ∧
    ∀ u v : H ≃ₗᵢ[ℝ] H, (∀ x ∈ F, dist (u x) (v x) < δ) → dist (f u) (f v) < ε

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Every strongly left uniformly continuous compact metric coloring of
the orthogonal group is almost constant on a translate of any given
finite set. -/
theorem StrongUniform.small_translate [CompactSpace X] (hi : ¬ FiniteDimensional ℝ H)
    {f : (H ≃ₗᵢ[ℝ] H) → X} (hf : StrongUniform f)
    (A : Finset (H ≃ₗᵢ[ℝ] H)) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : H ≃ₗᵢ[ℝ] H, ∀ a ∈ A, ∀ b ∈ A, dist (f (T * a)) (f (T * b)) < ε := by
  classical
  let η := ε / 6
  have hη : 0 < η := by unfold η; positivity
  obtain ⟨F, δ, hδ, h⟩ := hf η hη
  obtain ⟨V, hV, p, hp, R, hR⟩ := finite_model F A
  let M := (∑ x : F, (2 * ‖p x‖) ^ 2) / δ ^ 2
  obtain ⟨n, hn, hcon⟩ := concentrate_translates (K := V ≃ₗᵢ[ℝ] V) (X := X) (J := ↥A) hη M
  obtain ⟨T, hT, hm⟩ := diagonal_model hi V hn
  let d := fun u v ↦ (∑ x : F, dist (diagonal hn u (p x)) (diagonal hn v (p x)) ^ 2) / δ ^ 2
  have hc z : Continuous fun u ↦ d u z :=
    (continuous_finsetSum _ fun x _ ↦ diagonal_continuous_dist hn z (p x)).div_const _
  have hzero z : d z z = 0 := by simp [d]
  have hpos u v : 0 ≤ d u v :=
    div_nonneg (Finset.sum_nonneg fun _ _ ↦ sq_nonneg _) (sq_nonneg _)
  have hcost z i u v (he : ∀ j, j ≠ i → u j = v j) : d u z ≤ d v z + M / n := by
    have ht := Finset.sum_le_sum (s := Finset.univ) fun (x : F) _ ↦
      diagonal_cost hn z (p x) i u v he
    rw [Finset.sum_add_distrib, ← Finset.sum_div] at ht
    unfold d M
    rw [div_right_comm _ (δ ^ 2), ← add_div]
    exact div_le_div_of_nonneg_right ht (by positivity)
  have hd u v (huv : d u v < 1) : dist (f (T u)) (f (T v)) < η := by
    apply h
    intro y hy
    let x : F := ⟨y, hy⟩
    have hb := Finset.single_le_sum (s := Finset.univ) (fun (i : F) _ ↦
      sq_nonneg (dist (diagonal hn u (p i)) (diagonal hn v (p i)))) (Finset.mem_univ x)
    rw [← hT, hp] at hb
    exact lt_of_pow_lt_pow_left₀ 2 hδ.le (hb.trans_lt ((div_lt_one (by positivity)).mp huv))
  let r (a : A) := fun _ : Fin n ↦ (R a)⁻¹
  obtain ⟨z, hz⟩ := hcon d hc hzero hpos hcost (fun u ↦ f (T u)) hd r
  have he (a : A) : dist (f (T z * a.val)) (f (T (r a * z))) < η := by
    apply h
    intro y hy
    let x : F := ⟨y, hy⟩
    have hx : (p x : H) = y := hp x
    rw [← hx, show T (r a * z) (p x) = T z (R a (p x)) from hm _ _ _, hR, hp]
    exact (dist_self _).trans_lt hδ
  refine ⟨T z, fun a ha b hb ↦ ?_⟩
  let i : A := ⟨a, ha⟩
  let j : A := ⟨b, hb⟩
  have h₁ := dist_triangle (f (T z * a)) (f (T (r i * z))) (f (T z * b))
  have h₂ := dist_triangle_right (f (T (r i * z))) (f (T z * b)) (f (T (r j * z)))
  have h₃ : dist (f (T z * a)) (f (T (r i * z))) < η := he i
  have h₄ : dist (f (T z * b)) (f (T (r j * z))) < η := he j
  linarith [hz i j, show 6 * η = ε by unfold η; ring]

end TopologyByExample.Banach.Oscillation
