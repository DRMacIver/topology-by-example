/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Limits

/-!
# The strong Glimm–Effros dichotomy for Fσ orbit relations

Agreeing tails produce points in the same orbit. A disagreement at a given
coordinate excludes the corresponding closed approximation of the relation.
Thus the limit map is a closed embedding reducing eventual equality to
orbit equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

namespace Tree

variable {G X : Type*} [Group G] [MetricSpace X] [CompleteSpace X] [MulAction G X]
  [ContinuousConstSMul G X] {p : Pair G X} {C : Cover G X} (T : Tree p C)

/-- Disagreement at a single digit excludes the corresponding closed approximation. -/
theorem point_apart {x y : ℕ → Bool} {n : ℕ} (h : x n ≠ y n) :
    (T.point x, T.point y) ∉ C.R n := by
  obtain ⟨z, hz, he⟩ := T.point_mem x (n + 1)
  obtain ⟨w, hw, he'⟩ := T.point_mem y (n + 1)
  rw [← he, ← he', T.word_succ, T.word_succ, mul_smul, mul_smul]
  cases hx : x n <;> cases hy : y n
  · exact (h (hx.trans hy.symm)).elim
  · simpa only [Bool.false_eq_true, ↓reduceIte, one_smul] using
      ((T.step n).apart z hz w hw _ (T.word_mem x n) _ (T.word_mem y n)).1
  · simpa only [Bool.false_eq_true, ↓reduceIte, one_smul] using
      ((T.step n).apart w hw z hz _ (T.word_mem y n) _ (T.word_mem x n)).2
  · exact (h (hx.trans hy.symm)).elim

theorem injective_point : Injective T.point := by
  intro x y he
  funext n
  by_contra hn
  apply T.point_apart hn
  rw [he]
  exact C.refl _ _

/-- Eventual equality of branches is equivalent to orbit equivalence of their limits. -/
theorem point_orbit (x y : ℕ → Bool) :
    (∃ n, ∀ i ≥ n, x i = y i) ↔ T.point y ∈ orbit G (T.point x) := by
  constructor
  · rintro ⟨n, he⟩
    let g := T.word y n * (T.word x n)⁻¹
    refine ⟨g, tendsto_nhds_unique_of_eventuallyEq ((T.tendsto_point x).const_smul g)
      (T.tendsto_point y) ?_⟩
    filter_upwards [eventually_ge_atTop n] with m hm
    exact (mul_smul g (T.word x m) p.x).symm.trans (congrArg (· • p.x) (T.word_tail he hm))
  · intro h
    obtain ⟨n, hn⟩ := (C.cover _ _).mp h
    exact ⟨n, fun i hi ↦ by_contra fun he ↦ T.point_apart he (C.mono hi hn)⟩

end Tree

variable (G X : Type*) [Group G] [TopologicalSpace X] [MulAction G X] [PolishSpace X]

/-- Either the orbit relation is Gδ or it contains a closed copy of eventual equality. -/
def StrongDichotomy : Prop :=
  IsGδ (relation G X) ∨ ∃ f : (ℕ → Bool) → X, IsClosedEmbedding f ∧
    ∀ x y, (∃ n, ∀ i ≥ n, x i = y i) ↔ f y ∈ orbit G (f x)

/-- Strong Glimm–Effros dichotomy for actions with Fσ orbit relation. -/
theorem strong_of_cover [ContinuousConstSMul G X] (C : Cover G X) : StrongDichotomy G X := by
  rcases isGδ_or_pair G (X := X) with he | hp
  · exact Or.inl he
  let := TopologicalSpace.upgradeIsCompletelyMetrizable X
  let T := Classical.choice (exists_tree (Classical.choice hp) C)
  exact Or.inr ⟨T.point, T.continuous_point.isClosedEmbedding T.injective_point, T.point_orbit⟩

/-- In particular the strong dichotomy holds for all continuous actions
of σ-compact groups on Polish spaces. -/
theorem strong_of_sigmaCompact [TopologicalSpace G] [SigmaCompactSpace G]
    [ContinuousSMul G X] : StrongDichotomy G X := by
  obtain ⟨C⟩ := cover_of_sigmaCompact (G := G) (X := X)
  exact strong_of_cover G X C

end TopologyByExample.GlimmEffros
