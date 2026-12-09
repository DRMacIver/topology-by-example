/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A closed copy of the Baire space in `c₀` with the pointwise topology

Let `c₀(ℕ × ℕ)` be the space of real functions on `ℕ × ℕ` tending to `0` along the cofinite filter,
with the topology of pointwise convergence. We give an explicit closed embedding of the Baire space
`ℕ → ℕ` into it: a sequence `α` goes to the function whose `n`-th row is `1 / (n + 1)` at the
places `m < α n` and `0` elsewhere. The image is closed because a pointwise limit of such
functions has rows of the form `1 / (n + 1)` times the indicator of an initial segment of `ℕ`, and
an infinite such row is incompatible with tending to `0`.

This is an explicit instance of Hurewicz's theorem that a non-`σ`-compact analytic space contains
a closed copy of the irrationals, the step used by Krupski and Marciszewski (arXiv:1503.04229,
proof of Proposition 5.4) for the function space of a convergent sequence; the explicit embedding
is the agents' own replacement for the appeal to Hurewicz's theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

/-- The set of real functions on `ℕ × ℕ` tending to `0` along the cofinite filter. -/
def c0Set : Set (ℕ × ℕ → ℝ) := {x | Tendsto x cofinite (𝓝 0)}

/-- The space `c₀(ℕ × ℕ)` with the topology of pointwise convergence. -/
abbrev C0 : Type := ↥c0Set

