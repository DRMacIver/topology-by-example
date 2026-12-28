/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import Mathlib.Topology.MetricSpace.Polish
import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.MetricSpace.Completion
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Completeness of open images of Polish spaces

For Hausdorff's open mapping theorem, pass to the metric completion of the
target. Extend the images of a countable basis to opens in that completion.
A point of the target admits arbitrarily fine refinements within each of
these opens. Conversely, following such refinements produces a Cauchy
sequence upstairs whose image converges to the point. These refinement
conditions express the target as a Gδ set in its completion.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.CpProjective

open TkachukCpOpenProblems

private def smaller {Z : Type} [MetricSpace Z] (U V : Set Z) (n : ℕ) : Prop :=
  V ⊆ U ∧ ∀ a ∈ V, ∀ b ∈ V, dist a b < 1 / ((n : ℝ) + 1)

private theorem follow {Z K ι : Type} [MetricSpace Z] [CompleteSpace Z] [MetricSpace K]
    {g : Z → K} (hg : Continuous g) (U : ι → Set Z) (V : ι → Set K) (y : K)
    (start : ∃ i, y ∈ V i)
    (step : ∀ i n, y ∈ V i → ∃ j, smaller (U i) (U j) n ∧ y ∈ V j)
    (approx : ∀ i, y ∈ V i → ∀ r : ℝ, 0 < r → ∃ z ∈ U i, dist (g z) y < r) :
    y ∈ range g := by
  classical
  let I := {i // y ∈ V i}
  obtain ⟨i, hi⟩ := start
  have move (n : ℕ) (a : I) : ∃ b : I, smaller (U a.val) (U b.val) n := by
    obtain ⟨j, hs, hj⟩ := step a.val n a.property
    exact ⟨⟨j, hj⟩, hs⟩
  choose f hf using move
  let a := Nat.rec (motive := fun _ ↦ I) ⟨i, hi⟩ f
  let B (n : ℕ) := U (a n).val
  have hB (n : ℕ) : smaller (B n) (B (n + 1)) n := hf n (a n)
  have anti : Antitone B := antitone_nat_of_succ_le fun n ↦ (hB n).1
  have pick (n : ℕ) : ∃ z ∈ B (n + 1), dist (g z) y < 1 / ((n : ℝ) + 1) :=
    approx _ (a (n + 1)).property _ Nat.one_div_pos_of_nat
  choose x hx hd using pick
  have c : CauchySeq x := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    exact ⟨k, fun m hm n hn ↦ ((hB k).2 _ (anti (Nat.succ_le_succ hm) (hx m))
      _ (anti (Nat.succ_le_succ hn) (hx n))).trans hk⟩
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete c
  have hy : Tendsto (g ∘ x) atTop (𝓝 y) := by
    apply tendsto_iff_dist_tendsto_zero.mpr
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (hd n).le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  exact ⟨z, tendsto_nhds_unique ((hg.tendsto z).comp hz) hy⟩

private theorem open_range {M K Z : Type} [TopologicalSpace M] [MetricSpace K]
    [MetricSpace Z] [CompleteSpace Z] [SecondCountableTopology Z]
    {e : M → K} (he : IsDenseEmbedding e) {f : Z → M} (hc : Continuous f)
    (ho : IsOpenMap f) (hs : Surjective f) : IsGδ (range e) := by
  classical
  let I := ↥(countableBasis Z)
  have : Countable I := (countable_countableBasis Z).to_subtype
  let B (i : I) := i.val
  have lift (i : I) : ∃ V : Set K, IsOpen V ∧ e ⁻¹' V = f '' B i :=
    he.isEmbedding.isInducing.isOpen_iff.mp (ho _ (isOpen_of_mem_countableBasis i.property))
  choose V hv hvf using lift
  let W (i : I) (n : ℕ) := ⋃ j : I, ⋃ (_ : smaller (B i) (B j) n), V j
  have openW (i : I) (n : ℕ) : IsOpen (W i n) :=
    isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hv j
  have mem (x : M) (i : I) : e x ∈ V i ↔ x ∈ f '' B i :=
    Set.ext_iff.mp (hvf i) x
  have eq : range e = (⋃ i, V i) ∩ ⋂ i, ⋂ n, ((V i)ᶜ ∪ W i n) := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      constructor
      · obtain ⟨z, rfl⟩ := hs x
        obtain ⟨A, ha, hz, -⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open
          (mem_univ z) isOpen_univ
        exact mem_iUnion.mpr ⟨⟨A, ha⟩, (mem _ _).mpr ⟨z, hz, rfl⟩⟩
      refine mem_iInter₂.mpr fun i n ↦ ?_
      by_cases h : e x ∈ V i
      · obtain ⟨z, hz, rfl⟩ := (mem x i).mp h
        let r : ℝ := 1 / ((n : ℝ) + 1)
        have hr : 0 < r := Nat.one_div_pos_of_nat
        have op : IsOpen (B i) := isOpen_of_mem_countableBasis i.property
        obtain ⟨A, ha, hza, ha'⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open
          (show z ∈ B i ∩ Metric.ball z (r / 2) from
            ⟨hz, Metric.mem_ball_self (half_pos hr)⟩) (op.inter Metric.isOpen_ball)
        refine Or.inr (mem_iUnion₂.mpr ⟨⟨A, ha⟩, ⟨ha'.trans inter_subset_left, ?_⟩,
          (mem _ _).mpr ⟨z, hza, rfl⟩⟩)
        intro a h₁ b h₂
        have h₁' : dist a z < r / 2 := (ha' h₁).2
        have h₂' : dist b z < r / 2 := (ha' h₂).2
        exact (dist_triangle_right a b z).trans_lt ((add_lt_add h₁' h₂').trans_eq
          (add_halves r))
      exact Or.inl h
    · rintro ⟨hy, hstep⟩
      have r : y ∈ range (e ∘ f) := by
        refine follow (he.continuous.comp hc) B V y (mem_iUnion.mp hy) ?_ ?_
        · intro i n hi
          obtain ⟨j, hv, hj⟩ := mem_iUnion₂.mp
            ((mem_iInter₂.mp hstep i n).resolve_left fun h ↦ h hi)
          exact ⟨j, hv, hj⟩
        intro i hi r hr
        obtain ⟨x, hx, hx'⟩ := he.dense.exists_mem_open ((hv i).inter Metric.isOpen_ball)
          ⟨y, hi, Metric.mem_ball_self hr⟩
        obtain ⟨z, hz, rfl⟩ := (mem x i).mp hx
        exact ⟨z, hz, hx'⟩
      obtain ⟨z, rfl⟩ := r
      exact ⟨f z, rfl⟩
  rw [eq]
  exact (isOpen_iUnion hv).isGδ.inter (IsGδ.iInter fun i ↦ IsGδ.iInter fun n ↦
    (hv i).isClosed_compl.isGδ.union (openW i n).isGδ)

/-- A second-countable Tychonoff open continuous image of a Polish space is
Čech-complete. -/
public theorem complete_image {M Z : Type} [TopologicalSpace M] [T35Space M]
    [SecondCountableTopology M] [TopologicalSpace Z] [PolishSpace Z] {f : Z → M}
    (hc : Continuous f) (ho : IsOpenMap f) (hs : Surjective f) : IsCechComplete M := by
  let := upgradeIsCompletelyMetrizable Z
  let := metrizableSpaceMetric M
  have he := UniformSpace.Completion.isDenseEmbedding_coe (α := M)
  have := (open_range he hc ho hs).isCompletelyMetrizableSpace
  have : IsCompletelyMetrizableSpace M :=
    he.isEmbedding.toHomeomorph.isClosedEmbedding.IsCompletelyMetrizableSpace
  have : CechCompleteSpace M := CechCompleteSpace.of_completelyMetrizable
  exact ⟨inferInstance, CechCompleteSpace.isGδ_range isDenseEmbedding_stoneCechUnit⟩

end TopologyByExample.OpenProblems.Resolved.CpProjective
