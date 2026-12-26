/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.OpenProblems.Resolved.ScottCover.Ranges

/-!
# Limits of parametrised ranges in the Scott topology

To each coordinate taking a value in `A`, attach a radius witnessing isolation.
Along a convergent sequence of parameters, the radii are eventually fixed at each
coordinate. When the values in `A` are also eventually fixed, all sufficiently late
ranges omit the same punctured neighbourhood of each such value. The union of the
limiting range with a tail of the ranges can therefore be used as a point of our
poset. These points form an increasing sequence with the required supremum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.ScottCover

/-- A continuous map and a choice of radius at each coordinate. -/
abbrev Code (n : ℕ) := C(Shape n, ℝ) × (Shape n → ℕ)

variable {n : ℕ} {A : Set ℝ} {b : Bool} {u : Code n} {v : ℕ → Code n}

/-- Real values outside a prescribed punctured ball. -/
def allowed (a : ℝ) (r : ℕ) : Set ℝ :=
  {a} ∪ (Metric.ball a (1 / (r + 1 : ℝ)))ᶜ

/-- The integer bounds certify all required gaps on the first side.
The second side only tests membership in `A`. -/
structure Valid (A : Set ℝ) (b : Bool) (u : Code n) : Prop where
  /-- On the first side the punctured ball misses the entire range. -/
  avoid : b = false → ∀ z, u.1 z ∈ A → range u.1 ⊆ allowed (u.1 z) (u.2 z)
  /-- On the second side only values in `A` are used. -/
  sub : b = true → range u.1 ⊆ A

private theorem gap_of_allowed (a : ℝ) (r : ℕ) :
    ∀ᶠ x in 𝓝 a, x ∈ allowed a r → x = a := by
  filter_upwards [Metric.ball_mem_nhds a (Nat.one_div_pos_of_nat (n := r))] with x hx h
  exact h.resolve_right (fun hh ↦ hh hx)

/-- Every valid parameter gives a point of the poset. -/
def Valid.point (h : Valid A b u) : Point A where
  side := b
  set := range u.1
  param := ⟨n, u.1, rfl⟩
  sub := h.sub
  gaps hb a ha := by
    by_cases he : a ∈ range u.1
    · obtain ⟨z, rfl⟩ := he
      exact (gap_of_allowed _ _).mono fun _ hx hy ↦ hx (h.avoid hb z ha hy)
    filter_upwards [(isCompact_range u.1.continuous).isClosed.isOpen_compl.mem_nhds he]
      with y hy hmem
    exact (hy hmem).elim

/-- The gap condition supplies a valid integer bound at each parameter. -/
theorem exists_valid {f : C(Shape n, ℝ)} (h : Gaps A (range f)) :
    ∃ r : Shape n → ℕ, Valid A false (f, r) := by
  have hex (z) : ∃ i, f z ∈ A → range f ⊆ allowed (f z) i := by
    by_cases hz : f z ∈ A
    · obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (h _ hz)
      obtain ⟨i, hi⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
        |>.eventually (gt_mem_nhds hε)).exists
      refine ⟨i, fun _ x hx ↦ or_iff_not_imp_right.mpr fun hn ↦ ?_⟩
      exact he (Metric.ball_subset_ball (le_of_lt hi) (not_not.mp hn)) hx
    exact ⟨0, fun ha ↦ (hz ha).elim⟩
  choose r hr using hex
  exact ⟨r, fun _ ↦ hr, by simp⟩

/-- Coordinates attaining a value in `A` at the limit eventually take exactly
that value. There is no such requirement on the second side. -/
def Fixed (A : Set ℝ) (b : Bool) (v : ℕ → Code n) (u : Code n) : Prop :=
  b = false → ∀ z, u.1 z ∈ A → ∀ᶠ i in atTop, (v i).1 z = u.1 z

private theorem eventually_allowed (hv : ∀ i, Valid A b (v i)) (ht : Tendsto v atTop (𝓝 u))
    (hf : Fixed A b v u) (hb : b = false) (z : Shape n) (hz : u.1 z ∈ A) :
    ∀ᶠ i in atTop, range (v i).1 ⊆ allowed (u.1 z) (u.2 z) := by
  have hr := (tendsto_pi_nhds.mp ht.snd_nhds z).eventually
    ((isOpen_discrete {u.2 z}).mem_nhds (mem_singleton _))
  filter_upwards [hf hb z hz, hr] with i hi he
  change (v i).2 z = u.2 z at he
  rw [← hi, ← he]
  exact (hv i).avoid hb z (hi.symm ▸ hz)

/-- With the eventual equality condition, validity passes to a limit on the first side. -/
theorem valid_of_tendsto (hv : ∀ i, Valid A false (v i)) (ht : Tendsto v atTop (𝓝 u))
    (hf : Fixed A false v u) : Valid A false u := by
  refine ⟨fun hb z hz ↦ ?_, by simp⟩
  rintro _ ⟨w, rfl⟩
  have hc : IsClosed (allowed (u.1 z) (u.2 z)) :=
    isClosed_singleton.union Metric.isOpen_ball.isClosed_compl
  refine hc.mem_of_tendsto ((continuous_eval_const w).continuousAt.tendsto.comp ht.fst_nhds) ?_
  exact (eventually_allowed hv ht hf hb z hz).mono fun _ hi ↦ hi (mem_range_self w)

private def tail (v : ℕ → Code n) (u : Code n) (j : ℕ) : Set ℝ :=
  range u.1 ∪ ⋃ i ≥ j, range (v i).1

