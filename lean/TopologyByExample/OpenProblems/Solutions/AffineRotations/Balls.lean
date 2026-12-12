/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import Mathlib.Analysis.Normed.Module.RCLike.Basic
/-!
# Orthogonal finite-dimensional word balls

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
open scoped RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [hComplete : CompleteSpace H]

omit hComplete in
private theorem exists_unit_orthogonal (hi : ¬ FiniteDimensional ℝ H) (S : Finset H) :
    ∃ x : H, ‖x‖ = 1 ∧ ∀ s ∈ S, ⟪s,x⟫ = 0 := by
  let E := Submodule.span ℝ (S : Set H)
  have : FiniteDimensional ℝ E := inferInstance
  have hn : E ≠ ⊤ := by
    intro h
    rw [h] at this
    exact hi (FiniteDimensional.of_injective
      (Submodule.topEquiv (R := ℝ) (M := H)).symm.toLinearMap
      (Submodule.topEquiv (R := ℝ) (M := H)).symm.injective)
  obtain ⟨w,hw,hnw⟩ := Eᗮ.ne_bot_iff.mp (mt E.orthogonal_eq_bot_iff.mp hn)
  refine ⟨‖w‖⁻¹ • w, norm_smul_inv_norm (𝕜 := ℝ) hnw, ?_⟩
  intro s hs
  exact (Eᗮ.smul_mem _ hw) s (Submodule.subset_span hs)

/-- Simultaneously orthogonal finite operator orbits on a Hilbert space. -/
theorem exists_orthogonal_images (hi : ¬ FiniteDimensional ℝ H) (W : Finset (H →L[ℝ] H))
    (V : Finset H) : ∃ f : ℕ → H,
    (∀ n, ‖f n‖ = 1 ∧ ∀ T ∈ W, ∀ v ∈ V, ⟪v, T (f n)⟫ = 0) ∧
    ∀ m n, m < n → ∀ T ∈ W, ∀ U ∈ W, ⟪T (f m), U (f n)⟫ = 0 := by
  classical
  apply exists_seq_of_forall_finset_exists
    (fun x : H => ‖x‖ = 1 ∧ ∀ T ∈ W, ∀ v ∈ V, ⟪v, T x⟫ = 0)
    (fun x y : H => ∀ T ∈ W, ∀ U ∈ W, ⟪T x, U y⟫ = 0)
  intro s _
  let E := V ∪ W.biUnion (fun T => s.image T)
  let D := W.biUnion (fun T => E.image (T.adjoint))
  obtain ⟨x,hx,ho⟩ := exists_unit_orthogonal hi D
  have h (v : H) (hv : v ∈ E) (T : H →L[ℝ] H) (hT : T ∈ W) : ⟪v, T x⟫ = 0 := by
    rw [← T.adjoint_inner_left]
    exact ho _ (Finset.mem_biUnion.mpr ⟨T,hT,Finset.mem_image_of_mem _ hv⟩)
  refine ⟨x, ⟨hx,fun T hT v hv => h v (Finset.mem_union_left _ hv) T hT⟩, ?_⟩
  intro z hz T hT U hU
  exact h _ (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
    ⟨T,hT,Finset.mem_image_of_mem _ hz⟩)) U hU

omit hComplete
attribute [local instance] Classical.propDecidable

/-- Operator words of length at most a given radius, including the empty word. -/
noncomputable def words (A : Finset (H →L[ℝ] H)) : ℕ → Finset (H →L[ℝ] H) := by
  classical
  exact Nat.rec {1} fun _ W => W ∪ A.biUnion (fun T => W.image (T * ·))

lemma words_mono (A : Finset (H →L[ℝ] H)) : Monotone (words A) := by
  apply monotone_nat_of_le_succ
  intro n
  exact Finset.subset_union_left
lemma one_mem_words (A : Finset (H →L[ℝ] H)) (n : ℕ) : 1 ∈ words A n :=
  words_mono A (Nat.zero_le n) (Finset.mem_singleton_self _)
