/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Analysis.Normed.Module.FilledHull
public import Mathlib.Analysis.Complex.Basic
import TauCetiPlane.Analysis.Complex.PlaneSeparation.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Reflection, filling and real separators

Reflect a compact connected set in the real axis and fill the bounded
complementary components of the union. The result contains every real
interval with endpoints in the original set. A continuous logarithm
would give a continuous function changing sign along the set whose
square stays strictly positive.

Consequently any continuum joining two real points in a full symmetric
set must pass through every intermediate real boundary point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Complex TauCeti
open scoped ComplexConjugate

namespace TopologyByExample

variable {K S : Set ℂ} {a b t : ℝ}

/-- A compact connected set and its reflection surround all intermediate
real values between two real points of the set. -/
theorem real_mem_filledHull_union_conj (hs : IsCompact S) (hc : IsPreconnected S)
    (ha : (a : ℂ) ∈ S) (hb : (b : ℂ) ∈ S) (ht : t ∈ Icc a b) :
    (t : ℂ) ∈ filledHull (S ∪ conj '' S) := by
  by_contra h
  let A := S ∪ conj '' S
  have hk : IsCompact A := hs.union (hs.image continuous_conj)
  obtain ⟨L, hL, he⟩ := hasContinuousLogOn_iff.mp
    ((hasContinuousLogOn_sub_iff_notMem_filledHull hk.isClosed hk.isBounded).mpr h)
  let F := fun z ↦ Complex.exp ((L z + L (conj z)) / 2)
  have hm : MapsTo conj S A := fun z hz ↦ Or.inr ⟨z, hz, rfl⟩
  have hF : ContinuousOn F S := by
    exact continuous_exp.comp_continuousOn
      (((hL.mono subset_union_left).add (hL.comp continuous_conj.continuousOn hm)).div_const _)
  have hr (x : ℝ) (hx : (x : ℂ) ∈ S) : (F x).re = x - t := by
    have he' : Complex.exp (L x) = (x : ℂ) - t := he _ (Or.inl hx)
    dsimp only [F]
    rw [conj_ofReal, show (L x + L x) / 2 = L x by ring, he', sub_re, ofReal_re, ofReal_re]
  have hi : (0 : ℝ) ∈ Icc (F a).re (F b).re := by
    rw [hr a ha, hr b hb]
    exact ⟨sub_nonpos.mpr ht.1, sub_nonneg.mpr ht.2⟩
  obtain ⟨z, hz, hz'⟩ := hc.intermediate_value ha hb
    (continuous_re.comp_continuousOn hF) hi
  have hn : z - (t : ℂ) ≠ 0 := fun e ↦ h (subset_filledHull
    (Or.inl ((sub_eq_zero.mp e) ▸ hz)))
  have hsq : F z * F z = (‖z - (t : ℂ)‖ : ℂ) ^ 2 := by
    dsimp only [F]
    rw [← Complex.exp_add,
      show (L z + L (conj z)) / 2 + (L z + L (conj z)) / 2 = L z + L (conj z) by ring,
      Complex.exp_add, he _ (Or.inl hz), he _ (hm hz)]
    rw [← Complex.mul_conj', map_sub, conj_ofReal]
  have heq := congrArg Complex.re hsq
  change (F z).re = 0 at hz'
  rw [mul_re, hz', zero_mul, ← ofReal_pow, ofReal_re] at heq
  nlinarith [sq_pos_of_pos (norm_pos_iff.mpr hn), sq_nonneg (F z).im]

/-- A compact set contained in a full set cannot surround a boundary
point of the latter without containing it. -/
theorem frontier_mem_of_mem_filledHull {z : ℂ} (hf : filledHull K ⊆ K)
    (hs : IsClosed S) (hsub : S ⊆ K) (hz : z ∈ frontier K) (he : z ∈ filledHull S) :
    z ∈ S := by
  by_contra hn
  exact hz.2 (hs.isOpen_filledHull_sdiff.subset_interior_iff.mpr
    (sdiff_subset.trans ((filledHull_mono hsub).trans hf)) ⟨he, hn⟩)

/-- In a full set invariant under conjugation any intermediate real
boundary point separates two real points in the sense of continua. -/
theorem real_frontier_mem_of_isCompact_isPreconnected
    (hf : filledHull K ⊆ K) (hr : MapsTo conj K K) (hs : IsCompact S)
    (hc : IsPreconnected S) (hsub : S ⊆ K) (ha : (a : ℂ) ∈ S) (hb : (b : ℂ) ∈ S)
    (ht : t ∈ Icc a b) (hfr : (t : ℂ) ∈ frontier K) : (t : ℂ) ∈ S := by
  have h : S ∪ conj '' S ⊆ K := union_subset hsub
    (image_subset_iff.mpr (hr.mono_left hsub))
  have hm := frontier_mem_of_mem_filledHull hf
    (hs.union (hs.image continuous_conj)).isClosed h hfr
    (real_mem_filledHull_union_conj hs hc ha hb ht)
  rcases hm with hm | ⟨z, hz, he⟩
  · exact hm
  · have he' : z = (t : ℂ) := by
      apply (starRingEnd ℂ).injective
      rwa [conj_ofReal]
    exact he' ▸ hz

end TopologyByExample
