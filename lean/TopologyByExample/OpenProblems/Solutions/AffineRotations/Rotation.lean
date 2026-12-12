/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.AffineRotations.Pair
public import TopologyByExample.OpenProblems.Solutions.AffineRotations.Balls
public import TopologyByExample.OpenProblems.Solutions.AffineRotations.Cutoff
public import TopologyByExample.OpenProblems.Solutions.AffineRotations.Cayley

/-!
# Simultaneous almost commutation by isometries on an infinite real Hilbert space

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set ContinuousLinearMap
open scoped InnerProduct
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] [Nontrivial H]

private lemma large_radius {C δ : ℝ} (hC : 0 ≤ C) (hδ : 0 < δ) :
    ∃ N : ℕ, 0 < N ∧ (N : ℝ)⁻¹ * (2 * Real.sqrt N * C) ≤ δ := by
  obtain ⟨m,hm⟩ := exists_nat_gt (2*C/δ + 1)
  have hp : 0 < (m : ℝ) := by linarith [div_nonneg (by positivity : 0 ≤ 2*C) hδ.le]
  refine ⟨m^2, pow_pos (by exact_mod_cast hp) _, ?_⟩
  rw [Nat.cast_pow,Real.sqrt_sq hp.le]
  have hh : 2*C ≤ (m : ℝ) * δ := (div_le_iff₀ hδ).mp (by linarith)
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left hh hp.le]

