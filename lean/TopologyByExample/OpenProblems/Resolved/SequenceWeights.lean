/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.TbeOp2175
import TopologyByExample.Theorems.SplittingCompactness
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Weights of compacta with the Grothendieck or the Nikodym property

A compactum with a nontrivial convergent sequence has neither the Grothendieck property (restrict
functions to the sequence) nor the Nikodym property (use multiples of differences of point masses).
Compacta of weight below the splitting number are sequentially compact. So the least weights `gr`,
`ni` and `vhs` of compacta with these properties are at least `𝔰`, and they differ from `𝔭` in a
model of `𝔭 = ℵ₁ < 𝔰`. This is the negative half of TBE-OP-4096, TBE-OP-1783 and TBE-OP-1784.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SequenceWeights

open TopologyByExample.CardinalCharacteristics

/-- A nontrivial convergent sequence can be chosen to avoid its limit. -/
private theorem exists_sequence {K : Type} [TopologicalSpace K]
    (h : HasNontrivialConvergentSequence K) :
    ∃ (f : ℕ → K) (x : K), Function.Injective f ∧ Tendsto f atTop (𝓝 x) ∧ ∀ n, f n ≠ x := by
  obtain ⟨f, x, hf, hx⟩ := h.out
  by_cases hm : ∃ m, f m = x
  · obtain ⟨m, hm⟩ := hm
    refine ⟨fun n => f (n + (m + 1)), x, fun a b hab => ?_,
      hx.comp (tendsto_add_atTop_nat (m + 1)), fun n hn => ?_⟩
    · have := hf hab
      omega
    · have := hf (hn.trans hm.symm)
      omega
  · exact ⟨f, x, hf, hx, fun n hn => hm ⟨n, hn⟩⟩

/-- Restriction to a convergent sequence maps `C(K)` onto `C(ω + 1)`. -/
theorem not_grothendieck {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (h : HasNontrivialConvergentSequence K) : ¬ Opit2Ch38To55.IsGrothendieckCK K := by
  obtain ⟨f, x, hf, hx, hne⟩ := exists_sequence h
  let g : C(OnePoint ℕ, K) := OnePoint.continuousMapMkNat f x hx
  have hg : Function.Injective g := by
    intro a b hab
    induction a using OnePoint.rec with
    | infty =>
      induction b using OnePoint.rec with
      | infty => rfl
      | coe b => exact (hne b hab.symm).elim
    | coe a =>
      induction b using OnePoint.rec with
      | infty => exact (hne a hab).elim
      | coe b => exact congrArg _ (hf hab)
  have hge : IsClosedEmbedding g := g.continuous.isClosedEmbedding hg
  refine not_not.mpr ⟨fun u => u.comp g, ⟨fun _ _ _ => rfl, fun _ _ _ => rfl, 1, zero_le_one,
    fun u r _ hu y => by simpa using hu (g y)⟩, fun u => ?_⟩
  obtain ⟨v, -, hv⟩ := ContinuousMap.exists_extension_forall_mem_of_isClosedEmbedding u
    (t := univ) (fun _ => mem_univ _) univ_nonempty hge
  exact ⟨v, ContinuousMap.coe_injective hv⟩

/-- Multiples of differences of point masses along a convergent sequence. -/
theorem not_nikodym {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (h : HasNontrivialConvergentSequence K) : ¬ Opit2Ch38To55.IsNikodymCK K := by
  obtain ⟨f, x, hf, hx, hne⟩ := exists_sequence h
  intro hN
  obtain ⟨M, hM⟩ := hN (fun n => (n : ℝ) •
    (ContinuousMap.evalCLM ℝ (f n) - ContinuousMap.evalCLM ℝ x)) (by
      intro U hU u hu
      have he : ∀ᶠ n in atTop, u (f n) = u x := by
        by_cases hxU : x ∈ U
        · filter_upwards [hx.eventually (hU.isOpen.mem_nhds hxU)] with n hn
          rw [(hu _).1 hn, (hu _).1 hxU]
        · filter_upwards [hx.eventually (hU.compl.isOpen.mem_nhds hxU)] with n hn
          rw [(hu _).2 hn, (hu _).2 hxU]
      obtain ⟨N, hN⟩ := eventually_atTop.mp he
      refine ⟨∑ n ∈ Finset.range N, |(n : ℝ) * (u (f n) - u x)|, fun n => ?_⟩
      change |(n : ℝ) * (u (f n) - u x)| ≤ _
      by_cases hn : n < N
      · exact Finset.single_le_sum (f := fun n : ℕ => |(n : ℝ) * (u (f n) - u x)|)
          (fun _ _ => abs_nonneg _) (Finset.mem_range.mpr hn)
      · rw [hN n (not_lt.mp hn), sub_self, mul_zero, abs_zero]
        exact Finset.sum_nonneg fun _ _ => abs_nonneg _)
  obtain ⟨n, hn⟩ := exists_nat_gt M
  obtain ⟨u, h₀, h₁, h₂⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := x))
    (isClosed_singleton (x := f n)) (by simpa using (hne n).symm)
  have := hM n u fun y => abs_le.mpr ⟨by linarith [(h₂ y).1], (h₂ y).2⟩
  have hv : |(n : ℝ) * (u (f n) - u x)| ≤ M := this
  rw [h₀ rfl, h₁ rfl] at hv
  simp only [Pi.one_apply, Pi.zero_apply, sub_zero, mul_one, Nat.abs_cast] at hv
  exact hn.not_ge hv

