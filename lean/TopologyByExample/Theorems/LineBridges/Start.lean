/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Graph

/-!
# Topological recognition of the first mark of a row

A point belongs to the set of initial marks precisely when it has
a unique neighbour in the graph of inseparable pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

theorem start (i : I) {x : D.Space} (h : Adjacent (D.point (i, 0)) x) :
    x = D.joint (i, 0) := by
  obtain ⟨b, rfl, hb | hb⟩ := D.at_base h
  · exact congrArg D.joint (D.distinct hb).symm
  exact ((Nat.succ_ne_zero _).symm (congrArg Prod.snd (D.distinct hb))).elim

private theorem two {x : D.Space} (b : I × ℕ)
    (h : ∀ y, Adjacent (D.point (step b)) y → y = x) : False :=
  step_ne b (D.joint_injective
    ((h _ (D.previous (step b))).trans (h _ (D.following b)).symm))

/-- The vertices of degree one are exactly the initial marks of the rows. -/
theorem end_vertex {x y : D.Space} (h : Adjacent x y)
    (hu : ∀ z, Adjacent x z → z = y) : ∃ i, x = D.point (i, 0) := by
  rcases x with v | b
  · obtain ⟨⟨i, n⟩, rfl, rfl | rfl⟩ := D.at_base h
    · cases n with
      | zero => exact ⟨i, rfl⟩
      | succ n => exact (D.two (i, n) hu).elim
    exact (D.two (i, n) hu).elim
  exact (step_ne b (D.point_injective
    ((hu _ (D.following b).symm).trans (hu _ (D.previous b).symm).symm))).elim

theorem map_start (e : D.Space ≃ₜ D.Space) (i : I) :
    ∃ j, e (D.point (i, 0)) = D.point (j, 0) := by
  refine D.end_vertex ((D.previous (i, 0)).push e.continuous e.injective) ?_
  intro z hz
  have h := hz.push e.symm.continuous e.symm.injective
  rw [e.symm_apply_apply] at h
  exact e.symm_apply_eq.mp (D.start i h)

end Rows

end TopologyByExample.LineBridges
