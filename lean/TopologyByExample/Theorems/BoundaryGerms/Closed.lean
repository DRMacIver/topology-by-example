/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Charts
import Mathlib.Tactic.TypeStar

/-!
# The added points form a closed copy of the source

On the source a compact open patch identifies the map with a
continuous chart expression. To see that closed sets remain
closed, intersect with each compact patch before projecting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

theorem continuous_extra : Continuous D.extra := by
  apply continuous_iff_continuousAt.mpr
  intro x
  obtain ⟨K, ho, hc, hx⟩ := D.cover x
  let L : Patch P := ⟨K, ho, hc⟩
  refine ((D.continuous_chart L).comp D.continuous).continuousAt.congr ?_
  filter_upwards [ho.mem_nhds hx] with y hy
  exact D.inside L hy

theorem trace_extra (K : Patch P) (A : Set P) :
    D.chart K ⁻¹' (D.extra '' A) = D.place '' (K.val ∩ A) := by
  ext m
  constructor
  · rintro ⟨x, hx, he⟩
    have hm : D.place x = m := (congrArg D.project he).trans (D.section_chart _ _)
    subst m
    refine ⟨x, ⟨?_, hx⟩, rfl⟩
    by_contra hn
    exact D.different _ _ ((D.outside K hn).symm.trans he.symm)
  rintro ⟨x, ⟨hk, ha⟩, rfl⟩
  exact ⟨x, ha, (D.inside K hk).symm⟩

theorem remainder : (range D.old)ᶜ = range D.extra := by
  ext z
  rcases z with m | x
  · exact iff_of_false (fun h ↦ h (mem_range_self m))
      (fun ⟨y, hy⟩ ↦ D.different _ _ hy.symm)
  exact iff_of_true (fun ⟨m, hm⟩ ↦ D.different _ _ hm) (mem_range_self x)

theorem old_or_extra (z : D.Space) :
    z = D.old (D.project z) ∨ ∃ x, D.place x = D.project z ∧ z = D.extra x := by
  rcases z with m | x
  · exact .inl rfl
  exact .inr ⟨x, rfl, rfl⟩

/-- The single old point and the possible extra point form the entire fibre. -/
theorem fibre (m : M) :
    D.project ⁻¹' {m} = insert (D.old m) (D.extra '' (D.place ⁻¹' {m})) := by
  ext z
  constructor
  · intro hz
    change D.project z = m at hz
    subst m
    exact (D.old_or_extra z).imp id fun ⟨x, he, hx⟩ ↦ ⟨x, he, hx.symm⟩
  rintro (rfl | ⟨x, hx, rfl⟩)
  · rfl
  exact hx

variable [T2Space M]

theorem closed_extra : IsClosedEmbedding D.extra := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap D.continuous_extra
    D.extra_injective ?_
  intro A ha
  apply isOpen_compl_iff.mp
  apply D.is_open.mpr
  intro K
  rw [preimage_compl, D.trace_extra]
  exact ((K.property.2.inter_right ha).image D.continuous).isClosed.isOpen_compl

end Attachment

end TopologyByExample.BoundaryGerms
