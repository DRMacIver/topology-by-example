/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas

/-!
# Automatic continuity for homomorphisms with countable image

Approximate each fiber by an open set modulo the meagre sets. At least
one approximating open set is nonempty. Small translates meet this open
set, and the Baire property gives actual fiber intersections there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

open Filter

variable {P Q : Type*} [AddGroup P] [TopologicalSpace P]
  [IsTopologicalAddGroup P] [BaireSpace P] [AddGroup Q] [Countable Q]

theorem neighborhood_in_kernel (f : P →+ Q)
    (h : ∀ q, BaireMeasurableSet {x | f x = q}) :
    ∃ V : Set P, IsOpen V ∧ 0 ∈ V ∧ ∀ t ∈ V, f t = 0 := by
  choose U hu he using fun q ↦ (h q).residualEq_isOpen
  have hd : {x | ∀ q, f x = q ↔ x ∈ U q} ∈ residual P :=
    eventually_countable_forall.mpr he
  obtain ⟨a, ha⟩ := (dense_of_mem_residual hd).nonempty
  have ha' : a ∈ U (f a) := (ha (f a)).mp rfl
  refine ⟨(a + ·) ⁻¹' U (f a), (hu _).preimage (continuous_const.add continuous_id),
    by simpa only [mem_preimage, add_zero] using ha', ?_⟩
  intro t ht
  have hc : Continuous (· + t) := continuous_id.add continuous_const
  have hd' := tendsto_residual_of_isOpenMap hc (isOpenMap_add_right t) hd
  obtain ⟨x, ⟨hx, hx'⟩, he₁, he₂⟩ :=
    (dense_of_mem_residual (inter_mem hd hd')).inter_open_nonempty _
      ((hu (f a)).inter ((hu (f a)).preimage hc)) ⟨a, ha', ht⟩
  have h₁ : f x = f a := (he₁ _).mpr hx
  have h₂ : f (x + t) = f a := (he₂ _).mpr hx'
  rw [map_add, h₁] at h₂
  exact add_eq_left.mp h₂

/-- No separation or group-topology hypothesis on the countable target is needed. -/
theorem continuous_of_Baire_fibers [TopologicalSpace Q] (f : P →+ Q)
    (h : ∀ q, BaireMeasurableSet {x | f x = q}) : Continuous f := by
  obtain ⟨V, hv, h0, hh⟩ := neighborhood_in_kernel f h
  apply continuous_def.mpr
  intro S _
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨(· - x) ⁻¹' V, ?_, hv.preimage (continuous_id.sub continuous_const), ?_⟩
  · intro y hy
    have h' := hh (y - x) hy
    rw [map_sub, sub_eq_zero] at h'
    exact (show f y ∈ S by rw [h']; exact hx)
  · simpa only [mem_preimage, sub_self] using h0

end TopologyByExample.ConnectedCuts
