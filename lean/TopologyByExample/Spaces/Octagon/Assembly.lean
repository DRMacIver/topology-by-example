/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Pages
public import TopologyByExample.Spaces.Octagon.Involution
import TopologyByExample.Theorems.SparseTwin031

/-!
# The octagon of products

A central piece is the product of the surface and the four-page book.
For each pair of adjacent right pages attach a left page times that
double, using the surface involution on the second copy of each left
page. These pieces form a star of mapping cylinders with injective
fundamental group maps, so the resulting complex is aspherical.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

/-- Change the identification of the surface on the second copy of a left page. -/
def modify (c : Bool) : Surface ≃ₜ Surface := if c then Surface.swap else .refl _

theorem modify_false (z : Surface) : modify false z = z := rfl
theorem modify_true (z : Surface) : modify true z = Surface.tau z := rfl

theorem modify_degree (c : Bool) (x : Surface) :
    Surface.degree (modify c x) = Surface.degree x := by
  cases c
  · rfl
  exact Surface.tau_degree x

theorem modify_twice (c : Bool) (x : Surface) : modify c (modify c x) = x := by
  cases c
  · rfl
  exact Surface.tau_tau x

theorem modify_opposite (c : Bool) (x : Surface) :
    modify (!c) (Surface.tau x) = modify c x := by
  cases c
  · exact Surface.tau_tau x
  rfl

/-- The attaching map on a left page with its boundary identification. -/
def leftAttach (i : Side) : C(Surface, Core i.1) :=
  (attaching i.1).comp (modify i.2).toContinuousMap

theorem leftAttach_degree (i : Side) (x : Surface) :
    Spine.degree (mult i.1) (leftAttach i x) ≤ Surface.degree x :=
  (Spine.degree_boundary _ _ (modify i.2 x)).trans (modify_degree _ _).le

theorem leftAttach_incompressible (i : Side) : Incompressible (leftAttach i) :=
  (attaching_incompressible i.1).comp (.homeo (modify i.2))

/-- Embed the right double in the book. -/
def inner (i : Side) : C(Surface × Double, Surface × Book) :=
  (ContinuousMap.id Surface).prodMap (side i)

/-- Map the surface to the corresponding spine, retaining the right double. -/
def outer (i : Side) : C(Surface × Double, Core i.1 × Double) :=
  (leftAttach i).prodMap (.id _)

/-- The eight sectors, glued along their boundary faces. -/
abbrev Octagon := Hub inner outer

namespace Octagon

set_option synthInstance.maxSize 2048 in
instance : T2Space Octagon :=
  inferInstanceAs (T2Space (Bridge (collect inner) (family outer)))

set_option synthInstance.maxSize 2048 in
instance : CompactSpace Octagon :=
  inferInstanceAs (CompactSpace (Bridge (collect inner) (family outer)))

instance : PathConnectedSpace Octagon := Hub.pathConnected inner outer

/-- Cell dimension in the central piece. -/
def centerLevel := prodLevel Surface.degree (Pages.degree (Prod.fst : Side → Bool))

/-- Cell dimension on the boundary of an attached product. -/
def faceLevel := prodLevel Surface.degree (Pages.degree (id : Bool → Bool))

/-- Cell dimension at the spine of each attached product. -/
def outerLevel (i : Side) := prodLevel (Spine.degree (mult i.1)) (Pages.degree (id : Bool → Bool))

theorem inner_level (i : Side) (x : Surface × Double) : centerLevel (inner i x) ≤ faceLevel x := by
  change Surface.degree x.1 + Pages.degree Prod.fst (side i x.2) ≤ _
  rw [side_degree]
  exact le_rfl

theorem outer_level (i : Side) (x : Surface × Double) : outerLevel i (outer i x) ≤ faceLevel x :=
  Nat.add_le_add_right (leftAttach_degree i x.1) _

theorem center_paved : Paved centerLevel := Surface.paved.prod (Pages.paved _)
theorem face_paved : Paved faceLevel := Surface.paved.prod (Pages.paved _)
theorem outer_paved (i : Side) : Paved (outerLevel i) := (Spine.paved _).prod (Pages.paved _)

theorem cw : CWComplexSpace Octagon :=
  (Hub.paved (f := inner) (g := outer) (d := fun _ ↦ faceLevel)
    inner_level outer_level (fun _ ↦ face_paved) center_paved outer_paved).cw

theorem inner_incompressible (i : Side) : Incompressible (inner i) :=
  Incompressible.id.prod (side_incompressible i)

theorem outer_incompressible (i : Side) : Incompressible (outer i) :=
  (leftAttach_incompressible i).prod .id

set_option synthInstance.maxSize 2048 in
theorem aspherical : AsphericalSpace Octagon := by
  have hs := Surface.aspherical
  have hd : AsphericalSpace Double := Pages.aspherical _
  have hb : AsphericalSpace Book := Pages.aspherical _
  have : AsphericalSpace (Surface × Double) :=
    CWComplexes.prod_aspherical_iff.mpr ⟨hs, hd⟩
  have : AsphericalSpace (Surface × Book) := CWComplexes.prod_aspherical_iff.mpr ⟨hs, hb⟩
  have : ∀ i : Side, AsphericalSpace (Core i.1 × Double) :=
    fun _ ↦ CWComplexes.prod_aspherical_iff.mpr ⟨core_aspherical _, hd⟩
  exact (Hub.aspherical (f := inner) (g := outer) (d := fun _ ↦ faceLevel)
    inner_level outer_level (fun _ ↦ face_paved) center_paved outer_paved
    inner_incompressible outer_incompressible).1

end Octagon

end TopologyByExample.CWOctagon