/-- Compacta without nontrivial convergent sequences have weight at least the splitting number. -/
theorem splittingNumber_le_topWeight {K : Type} [TopologicalSpace K] [CompactSpace K]
    [Infinite K] (h : ¬ HasNontrivialConvergentSequence K) :
    CardinalCharacteristics.splittingNumber ≤ topWeight K := by
  by_contra! hlt
  have hne : {κ : Cardinal.{0} | ∃ B : Set (Set K), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB, hc⟩ := csInf_mem hne
  have : #B < CardinalCharacteristics.splittingNumber := hc.trans_lt hlt
  have := seqCompactSpace_of_basis_lt_splittingNumber hB this
  exact h (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
    (not_finite_iff_infinite.mpr inferInstance))

/-- The hypothesis of the negative halves: `𝔰 > ℵ₁` and `2^ℵ₁ ≠ 𝔠`. -/
@[expose] def Hypothesis : Prop :=
  ¬ CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    ¬ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}

/-- The hypothesis holds in a countable transitive model of ZFC. -/
@[expose] noncomputable def hypothesisConsistent : Forcing.ConsistentWithZFC Hypothesis :=
  Forcing.model7bNotSplittingAleph1AndNotPowerAleph1ConsistentWithZFC

theorem pseudoIntersectionNumber_lt (h : Hypothesis) :
    pseudoIntersectionNumber < CardinalCharacteristics.splittingNumber := by
  have h₁ : towerNumber ≤ ℵ₁ := not_lt.mp fun ht =>
    h.2 (Solutions.TbeOp2175.two_pow_aleph_one_eq_continuum_of_aleph_one_lt_towerNumber ht)
  exact (pseudoIntersectionNumber_le_towerNumber.trans h₁).trans_lt
    (lt_of_le_of_ne aleph_one_le_splittingNumber (Ne.symm h.1))

private theorem sInf_ne {S : Set Cardinal.{0}} (h : Hypothesis)
    (hS : ∀ κ ∈ S, CardinalCharacteristics.splittingNumber ≤ κ) :
    sInf S ≠ pseudoIntersectionNumber := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · rw [Cardinal.sInf_empty]
    exact ((aleph0_pos.trans aleph0_lt_aleph_one).trans_le
      aleph_one_le_pseudoIntersectionNumber).ne
  · exact ((pseudoIntersectionNumber_lt h).trans_le (hS _ (csInf_mem hne))).ne'

/-- TBE-OP-4096: `gr ≠ 𝔭` when `𝔰 > ℵ₁` and `2^ℵ₁ ≠ 𝔠`. -/
theorem not_op4096 (h : Hypothesis) : ¬ CompactaAndHomogeneity.KoszmiderGrEqP := by
  refine sInf_ne h ?_
  rintro κ ⟨K, _, _, _, _, hK, rfl⟩
  exact splittingNumber_le_topWeight fun hs => not_grothendieck hs hK

/-- TBE-OP-1783: `ni ≠ 𝔭` when `𝔰 > ℵ₁` and `2^ℵ₁ ≠ 𝔠`. -/
theorem not_op1783 (h : Hypothesis) : ¬ Opit2Ch38To55.KoszmiderNiEqP := by
  refine sInf_ne h ?_
  rintro κ ⟨K, _, _, _, _, _, hK, rfl⟩
  exact splittingNumber_le_topWeight fun hs => not_nikodym hs hK

/-- TBE-OP-1784: `vhs ≠ 𝔭` when `𝔰 > ℵ₁` and `2^ℵ₁ ≠ 𝔠`. -/
theorem not_op1784 (h : Hypothesis) : ¬ Opit2Ch38To55.KoszmiderVhsEqP := by
  refine sInf_ne h ?_
  rintro κ ⟨K, _, _, _, _, _, hK, _, rfl⟩
  exact splittingNumber_le_topWeight fun hs => not_grothendieck hs hK

end TopologyByExample.OpenProblems.Resolved.SequenceWeights
