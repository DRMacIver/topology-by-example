/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianParallelActions
public import TopologyByExample.Theorems.ArtinianMarkedCommutingSet
public import TopologyByExample.Theorems.GenericPoints
import Mathlib.Tactic.TypeStar

/-!
# Controlling actions by a middle point in a rigid factor

A symmetry preserving vertical lines has the same action on each
connected family of lines. If the first factor is rigid, fixing one
point over an interior position fixes the entire horizontal section.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.MarkedFibres.InfiniteBase

open RigidChainProduct

variable {F X : Type*} [TopologicalSpace F] [TopologicalSpace X]

/-- With a generic and a focal point, at least three points suffice
to find a point that is neither isolated nor closed. -/
theorem middle_of_three [HasGenericPoint F] [HasFocalPoint F]
    (hn : 3 ≤ Cardinal.mk F) : ∃ a : F, Middle a := by
  obtain ⟨b, hb⟩ := HasGenericPoint.out (X := F)
  obtain ⟨c, hc⟩ := HasFocalPoint.out (X := F)
  obtain ⟨x, hxb, hxc⟩ := Cardinal.exists_ne_ne_of_three_le hn b c
  exact ⟨x, fun h ↦ hxb ((hb x).mem_open h (mem_singleton _)).symm,
    fun h ↦ hxc ((hc x).mem_closed h (mem_singleton _)).symm⟩

/-- In a product with a rigid connected first factor with a middle
point, invariance of the vertical lines suffices for full control. -/
theorem controlled_of_rigid_lines [RigidSpace F] [PreconnectedSpace F]
    [AlexandrovDiscrete F] [ArtinianSpace X] [T0Space X]
    (s : PreservesLines F X) {a : F} (ha : Middle a) :
    Controlled (univ : Set (F × X)) := by
  rintro ⟨b, x⟩ _
  let f (y : F) := (y, x)
  have hr : f ⁻¹' ({(a, x)} : Set (F × X)) = {a} := by ext; simp [f]
  have hc : Continuous f := continuous_id.prodMk continuous_const
  refine ⟨(a, x), ⟨fun h ↦ ha.1 (hr ▸ h.preimage hc), fun h ↦ ha.2 (hr ▸ h.preimage hc)⟩,
    fun e he ↦ ?_⟩
  have hf := RigidSpace.out (baseOfLines s e x)
  have hx : (e (a, x)).2 = x := congrArg Prod.snd he
  exact Prod.ext (DFunLike.congr_fun hf b)
    (((s.locallyConstant e x).apply_eq_of_preconnectedSpace b a).trans hx)

end TopologyByExample.MarkedFibres.InfiniteBase
