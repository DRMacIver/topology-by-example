/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Separation.DisjointCover
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Continuous selection with prescribed values

The extension step for the Cantor cube presentation of compact groups uses a
lower semicontinuous family of closed sets in a complete metric space. Over a
compact zero-dimensional domain a selection can agree with a continuous target
at every point where that target is allowed, provided those points form a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactGroup

variable {Z Y : Type*} [TopologicalSpace Z] [CompactSpace Z] [ZeroDimensionalSpace Z]
  [MetricSpace Y]

private theorem select_open (P : Z → Y → Prop) (ho : ∀ y, IsOpen {z | P z y})
    (he : ∀ z, ∃ y, P z y) : ∃ f : C(Z, Y), ∀ z, P z (f z) := by
  have hu : ⋃ y, {z | P z y} = univ :=
    eq_univ_of_forall fun z ↦ mem_iUnion.mpr (he z)
  obtain ⟨n, V, hV, hcover, hd⟩ :=
    (IsOpenCover.of_sets ho hu).exists_finite_nonempty_disjoint_clopen_cover
  choose i hi using fun z ↦ mem_iUnion.mp (hcover (mem_univ z))
  choose v hv using fun j ↦ (hV j).2
  have hc : Continuous fun z ↦ v (i z) := by
    refine continuous_iff_continuousAt.mpr fun z ↦
      (show ContinuousAt (fun _ ↦ v (i z)) z from continuousAt_const).congr ?_
    filter_upwards [(V (i z)).isOpen.mem_nhds (hi z)] with w hw
    have heq : i z = i w := by
      by_contra h
      have hmem : w ∈ V (i z) ⊓ V (i w) := ⟨hw, hi w⟩
      rw [(hd h).eq_bot] at hmem
      exact hmem
    exact congrArg v heq
  exact ⟨⟨_, hc⟩, fun z ↦ hv (i z) (hi z)⟩

omit [ZeroDimensionalSpace Z] in
private theorem geometric_limit [CompleteSpace Y] (Good : ℕ → C(Z, Y) → Prop)
    (hzero : ∃ f, Good 0 f)
    (hstep : ∀ n f, Good n f → ∃ g, Good (n + 1) g ∧ dist f g ≤ (1 / 2 : ℝ) ^ n) :
    ∃ f : C(Z, Y), ∃ a : ℕ → C(Z, Y), (∀ n, Good n (a n)) ∧ Tendsto a atTop (𝓝 f) := by
  choose next hnext using fun n (f : {f // Good n f}) ↦ hstep n f.val f.property
  let a : ∀ n, {f // Good n f} := Nat.rec ⟨hzero.choose, hzero.choose_spec⟩
    (fun n f ↦ ⟨next n f, (hnext n f).1⟩)
  have hC : CauchySeq fun n ↦ (a n).val := by
    apply cauchySeq_of_le_geometric (1 / 2) 1 (by norm_num)
    intro n
    rw [one_mul]
    exact (hnext n (a n)).2
  obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete hC
  exact ⟨f, _, fun n ↦ (a n).property, hf⟩

/-- Select continuously from the fibres, keeping every permissible target value. -/
theorem select_closed [CompleteSpace Y] (F : Z → Set Y) (hne : ∀ z, (F z).Nonempty)
    (hcl : ∀ z, IsClosed (F z))
    (ho : ∀ U : Set Y, IsOpen U → IsOpen {z | ∃ y ∈ F z, y ∈ U})
    (t : C(Z, Y)) (ht : IsClosed {z | t z ∈ F z}) :
    ∃ f : C(Z, Y), ∀ z, f z ∈ F z ∧ (t z ∈ F z → f z = t z) := by
  let r (n : ℕ) : ℝ := (1 / 2) ^ n
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let P (n : ℕ) (z : Z) (y : Y) : Prop :=
    (∃ w ∈ F z, dist w y < r n) ∧ (t z ∈ F z → dist (t z) y < r n)
  have hp (n : ℕ) (y : Y) : IsOpen {z | P n z y} := by
    have h : IsOpen {z | t z ∈ F z → dist (t z) y < r n} := by
      simp_rw [imp_iff_not_or]
      exact ht.isOpen_compl.union (isOpen_lt (t.continuous.dist continuous_const) continuous_const)
    exact (ho (Metric.ball y (r n)) Metric.isOpen_ball).inter h
  have hz (n : ℕ) (z : Z) (y : Y) (hy : y ∈ F z) (he : t z ∈ F z → y = t z) :
      P n z y := by
    exact ⟨⟨y, hy, by simpa using hr n⟩, fun h ↦ by simpa [he h] using hr n⟩
  let Good (n : ℕ) (f : C(Z, Y)) := ∀ z, P n z (f z)
  have hzero : ∃ f, Good 0 f := by
    apply select_open _ (hp 0)
    intro z
    by_cases h : t z ∈ F z
    · exact ⟨t z, hz _ _ _ h (fun _ ↦ rfl)⟩
    obtain ⟨y, hy⟩ := hne z
    exact ⟨y, hz _ _ _ hy fun h' ↦ (h h').elim⟩
  have hstep (n : ℕ) (f : C(Z, Y)) (hf : Good n f) :
      ∃ g, Good (n + 1) g ∧ dist f g ≤ r n := by
    let Q (z : Z) (y : Y) := P (n + 1) z y ∧ dist (f z) y < r n
    have hq (y : Y) : IsOpen {z | Q z y} :=
      (hp _ y).inter (isOpen_lt (f.continuous.dist continuous_const) continuous_const)
    have he (z : Z) : ∃ y, Q z y := by
      by_cases h : t z ∈ F z
      · exact ⟨t z, hz _ _ _ h (fun _ ↦ rfl), by rw [dist_comm]; exact (hf z).2 h⟩
      obtain ⟨y, hy, hdy⟩ := (hf z).1
      exact ⟨y, hz _ _ _ hy (fun h' ↦ (h h').elim), by rw [dist_comm]; exact hdy⟩
    obtain ⟨g, hg⟩ := select_open Q hq he
    exact ⟨g, fun z ↦ (hg z).1, (ContinuousMap.dist_le (hr _).le).2 fun z ↦ (hg z).2.le⟩
  obtain ⟨f, a, ha, hlim⟩ := geometric_limit Good hzero hstep
  have h0 : Tendsto r atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  refine ⟨f, fun z ↦ ?_⟩
  have hconv : Tendsto (fun n ↦ a n z) atTop (𝓝 (f z)) :=
    (continuous_eval_const z).continuousAt.tendsto.comp hlim
  have near (w : ℕ → Y) (hw : ∀ n, dist (w n) (a n z) < r n) :
      Tendsto w atTop (𝓝 (f z)) :=
    hconv.congr_dist (squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ by
      rw [dist_comm]; exact (hw n).le) h0)
  choose w hw hd using fun n ↦ (ha n z).1
  exact ⟨(hcl z).mem_of_tendsto (near w hd) (Eventually.of_forall hw), fun h ↦
    tendsto_nhds_unique (near (fun _ ↦ t z) fun n ↦ (ha n z).2 h) tendsto_const_nhds⟩

end TopologyByExample.Alpha.CompactGroup
