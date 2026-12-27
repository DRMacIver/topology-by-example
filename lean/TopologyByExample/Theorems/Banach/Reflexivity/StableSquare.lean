/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Interaction
public import TopologyByExample.Theorems.Banach.Reflexivity.StableMajorant

/-!
# Stability of ℓ² sums

The interaction term of a sum is the sum of the coordinate interactions.
The product estimate lets both iterated ultralimits pass under the sum.
For the outer limit, the fixed majorant is the weak ultralimit of the
coordinate norms of the inner family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology

namespace TopologyByExample.Banach.HasStableNorm

universe u

variable {ι I J : Type u} {E : ι → Type u} [∀ i, NormedAddCommGroup (E i)]

/-- The interaction on an ℓ² sum splits into coordinate interactions. -/
theorem hasSum_interaction (x y : lp E 2) :
    HasSum (fun k ↦ interaction (x k) (y k)) (interaction x y) := by
  have hs (u : lp E 2) : HasSum (fun k ↦ ‖u k‖ ^ 2) (‖u‖ ^ 2) := by
    simpa using lp.hasSum_norm (by simp) u
  exact (hs (x + y)).sub ((hs x).add (hs y))

variable {x : I → lp E 2} {y : J → lp E 2} {C D : ℝ}

private theorem norm_double (u : lp E 2) :
    ‖(2 : ℝ) • lp.toNorm u‖ = 2 * ‖u‖ := by
  rw [norm_smul, lp.norm_toNorm, Real.norm_of_nonneg (by norm_num)]

private theorem limUnder_interaction (q : Ultrafilter J) (u : lp E 2)
    (hy : ∀ j, ‖y j‖ ≤ D) :
    limUnder q (fun j ↦ interaction u (y j)) =
      ∑' k, limUnder q.toFilter fun j ↦ interaction (u k) (y j k) := by
  have hb (j : J) : ‖lp.toNorm (y j)‖ ≤ D := (lp.norm_toNorm).trans_le (hy j)
  have ht := tendsto_tsum_of_lp_two q ((2 : ℝ) • lp.toNorm u)
    (fun j ↦ lp.toNorm (y j)) hb (fun j k ↦ interaction (u k) (y j k)) (by
      intro j k
      change |interaction _ _| ≤ |2 * ‖u k‖| * |‖y j k‖|
      rw [abs_of_nonneg (show 0 ≤ 2 * ‖u k‖ by positivity), abs_of_nonneg (norm_nonneg _)]
      exact abs_interaction_le _ _)
  apply Filter.Tendsto.limUnder_eq
  exact ht.congr' (Eventually.of_forall fun j ↦ (hasSum_interaction u (y j)).tsum_eq)

private theorem iterated_sum (p : Ultrafilter I) (q : Ultrafilter J)
    (hx : ∀ i, ‖x i‖ ≤ C) (hy : ∀ j, ‖y j‖ ≤ D) :
    limUnder p (fun i ↦ limUnder q fun j ↦ interaction (x i) (y j)) =
      ∑' k, limUnder p.toFilter
        fun i ↦ limUnder q.toFilter fun j ↦ interaction (x i k) (y j k) := by
  obtain ⟨a, -, ha⟩ := exists_tendsto_lp_two q (fun j ↦ lp.toNorm (y j))
    (fun j ↦ lp.norm_toNorm.trans_le (hy j))
  have hb (i : I) : ‖(2 : ℝ) • lp.toNorm (x i)‖ ≤ 2 * C :=
    (norm_double _).trans_le (mul_le_mul_of_nonneg_left (hx i) (by norm_num))
  let c (i : I) (k : ι) := limUnder q.toFilter fun j ↦ interaction (x i k) (y j k)
  have hc (i : I) (k : ι) : |c i k| ≤ |a k| * |((2 : ℝ) • lp.toNorm (x i)) k| := by
    have ht : Tendsto (fun j ↦ ‖y j k‖) q (𝓝 (a k)) := ha k
    have hb' (j : J) : |interaction (x i k) (y j k)| ≤ 2 * ‖x i k‖ * D :=
      (abs_interaction_le _ _).trans (mul_le_mul_of_nonneg_left
        ((lp.norm_apply_le_norm (by norm_num) _ _).trans (hy j)) (by positivity))
    have hs := tendsto_ultralimit_of_abs_le q hb'
    have hle := le_of_tendsto_of_tendsto hs.abs (ht.const_mul (2 * ‖x i k‖))
      (Eventually.of_forall fun j ↦ abs_interaction_le (x i k) (y j k))
    change |c i k| ≤ |a k| * |2 * ‖x i k‖|
    rw [mul_comm, abs_of_nonneg (show 0 ≤ 2 * ‖x i k‖ by positivity)]
    exact hle.trans (mul_le_mul_of_nonneg_left (le_abs_self _) (by positivity))
  simp only [limUnder_interaction q _ hy]
  exact (tendsto_tsum_of_lp_two p a _ hb c hc).limUnder_eq

/-- An arbitrary ℓ² sum of groups with stable norms has a stable norm. -/
theorem lp_two (h : ∀ i, HasStableNorm (E i)) : HasStableNorm (lp E 2) := by
  rw [iff_interaction]
  intro I J p q x y C D hx hy
  rw [iterated_sum p q hx hy, iterated_sum q p hy hx]
  refine tsum_congr fun k ↦ iff_interaction.mp (h k) p q (fun i ↦ x i k)
    (fun j ↦ y j k) (C := C) (D := D) ?_ ?_
  · exact fun i ↦ (lp.norm_apply_le_norm (by norm_num) _ _).trans (hx i)
  · exact fun j ↦ (lp.norm_apply_le_norm (by norm_num) _ _).trans (hy j)

end TopologyByExample.Banach.HasStableNorm
