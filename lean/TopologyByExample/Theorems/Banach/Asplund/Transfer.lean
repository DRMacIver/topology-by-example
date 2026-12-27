/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.Transpose
public import TopologyByExample.Theorems.Banach.Asplund.Basic

/-!
# Subspaces and finite products of Asplund spaces

Closure preserves separability, and restriction of functionals along
a linear embedding is onto. This gives inheritance of Asplundness by
all linearly embedded spaces, without completeness assumptions. For
products one can take the closures of the projections separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology Function

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A linear embedding transfers separability of the continuous dual. -/
theorem separableSpace_dual_of_isEmbedding [SeparableSpace (StrongDual ℝ E)]
    {i : F →L[ℝ] E} (hi : IsEmbedding i) : SeparableSpace (StrongDual ℝ F) :=
  (surjective_transpose_of_isEmbedding hi).denseRange.separableSpace (transpose i).continuous

/-- The closure of the range of an operator on a separable space into an
Asplund space has separable dual. -/
theorem IsAsplund.separableSpace_dual_closure_range (h : IsAsplund E)
    [SeparableSpace F] (T : F →L[ℝ] E) :
    SeparableSpace (StrongDual ℝ T.range.topologicalClosure) :=
  h _ T.range.isClosed_topologicalClosure (isSeparable_range T.continuous).closure.separableSpace

/-- Every separable space linearly embedded in an Asplund space has separable dual. -/
theorem IsAsplund.separableSpace_dual_of_isEmbedding (h : IsAsplund E)
    [SeparableSpace F] {i : F →L[ℝ] E} (hi : IsEmbedding i) :
    SeparableSpace (StrongDual ℝ F) := by
  have := h.separableSpace_dual_closure_range i
  let j := i.codRestrict i.range.topologicalClosure fun x ↦ i.range.le_topologicalClosure ⟨x, rfl⟩
  exact Banach.separableSpace_dual_of_isEmbedding (i := j)
    (.of_comp j.continuous continuous_subtypeVal hi)

/-- Asplundness passes to all linearly embedded spaces. -/
theorem IsAsplund.of_isEmbedding (h : IsAsplund E) {i : F →L[ℝ] E} (hi : IsEmbedding i) :
    IsAsplund F :=
  fun V _ _ ↦ h.separableSpace_dual_of_isEmbedding (i := i.comp V.subtypeL)
    (hi.comp IsEmbedding.subtypeVal)

/-- Asplundness is invariant under a linear isomorphism. -/
theorem IsAsplund.of_equiv (h : IsAsplund E) (e : F ≃L[ℝ] E) : IsAsplund F :=
  h.of_isEmbedding (i := e.toContinuousLinearMap) e.toHomeomorph.isEmbedding

/-- Products of two spaces with separable dual have separable dual. -/
theorem separableSpace_dual_prod [SeparableSpace (StrongDual ℝ E)]
    [SeparableSpace (StrongDual ℝ F)] : SeparableSpace (StrongDual ℝ (E × F)) := by
  let p := transpose (ContinuousLinearMap.fst ℝ E F)
  let q := transpose (ContinuousLinearMap.snd ℝ E F)
  let u := fun f : StrongDual ℝ E × StrongDual ℝ F ↦ p f.1 + q f.2
  have hu : Surjective u := by
    intro f
    refine ⟨(f.comp (ContinuousLinearMap.inl ℝ E F), f.comp (ContinuousLinearMap.inr ℝ E F)),
      ContinuousLinearMap.ext fun x ↦ ?_⟩
    change f (x.1, 0) + f (0, x.2) = f x
    rw [← map_add]
    simp
  exact hu.denseRange.separableSpace ((p.continuous.comp continuous_fst).add
    (q.continuous.comp continuous_snd))

/-- The product of two Asplund spaces is Asplund. -/
theorem IsAsplund.prod (h : IsAsplund E) (k : IsAsplund F) : IsAsplund (E × F) := by
  intro W _ _
  let p := (ContinuousLinearMap.fst ℝ E F).comp W.subtypeL
  let q := (ContinuousLinearMap.snd ℝ E F).comp W.subtypeL
  have := h.separableSpace_dual_closure_range p
  have := k.separableSpace_dual_closure_range q
  let A := p.range.topologicalClosure
  let B := q.range.topologicalClosure
  have : SeparableSpace (StrongDual ℝ (A × B)) := separableSpace_dual_prod
  let i := p.codRestrict A fun x ↦ p.range.le_topologicalClosure ⟨x, rfl⟩
  let j := q.codRestrict B fun x ↦ q.range.le_topologicalClosure ⟨x, rfl⟩
  exact separableSpace_dual_of_isometry
    (⟨(i.prod j).toLinearMap, fun _ ↦ rfl⟩ : W →ₗᵢ[ℝ] A × B)

end TopologyByExample.Banach
