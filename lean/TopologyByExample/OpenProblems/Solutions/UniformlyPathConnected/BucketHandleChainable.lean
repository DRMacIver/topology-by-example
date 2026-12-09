/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.BucketHandle

/-!
# The bucket handle is a chainable continuum

The bucket handle `BucketHandle.Space`, the inverse limit of the unit interval under the tent map,
is a chainable continuum in the sense of the catalogue's `IsChainableContinuum`: for every `ε > 0`
some coordinate projection onto `[0, 1]` has all fibres of diameter less than `ε`
(`bucketHandle_chainable`). The fibres of the projections shrink uniformly by compactness
(`bucketHandle_fibres`).

The file also records the elementary facts about the tent map and its two inverse branches
(`tentBranch`) used to build points of the inverse limit in
`UniformlyPathConnected.WeaklyChainable`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric unitInterval
open TopologyByExample.BucketHandle

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

/-! ### The tent map -/

/-- The tent map fixes `0`. -/
theorem tent_zero : tent 0 = 0 := Subtype.ext (by
  rw [tent_of_le_half 0 (by simp)]; simp)

/-- The tent map sends `1` to `0`. -/
theorem tent_one : tent 1 = 0 := Subtype.ext (by
  rw [tent_of_half_le 1 (by simp; norm_num)]; simp)

/-- The tent map sends `1/2` to `1`. -/
theorem tent_midpoint : tent BucketHandle.midpoint = 1 := Subtype.ext (by
  rw [tent_of_le_half BucketHandle.midpoint (by norm_num [BucketHandle.midpoint])]
  norm_num [BucketHandle.midpoint])

/-- The two inverse branches `s ↦ s / 2` and `s ↦ 1 - s / 2` of the tent map. -/
noncomputable def tentBranch (b : Bool) (s : I) : I :=
  if b then ⟨1 - (s : ℝ) / 2, by constructor <;> linarith [s.property.1, s.property.2]⟩
  else ⟨(s : ℝ) / 2, by constructor <;> linarith [s.property.1, s.property.2]⟩

/-- The left inverse branch is `s ↦ s / 2`. -/
theorem coe_tentBranch_false (s : I) : (tentBranch false s : ℝ) = s / 2 := rfl

/-- The right inverse branch is `s ↦ 1 - s / 2`. -/
theorem coe_tentBranch_true (s : I) : (tentBranch true s : ℝ) = 1 - s / 2 := rfl

/-- Both branches are right inverses of the tent map. -/
theorem tent_tentBranch (b : Bool) (s : I) : tent (tentBranch b s) = s := by
  apply Subtype.ext
  have h1 := s.property.1
  have h2 := s.property.2
  cases b
  · rw [tent_of_le_half _ (by rw [coe_tentBranch_false]; linarith), coe_tentBranch_false]
    ring
  · rw [tent_of_half_le _ (by rw [coe_tentBranch_true]; linarith), coe_tentBranch_true]
    ring

/-! ### Coordinates of the bucket handle -/

/-- The bonding relation between successive coordinates of the bucket handle. -/
theorem bucketHandle_tent_succ (y : Space) (n : ℕ) : tent (y.val (n + 1)) = y.val n :=
  y.property n

/-- Each coordinate of the bucket handle is continuous. -/
theorem continuous_bucketHandle_coord (n : ℕ) : Continuous fun y : Space ↦ y.val n :=
  (continuous_apply n).comp continuous_subtypeVal

/-- Each coordinate of the bucket handle is onto `[0, 1]`. -/
theorem bucketHandle_coord_surjective (n : ℕ) : Function.Surjective fun y : Space ↦ y.val n :=
  surjective_projection n

/-- A point of the bucket handle with some coordinate `0` has `0`-th coordinate `0`. -/
theorem bucketHandle_eq_zero {y : Space} {k : ℕ} (h : y.val k = 0) : y.val 0 = 0 := by
  induction k with
  | zero => exact h
  | succ k ih => exact ih (by rw [← bucketHandle_tent_succ y k, h, tent_zero])

/-- A coordinate `y (n + 1)` equal to `1/2` forces `T (y 0) = 0`. -/
theorem tent_eq_zero_of_half {y : Space} {n : ℕ} (h : (y.val (n + 1) : ℝ) = 1 / 2) :
    tent (y.val 0) = 0 := by
  have h1 : y.val n = 1 := by
    rw [← bucketHandle_tent_succ y n, show y.val (n + 1) = BucketHandle.midpoint from Subtype.ext h,
      tent_midpoint]
  cases n with
  | zero => rw [h1, tent_one]
  | succ m =>
    have : y.val m = 0 := by rw [← bucketHandle_tent_succ y m, h1, tent_one]
    rw [bucketHandle_eq_zero this, tent_zero]

/-! ### Chainability -/

/-- A metric on the bucket handle compatible with its topology. -/
@[instance_reducible]
noncomputable def bucketHandleMetric : MetricSpace Space :=
  TopologicalSpace.metrizableSpaceMetric Space

section
attribute [local instance] bucketHandleMetric

/-- The fibres of the coordinate projections of the bucket handle shrink uniformly. -/
theorem bucketHandle_fibres {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ a b : Space, a.val n = b.val n → dist a b < ε := by
  let D : ℕ → Set (Space × Space) := fun n ↦ {p | p.1.val n = p.2.val n ∧ ε ≤ dist p.1 p.2}
  have hD : ∀ n, IsClosed (D n) := fun n ↦
    (isClosed_eq ((continuous_bucketHandle_coord n).comp continuous_fst)
      ((continuous_bucketHandle_coord n).comp continuous_snd)).inter
      (isClosed_le continuous_const continuous_dist)
  have hanti : Antitone D := antitone_nat_of_succ_le fun n p hp ↦
    ⟨by rw [← bucketHandle_tent_succ p.1 n, ← bucketHandle_tent_succ p.2 n, hp.1], hp.2⟩
  have hempty : (univ : Set (Space × Space)) ∩ ⋂ n, D n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_
    have hp' := hp.2
    have heq : p.1 = p.2 := Subtype.ext (funext fun n ↦ (mem_iInter.1 hp' n).1)
    have := (mem_iInter.1 hp' 0).2
    rw [heq, dist_self] at this
    linarith
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_family_closed D hD
    (Set.disjoint_iff_inter_eq_empty.2 hempty) hanti.directed_ge
  refine ⟨n, fun a b hab ↦ ?_⟩
  by_contra hlt
  exact Set.disjoint_left.1 hn (mem_univ (a, b)) ⟨hab, not_lt.1 hlt⟩

/-- The bucket handle is a chainable continuum. -/
theorem bucketHandle_chainable : IsChainableContinuum Space := by
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := bucketHandle_fibres hε
  exact ⟨fun y ↦ y.val n, continuous_bucketHandle_coord n, bucketHandle_coord_surjective n,
    fun _ x₁ x₂ h₁ h₂ ↦ hn _ _ (h₁.trans h₂.symm)⟩

end

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected
