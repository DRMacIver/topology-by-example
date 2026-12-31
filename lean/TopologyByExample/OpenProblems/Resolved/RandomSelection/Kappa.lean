/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.RandomSelection.Bounds
import TopologyByExample.OpenProblems.Resolved.NyikosExtensionsBardyla
import TopologyByExample.Theorems.UniverseProperties.NotApproximation
import Mathlib.Topology.UrysohnsLemma

/-!
# The κ-Fréchet property below the null covering number

If an open set in Cₚ(X) accumulates at f, we can find arbitrarily long finite
lists of its elements with pairwise disjoint sets of large errors relative to f.
Using lists of length 2^n lets us choose a pointwise convergent sequence whenever
|X| < cov(𝒩). In the random model this disproves the proposed critical cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RandomSelection

noncomputable section


variable {X : Type} [TopologicalSpace X] {U : Set (CpSpace X)} {f : CpSpace X}

private theorem support (ho : IsOpen U) (hf : f ∈ U) :
    ∃ A : Set X, A.Finite ∧ ∀ g : CpSpace X, (∀ x ∈ A, g.val x = f.val x) → g ∈ U := by
  obtain ⟨V, hV, he⟩ := isOpen_induced_iff.mp ho
  have hv (g : CpSpace X) : g.val ∈ V ↔ g ∈ U := Set.ext_iff.mp he g
  obtain ⟨F, A, hA, h⟩ := isOpen_pi_iff.mp hV _ ((hv f).mpr hf)
  refine ⟨F, F.finite_toSet, fun g hg ↦ (hv g).mp (h fun x hx ↦ ?_)⟩
  rw [hg x hx]
  exact (hA x hx).2

private theorem block (ho : IsOpen U) (hf : f ∈ closure U) {ε : ℝ} (he : 0 < ε)
    (m : ℕ) : ∃ a : ℕ → CpSpace X, (∀ i < m, a i ∈ U) ∧
      ∀ (x : X) (i : ℕ), i < m → ε ≤ |(a i).val x - f.val x| →
        ∀ j < m, ε ≤ |(a j).val x - f.val x| → i = j := by
  induction m with
  | zero => exact ⟨fun _ ↦ f, by simp⟩
  | succ m ih =>
    obtain ⟨a, ha, hd⟩ := ih
    choose F hF hforce using fun i : Fin m ↦ support ho (ha i i.isLt)
    let A := ⋃ i, F i
    have hA : A.Finite := finite_iUnion hF
    let O := ⋂ x ∈ A, {g : CpSpace X | |g.val x - f.val x| < ε / 2}
    have hv : Continuous (fun g : CpSpace X ↦ g.val) := continuous_subtypeVal
    have hO : IsOpen O := hA.isOpen_biInter fun x _ ↦
      isOpen_lt (((continuous_apply x).comp hv).sub continuous_const).abs
        continuous_const
    have hfo : f ∈ O := mem_iInter₂.mpr fun x _ ↦ by
      simp only [mem_ofPred_eq, sub_self, abs_zero]
      exact half_pos he
    obtain ⟨g, hg, hgU⟩ := mem_closure_iff.mp hf O hO hfo
    obtain ⟨u, hu0, hu1, hu⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_Ici (a := ε)) (isClosed_Iic (a := ε / 2))
      (disjoint_left.mpr fun _ h1 h2 ↦ (half_lt_self he).not_ge
        ((mem_Ici.mp h1).trans (mem_Iic.mp h2)))
    let p (x : X) := u |g.val x - f.val x|
    have hp : Continuous p := u.continuous.comp (g.property.sub f.property).abs
    let b (i : ℕ) : CpSpace X :=
      ⟨fun x ↦ f.val x + p x * ((a i).val x - f.val x),
        f.property.add (hp.mul ((a i).property.sub f.property))⟩
    have hb (i : ℕ) (hi : i < m) : b i ∈ U := by
      apply hforce ⟨i, hi⟩ _
      intro x hx
      have hxA : x ∈ A := mem_iUnion.mpr ⟨⟨i, hi⟩, hx⟩
      have hgx : |g.val x - f.val x| < ε / 2 := mem_iInter₂.mp hg x hxA
      have hpx : p x = 1 := hu1 (mem_Iic.mpr hgx.le)
      change f.val x + p x * ((a i).val x - f.val x) = (a i).val x
      rw [hpx, one_mul, add_sub_cancel]
    have large (x : X) (i : ℕ) (hi : ε ≤ |(b i).val x - f.val x|) :
        ε ≤ |(a i).val x - f.val x| ∧ ¬ ε ≤ |g.val x - f.val x| := by
      change ε ≤ |f.val x + p x * ((a i).val x - f.val x) - f.val x| at hi
      have hpx : p x ∈ Icc (0 : ℝ) 1 := hu _
      rw [add_sub_cancel_left, abs_mul, abs_of_nonneg hpx.1] at hi
      refine ⟨hi.trans (mul_le_of_le_one_left (abs_nonneg _) hpx.2), fun hx ↦ ?_⟩
      have hz : p x = 0 := hu0 (mem_Ici.mpr hx)
      rw [hz, zero_mul] at hi
      exact he.not_ge hi
    refine ⟨fun i ↦ if i = m then g else b i, ?_, ?_⟩
    · intro i hi
      dsimp only
      split
      · exact hgU
      · exact hb i (by omega)
    · intro x i hi heᵢ j hj heⱼ
      dsimp only at heᵢ heⱼ
      split at heᵢ <;> split at heⱼ
      · omega
      · exact ((large x j heⱼ).2 heᵢ).elim
      · exact ((large x i heᵢ).2 heⱼ).elim
      · exact hd x i (by omega) (large x i heᵢ).1 j (by omega) (large x j heⱼ).1

