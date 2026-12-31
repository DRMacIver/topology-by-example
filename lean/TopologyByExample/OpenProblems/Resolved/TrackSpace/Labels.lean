/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Tracks
import Mathlib.Tactic

/-!
# Embedding a compact action in the space of paths

With continuous real functions as tests, send a point to the family of
straight paths with the corresponding evaluation velocities. The action
on tests is by precomposition. Compactness makes each orbit map on tests
continuous for the uniform metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

open Opit2Ch38To55
variable {X G : Type} [TopologicalSpace X] [CompactSpace X]

/-- A point as a family of paths. -/
def label (x : X) : Track C(X, ℝ) := by
  refine ⟨fun f t ↦ (t : ℝ) * f x, fun _ ↦ by simp, fun _ ↦ by simp, ?_⟩
  intro f g s t h
  have he : (t : ℝ) * f x - (s : ℝ) * f x - (t * g x - s * g x) =
      (t - (s : ℝ)) * (f x - g x) := by ring
  have hst : 0 ≤ (t : ℝ) - s := sub_nonneg.mpr h
  rw [he, abs_mul, abs_of_nonneg hst, ← Real.dist_eq]
  exact mul_le_mul_of_nonneg_left (ContinuousMap.dist_apply_le_dist x) hst

theorem label_val (x : X) (f : C(X, ℝ)) (t : I) :
    (label x).val f t = (t : ℝ) * f x := rfl

theorem continuous_label : Continuous (label (X := X)) :=
  Continuous.subtype_mk (continuous_pi fun f ↦ continuous_pi fun _ ↦
    continuous_const.mul f.continuous) _

theorem injective_label [T2Space X] : Function.Injective (label (X := X)) := by
  intro x y he
  by_contra h
  obtain ⟨f, hx, hy, -⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (Set.disjoint_singleton.mpr h)
  have H := congrArg (fun p : Track C(X, ℝ) ↦ p.val f 1) he
  simp [label_val, hx (mem_singleton x), hy (mem_singleton y)] at H

/-- Every continuous endomorphism acts by reindexing the tests. -/
def changeTests (u : C(X, X)) (p : Track C(X, ℝ)) : Track C(X, ℝ) := by
  refine ⟨fun f t ↦ p.val (f.comp u) t, fun _ ↦ p.property.1 _, p.property.2.1, ?_⟩
  intro f g s t hst
  apply (p.property.2.2 _ _ _ _ hst).trans
  apply mul_le_mul_of_nonneg_left _ (sub_nonneg.mpr (show (s : ℝ) ≤ t from hst))
  exact (ContinuousMap.dist_le dist_nonneg).mpr fun x ↦ ContinuousMap.dist_apply_le_dist (u x)

variable [Group G] [TopologicalSpace G] {act : G → X → X}

/-- The induced action on the compact space of paths. -/
def onLabels (ha : IsGAction act) (g : G) : Track C(X, ℝ) → Track C(X, ℝ) :=
  changeTests ⟨act g, ha.1.comp (continuous_const.prodMk continuous_id)⟩

theorem labels_action (ha : IsGAction act) : IsGAction (onLabels ha) := by
  constructor
  · apply Continuous.subtype_mk
    refine continuous_pi fun f ↦ continuous_pi fun t ↦ ?_
    let r (g : G) : C(X, ℝ) :=
      ⟨fun x ↦ f (act g x), f.continuous.comp (ha.1.comp (continuous_const.prodMk continuous_id))⟩
    have hr : Continuous r := ContinuousMap.continuous_of_continuous_uncurry _
      (f.continuous.comp ha.1)
    exact eval continuous_snd (hr.comp continuous_fst) continuous_const
  constructor
  · intro p
    apply Subtype.ext
    funext f t
    apply congrArg (fun u : C(X, ℝ) ↦ p.val u t)
    ext x
    simp [ha.2.1]
  · intro g k p
    apply Subtype.ext
    funext f t
    apply congrArg (fun u : C(X, ℝ) ↦ p.val u t)
    ext x
    simp [ha.2.2]

end TopologyByExample.OpenProblems.Resolved.TrackSpace
