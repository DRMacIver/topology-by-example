/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EdgeMotion
public import TopologyByExample.Theorems.CellLike.Probe

/-!
# An edge-collapsing probe homotopic to the identity

For every chosen vertex of a carrier, the union of its
triangles has an edge-collapsing self-map homotopic to
the identity, with the homotopy remaining in that union.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

variable {P : Type} [Fintype P] {s : Finset P} {o : P}

/-- The deformation with values in the skeleton. -/
def deform (ho : o ∈ s) (t : I) (x : Skel 3 s) : Skel 3 s :=
  ⟨motion o x.val t, motion_mem ho x.property t⟩

@[fun_prop]
theorem continuous_deform (ho : o ∈ s) : Continuous (fun z : I × Skel 3 s ↦ deform ho z.1 z.2) :=
  Continuous.subtype_mk (continuous_motion o (continuous_subtypeVal.comp continuous_snd)
    continuous_fst fun z ↦ z.2.property) _

theorem deform_zero (ho : o ∈ s) (x : Skel 3 s) : deform ho 0 x = x :=
  Subtype.ext (motion_zero _ (Skel.on x.property))

/-- The target point of the collapse. -/
def apex (ho : o ∈ s) : Skel 3 s := ⟨vertex o, Skel.enlarge (by decide) (vertex_mem ho)⟩

open Classical in
/-- The final map, extended arbitrarily off the skeleton. -/
def collapse (ho : o ∈ s) (x : Weights P) : Skel 3 s :=
  if hx : x ∈ Skel 3 s then deform ho 1 ⟨x, hx⟩ else apex ho

theorem collapse_eq (ho : o ∈ s) (x : Skel 3 s) : collapse ho x.val = deform ho 1 x :=
  dite_eq_left x.property

theorem collapse_probe (ho : o ∈ s) : Probe s (apex ho) (collapse ho) := by
  constructor
  · rw [continuousOn_iff_continuous_domRestrict]
    have e : (Skel 3 s).domRestrict (collapse ho) = deform ho 1 := funext (collapse_eq ho)
    rw [e]
    exact (continuous_deform ho).comp (continuous_const.prodMk continuous_id)
  · intro x hx
    have he := collapse_eq ho ⟨x, Skel.enlarge (by decide) hx⟩
    exact he.trans (Subtype.ext (motion_one _ hx))

end Weights

end TopologyByExample.CellLike