lemma mul_mem_words {A : Finset (H →L[ℝ] H)} {T U : H →L[ℝ] H} {n : ℕ}
    (ht : T ∈ A) (hu : U ∈ words A n) : T*U ∈ words A (n+1) := by
  classical
  exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨T,ht,Finset.mem_image_of_mem _ hu⟩)

/-- The radius-`r` word ball is the span of the orbit of a single vector under short words. -/
noncomputable def ball (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) : Submodule ℝ H := by
  classical
  exact Submodule.span ℝ ((words A r).image (fun T => T v) : Set H)
noncomputable instance ball_finite (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) :
    FiniteDimensional ℝ (ball A v r) := by unfold ball; infer_instance
lemma mem_ball_self (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) : v ∈ ball A v r := by
  apply Submodule.subset_span
  exact Finset.mem_image.mpr ⟨1,one_mem_words A r,rfl⟩
lemma ball_mono (A : Finset (H →L[ℝ] H)) (v : H) : Monotone (ball A v) := by
  intro r s hrs
  apply Submodule.span_mono
  exact Finset.image_subset_image (words_mono A hrs)
lemma mapsTo_ball {A : Finset (H →L[ℝ] H)} {T : H →L[ℝ] H} (ht : T ∈ A) (v : H) (r : ℕ) :
    ball A v r ≤ (ball A v (r+1)).comap T.toLinearMap := by
  apply Submodule.span_le.mpr
  intro u hu
  obtain ⟨W,hw,rfl⟩ := Finset.mem_image.mp hu
  exact Submodule.subset_span (s := ((words A (r+1)).image (fun t => t v) : Set H))
    (Finset.mem_image.mpr ⟨T*W,mul_mem_words ht hw,rfl⟩)
lemma finrank_ball_le (A : Finset (H →L[ℝ] H)) (v : H) (r : ℕ) :
    Module.finrank ℝ (ball A v r) ≤ (words A r).card := by
  classical
  exact (finrank_span_finset_le_card _).trans Finset.card_image_le

private lemma orth_ball_of {A : Finset (H →L[ℝ] H)} {v x : H} {r : ℕ}
    (h : ∀ T ∈ words A r, ⟪x, T v⟫ = 0) : x ∈ (ball A v r)ᗮ := by
  have hle : ball A v r ≤ (ℝ ∙ x)ᗮ := by
    apply Submodule.span_le.mpr
    rintro y hy
    obtain ⟨T,hT,rfl⟩ := Finset.mem_image.mp hy
    exact Submodule.mem_orthogonal_singleton_iff_inner_right.mpr (h T hT)
  exact ((Submodule.orthogonal_gc ℝ H) (ℝ ∙ x) (ball A v r)).mp hle
    (Submodule.mem_span_singleton_self x)

include hComplete in
theorem exists_balls (hi : ¬ FiniteDimensional ℝ H) (A : Finset (H →L[ℝ] H))
    (V : Finset H) (N : ℕ) : ∃ f : ℕ → H,
    (∀ n, ‖f n‖ = 1 ∧ ∀ v ∈ V, v ∈ (ball A (f n) N)ᗮ) ∧
    ∀ m n, m < n → ball A (f m) N ≤ (ball A (f n) N)ᗮ := by
  obtain ⟨f,hf,hcross⟩ := exists_orthogonal_images hi (words A N) V
  refine ⟨f,fun n => ⟨(hf n).1,fun v hv => orth_ball_of (fun T hT => (hf n).2 T hT v hv)⟩, ?_⟩
  intro m n hmn
  apply Submodule.span_le.mpr
  intro y hy
  obtain ⟨T,hT,rfl⟩ := Finset.mem_image.mp hy
  exact orth_ball_of (hcross m n hmn T hT)

end TopologyByExample.OpenProblems.Solutions.AffineRotations
