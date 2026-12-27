/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Based
public import TopologyByExample.Theorems.BanachCK.ConvergentCopy
public import TopologyByExample.Theorems.BanachCK.MetricSubspace
import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A split quotient onto the null sequences

A nontrivial convergent sequence in K induces a complemented isometric
copy of the Banach space of E-valued null sequences in C(K,E).
Subtracting the limiting value on the sequence gives a projection
of norm at most two that kills every constant function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function TopologicalSpace OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

open CompactHausdorff

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K : Type*} [TopologicalSpace K] [T2Space K]

/-- A quotient onto the E-valued null sequences with an isometric linear
right inverse. The projection vanishes on every constant function. -/
theorem exists_split_c0_of_sequence [CompactSpace K] (h : HasNontrivialConvergentSequence K) :
    ∃ S : C₀(ℕ, E) →ₗᵢ[ℝ] C(K, E), ∃ q : C(K, E) →L[ℝ] C₀(ℕ, E),
      LeftInverse q S ∧ (∀ a, q (ContinuousMap.const _ a) = 0) ∧ ‖q‖ ≤ 2 := by
  obtain ⟨i, hi⟩ := hasNontrivialConvergentSequence_iff_onePoint.mp h
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : SecondCountableTopology (OnePoint ℕ) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  obtain ⟨T, ht⟩ := exists_isometric_extension_of_metrizable_source E i hi
  let r := ContinuousMap.compCLM ℝ E i
  let q := (C0.based (𝕜 := ℝ)).comp r
  refine ⟨T.comp C0.zeroExtension, q, ?_, ?_, ?_⟩
  · intro g
    have hr (f : C(OnePoint ℕ, E)) : r (T f) = f := ContinuousMap.ext (ht f)
    change C0.based (𝕜 := ℝ) (r (T _)) = _
    rw [hr]
    exact C0.based_zeroExtension g
  · exact fun a ↦ ZeroAtInftyContinuousMap.ext fun _ ↦ sub_self a
  · refine q.opNorm_le_bound (by norm_num) fun f ↦ ?_
    rw [two_mul]
    exact (C0.norm_le (by positivity)).mpr fun n ↦
      (norm_sub_le (f (i n)) (f (i ∞))).trans (add_le_add
        (f.norm_coe_le_norm (i n)) (f.norm_coe_le_norm (i ∞)))

/-- The null sequences form a complemented subspace whenever K contains
a nontrivial convergent sequence. -/
theorem hasComplementedEmbedding_c0_of_sequence [CompactSpace K]
    (h : HasNontrivialConvergentSequence K) : HasComplementedEmbedding ℝ C₀(ℕ, E) C(K, E) := by
  obtain ⟨S, q, hs, -, -⟩ := exists_split_c0_of_sequence E h
  exact ⟨⟨S.toContinuousLinearMap, q, ContinuousLinearMap.ext hs⟩⟩

/-- The same complemented subspace occurs in the functions vanishing at
infinity when the compactification contains a nontrivial convergent sequence. -/
theorem C0.hasComplementedEmbedding_c0_of_sequence [WeaklyLocallyCompactSpace K]
    (h : HasNontrivialConvergentSequence (OnePoint K)) :
    HasComplementedEmbedding ℝ C₀(ℕ, E) C₀(K, E) := by
  obtain ⟨S, q, hs, hc, -⟩ := exists_split_c0_of_sequence E h
  refine ⟨⟨C0.based.comp S.toContinuousLinearMap, q.comp C0.zeroExtension.toContinuousLinearMap,
    ContinuousLinearMap.ext fun g ↦ ?_⟩⟩
  change q (C0.zeroExtension (𝕜 := ℝ) (C0.based (𝕜 := ℝ) (S g))) = g
  rw [C0.zeroExtension_based, map_sub, hc, sub_zero, hs g]

end TopologyByExample.BanachCK