/-- The pointwise function space on fewer than cov(𝒩) points is κ-Fréchet. -/
public theorem of_lt_nullCoveringNumber (hX : #X < CardinalCharacteristics.nullCoveringNumber)
    (f : CpSpace X) (U : Set (CpSpace X)) (ho : IsOpen U) (hf : f ∈ closure U \ U) :
    ∃ s : ℕ → CpSpace X, (∀ n, s n ∈ U) ∧ Tendsto s atTop (𝓝 f) := by
  classical
  let ε (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  have he (n : ℕ) : 0 < ε n := by unfold ε; positivity
  choose a ha hd using fun n : ℕ ↦ block ho hf.1 (he n) (2 ^ n)
  have hbad (x : X) (n : ℕ) : ∃ j : ℕ, ∀ i < 2 ^ n,
      ε n ≤ |(a n i).val x - f.val x| → i = j := by
    by_cases h : ∃ i < 2 ^ n, ε n ≤ |(a n i).val x - f.val x|
    · obtain ⟨j, hj, hj'⟩ := h
      exact ⟨j, fun i hi hi' ↦ hd n x i hi hi' j hj hj'⟩
    · exact ⟨0, fun i hi hi' ↦ (h ⟨i, hi, hi'⟩).elim⟩
  choose bad hbad using hbad
  obtain ⟨z, hz, hdiff⟩ := SelectionPrinciples.exists_eventuallyDifferent_of_lt_nullCoveringNumber
    (W := range bad) (mk_range_le.trans_lt hX)
  refine ⟨fun n ↦ a n (z n), fun n ↦ ha n _ (hz n), ?_⟩
  refine (tendsto_subtype_rng (p := fun g : X → ℝ ↦ Continuous g)).mpr
    (tendsto_pi_nhds.mpr fun x ↦ ?_)
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ ↦ norm_nonneg _) ?_
    tendsto_one_div_add_atTop_nhds_zero_nat
  filter_upwards [hdiff _ (mem_range_self x)] with n hne
  rw [Real.norm_eq_abs]
  exact (lt_of_not_ge fun h ↦ hne (hbad x n _ (hz n) h)).le

private theorem min_mem {S : Set Cardinal.{0}} (h : sInf S = ℵ₁) : ℵ₁ ∈ S := by
  have hS : S.Nonempty := by
    by_contra he
    rw [not_nonempty_iff_eq_empty.mp he, Cardinal.sInf_empty] at h
    exact (aleph_pos 1).ne h
  rw [← h]
  exact csInf_mem hS

/-- The critical cardinality in problem 2163 differs from 𝔟 in the random model. -/
public theorem not_op2163 (h : RandomBounds) :
    ¬ Opit2Ch01To17.TsabanCpKappaFrechetCriticalCardinality := by
  intro he
  unfold Opit2Ch01To17.TsabanCpKappaFrechetCriticalCardinality at he
  rw [Solutions.NyikosExtensions.boundingNumber_eq, h.1] at he
  obtain ⟨X, hX, hfail⟩ := min_mem he
  apply hfail
  apply of_lt_nullCoveringNumber
  rw [hX, h.2.2, h.2.1]
  exact aleph_lt_aleph.mpr (by norm_num)

end

end TopologyByExample.OpenProblems.Resolved.RandomSelection
