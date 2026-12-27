/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Path
import Mathlib.Topology.LocallyFinite
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Concatenating a sequence of paths

Place successive paths on the intervals from each natural number to
its successor. The resulting curve tends to a point exactly when
every neighbourhood contains all but finitely many whole paths.
The target need not satisfy any separation condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PathSequence

variable {X : Type*} [TopologicalSpace X] {p : ℕ → X}
  (a : ∀ n : ℕ, Path (p n) (p (n + 1)))

private noncomputable def follow (s : ℝ) : X := (a ⌊s⌋₊).extend (s - ⌊s⌋₊)

private theorem follow_eq {n : ℕ} {s : ℝ} (hs : s ∈ Icc (n : ℝ) (n + 1)) :
    follow a s = (a n).extend (s - n) := by
  rcases hs.2.eq_or_lt with he | he
  · have hn : ⌊s⌋₊ = n + 1 := by rw [he, ← Nat.cast_succ, Nat.floor_natCast]
    rw [follow, hn, Nat.cast_succ, he, sub_self, Path.extend_zero, add_sub_cancel_left,
      Path.extend_one]
  rw [follow, Nat.floor_eq_on_Ico n _ ⟨hs.1, he⟩]

private theorem continuous_follow : Continuous (follow a) := by
  let S (n : ℕ) := Icc (n : ℝ) (n + 1)
  have hf : LocallyFinite S := by
    intro x
    obtain ⟨n, hn⟩ := exists_nat_gt x
    refine ⟨Iio (n : ℝ), Iio_mem_nhds hn, (finite_Iio n).subset ?_⟩
    rintro i ⟨y, hy, h⟩
    exact Nat.cast_lt.mp (hy.1.trans_lt h)
  have hu : (⋃ n, S n) = Ici 0 := by
    refine Subset.antisymm (iUnion_subset fun n x hx ↦ (Nat.cast_nonneg _).trans hx.1)
      (fun x hx ↦ mem_iUnion.mpr ⟨⌊x⌋₊, Nat.floor_le hx, (Nat.lt_floor_add_one x).le⟩)
  have hp : ContinuousOn (follow a) (Ici 0) := by
    rw [← hu]
    refine hf.continuousOn_iUnion (fun _ ↦ isClosed_Icc) fun n ↦ ?_
    exact ((a n).continuous_extend.comp
      (continuous_id.sub continuous_const)).continuousOn.congr (fun _ hs ↦ follow_eq a hs)
  have hn : ContinuousOn (follow a) (Iic 0) := by
    apply (a 0).continuous_extend.continuousOn.congr
    intro s hs
    rw [follow, Nat.floor_of_nonpos (show s ≤ 0 from hs), Nat.cast_zero, sub_zero]
  simpa only [Iic_union_Ici, continuousOn_univ] using
    hn.union_of_isClosed hp isClosed_Iic isClosed_Ici

/-- Traverse the paths at unit speed in their parameters, waiting at
the initial point on the negative real axis. -/
noncomputable def concat : C(ℝ, X) := ⟨follow a, continuous_follow a⟩

/-- Each unit interval recovers the prescribed path. -/
theorem concat_nat_add (n : ℕ) (t : I) : concat a (n + t.val) = a n t := by
  have ht : (n : ℝ) + t.val ∈ Icc (n : ℝ) (n + 1) :=
    ⟨le_add_of_nonneg_right t.property.1, add_le_add_right t.property.2 _⟩
  rw [concat, ContinuousMap.coe_mk, follow_eq a ht, add_sub_cancel_left, Path.extend_extends']

/-- Convergence of the concatenation is eventual containment of the
entire paths in each neighbourhood. -/
theorem tendsto_iff (x : X) : Tendsto (concat a) atTop (𝓝 x) ↔
    ∀ U : Set X, IsOpen U → x ∈ U → ∀ᶠ n in atTop, ∀ t, a n t ∈ U := by
  constructor
  · intro h U hu hx
    obtain ⟨s, hs⟩ := (h.eventually (hu.mem_nhds hx)).exists_forall_of_atTop
    filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop s)] with n hn t
    rw [← concat_nat_add]
    exact hs _ (le_trans hn (le_add_of_nonneg_right t.property.1))
  intro h
  rw [tendsto_nhds]
  intro U hu hx
  filter_upwards [tendsto_nat_floor_atTop.eventually (h U hu hx)] with s hs
  exact hs (Set.projIcc 0 1 zero_le_one (s - ⌊s⌋₊))

end TopologyByExample.PathSequence