private theorem tail_param (ht : Tendsto v atTop (𝓝 u)) (j : ℕ) :
    ∃ f : C(Shape (n + 1), ℝ), range f = tail v u j := by
  let H : OnePoint ℕ → C(Shape n, ℝ) := fun t ↦ t.elim u.1 (fun i ↦ (v (i + j)).1)
  have hh : Continuous H :=
    (OnePoint.continuous_iff_from_nat _).mpr (ht.fst_nhds.comp (tendsto_add_atTop_nat j))
  let f : C(Shape (n + 1), ℝ) :=
    ⟨fun z ↦ H (z 0) (fun i ↦ z i.succ),
      (hh.comp (continuous_apply 0)).eval (continuous_pi fun i ↦ continuous_apply i.succ)⟩
  have he (t : OnePoint ℕ) (z : Shape n) : H t z ∈ range f := by
    refine ⟨Fin.cons t z, ?_⟩
    simp [f]
  refine ⟨f, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨z, rfl⟩
    change H (z 0) _ ∈ _
    cases z 0 with
    | infty => exact Or.inl (mem_range_self _)
    | coe i => exact Or.inr (mem_iUnion₂.mpr ⟨i + j, Nat.le_add_left _ _, mem_range_self _⟩)
  rintro x (⟨z, rfl⟩ | hx)
  · exact he ∞ z
  obtain ⟨i, hi, z, rfl⟩ := mem_iUnion₂.mp hx
  have h : (v (i - j + j)).1 z ∈ range f := he (↑(i - j)) z
  rwa [Nat.sub_add_cancel hi] at h

private theorem uniform_gap (hv : ∀ i, Valid A b (v i)) (ht : Tendsto v atTop (𝓝 u))
    (hf : Fixed A b v u) (hb : b = false) (a : ℝ) (ha : a ∈ A) :
    ∃ S ∈ 𝓝 a, ∀ᶠ i in atTop, ∀ x ∈ S, x ∈ range (v i).1 → x = a := by
  by_cases he : a ∈ range u.1
  · obtain ⟨z, rfl⟩ := he
    refine ⟨_, gap_of_allowed (u.1 z) (u.2 z), ?_⟩
    exact (eventually_allowed hv ht hf hb z ha).mono fun i hi _ hx hy ↦ hx (hi hy)
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := normal_separation
    (isClosed_singleton (x := a)) (isCompact_range u.1.continuous).isClosed
    (disjoint_singleton_left.mpr he)
  refine ⟨U, hu.mem_nhds (hU (mem_singleton _)), ?_⟩
  exact (ht.fst_nhds.eventually (ContinuousMap.eventually_range_subset hv hV)).mono
    fun i hi _ hx hy ↦ (disjoint_left.mp huv hx (hi hy)).elim

private def tailPoint (hu : Valid A b u) (hv : ∀ i, Valid A b (v i))
    (ht : Tendsto v atTop (𝓝 u)) (hf : Fixed A b v u) (j : ℕ) : Point A where
  side := b
  set := tail v u j
  param := ⟨n + 1, tail_param ht j⟩
  sub hb := union_subset (hu.sub hb) (iUnion₂_subset fun i _ ↦ (hv i).sub hb)
  gaps hb a ha := by
    obtain ⟨S, hs, h⟩ := uniform_gap hv ht hf hb a ha
    obtain ⟨N, hN⟩ := eventually_atTop.mp h
    have hfinite : ∀ᶠ x in 𝓝 a, ∀ i < N, x ∈ (hv i).point.set → x = a :=
      (eventually_all_finite (finite_lt_nat N)).mpr fun i _ ↦ (hv i).point.gaps hb a ha
    filter_upwards [hs, hu.point.gaps hb a ha, hfinite] with x hx h₀ h₁
    rintro (hm | hm)
    · exact h₀ hm
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hm
    rcases lt_or_ge i N with hlt | hge
    · exact h₁ i hlt hi
    exact hN i hge x hx hi

/-- The ranges converge in the Scott topology. A tail union in the open set
forces all further ranges into the same open set by upward closure. -/
theorem tendsto_point (hu : Valid A b u) (hv : ∀ i, Valid A b (v i))
    (ht : Tendsto v atTop (𝓝 u)) (hf : Fixed A b v u) :
    Tendsto (fun i ↦ (hv i).point) atTop (𝓝 hu.point) := by
  let p := tailPoint hu hv ht hf
  have hm : Monotone p := by
    refine fun i j hij ↦ ⟨rfl, union_subset_union_right _ ?_⟩
    exact iUnion₂_mono' fun k hk ↦ ⟨k, hij.trans hk, Subset.rfl⟩
  have hl : IsLUB (range p) hu.point := by
    refine ⟨forall_mem_range.mpr fun _ ↦ ⟨rfl, subset_union_left⟩, ?_⟩
    intro q hq
    refine ⟨(hq (mem_range_self 0)).1, fun x hx ↦ ?_⟩
    by_contra hn
    have hs : range u.1 ⊆ {x}ᶜ := subset_compl_singleton_iff.mpr hn
    obtain ⟨i, hi⟩ := eventually_atTop.mp (ht.fst_nhds.eventually
      (ContinuousMap.eventually_range_subset isClosed_singleton.isOpen_compl hs))
    rcases (hq (mem_range_self i)).2 hx with h | h
    · exact hn h
    obtain ⟨j, hj, hmem⟩ := mem_iUnion₂.mp h
    exact hi j hj hmem rfl
  refine tendsto_nhds.mpr fun U ho hx ↦ ?_
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ((Point.scott U).mp ho).2 _ (range_nonempty p)
    hm.directed_le.directedOn_range _ hl hx
  filter_upwards [eventually_ge_atTop i] with j hj
  exact ((Point.scott U).mp ho).1 _ hi _ ⟨rfl, fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨j, hj, h⟩)⟩

end TopologyByExample.OpenProblems.Resolved.ScottCover
