/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsClassification
import Mathlib.Tactic.TypeStar

/-!
# Maps of label sets and maps of finite-range spaces

Precomposition by inverse image acts covariantly on finite-range spaces.
Up to homotopy all maps between spaces with nonempty label sets arise
this way.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A B D : Type*}

/-- Apply a change of labels to an individual vector. -/
def relabel (p : A → B) (x : Space A) : Space B :=
  ofFun (fun s ↦ coord x (p ⁻¹' s)) ((finite_coord x).subset
    (by rintro _ ⟨s, rfl⟩; exact mem_range_self _))

theorem coord_relabel (p : A → B) (x : Space A) (s : Set B) :
    coord (relabel p x) s = coord x (p ⁻¹' s) := rfl

@[simp] theorem relabel_point (p : A → B) (a : A) :
    relabel p (point a) = point (p a) := by
  classical
  exact coord_ext fun s ↦ by simp [coord_relabel]

/-- A change of labels gives a continuous map of finite-range spaces. -/
def reindex (p : A → B) : C(Space A, Space B) where
  toFun := relabel p
  continuous_toFun := by
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases hx : x ∈ range point
    · obtain ⟨a, rfl⟩ := hx
      exact continuousAt_of_coord ⟨p a, (relabel_point p a).symm⟩
        (fun s ↦ (continuous_coord (p ⁻¹' s)).continuousAt)
    apply continuousAt_of_val
    apply tendsto_iff_dist_tendsto_zero.mpr
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun y ↦ ?_)
      (tendsto_iff_dist_tendsto_zero.mp (continuousAt_val hx))
    apply (BoundedContinuousFunction.dist_le dist_nonneg).mpr
    exact fun i ↦ BoundedContinuousFunction.dist_coe_le_dist
      (f := y.val) (g := x.val) ⟨p ⁻¹' i.subset⟩

@[simp] theorem reindex_point (p : A → B) (a : A) : reindex p (point a) = point (p a) :=
  relabel_point _ _

@[simp] theorem reindex_id : reindex (id : A → A) = ContinuousMap.id _ :=
  ContinuousMap.ext fun _ ↦ coord_ext fun _ ↦ rfl

theorem reindex_comp (p : A → B) (q : B → D) :
    reindex (q ∘ p) = (reindex q).comp (reindex p) :=
  ContinuousMap.ext fun _ ↦ coord_ext fun _ ↦ rfl

/-- A bijection induces a homeomorphism. -/
def reindexEquiv (e : A ≃ B) : Space A ≃ₜ Space B where
  toFun := reindex e
  invFun := reindex e.symm
  left_inv := by
    intro x
    change ((reindex e.symm).comp (reindex e)) x = x
    rw [← reindex_comp, e.symm_comp_self, reindex_id]
    rfl
  right_inv := by
    intro x
    change ((reindex e).comp (reindex e.symm)) x = x
    rw [← reindex_comp, e.self_comp_symm, reindex_id]
    rfl
  continuous_toFun := (reindex e).continuous
  continuous_invFun := (reindex e.symm).continuous

private theorem lost_reindex (p q : A → B) :
    lost (reindex p) (reindex q) = p '' {a | p a ≠ q a} := by
  ext b
  simp only [lost, mem_ofPred_eq, reindex_point, ne_eq, point_injective.eq_iff,
    mem_image]
  constructor
  · rintro ⟨a, rfl, h⟩
    exact ⟨a, Ne.symm h, rfl⟩
  rintro ⟨a, h, rfl⟩
  exact ⟨a, rfl, Ne.symm h⟩

/-- Two label changes are homotopic precisely when the two images of their
disagreement set are both countable. -/
theorem reindex_homotopic_iff (p q : A → B) :
    (reindex p).Homotopic (reindex q) ↔
      (p '' {a | p a ≠ q a}).Countable ∧ (q '' {a | p a ≠ q a}).Countable := by
  have he : {a | q a ≠ p a} = {a | p a ≠ q a} := by ext; exact ne_comm
  rw [homotopic_iff, lost_reindex, lost_reindex, he]


/-- For a nonempty output label set every homotopy class contains a change
of labels. A single arbitrary label takes care of all nonprincipal images. -/
theorem exists_reindex [Nonempty B] (f : C(Space A, Space B)) :
    ∃ p : A → B, f.Homotopic (reindex p) := by
  classical
  obtain ⟨b⟩ := ‹Nonempty B›
  have h (a) : ∃ c, (∀ d, f (point a) = point d → c = d) ∧
      (f (point a) ≠ point c → c = b) := by
    by_cases ha : f (point a) ∈ range point
    · obtain ⟨c, hc⟩ := ha
      exact ⟨c, fun _ hd ↦ point_injective (hc.trans hd), fun hn ↦ (hn hc.symm).elim⟩
    exact ⟨b, fun d hd ↦ (ha ⟨d, hd.symm⟩).elim, fun _ ↦ rfl⟩
  choose p hp he using h
  refine ⟨p, (homotopic_iff _ _).mpr ⟨?_, ?_⟩⟩
  · apply countable_empty.mono
    rintro d ⟨a, ha, hn⟩
    exact (hn (by rw [reindex_point, hp a d ha])).elim
  apply (countable_singleton b).mono
  rintro d ⟨a, hd, hn⟩
  rw [reindex_point, point_injective.eq_iff] at hd
  subst d
  exact he a hn

end TopologyByExample.BingFunctions
