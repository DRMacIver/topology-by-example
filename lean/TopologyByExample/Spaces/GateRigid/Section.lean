/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Rigidity
import Mathlib.Topology.Homotopy.Basic

/-!
# Rigidity under deformations of the identity

The projected parameter on the canonical section is fixed throughout
a deformation of the identity. In particular the composite of any
self-map homotopic to the identity with the projection is onto.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.GateRigid

open Function

open Gate
open scoped unitInterval


/-- A deformation on the full cylinder fixes the parameter on the
entire canonical section. -/
theorem section_fixed (F : C(B × I, B)) (h : ∀ b, F (b, 0) = b)
    (x : Parameters) (t : I) : projection (F (sectionMap x, t)) = x := by
  let q : C(↥(univ : Set B), B) := ⟨_, continuous_subtypeVal⟩
  obtain ⟨W, ho, hc, hz, he⟩ := exists_locus isOpen_univ q F (fun _ ↦ trivial) h
  have hw : IsClosed W := by simpa using hc
  have hu : W = univ := IsClopen.eq_univ ⟨hw, ho⟩ ⟨(x, 0), hz x⟩
  exact (he (x, t) (hu.symm ▸ mem_univ _)).choose_spec

/-- Projecting any self-map in the identity homotopy class gives a
surjection, with the canonical section as right inverse. -/
theorem section_rightInverse {f : C(B, B)} (h : (ContinuousMap.id B).Homotopic f) :
    RightInverse sectionMap (projection.comp f) := by
  obtain ⟨H⟩ := h
  intro x
  have he := section_fixed ⟨fun w ↦ H (w.2, w.1), H.continuous.comp continuous_swap⟩
    H.apply_zero x 1
  change projection (H (1, sectionMap x)) = x at he
  rw [H.apply_one] at he
  exact he

end TopologyByExample.GateRigid
