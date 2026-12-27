/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.FiniteOrbit
public import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# Operations on finite-rank orbit tests

The relevant tests are closed under finite sums and real multiples.
They also extend by zero across an isometric inclusion of Hilbert spaces
that preserves the old orbit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.Unitary

universe u v w z

variable {D : Type u} [Group D] {S : Subgroup D}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {π : D →* E ≃ₗᵢ[ℂ] E} {v : E}

namespace FiniteTest

/-- The zero test. -/
def zero (S : Subgroup D) (π : D →* E ≃ₗᵢ[ℂ] E) (v : E) : FiniteTest S π v :=
  ⟨0, by simp, ⊥, inferInstance, bot_le, by simp⟩

/-- Add the two tests on a common orbit. -/
def add (T R : FiniteTest S π v) : FiniteTest S π v where
  op := T.op + R.op
  symm u w := by simp [inner_add_left, inner_add_right, T.symm, R.symm]
  finite := by
    obtain ⟨U, _, hu, ht⟩ := T.finite
    obtain ⟨V, _, hv, hr⟩ := R.finite
    exact ⟨U ⊔ V, inferInstance, sup_le hu hv, fun x ↦
      Submodule.mem_sup.mpr ⟨_, ht x, _, hr x, rfl⟩⟩

/-- Scale a test by a real scalar. -/
def scale (a : ℝ) (T : FiniteTest S π v) : FiniteTest S π v where
  op := (a : ℂ) • T.op
  symm u w := by
    change ⟪(a : ℂ) • T.op u, w⟫_ℂ = ⟪u, (a : ℂ) • T.op w⟫_ℂ
    rw [inner_smul_left, inner_smul_right, T.symm, Complex.conj_ofReal]
  finite := by
    obtain ⟨U, hf, hu, ht⟩ := T.finite
    exact ⟨U, hf, hu, fun x ↦ U.smul_mem (a : ℂ) (ht x)⟩

theorem scale_apply (a : ℝ) (T : FiniteTest S π v) (x : E) :
    (scale a T).op x = a • T.op x :=
  Complex.coe_smul a _

variable {F : Type w} [NormedAddCommGroup F] [InnerProductSpace ℂ F]
  {S' : Subgroup D} {π' : D →* F ≃ₗᵢ[ℂ] F} {v' : F}
  (j : E →ₗᵢ[ℂ] F) (hs : S ≤ S') (he : ∀ g ∈ S, j (π g v) = π' g v')

include hs he in
theorem map_span {x : E} (hx : x ∈ orbitSpan S π v) : j x ∈ orbitSpan S' π' v' := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨g, hg, rfl⟩ := h
    exact (he g hg).symm ▸ mem_orbitSpan (π := π') (v := v') (hs hg)
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul c x _ hx => rw [map_smul]; exact Submodule.smul_mem _ c hx

variable [CompleteSpace E] [CompleteSpace F]

/-- Extend by zero on the orthogonal complement of the embedded space. -/
def extend (hs : S ≤ S') (he : ∀ g ∈ S, j (π g v) = π' g v')
    (T : FiniteTest S π v) : FiniteTest S' π' v' where
  op := j.toContinuousLinearMap.comp (T.op.comp j.toContinuousLinearMap.adjoint)
  symm x y := by
    simp only [ContinuousLinearMap.comp_apply]
    rw [← ContinuousLinearMap.adjoint_inner_right, T.symm,
      ContinuousLinearMap.adjoint_inner_left]
  finite := by
    obtain ⟨W, _, hw, ht⟩ := T.finite
    refine ⟨W.map j.toLinearMap, inferInstance, ?_, fun x ↦ ⟨_, ht _, rfl⟩⟩
    rintro _ ⟨y, hy, rfl⟩
    exact map_span j hs he (hw hy)

theorem extend_apply (T : FiniteTest S π v) (x : F) :
    (extend j hs he T).op x = j (T.op (j.toContinuousLinearMap.adjoint x)) := rfl

end FiniteTest

end TopologyByExample.Banach.Unitary
