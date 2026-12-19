/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanLocal
import Mathlib.Topology.Metrizable.Basic

/-!
# Metrising the uniform star

Take the supremum of the pullbacks of the arm metric under the
individual retractions. On one arm this recovers the original metric.
At the hub it gives exactly the common balls in the arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {ι X : Type} {P : Set X} {o : X} [Nonempty ι]
local notation "Y" => Space (⊥ : Filter ι) P o

section
variable [MetricSpace X]

private def d (u v : Y) := ⨆ i, dist (retract i u) (retract i v)

private theorem bound (z : Y) (i : ι) :
    dist (retract i z) o ≤ dist (fold z) o := by
  obtain ⟨j, y, rfl⟩ := covered z
  rw [fold_arm]
  by_cases h : i = j
  · subst j; rw [retract_arm]
  rw [retract_other h, dist_self]
  exact dist_nonneg

private theorem le_d (u v : Y) (i : ι) : dist (retract i u) (retract i v) ≤ d u v := by
  refine le_ciSup (f := fun i ↦ dist (retract i u) (retract i v))
    ⟨dist (fold u) o + dist (fold v) o, ?_⟩ i
  rintro _ ⟨j, rfl⟩
  exact (dist_triangle_right _ _ o).trans (add_le_add (bound u j) (bound v j))

private theorem same (i : ι) (a b : X) :
    d (arm i a : Y) (arm i b) = dist a b := by
  refine le_antisymm (ciSup_le fun j ↦ ?_) ?_
  · by_cases h : j = i
    · subst j; simp only [retract_arm, le_refl]
    rw [retract_other h, retract_other h, dist_self]
    exact dist_nonneg
  simpa only [retract_arm] using le_d (arm i a : Y) (arm i b) i

private theorem d_open (U : Set Y) :
    IsOpen U ↔ ∀ z ∈ U, ∃ ε > 0, ∀ w, d z w < ε → w ∈ U := by
  constructor
  · intro hu z hz
    cases z with
    | hub =>
      obtain ⟨V, hv, hV⟩ := (hu.2 hz).1
      obtain ⟨ε, he, hb⟩ := Metric.mem_nhds_iff.mp hv
      refine ⟨ε, he, fun w hw ↦ ?_⟩
      obtain ⟨i, y, rfl⟩ := covered w
      rw [← arm_root i, same, dist_comm] at hw
      exact hV i (hb hw)
    | pt i y =>
      obtain ⟨ε, he, hb⟩ := Metric.isOpen_iff.mp (hu.1 i) y.val
        (by rwa [mem_preimage, arm_ne i y.prop])
      refine ⟨min ε (dist y.val o), lt_min he (dist_pos.mpr y.prop), fun w hw ↦ ?_⟩
      obtain ⟨j, b, rfl⟩ := covered w
      have h := (le_d _ _ i).trans_lt hw
      rw [← arm_ne i y.prop, retract_arm, lt_min_iff] at h
      by_cases e : i = j
      · subst j
        rw [retract_arm, dist_comm] at h
        exact hb h.1
      rw [retract_other e] at h
      exact (lt_irrefl _ h.2).elim
  intro h
  constructor
  · intro i
    refine Metric.isOpen_iff.mpr fun y hy ↦ ?_
    obtain ⟨ε, he, hb⟩ := h _ hy
    refine ⟨ε, he, fun b ht ↦ hb (arm i b) ?_⟩
    rwa [same, dist_comm]
  intro hh
  obtain ⟨ε, he, hb⟩ := h _ hh
  refine ⟨⟨_, Metric.ball_mem_nhds o he, fun i b ht ↦ hb (arm i b) ?_⟩, trivial⟩
  rwa [← arm_root i, same, dist_comm]


@[instance_reducible] private def metric (P : Set X) (o : X) (ι : Type) [Nonempty ι] :
    MetricSpace (Space (⊥ : Filter ι) P o) :=
  MetricSpace.ofDistTopology d (fun x ↦ by
    obtain ⟨i, y, rfl⟩ := covered x
    rw [same, dist_self]) (fun x y ↦ by simp only [d, dist_comm]) (fun x y z ↦
      ciSup_le fun i ↦ (dist_triangle _ _ _).trans (add_le_add (le_d x y i) (le_d y z i)))
    d_open (fun x y h ↦ by
      have eq (i : ι) : retract i x = retract i y :=
        dist_le_zero.mp ((le_d x y i).trans_eq h)
      obtain ⟨i, a, rfl⟩ := covered x
      obtain ⟨j, b, rfl⟩ := covered y
      by_cases he : i = j
      · subst j
        have e := eq i
        rw [retract_arm, retract_arm] at e
        rw [e]
      have ha := eq i
      have hb := eq j
      rw [retract_arm, retract_other he] at ha
      rw [retract_arm, retract_other (Ne.symm he)] at hb
      rw [ha, ← hb, arm_root, arm_root])

end

/-- A common neighbourhood in all arms gives a metrizable star. -/
theorem metrizable [TopologicalSpace X] [MetrizableSpace X] : MetrizableSpace Y := by
  let := metrizableSpaceMetric X
  let := metric P o ι
  infer_instance

end TopologyByExample.IndependentProjection.Fan
