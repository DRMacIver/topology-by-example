/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.Independence.TopologicalAlternatives
import TopologyByExample.OpenProblems.Resolved.LuzinPowers

/-!
# Uncountable powers below the continuum which are not countable dense homogeneous

If there is a Luzin set and the continuum is `ℵ₂`, then the powers with exponent `ℵ₁` of the real
line, of the space of irrationals, of the double arrow space, and of a suitable Hattori space are
not countable dense homogeneous. The hypothesis holds in a model of ZFC obtained by an iteration of
Sacks forcing over the constructible universe, and also after adding Cohen reals.

The questions are from V. A. Chatyrko and A. Karassev, *Countable dense homogeneous spaces*,
Questions and Answers in General Topology 39 (2021). For the powers of the irrationals and of the
line see also A. Medini and J. Steprāns, *Countable dense homogeneity in large products of Polish
spaces*, arXiv:2510.25322.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.LuzinPowers

open SetTheory QagtPartQ3 CardinalCharacteristics

/-- The hypotheses which hold in the iterated Sacks model: the continuum and `2^ℵ₁` are `ℵ₂`, the
dominating number is `ℵ₁`, and there are a Luzin set and a binary Souslin tree. -/
abbrev Hypothesis : Prop :=
  ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    CardinalCharacteristics.dominatingNumber = ℵ₁ ∧ ExistsLuzinSet ∧
      SuslinLine.ExistsBinarySouslinTree

theorem aleph_one_lt_continuum (h : Hypothesis) : (ℵ₁ : Cardinal.{0}) < 𝔠 := by
  rw [h.1.1]
  exact aleph_lt_aleph.2 one_lt_two

/-- The statement of TBE-OP-1024 fails. -/
theorem op1024 (h : Hypothesis) : ¬ ChatyrkoKarassevRealPowerBelowContinuumCdh := by
  obtain ⟨ι, hι, hn⟩ := exists_exponent h.2.2.1
  exact fun hP ↦ hn ℝ (hP ι (hι ▸ aleph0_lt_aleph_one) (hι ▸ aleph_one_lt_continuum h))

/-- The statement of TBE-OP-3802 fails. -/
theorem op3802 (h : Hypothesis) : ¬ ChatyrkoKarassevIrrationalsPowerBelowContinuumCdh := by
  obtain ⟨ι, hι, hn⟩ := exists_exponent h.2.2.1
  exact fun hP ↦ hn (ℕ → ℕ) (hP ι (hι ▸ aleph0_lt_aleph_one) (hι ▸ aleph_one_lt_continuum h))

/-- The statement of TBE-OP-3800 fails. -/
theorem op3800 (h : Hypothesis) : ¬ ChatyrkoKarassevDoubleArrowPowerBelowContinuumCdh := by
  obtain ⟨ι, hι, hn⟩ := exists_exponent h.2.2.1
  have : Nontrivial DoubleArrow :=
    not_subsingleton_iff_nontrivial.1 fun _ ↦ DoubleArrow.not_countable inferInstance
  exact fun hP ↦ hn DoubleArrow
    (hP ι (hι ▸ aleph0_lt_aleph_one) (hι ▸ aleph_one_lt_continuum h))

theorem hattori_t2 (A : Set ℝ) : @T2Space ℝ (hattoriTop A) :=
  @T2Space.of_injective_continuous ℝ ℝ (hattoriTop A) _ _ id Function.injective_id
    (continuous_def.2 fun _ hU ↦ isOpen_generateFrom_of_mem (Or.inl hU))

theorem hattori_separable (A : Set ℝ) : @SeparableSpace ℝ (hattoriTop A) := by
  have hc : @Continuous SorgenfreyLine ℝ _ (hattoriTop A) SorgenfreyLine.toReal := by
    refine continuous_generateFrom_iff.2 ?_
    rintro U (hU | ⟨x, -, y, -, rfl⟩)
    · exact hU.preimage SorgenfreyLine.continuous_toReal
    · exact SorgenfreyLine.isOpen_Ico (SorgenfreyLine.toReal.symm x) (SorgenfreyLine.toReal.symm y)
  exact @DenseRange.separableSpace SorgenfreyLine ℝ _ _ (hattoriTop A) SorgenfreyLine.toReal
    (fun x ↦
      @subset_closure ℝ (hattoriTop A) _ x (SorgenfreyLine.toReal.surjective x)) hc

/-- The statement of TBE-OP-3801 fails. -/
theorem op3801 (h : Hypothesis) :
    ¬ ChatyrkoKarassevIntermediateDenseComplementHattoriPowersCdh := by
  obtain ⟨ι, hι, hn⟩ := exists_exponent h.2.2.1
  obtain ⟨T, hT⟩ : ∃ T : Set ℝ, #T = ℵ₁ :=
    le_mk_iff_exists_set.1 (by rw [mk_real]; exact (aleph_one_lt_continuum h).le)
  let B : Set ℝ := T ∪ range ((↑) : ℚ → ℝ)
  have hB : #B = ℵ₁ := by
    refine le_antisymm ((mk_union_le _ _).trans ?_) (hT ▸ mk_le_mk_of_subset subset_union_left)
    rw [hT]
    exact add_le_of_le aleph0_lt_aleph_one.le le_rfl
      (((le_aleph0_iff_set_countable).2 (countable_range _)).trans aleph0_lt_aleph_one.le)
  intro hP
  refine @hn ℝ (hattoriTop Bᶜ) (hattori_t2 Bᶜ) (hattori_separable Bᶜ) inferInstance
    (@hP Bᶜ ι ℝ (hattoriTop Bᶜ) ⟨Equiv.refl ℝ, @continuous_id ℝ (hattoriTop Bᶜ),
      @continuous_id ℝ (hattoriTop Bᶜ)⟩ ?_ ?_ ?_ ?_ ?_)
  · rw [compl_compl]
    exact Rat.denseRange_cast.mono subset_union_right
  · rw [compl_compl, hB]
    exact aleph0_lt_aleph_one
  · rw [compl_compl, hB]
    exact aleph_one_lt_continuum h
  · rw [hι]
    exact (natCast_lt_aleph0 (n := 2)).le.trans aleph0_lt_aleph_one.le
  · rw [hι]
    exact aleph_one_lt_continuum h

end TopologyByExample.OpenProblems.Resolved.LuzinPowers
