/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Data.Fintype.Pigeonhole
/-!
# Matching finite-dimensional compressions

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations

/-- The standard real Euclidean space of a specified finite dimension. -/
abbrev Model (d : ℕ) := EuclideanSpace ℝ (Fin d)
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
/-- Compression of an operator to an isometrically embedded Euclidean space. -/
noncomputable def compress {d : ℕ} (u : Model d →ₗᵢ[ℝ] H) (A : H →L[ℝ] H) :
    Model d →L[ℝ] Model d :=
  u.toContinuousLinearMap.adjoint ∘L A ∘L u.toContinuousLinearMap

lemma norm_compress_le {d : ℕ} (u : Model d →ₗᵢ[ℝ] H) (A : H →L[ℝ] H) :
    ‖compress u A‖ ≤ ‖A‖ := by
  apply (ContinuousLinearMap.opNorm_comp_le ..).trans
  rw [ContinuousLinearMap.adjoint.norm_map]
  calc
    _ ≤ ‖u.toContinuousLinearMap‖ * (‖A‖ * ‖u.toContinuousLinearMap‖) :=
      mul_le_mul_of_nonneg_left (ContinuousLinearMap.opNorm_comp_le ..) (norm_nonneg _)
    _ ≤ 1 * (‖A‖ * 1) := by gcongr <;> exact u.norm_toContinuousLinearMap_le
    _ = _ := by ring

/-- Two bounded tuples of compressed operators on an infinite family of subspaces of uniformly
bounded finite dimension can be made arbitrarily close in orthonormal coordinates. -/
theorem exists_match {ι : Type*} [Finite ι] (K : ℕ → Submodule ℝ H)
    [∀ n, FiniteDimensional ℝ (K n)] (dmax : ℕ) (hd : ∀ n, Module.finrank ℝ (K n) ≤ dmax)
    (A : ℕ → ι → H →L[ℝ] H) (C : ℝ) (hC : 0 ≤ C) (hA : ∀ n i, ‖A n i‖ ≤ C)
    {δ : ℝ} (hδ : 0 < δ) : ∃ (m n d : ℕ) (p q : Model d →ₗᵢ[ℝ] H),
      m ≠ n ∧ p.toLinearMap.range = K m ∧ q.toLinearMap.range = K n ∧
      ∀ i, ‖compress p (A m i) - compress q (A n i)‖ < δ := by
  classical
  let := Fintype.ofFinite ι
  let rank (n : ℕ) : Fin (dmax+1) := ⟨Module.finrank ℝ (K n), by simpa using hd n⟩
  obtain ⟨d,hinf⟩ := Finite.exists_infinite_fiber rank
  let f : ℕ ↪ (rank ⁻¹' {d}) := Infinite.natEmbedding _
  let n (k : ℕ) := (f k).val
  have he (k : ℕ) : Module.finrank ℝ (K (n k)) = d.val := congrArg Fin.val (f k).prop
  let b (k : ℕ) := ((stdOrthonormalBasis ℝ (K (n k))).reindex (finCongr (he k))).repr.symm
  let u (k : ℕ) : Model d.val →ₗᵢ[ℝ] H := (K (n k)).subtypeₗᵢ.comp (b k).toLinearIsometry
  have hu (k : ℕ) : (u k).toLinearMap.range = K (n k) := by
    ext v
    exact ⟨fun ⟨w,hw⟩ => hw ▸ (b k w).prop,
      fun hv => ⟨(b k).symm ⟨v,hv⟩, by change ((b k ((b k).symm ⟨v,hv⟩) : K _) : H) = v; simp⟩⟩
  let v (k : ℕ) (i : ι) := compress (u k) (A (n k) i)
  have hv : ∀ k, v k ∈ Metric.closedBall 0 C := by
    intro k
    rw [Metric.mem_closedBall,dist_zero_right,pi_norm_le_iff_of_nonneg hC]
    exact fun i => (norm_compress_le ..).trans (hA _ i)
  obtain ⟨z,_,φ,hφ,ht⟩ := (isCompact_closedBall _ _).tendsto_subseq hv
  obtain ⟨a,ha⟩ := Metric.cauchySeq_iff.mp ht.cauchySeq δ hδ
  obtain h := ha a le_rfl (a+1) (Nat.le_succ _)
  rw [dist_eq_norm] at h
  refine ⟨n (φ a), n (φ (a+1)), d.val, u _, u _, ?_,hu _,hu _,
    fun i => (norm_le_pi_norm _ i).trans_lt h⟩
  exact fun heq => (hφ (Nat.lt_succ_self a)).ne (f.injective (Subtype.ext heq))

end TopologyByExample.OpenProblems.Solutions.AffineRotations
