/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Small

/-!
# Lists of small increments and subdivision

A list of small increments records a product, a sum of their local
logarithms and the total chord energy. An increment can be subdivided
into equal factors, preserving its product and total logarithm, while
making its energy arbitrarily small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- Sum of the local logarithms of a finite list of increments. -/
def total (l : List (Mat ι)) : Mat ι := (l.map localLog).sum

/-- Sum of squared chord lengths of the increments. -/
def energy (l : List (Mat ι)) : ℝ := (l.map cost).sum

theorem total_nil : total ([] : List (Mat ι)) = 0 := rfl

theorem energy_nil : energy ([] : List (Mat ι)) = 0 := rfl

theorem total_cons (g : Mat ι) (l : List (Mat ι)) :
    total (g :: l) = localLog g + total l := by simp [total]

theorem energy_cons (g : Mat ι) (l : List (Mat ι)) :
    energy (g :: l) = cost g + energy l := by simp [energy]

theorem total_append (l k : List (Mat ι)) : total (l ++ k) = total l + total k := by
  simp [total]

theorem energy_append (l k : List (Mat ι)) : energy (l ++ k) = energy l + energy k := by
  simp [energy]

theorem energy_nonneg (l : List (Mat ι)) : 0 ≤ energy l := by
  induction l with
  | nil => rw [energy_nil]
  | cons g k ih => rw [energy_cons]; exact add_nonneg (cost_nonneg _) ih

theorem subdivide_limit (X : Mat ι) :
    Tendsto (fun n : ℕ ↦ (n : ℝ) * cost (exp ((n : ℝ)⁻¹ • X))) atTop (𝓝 0) := by
  have ht : Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹) atTop (𝓝[>] (0 : ℝ)) :=
    tendsto_inv_atTop_nhdsGT_zero.comp tendsto_natCast_atTop_atTop
  have hs : Tendsto (fun n : ℕ ↦ (n : ℝ) • (exp ((n : ℝ)⁻¹ • X) - 1)) atTop (𝓝 X) := by
    simpa only [Function.comp_def,zero_add,zero_smul,exp_zero,inv_inv] using!
      (curve_deriv X).tendsto_slope_zero_right.comp ht
  have hc : Tendsto (fun n : ℕ ↦ exp ((n : ℝ)⁻¹ • X) - 1) atTop (𝓝 0) := by
    have e := (curve_deriv X).continuousAt.tendsto.comp (ht.mono_right nhdsWithin_le_nhds)
    simpa [Function.comp_def] using! e.sub_const (1 : Mat ι)
  simpa [cost,sq,norm_smul,mul_assoc] using! hs.norm.mul hc.norm

namespace IncrementChart

variable {S : Closed ι} (D : IncrementChart S)

/-- Every increment lies in the allowed closed neighborhood. -/
def Allowed (l : List (Mat ι)) : Prop := ∀ g ∈ l, g ∈ D.U

theorem allowed_cons {g : Mat ι} {l : List (Mat ι)} :
    D.Allowed (g :: l) ↔ g ∈ D.U ∧ D.Allowed l := by simp [Allowed]

theorem allowed_append {l k : List (Mat ι)} :
    D.Allowed (l ++ k) ↔ D.Allowed l ∧ D.Allowed k := by
  simp [Allowed,or_imp,forall_and]

theorem subdivide {g : Mat ι} (hg : g ∈ D.U) {ε : ℝ} (hε : 0 < ε) :
    ∃ l : List (Mat ι), D.Allowed l ∧ l.prod = g ∧ total l = localLog g ∧ energy l < ε := by
  let X := localLog g
  have hx : X ∈ S.alg := D.mem _ hg.1 hg.2
  let v (n : ℕ) := (n : ℝ)⁻¹ • X
  have ht : Tendsto v atTop (𝓝 0) := by
    simpa only [zero_smul] using!
      (tendsto_inv_atTop_zero.comp
        (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ ↦ (n : ℝ)) atTop atTop)).smul_const X
  have he : Tendsto (fun n ↦ cost (exp (v n))) atTop (𝓝 0) := by
    have h := continuous_cost.continuousAt.tendsto.comp
      (continuous_matrix_exp.continuousAt.tendsto.comp ht)
    simpa [cost] using! h
  obtain ⟨n,hg',h₁,h₂,hn⟩ := ((ht.eventually log_exp).and
    ((he.eventually (gt_mem_nhds D.pos)).and
      (((subdivide_limit X).eventually (gt_mem_nhds hε)).and (eventually_gt_atTop 0)))).exists
  have hpow : n • v n = X := by
    rw [← Nat.cast_smul_eq_nsmul ℝ]
    exact smul_inv_smul₀ (by exact_mod_cast hn.ne') X
  refine ⟨List.replicate n (exp (v n)), ?_, ?_, ?_, ?_⟩
  · intro h hh
    obtain rfl : h = exp (v n) := (List.mem_replicate.mp hh).2
    exact ⟨S.exp_smul_mem hx _, h₁.le⟩
  · rw [List.prod_replicate, ← Matrix.exp_nsmul, hpow]
    exact D.inv _ hg.2
  · rw [total,List.map_replicate,List.sum_replicate,hg',hpow]
  · rw [energy,List.map_replicate,List.sum_replicate,nsmul_eq_mul]
    exact h₂

end IncrementChart

end TopologyByExample.MaltsevCompact.Lie
