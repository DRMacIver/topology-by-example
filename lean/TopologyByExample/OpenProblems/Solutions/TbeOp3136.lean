/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.CpLindelof
public import TopologyByExample.Spaces.DiscreteReals
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Separability of uniformly dense subspaces does not imply countable tightness

A uniformly dense subspace of a separable Cₚ(X) is separable: approximate each member
of a countable dense set by a sequence from the subspace. Take X to be the discrete
real line. Its pointwise function space is separable because ordinary continuous
real functions can interpolate arbitrary values at finitely many reals. Countable
tightness would imply that the uncountable discrete domain is Lindelöf.

This answers Problem 18 of V. V. Tkachuk's *Cₚ-theory in 2022*,
Questions and Answers in General Topology 41 (2023), p. 84.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3136

open Set Function Filter Topology TopologicalSpace QagtPartQ3

/-- Uniformly dense subspaces of a separable pointwise function space are separable. -/
theorem separable_of_uniformlyDense {X : Type} [TopologicalSpace X] [SeparableSpace (CpSpace X)]
    {D : Set (CpSpace X)} (hd : IsUniformlyDenseInCp D) : SeparableSpace D := by
  have : Nonempty (CpSpace X) := ⟨⟨fun _ => 0, continuous_const⟩⟩
  obtain ⟨a, ha⟩ := exists_dense_seq (CpSpace X)
  choose g hg hgε using fun n (m : ℕ) => hd (a n) (1 / (m + 1 : ℝ)) Nat.one_div_pos_of_nat
  let q (p : ℕ × ℕ) : D := ⟨g p.1 p.2, hg p.1 p.2⟩
  have hlim (n) : Tendsto (g n) atTop (𝓝 (a n)) := by
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun x => Metric.tendsto_nhds.mpr fun ε hε => ?_
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε]
      with m hm
    exact (hgε n m x).trans hm
  have hqd : DenseRange q := by
    intro d
    rw [closure_subtype]
    refine ha.induction_on (p := fun t => t ∈ closure (Subtype.val '' range q)) d.val
      isClosed_closure ?_
    intro n
    apply mem_closure_of_tendsto (hlim n)
    exact Eventually.of_forall fun m => mem_image_of_mem _ (mem_range_self (f := q) (n, m))
  exact SeparableSpace.of_denseRange q hqd

private theorem real_power_separable : SeparableSpace (ℝ → ℝ) := by
  let j (f : C(ℝ, ℝ)) := (f : ℝ → ℝ)
  have hj : DenseRange j := by
    refine dense_iff_inter_open.mpr fun U hU ⟨f, hf⟩ => ?_
    obtain ⟨s, V, hV, hVU⟩ := isOpen_pi_iff.mp hU f hf
    have : Finite (s : Set ℝ) := s.finite_toSet.to_subtype
    let v : C((s : Set ℝ), ℝ) := ⟨fun x => f x.val, continuous_of_discreteTopology⟩
    obtain ⟨F, hF⟩ := v.exists_restrict_eq s.finite_toSet.isClosed
    refine ⟨j F, hVU (fun x hx => ?_), ⟨F, rfl⟩⟩
    have he := congrArg (fun c : C((s : Set ℝ), ℝ) => c ⟨x, hx⟩) hF
    exact (show j F x = f x from he) ▸ (hV x hx).2
  exact hj.separableSpace (continuous_pi fun x => continuous_eval_const x)

/-- For the discrete real domain every uniformly dense subspace is separable,
although its pointwise function space has uncountable tightness. -/
theorem disproved : ¬ TkachukAllUniformlyDenseSeparableImpliesCountableTightness := by
  let X := WithDiscreteTopology ℝ
  let e := WithTopology.equiv ℝ ⊥
  let j (f : ℝ → ℝ) : CpSpace X := ⟨fun x => f (e x), continuous_of_discreteTopology⟩
  have hj : Continuous j := (continuous_pi fun x => continuous_apply (e x)).subtype_mk _
  have hsur : Surjective j := fun f => ⟨f.val ∘ e.symm, Subtype.ext (by funext x; simp [j])⟩
  have := real_power_separable
  have : SeparableSpace (CpSpace X) := hsur.denseRange.separableSpace hj
  intro h
  exact DiscreteReals.not_lindelofSpace (lindelofSpace_of_countablyTight_cp
    (h X inferInstance (fun _ => separable_of_uniformlyDense)))

end TopologyByExample.OpenProblems.Solutions.TbeOp3136
