/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.OpenSplitting
public import TopologyByExample.Theorems.Banach.Reflexivity.SeparableProjection
public import TopologyByExample.Theorems.Banach.AndersonKadec
public import Mathlib.Analysis.Normed.Operator.Banach

/-!
# Infinite-dimensional separable Banach quotients

Quotients are by closed real linear subspaces. The open mapping theorem
identifies any Banach target of a surjection with the corresponding
quotient. Anderson–Kadec then identifies the underlying space of an
infinite-dimensional separable quotient with the countable power of
the line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Function

namespace TopologyByExample.Banach

/-- Existence of an infinite-dimensional separable real Banach quotient. -/
def HasSeparableQuotient (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∃ S : Submodule ℝ E, IsClosed (S : Set E) ∧ SeparableSpace (E ⧸ S) ∧
    ¬ FiniteDimensional ℝ (E ⧸ S)

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- The Banach space first isomorphism theorem for a surjection. -/
noncomputable def quotientKerEquiv (q : E →L[ℝ] F) (hq : Surjective q) :
    (E ⧸ q.ker) ≃L[ℝ] F := by
  have : IsClosed (q.ker : Set E) := q.isClosed_ker
  refine ContinuousLinearEquiv.ofBijective (q.ker.liftQL q le_rfl) ?_ ?_
  · exact q.ker.ker_liftQ_eq_bot q.toLinearMap le_rfl le_rfl
  · exact (q.ker.range_liftQ q.toLinearMap le_rfl).trans
      (LinearMap.range_eq_top.mpr hq)

/-- The equivalence respects the quotient map. -/
theorem quotientKerEquiv_mk (q : E →L[ℝ] F) (hq : Surjective q) (x : E) :
    quotientKerEquiv q hq (q.ker.mkQ x) = q x := rfl

/-- An infinite-dimensional separable Banach image gives a separable quotient. -/
theorem hasSeparableQuotient_of_surjective [SeparableSpace F] (q : E →L[ℝ] F)
    (hq : Surjective q) (hi : ¬ FiniteDimensional ℝ F) : HasSeparableQuotient E := by
  let e := quotientKerEquiv q hq
  exact ⟨q.ker, q.isClosed_ker, e.symm.surjective.denseRange.separableSpace e.symm.continuous,
    fun _ ↦ hi (FiniteDimensional.of_injective e.symm.toLinearMap e.symm.injective)⟩

/-- The property pulls back along Banach quotients. -/
theorem HasSeparableQuotient.of_surjective (h : HasSeparableQuotient F)
    (q : E →L[ℝ] F) (hq : Surjective q) : HasSeparableQuotient E := by
  obtain ⟨S, hc, hs, hi⟩ := h
  exact hasSeparableQuotient_of_surjective (S.mkQL.comp q) (S.mkQ_surjective.comp hq) hi

/-- Every infinite-dimensional weakly compactly generated Banach space
has an infinite-dimensional separable quotient. -/
theorem IsWeaklyCompactlyGenerated.hasSeparableQuotient
    (h : IsWeaklyCompactlyGenerated E) (hi : ¬ FiniteDimensional ℝ E) :
    HasSeparableQuotient E := by
  obtain ⟨S, hc, hs, hS, P, hp, -⟩ := h.exists_infinite_separable_projection hi
  exact hasSeparableQuotient_of_surjective P (fun x ↦ ⟨_, hp x⟩) hS

/-- This includes arbitrary reflexive spaces. -/
theorem IsReflexive.hasSeparableQuotient (h : IsReflexive E) (hi : ¬ FiniteDimensional ℝ E) :
    HasSeparableQuotient E :=
  h.weaklyCompactlyGenerated.hasSeparableQuotient hi

/-- The quotient may be taken homeomorphic to the countable product of lines. -/
theorem HasSeparableQuotient.exists_realPower (h : HasSeparableQuotient E) :
    ∃ S : Submodule ℝ E, IsClosed (S : Set E) ∧ Nonempty ((E ⧸ S) ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨S, hc, hs, hi⟩ := h
  exact ⟨S, hc, homeomorph_realPower hi⟩

end TopologyByExample.Banach