/-- The height of the `n`-th row of the embedding, `1 / (n + 1)`. -/
noncomputable def coef (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The row heights are positive. -/
theorem coef_pos (n : ℕ) : 0 < coef n := by
  unfold coef; positivity

/-- The function attached to `α : ℕ → ℕ`: row `n` is `coef n` below `α n` and `0` elsewhere. -/
noncomputable def baireVec (α : ℕ → ℕ) : ℕ × ℕ → ℝ :=
  fun p => if p.2 < α p.1 then coef p.1 else 0

/-- The function attached to `α` tends to `0` along the cofinite filter. -/
theorem baireVec_mem (α : ℕ → ℕ) : baireVec α ∈ c0Set := by
  refine Metric.tendsto_nhds.2 fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  set B : ℕ := ∑ n ∈ Finset.range N, α n
  refine eventually_cofinite.2 ((Set.finite_Iio N).prod (Set.finite_Iio B) |>.subset ?_)
  rintro ⟨n, m⟩ hp
  simp only [mem_ofPred_eq, Real.dist_eq, sub_zero, not_lt, baireVec] at hp
  split_ifs at hp with hm
  · have hnN : n < N := by
      by_contra h
      have : coef n ≤ 1 / ((N : ℝ) + 1) := by
        unfold coef
        gcongr
        exact_mod_cast not_lt.1 h
      rw [abs_of_pos (coef_pos n)] at hp
      linarith
    refine ⟨hnN, ?_⟩
    have : α n ≤ B := Finset.single_le_sum (fun _ _ => Nat.zero_le _)
      (Finset.mem_range.2 hnN)
    exact lt_of_lt_of_le hm this
  · simp at hp; linarith

/-- The embedding of the Baire space into `c₀(ℕ × ℕ)`. -/
noncomputable def baireEmb (α : ℕ → ℕ) : C0 := ⟨baireVec α, baireVec_mem α⟩

/-- `baireVec` is continuous for the product topologies. -/
theorem continuous_baireVec : Continuous baireVec := by
  refine continuous_pi fun p => ?_
  exact (continuous_of_discreteTopology (f := fun a : ℕ => if p.2 < a then coef p.1 else 0)).comp
    (continuous_apply p.1)

/-- Row `n` of `baireVec α` vanishes at the place `α n`. -/
theorem baireVec_apply_self (α : ℕ → ℕ) (n : ℕ) : baireVec α (n, α n) = 0 := by
  simp [baireVec]

private theorem eq_of_close {α β : ℕ → ℕ} {n : ℕ}
    (h1 : dist (baireVec β (n, α n)) (baireVec α (n, α n)) < coef n / 2)
    (h2 : dist (baireVec β (n, α n - 1)) (baireVec α (n, α n - 1)) < coef n / 2) :
    β n = α n := by
  have hc := coef_pos n
  rw [baireVec_apply_self, Real.dist_eq, sub_zero] at h1
  have hle : β n ≤ α n := by
    by_contra h
    have : baireVec β (n, α n) = coef n := by simp [baireVec, not_le.1 h]
    rw [this, abs_of_pos hc] at h1
    linarith
  rcases Nat.eq_zero_or_pos (α n) with h0 | hpos
  · omega
  · have hα : baireVec α (n, α n - 1) = coef n := by simp [baireVec]; omega
    rw [hα, Real.dist_eq] at h2
    have : α n - 1 < β n := by
      by_contra h
      have : baireVec β (n, α n - 1) = 0 := by simp [baireVec]; omega
      rw [this, zero_sub, abs_neg, abs_of_pos hc] at h2
      linarith
    omega

/-- `baireVec` is an inducing map. -/
theorem isInducing_baireVec : Topology.IsInducing baireVec := by
  refine Topology.isInducing_iff_nhds.2 fun α => le_antisymm
    (continuous_baireVec.tendsto α).le_comap ?_
  conv_rhs => rw [nhds_pi]
  rw [Filter.le_pi]
  intro n
  rw [nhds_discrete ℕ, tendsto_pure]
  have hc : 0 < coef n / 2 := by have := coef_pos n; positivity
  have e1 := Metric.tendsto_nhds.1 ((continuous_apply (n, α n)).tendsto (baireVec α)) _ hc
  have e2 := Metric.tendsto_nhds.1 ((continuous_apply (n, α n - 1)).tendsto (baireVec α)) _ hc
  exact ((e1.and e2).comap baireVec).mono fun β hβ => eq_of_close hβ.1 hβ.2

/-- `baireVec` is injective. -/
theorem baireVec_injective : Function.Injective baireVec :=
  isInducing_baireVec.injective

/-- The map `baireEmb` is a topological embedding. -/
theorem isEmbedding_baireEmb : Topology.IsEmbedding baireEmb := by
  refine ⟨?_, fun α β h => baireVec_injective (congrArg Subtype.val h)⟩
  exact (Topology.IsInducing.subtypeVal.of_comp_iff).1 isInducing_baireVec

/-- The rows of points of the image: `coef n` times the indicator of a down-closed set. -/
def goodSet : Set C0 :=
  ⋂ n : ℕ, ⋂ m : ℕ, ({x : C0 | x.val (n, m) = 0} ∪ {x | x.val (n, m) = coef n}) ∩
    ({x : C0 | x.val (n, m + 1) = 0} ∪ {x | x.val (n, m) = coef n})

/-- `goodSet` is closed in `c₀(ℕ × ℕ)`. -/
theorem isClosed_goodSet : IsClosed goodSet := by
  have hc : ∀ p : ℕ × ℕ, Continuous fun x : C0 => x.val p :=
    fun p => (continuous_apply p).comp continuous_subtypeVal
  refine isClosed_iInter fun n => isClosed_iInter fun m => ?_
  exact ((isClosed_eq (hc _) continuous_const).union (isClosed_eq (hc _) continuous_const)).inter
    ((isClosed_eq (hc _) continuous_const).union (isClosed_eq (hc _) continuous_const))

/-- The image of `baireEmb` is exactly `goodSet`. -/
theorem range_baireEmb : range baireEmb = goodSet := by
  ext x
  simp only [goodSet, mem_iInter, mem_inter_iff, mem_union, mem_ofPred_eq, mem_range]
  constructor
  · rintro ⟨α, rfl⟩ n m
    simp only [baireEmb, baireVec]
    refine ⟨by split_ifs <;> simp, ?_⟩
    by_cases h : m + 1 < α n
    · right; simp [show m < α n by omega]
    · left; simp [h]
  · intro hx
    have hrow : ∀ n, ∃ m, x.val (n, m) = 0 := by
      intro n
      by_contra! h
      have hall : ∀ m, x.val (n, m) = coef n := fun m => ((hx n m).1.resolve_left (h m))
      have hev := Metric.tendsto_nhds.1 x.property (coef n) (coef_pos n)
      have hfin := eventually_cofinite.1 hev
      apply (Set.infinite_of_injective_forall_mem (f := fun m : ℕ => (n, m))
        (fun a b h => by simpa using h) _) hfin
      intro m
      simp [hall m, Real.dist_eq, abs_of_pos (coef_pos n)]
    classical
    let α : ℕ → ℕ := fun n => Nat.find (hrow n)
    refine ⟨α, Subtype.ext (funext fun ⟨n, m⟩ => ?_)⟩
    simp only [baireEmb, baireVec]
    split_ifs with hm
    · exact ((hx n m).1.resolve_left (Nat.find_min (hrow n) hm)).symm
    · have hz : ∀ k, α n ≤ k → x.val (n, k) = 0 := by
        intro k hk
        induction k, hk using Nat.le_induction with
        | base => exact Nat.find_spec (hrow n)
        | succ k _ ih =>
          refine (hx n k).2.resolve_right fun h => ?_
          rw [ih] at h
          exact (coef_pos n).ne h
      exact (hz m (not_lt.1 hm)).symm

/-- The Baire space embeds as a closed subspace of `c₀(ℕ × ℕ)`. -/
theorem isClosedEmbedding_baireEmb : Topology.IsClosedEmbedding baireEmb :=
  ⟨isEmbedding_baireEmb, by rw [range_baireEmb]; exact isClosed_goodSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3116