/-- Finite sets of operators on an infinite-dimensional real Hilbert space admit
uniformly nontrivial, almost central isometries which fix a prescribed finite set. -/
theorem rotation (hd : ¬ FiniteDimensional ℝ H) (F : Finset (H →L[ℝ] H)) (V : Finset H)
    {ε : ℝ} (hε : 0 < ε) : ∃ U : (H →L[ℝ] H)ˣ,
    ‖U.val‖ ≤ 1 ∧ ‖U.inv‖ ≤ 1 ∧ 1 / 8 ≤ ‖U.val - 1‖ ∧ (∀ x ∈ V, U.val x = x) ∧
    (∀ A ∈ F, ‖A * U.val - U.val * A‖ < ε) := by
  classical
  let δ := min (ε/8) (1/4)
  have hδ : 0 < δ := lt_min (by positivity) (by norm_num)
  have hδ1 : δ ≤ 1/4 := min_le_right ..
  have hδε : δ ≤ ε/8 := min_le_left ..
  let G := F ∪ F.image ContinuousLinearMap.adjoint
  have inc {A} (ha : A ∈ F) : A ∈ G := Finset.mem_union_left _ ha
  have cl {A} (h : A ∈ G) : A.adjoint ∈ G := by
    rcases Finset.mem_union.mp h with h|h
    · exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ h)
    · obtain ⟨B,hB,rfl⟩ := Finset.mem_image.mp h
      simpa using inc hB
  let C : ℝ := 1 + ∑ A ∈ G, ‖A‖
  have hC1 : 1 ≤ C := by
    dsimp [C]
    exact le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => norm_nonneg _)
  have hbound (A) (hA : A ∈ G) : ‖A‖ ≤ C := by
    have h := Finset.single_le_sum (f := fun A : H →L[ℝ] H => ‖A‖)
      (fun B _ => norm_nonneg B) hA
    dsimp [C]; linarith
  obtain ⟨N,hN,hr⟩ := large_radius (zero_le_one.trans hC1) hδ
  obtain ⟨f,hf,ho⟩ := exists_balls hd G V N
  let K n := ball G (f n)
  let D (n : ℕ) := cutoff (K n) N
  have hn (n : ℕ) : ‖D n‖ ≤ 1 := norm_cutoff_le ..
  have hcomm (n : ℕ) (A) (hA : A ∈ G) : ‖A * D n - D n * A‖ ≤ δ := by
    apply (cutoff_commutes_approx (K n) (ball_mono ..)
      (mapsTo_ball hA (f n)) (mapsTo_ball (cl hA) (f n)) N).trans
    exact le_trans (by gcongr; exact hbound A hA) hr
  let tup (n : ℕ) : Option G → (H →L[ℝ] H)
    | none => D n
    | some i => i.val
  obtain ⟨m,n,d,u,v,hmn,hu,hv,hm⟩ := exists_match (fun n => K n N) (words G N).card
    (fun n => finrank_ball_le ..) tup C (zero_le_one.trans hC1)
    (fun n i => by cases i with
                   | none => exact (hn n).trans hC1
                   | some i => exact hbound _ i.prop) hδ
  let mk {k} {w : Model d →ₗᵢ[ℝ] H} (hw : w.toLinearMap.range = K k N) : Cut w :=
    ⟨D k, (cutoff_selfAdjoint ..).star_eq, by
      rw [hw]; rintro y ⟨z,rfl⟩; exact cutoff_mem (K k) (ball_mono ..) _ _, hn k⟩
  let P := mk hu
  let Q := mk hv
  have hp : P.op = D m := rfl
  have hq : Q.op = D n := rfl
  have hxo : f m ∈ v.toLinearMap.rangeᗮ := by
    rw [hv]
    have e : K m N ≤ (K n N)ᗮ := by
      rcases lt_or_gt_of_ne hmn with h|h
      · exact ho _ _ h
      · exact ((Submodule.orthogonal_gc ℝ H) (K n N) (K m N)).mpr (ho _ _ h)
    exact e (mem_ball_self G (f m) N)
  have hlo : 1 - ‖compress u P.op - compress v Q.op‖ ≤ ‖skewPair P Q‖ :=
    skewPair_lower P Q (hf m).1 (cutoff_fixed (K m) (ball_mono G (f m)) hN
      (mem_ball_self G (f m) 0)) hxo
  have hcut : ‖compress u P.op - compress v Q.op‖ < δ := hm none
  let T := (1/4 : ℝ) • skewPair P Q
  have hnorm : ‖T‖ = 1/4 * ‖skewPair P Q‖ := by
    rw [show T = (1/4 : ℝ) • skewPair P Q by rfl, norm_smul]
    norm_num
  have ht : ‖T‖ < 1 := by rw [hnorm]; linarith [skewPair_norm_le P Q]
  have hs : T.adjoint = -T := by
    change ContinuousLinearMap.adjoint ((1/4 : ℝ) • skewPair P Q) = _
    calc
      _ = (1/4 : ℝ) • (skewPair P Q).adjoint := by
        simp only [map_smulₛₗ, starRingEnd_apply, star_trivial]
      _ = _ := by rw [skewPair_adjoint, smul_neg]
  obtain ⟨U,hU,hI,hT,hfix,hc⟩ := exists_cayley T hs ht
  refine ⟨U,hU,hI,by linarith [hnorm],fun x hx => hfix _ ?_,?_⟩
  · change (1/4 : ℝ) • (skewPair P Q x) = 0
    rw [skewPair_kernel P Q (hu ▸ (hf m).2 x hx) (hv ▸ (hf n).2 x hx),smul_zero]
  · intro A hA
    have hh := skewPair_commutator P Q A δ (hcomm m _ (inc hA)) (hcomm n _ (inc hA))
      (hcomm m _ (cl (inc hA))) (hcomm n _ (cl (inc hA))) (hm (some ⟨A,inc hA⟩)).le
    have h := hc A
    change ‖_‖ ≤ 2 * ‖A * ((1/4 : ℝ) • skewPair P Q) - ((1/4 : ℝ) • skewPair P Q) * A‖ at h
    rw [mul_smul_comm,smul_mul_assoc,← smul_sub,norm_smul] at h
    norm_num at h
    linarith

end TopologyByExample.OpenProblems.Solutions.AffineRotations
