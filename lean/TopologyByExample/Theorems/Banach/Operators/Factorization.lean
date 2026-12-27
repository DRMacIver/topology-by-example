/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.Transpose
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.Analysis.Normed.Operator.Banach

/-!
# Continuous factorization and the annihilator of a kernel

A bounded linear map factors through a quotient precisely when it
vanishes on the kernel. With closed range and scalar target, the
factorization extends to the whole codomain by Hahn–Banach. Thus
the image of the transpose is an annihilator and is weak-star closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.Banach

section

variable {𝕜 E F G : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] {q : E →L[𝕜] F} {T : E →L[𝕜] G}

/-- Continuous factorization through an arbitrary quotient map. -/
theorem existsUnique_comp_eq_of_isQuotientMap (hq : IsQuotientMap q) (h : q.ker ≤ T.ker) :
    ∃! S : F →L[𝕜] G, S.comp q = T := by
  let u := q.toLinearMap.liftOfSurjective hq.surjective ⟨T.toLinearMap, h⟩
  have hu (x : E) : u (q x) = T x := LinearMap.equivOfSurjective_apply hq.surjective h
  have hc : Continuous u := hq.continuous_iff.mpr (show Continuous (u ∘ q) by
    rw [show u ∘ q = T from funext hu]
    exact T.continuous)
  refine ⟨⟨u, hc⟩, ContinuousLinearMap.ext hu, fun S hS ↦ ContinuousLinearMap.ext fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hq.surjective y
  exact (DFunLike.congr_fun hS x).trans (hu x).symm

/-- Continuous factorization through a surjection between Banach spaces. -/
theorem existsUnique_comp_eq_of_surjective [CompleteSpace E] [CompleteSpace F]
    (hq : Surjective q) (h : q.ker ≤ T.ker) : ∃! S : F →L[𝕜] G, S.comp q = T :=
  existsUnique_comp_eq_of_isQuotientMap (q.isQuotientMap hq) h

end

variable {𝕜 E F : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F] {T : E →L[𝕜] F}

/-- The range of the transpose of an operator with complete range is exactly
the annihilator of the kernel. -/
theorem range_transpose_of_complete_range [CompleteSpace E] [CompleteSpace T.range] :
    range (transpose T) = {f : StrongDual 𝕜 E | T.ker ≤ f.ker} := by
  ext f
  constructor
  · rintro ⟨g, rfl⟩ x hx
    change T x = 0 at hx
    change g (T x) = 0
    rw [hx, map_zero]
  intro hf
  have hk : T.rangeRestrict.ker ≤ f.ker := fun x hx ↦ hf (congrArg Subtype.val hx)
  obtain ⟨u, hu, -⟩ := existsUnique_comp_eq_of_surjective
    (q := T.rangeRestrict) rangeFactorization_surjective hk
  obtain ⟨g, rfl⟩ := surjective_transpose_of_isEmbedding (T := T.range.subtypeL)
    IsEmbedding.subtypeVal u
  exact ⟨g, hu⟩

/-- For Banach spaces the transpose of a closed-range operator has range
equal to the annihilator of the kernel. -/
theorem range_transpose_of_isClosed_range [CompleteSpace E] [CompleteSpace F]
    (h : IsClosed (range T)) :
    range (transpose T) = {f : StrongDual 𝕜 E | T.ker ≤ f.ker} := by
  have : CompleteSpace T.range := h.completeSpace_coe
  exact range_transpose_of_complete_range

/-- Every annihilator is closed in the weak-star topology. -/
theorem isClosed_weakDual_annihilator (A : Submodule 𝕜 E) :
    IsClosed {f : WeakDual 𝕜 E | A ≤ f.toStrongDual.ker} := by
  rw [show {f : WeakDual 𝕜 E | A ≤ f.toStrongDual.ker} =
    ⋂ x : A, {f : WeakDual 𝕜 E | f x = 0} from by
      ext f
      simp only [mem_ofPred_eq, mem_iInter]
      exact ⟨fun h x ↦ h x.property, fun h x hx ↦ h ⟨x, hx⟩⟩]
  exact isClosed_iInter fun x ↦ isClosed_eq (WeakDual.continuous_eval continuous_id x.val)
    continuous_const

/-- In particular a closed-range operator has weak-star closed transpose image. -/
theorem isClosed_weakDual_range_transpose [CompleteSpace E] [CompleteSpace F]
    (h : IsClosed (range T)) :
    IsClosed (WeakDual.toStrongDual ⁻¹' range (transpose T)) := by
  rw [range_transpose_of_isClosed_range h]
  exact isClosed_weakDual_annihilator T.ker

end TopologyByExample.Banach
