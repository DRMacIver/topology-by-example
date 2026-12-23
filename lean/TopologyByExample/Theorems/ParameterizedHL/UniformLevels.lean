/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.BaireLevels
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Metric
public import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Sequences
import Mathlib.Data.Nat.Nth

/-!
# Uniform convergence on a perfect rectangle along a positive set

Colour triples of indices by a comparison of the distance between the
last two functions with the reciprocal of one plus the first index.
Pointwise subsequential compactness rules out the separated colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter Topology TopologicalSpace

variable {d : ℕ} {I : Set (Set ℕ)} {S : Set ℕ} {K : Type*} [MetricSpace K]

/-- Uniform convergence along a positive set on a nonempty perfect product.
For each parameter every infinite set of indices from the reservoir is
assumed to admit a convergent subsequence. The only regularity required
is the Baire property of the distance tests. -/
theorem DiagonalIdeal.uniform_levels (h : DiagonalIdeal I) (hs : S ∉ I)
    (f : ℕ → (Fin d → Path) → K)
    (hb : ∀ (i j k : ℕ), BaireMeasurableSet {x | dist (f j x) (f k x) < 1 / ((i : ℝ) + 1)})
    (hc : ∀ x, ∀ A ⊆ S, A.Infinite → ∃ (v : K) (a : ℕ → ℕ), StrictMono a ∧
      range a ⊆ A ∧ Tendsto (fun m ↦ f (a m) x) atTop (𝓝 v)) :
    ∃ A ⊆ S, A ∉ I ∧ ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
      ∃ v, TendstoUniformlyOn f v (atTop ⊓ 𝓟 A) {x | ∀ j, x j ∈ P j} := by
  classical
  let g (i j k : ℕ) (x : Fin d → Path) := decide (dist (f j x) (f k x) < 1 / ((i : ℝ) + 1))
  have hg : ∀ i j k e, BaireMeasurableSet {x | g i j k x = e} := by
    intro i j k e
    cases e with
    | false =>
      convert (hb i j k).compl using 1
      ext x
      simp [g]
    | true => simpa [g] using hb i j k
  obtain ⟨A, ha, hp, e, P, hP, he⟩ := h.baire_triples hs g hg
  have hi : A.Infinite := fun hf ↦ hp (h.finite _ hf)
  choose v a hm hr ht using fun x ↦ hc x A ha hi
  have yes : e = true := by
    choose x hx using fun j ↦ (hP j).1
    obtain ⟨i, hia⟩ := hi.nonempty
    obtain ⟨N, hn⟩ := Metric.cauchySeq_iff.mp (ht x).cauchySeq
      (1 / ((i : ℝ) + 1)) (by positivity)
    let m := max N (i + 1)
    have hl : i < a x m := (le_max_right N (i + 1)).trans ((hm x).id_le m)
    have hn' : N ≤ m := le_max_left _ _
    rw [← he _ hia _ (hr x (mem_range_self m)) _ (hr x (mem_range_self (m + 1)))
      hl ((hm x) (Nat.lt_succ_self m)) x hx]
    exact decide_eq_true (hn m hn' _ (hn'.trans (Nat.le_succ m)))
  refine ⟨A, ha, hp, P, hP, v, Metric.tendstoUniformlyOn_iff.mpr ?_⟩
  intro ε hε
  have half := half_pos hε
  obtain ⟨N, hn⟩ := eventually_atTop.1
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const half)
  obtain ⟨i, hia, hni⟩ := hi.exists_gt N
  rw [eventually_inf_principal]
  filter_upwards [eventually_gt_atTop i] with j hij hja x hx
  obtain ⟨m, hm', hjm⟩ := ((Metric.tendsto_nhds.mp (ht x) _ half).and
    ((hm x).tendsto_atTop.eventually (eventually_gt_atTop j))).exists
  have hsmall : dist (f j x) (f (a x m) x) < 1 / ((i : ℝ) + 1) :=
    of_decide_eq_true ((he i hia j hja _ (hr x (mem_range_self m)) hij hjm x hx).trans yes)
  rw [dist_comm]
  exact lt_of_le_of_lt (dist_triangle _ (f (a x m) x) _)
    ((add_lt_add (hsmall.trans (hn i hni.le)) hm').trans_eq (add_halves ε))

variable [SecondCountableTopology K] [MeasurableSpace K] [BorelSpace K]

/-- Compact metric targets supply the pointwise compactness hypothesis
for arbitrary sequences of Borel functions. -/
theorem DiagonalIdeal.uniform_borel [CompactSpace K] (h : DiagonalIdeal I) (hs : S ∉ I)
    (f : ℕ → (Fin d → Path) → K) (hf : ∀ k, Measurable (f k)) :
    ∃ A ⊆ S, A ∉ I ∧ ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
      ∃ v, TendstoUniformlyOn f v (atTop ⊓ 𝓟 A) {x | ∀ j, x j ∈ P j} := by
  refine h.uniform_levels hs f (fun _ j k ↦
    (((hf j).dist (hf k)) isOpen_Iio.measurableSet).baireMeasurableSet) ?_
  intro x A _ hi
  let a := Nat.nth (· ∈ A)
  obtain ⟨v, b, hm, ht⟩ := CompactSpace.tendsto_subseq (fun m ↦ f (a m) x)
  refine ⟨v, a ∘ b, (Nat.nth_strictMono hi).comp hm, ?_, ht⟩
  rintro _ ⟨m, rfl⟩
  exact Nat.nth_mem_of_infinite hi (b m)

end TopologyByExample.ParameterizedHL
