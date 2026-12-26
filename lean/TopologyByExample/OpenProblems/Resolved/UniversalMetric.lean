/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.MetricSpace.Completion
import TopologyByExample.OpenProblems.Resolved.MetricNodes

/-!
# Isometrically universal metric spaces

Let `τ` be an infinite cardinal such that `2 ^ c ≤ τ` for all `c < τ`. Then there is a metric space
of weight at most `τ` into which every metric space of weight at most `τ` embeds isometrically.

For `τ = ℵ₀` this is the theorem of Banach and Mazur, and we use the space of continuous functions
on the Cantor set: a separable metric space embeds isometrically in the space of functions on the
compact set of its 1-Lipschitz functions vanishing at a base point. For uncountable `τ` we take the
completion of the space of nodes of `MetricNodes`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Topology Filter TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalMetric

/-- A metric space with a dense set of at most `κ` points has weight at most `κ`. -/
theorem topWeight_le {X T : Type} [PseudoMetricSpace X] {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {d : T → X} (hd : DenseRange d) (hT : #T ≤ κ) : topWeight X ≤ κ := by
  let B : Set (Set X) := range fun q : T × ℕ ↦ Metric.ball (d q.1) (1 / ((q.2 : ℝ) + 1))
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x V hx hV ↦ ?_
    · rintro _ ⟨q, rfl⟩
      exact Metric.isOpen_ball
    · obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hV x hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨t, ht⟩ := hd.exists_dist_lt x (Nat.one_div_pos_of_nat (n := n))
      refine ⟨_, ⟨(t, n), rfl⟩, ht, fun y hy ↦ hb ?_⟩
      have h1 := dist_triangle_right y x (d t)
      have h2 : dist y (d t) < 1 / ((n : ℝ) + 1) := hy
      change dist y x < ε
      linarith
  have h : topWeight X ≤ #B := csInf_le' (s := {κ : Cardinal.{0} | ∃ B : Set (Set X),
    IsTopologicalBasis B ∧ #B = κ}) ⟨B, hB, rfl⟩
  refine h.trans (Cardinal.mk_range_le.trans ?_)
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  exact (mul_le_mul' hT hκ).trans (Cardinal.mul_eq_self hκ).le

/-- A space has a dense set of at most `topWeight` points. -/
theorem exists_dense (X : Type) [TopologicalSpace X] :
    ∃ D : Set X, Dense D ∧ #D ≤ topWeight X := by
  obtain ⟨B, hB, hc⟩ := csInf_mem (s := {κ : Cardinal.{0} | ∃ B : Set (Set X),
    IsTopologicalBasis B ∧ #B = κ}) ⟨_, _, isTopologicalBasis_opens, rfl⟩
  let B' : Type := {V : B // (V : Set X).Nonempty}
  choose p hp using fun V : B' ↦ V.property
  refine ⟨range p, hB.dense_iff.2 fun V hV hne ↦ ⟨p ⟨⟨V, hV⟩, hne⟩, hp ⟨⟨V, hV⟩, hne⟩,
    mem_range_self _⟩, ?_⟩
  exact (Cardinal.mk_range_le.trans (Cardinal.mk_subtype_le _)).trans_eq hc

/-- An isometry on a dense set extends to the whole space. -/
theorem exists_isometry {I Y U : Type} [MetricSpace Y] [MetricSpace U] [CompleteSpace U]
    {s : I → Y} (hs : DenseRange s) {e : I → U} (he : ∀ a b, dist (e a) (e b) = dist (s a) (s b)) :
    ∃ f : Y → U, Isometry f := by
  have h1 : ∀ y, ∃ a : ℕ → I, Tendsto (fun n ↦ s (a n)) atTop (𝓝 y) := by
    intro y
    obtain ⟨x, hx, hl⟩ := mem_closure_iff_seq_limit.1 (hs y)
    choose a ha using hx
    exact ⟨a, by simpa only [ha] using hl⟩
  choose a ha using h1
  have h2 : ∀ y, ∃ u, Tendsto (fun n ↦ e (a y n)) atTop (𝓝 u) := by
    intro y
    refine cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff.2 ?_)
    simpa only [he] using Metric.cauchySeq_iff.1 (ha y).cauchySeq
  choose f hf using h2
  refine ⟨f, Isometry.of_dist_eq fun y z ↦ ?_⟩
  refine tendsto_nhds_unique ((hf y).dist (hf z)) ?_
  simpa only [he] using (ha y).dist (ha z)

/-! ### Separable spaces -/

/-- The sequence spaces of normalised 1-Lipschitz functions on a sequence of points. -/
private def ball {Y : Type} [MetricSpace Y] (y : ℕ → Y) : Set (ℕ → ℝ) :=
  {f | f 0 = 0 ∧ ∀ m n, |f m - f n| ≤ dist (y m) (y n)}

private theorem isCompact_ball {Y : Type} [MetricSpace Y] (y : ℕ → Y) : IsCompact (ball y) := by
  refine (isCompact_univ_pi fun n ↦ isCompact_Icc (a := -dist (y n) (y 0))
    (b := dist (y n) (y 0))).of_isClosed_subset ?_ fun f hf n _ ↦ ?_
  · have h : ball y = {f : ℕ → ℝ | f 0 = 0} ∩ ⋂ m, ⋂ n, {f | |f m - f n| ≤ dist (y m) (y n)} := by
      ext
      simp [ball]
    rw [h]
    exact (isClosed_eq (continuous_apply 0) continuous_const).inter
      (isClosed_iInter fun m ↦ isClosed_iInter fun n ↦ isClosed_le
        ((continuous_apply m).sub (continuous_apply n)).abs continuous_const)
  · have := hf.2 n 0
    rw [hf.1, sub_zero] at this
    exact abs_le.1 this

/-- The space of continuous functions on the Cantor set contains every sequence of points. -/
private theorem exists_sequence {Y : Type} [MetricSpace Y] (y : ℕ → Y) :
    ∃ e : ℕ → C(ℕ → Bool, ℝ), ∀ m n, dist (e m) (e n) = dist (y m) (y n) := by
  have hmem : ∀ m, (fun k ↦ dist (y k) (y m) - dist (y 0) (y m)) ∈ ball y := fun m ↦ by
    refine ⟨sub_self _, fun k l ↦ ?_⟩
    rw [sub_sub_sub_cancel_right]
    exact abs_dist_sub_le _ _ _
  have : CompactSpace (ball y) := isCompact_iff_compactSpace.1 (isCompact_ball y)
  have : Nonempty (ball y) := ⟨⟨_, hmem 0⟩⟩
  let : MetricSpace (ball y) := metrizableSpaceMetric _
  obtain ⟨φ, hφ, hs⟩ := exists_nat_bool_continuous_surjective_of_compact (ball y)
  let e (n : ℕ) : C(ℕ → Bool, ℝ) :=
    ⟨fun t ↦ (φ t : ℕ → ℝ) n, (continuous_apply n).comp (continuous_subtypeVal.comp hφ)⟩
  refine ⟨e, fun m n ↦ le_antisymm ((ContinuousMap.dist_le dist_nonneg).2 fun t ↦ ?_) ?_⟩
  · rw [Real.dist_eq]
    exact (φ t).property.2 m n
  · obtain ⟨t, ht⟩ := hs ⟨_, hmem n⟩
    refine le_trans ?_ (ContinuousMap.dist_apply_le_dist t)
    change _ ≤ dist ((φ t : ℕ → ℝ) m) ((φ t : ℕ → ℝ) n)
    rw [ht, Real.dist_eq, sub_sub_sub_cancel_right, dist_self, sub_zero]
    exact le_abs_self _

/-- The statement for one cardinal: there is an isometrically universal metric space. -/
@[expose] def Universal (κ : Cardinal.{0}) : Prop :=
  ∃ (U : Type) (_ : MetricSpace U), topWeight U ≤ κ ∧
    ∀ (X : Type) [MetricSpace X], topWeight X ≤ κ → ∃ f : X → U, Isometry f

/-- A dense family indexed by a given set with `κ` elements. -/
private theorem exists_denseRange {X I : Type} [TopologicalSpace X] [Nonempty X]
    {κ : Cardinal.{0}} (hX : topWeight X ≤ κ) (hI : #I = κ) : ∃ s : I → X, DenseRange s := by
  obtain ⟨S, hS, hc⟩ := exists_dense X
  have : Nonempty S := hS.nonempty.to_subtype
  obtain ⟨j⟩ : Nonempty (S ↪ I) := by
    change #S ≤ #I
    rw [hI]
    exact hc.trans hX
  refine ⟨fun i ↦ (Function.invFun j i : S), hS.mono fun x hx ↦ ⟨j ⟨x, hx⟩, ?_⟩⟩
  simp only [Function.leftInverse_invFun j.injective _]

/-- There is a separable metric space which contains all separable metric spaces. -/
theorem universal_aleph0 : Universal ℵ₀ := by
  refine ⟨C(ℕ → Bool, ℝ), inferInstance,
    topWeight_le le_rfl (denseRange_denseSeq _) Cardinal.mk_nat.le, fun X _ hX ↦ ?_⟩
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨fun x ↦ h.elim x, isometry_subsingleton⟩
  obtain ⟨s, hs⟩ := exists_denseRange hX Cardinal.mk_nat
  obtain ⟨e, he⟩ := exists_sequence s
  exact exists_isometry hs he

/-- If `2 ^ c ≤ κ` for all `c < κ`, there is an isometrically universal metric space of weight at
most `κ`. -/
theorem universal_of_two_pow_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h2 : ∀ c < κ, 2 ^ c ≤ κ) :
    Universal κ := by
  rcases hκ.eq_or_lt with rfl | hκ
  · exact universal_aleph0
  obtain ⟨I, T, _, hI, hT, hu⟩ := MetricNodes.exists_universal hκ h2
  refine ⟨UniformSpace.Completion T, inferInstance,
    topWeight_le hκ.le UniformSpace.Completion.denseRange_coe hT, fun X _ hX ↦ ?_⟩
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨fun x ↦ h.elim x, isometry_subsingleton⟩
  obtain ⟨s, hs⟩ := exists_denseRange hX hI
  obtain ⟨e, he⟩ := hu X s
  refine exists_isometry hs (e := fun i ↦ (e i : UniformSpace.Completion T)) fun a b ↦ ?_
  rw [UniformSpace.Completion.dist_eq, he]

end TopologyByExample.OpenProblems.Resolved.UniversalMetric
