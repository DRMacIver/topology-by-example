/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Projecting onto countably many coordinates

Full projections are open because we can lift arbitrary prescriptions
on the projection coordinates and on any further finite set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.CpProjective

variable {X I : Type}

@[expose] public section

/-- Projection onto a specified set of coordinates. -/
def project (e : X → I → ℝ) (A : Set I) (x : X) (i : A) := e x i.val

/-- Arbitrary real-valued data on countably many coordinates can be lifted. -/
def Full (e : X → I → ℝ) : Prop :=
  ∀ A : Set I, A.Countable → Surjective (project e A)

open Classical in
/-- Replace the coordinates belonging to A. -/
noncomputable def patch (A : Set I) (x : I → ℝ) (u : A → ℝ) (i : I) :=
  if hi : i ∈ A then u ⟨i, hi⟩ else x i

theorem continuous_patch (A : Set I) (x : I → ℝ) : Continuous (patch A x) := by
  classical
  refine continuous_pi fun i ↦ ?_
  by_cases h : i ∈ A
  · simp only [patch, dite_eq_left h]
    exact continuous_apply _
  · simp only [patch, dite_eq_right h]
    exact continuous_const

theorem patch_self (A : Set I) (x : I → ℝ) : patch A x (fun i ↦ x i.val) = x := by
  classical
  funext i
  simp [patch]

variable [TopologicalSpace X]

theorem continuous_project {e : X → I → ℝ} (he : Continuous e) (A : Set I) :
    Continuous (project e A) :=
  continuous_pi fun i ↦ (continuous_apply i.val).comp he

theorem dense_cp [T35Space X] :
    IsDenseInducing (Subtype.val : CpSpace X → X → ℝ) := by
  refine ⟨⟨rfl⟩, ?_⟩
  refine (PointwiseFunctionSpace.denseRange_toFun (X := X) (Y := ℝ)).mono ?_
  rintro _ ⟨g, rfl⟩
  exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩

theorem isOpenMap_project {e : X → I → ℝ} (he : IsInducing e)
    (h : Full e) {A : Set I} (ha : A.Countable) : IsOpenMap (project e A) := by
  intro U hU
  obtain ⟨W, hw, rfl⟩ := he.isOpen_iff.mp hU
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩
  have hx' : patch A (e x) (project e A x) ∈ W := by
    change patch A (e x) (fun i ↦ e x i.val) ∈ W
    rwa [patch_self]
  refine Filter.mem_of_superset ((hw.preimage (continuous_patch A (e x))).mem_nhds hx') ?_
  intro u hu
  obtain ⟨s, v, hv, hs⟩ := isOpen_pi_iff.mp hw (patch A (e x) u) hu
  obtain ⟨y, hy⟩ := h _ (ha.union s.countable_toSet) (fun i ↦ patch A (e x) u i.val)
  refine ⟨y, hs fun i hi ↦ ?_, funext fun i ↦ ?_⟩
  · have heq : e y i = patch A (e x) u i := congrFun hy ⟨i, Or.inr hi⟩
    rw [heq]
    exact (hv i hi).2
  · exact (congrFun hy ⟨i.val, Or.inl i.property⟩).trans
      (show patch A (e x) u i.val = u i by simp [patch, i.property])

end

end TopologyByExample.OpenProblems.Resolved.CpProjective
