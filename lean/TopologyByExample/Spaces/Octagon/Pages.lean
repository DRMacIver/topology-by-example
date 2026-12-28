/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Attachment

/-!
# Books of two and four pages

Identify the boundary surfaces of a family of pages. Each page is the
mapping cylinder of the attaching map to its spine. Any choice of one
copy of each type in the four-page book gives a retract homeomorphic
to the two-page double.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

variable {ι : Type}

/-- All pages share their boundary surface. -/
def walls (ι : Type) (_ : ι) : C(Surface, Surface) := .id _

/-- A finite book with the indicated spine types. -/
abbrev Pages (u : ι → Bool) := Hub (walls ι) (fun i ↦ attaching (u i))

namespace Pages

variable (u : ι → Bool)

instance : PathConnectedSpace (Pages u) := Hub.pathConnected _ _

set_option synthInstance.maxSize 1024 in
instance [Finite ι] : T2Space (Pages u) :=
  inferInstanceAs (T2Space (Bridge (collect (walls ι)) (family (fun i ↦ attaching (u i)))))

/-- The cell dimensions on a book of pages. -/
def degree : Pages u → ℕ :=
  level (sumLevel fun _ ↦ Surface.degree) Surface.degree
    (sumLevel fun i ↦ Spine.degree (mult (u i)))

theorem paved [Finite ι] : Paved (degree u) :=
  Hub.paved (f := walls ι) (g := fun i ↦ attaching (u i)) (d := fun _ ↦ Surface.degree)
    (e := fun i ↦ Spine.degree (mult (u i))) (fun _ _ ↦ le_rfl)
    (fun _ ↦ Spine.degree_boundary _ _) (fun _ ↦ Surface.paved) Surface.paved
    (fun _ ↦ Spine.paved _)

theorem cw [Finite ι] : CWComplexSpace (Pages u) := (paved u).cw

theorem aspherical [Finite ι] : AsphericalSpace (Pages u) := by
  have := Surface.aspherical
  have : ∀ i, AsphericalSpace (Core (u i)) := fun _ ↦ core_aspherical _
  exact (Hub.aspherical (f := walls ι) (g := fun i ↦ attaching (u i))
    (d := fun _ ↦ Surface.degree) (e := fun i ↦ Spine.degree (mult (u i)))
    (fun _ _ ↦ le_rfl) (fun _ ↦ Spine.degree_boundary _ _)
    (fun _ ↦ Surface.paved) Surface.paved (fun _ ↦ Spine.paved _)
    (fun _ ↦ .id) (fun _ ↦ attaching_incompressible _)).1

/-- Common central copy of the surface. -/
def face : C(Surface, Pages u) := Hub.base _ _

/-- The spine of page i. -/
def endMap (i : ι) : C(Core (u i), Pages u) :=
  Hub.tip (walls ι) (fun j ↦ attaching (u j)) i

/-- Collar of page i, starting at the common surface. -/
def collar (i : ι) : C(I × Surface, Pages u) :=
  Hub.leg (walls ι) (fun j ↦ attaching (u j)) i

@[simp] theorem face_apply (x : Surface) : face u x = left x := rfl
@[simp] theorem endMap_apply (i : ι) (x : Core (u i)) : endMap u i x = right ⟨i, x⟩ := rfl

theorem collar_apply (i : ι) (t : I) (x : Surface) :
    collar u i (t, x) =
      line (collect (walls ι)) (family (fun j ↦ attaching (u j))) t ⟨i, x⟩ := rfl

@[simp] theorem collar_zero (i : ι) (x : Surface) : collar u i (0, x) = face u x := by
  rw [collar_apply, line_zero]
  rfl
@[simp] theorem collar_one (i : ι) (x : Surface) :
    collar u i (1, x) = endMap u i (attaching (u i) x) := by
  rw [collar_apply, line_one]
  rfl
@[simp] theorem collar_mid (i : ι) (t : Ioo (0 : I) 1) (x : Surface) :
    collar u i (t, x) = mid t ⟨i, x⟩ := by
  rw [collar_apply, line_mid]

end Pages

/-- A double uses one page of each type. -/
abbrev Double := Pages (id : Bool → Bool)

/-- A page is specified by its type and copy number. -/
abbrev Side := Bool × Bool

/-- The book used as the right factor of the central piece. -/
abbrev Book := Pages (Prod.fst : Side → Bool)

/-- Adjacent pages, indexed by the type of the page on the right. -/
def adjacent (i : Side) (b : Bool) : Side := (b, if b then i.1 ^^ i.2 else i.2)

theorem adjacent_injective (i : Side) : Injective (adjacent i) :=
  fun _ _ he ↦ congrArg Prod.fst he

/-- Move to the opposite copy of a page. -/
def other (i : Side) : Side := (i.1, !i.2)

@[simp] theorem other_other (i : Side) : other (other i) = i := by simp [other]
@[simp] theorem other_ne (i : Side) : other i ≠ i := by revert i; decide

theorem adjacent_other (i : Side) (b : Bool) : adjacent (other i) b = other (adjacent i b) := by
  revert i b
  decide

/-- Inclusion of the selected double in the book. -/
def side (i : Side) : C(Double, Book) :=
  Hub.reindex (walls Side) (fun j ↦ attaching j.1) (adjacent i)

/-- Forget copy numbers. -/
def forget : C(Book, Double) := Hub.reindex (walls Bool) attaching Prod.fst

theorem forget_side (i : Side) (x : Double) : forget (side i x) = x := by
  rcases x with x | ⟨b, x⟩ | ⟨t, b, x⟩
  · rfl
  · rfl
  unfold side forget
  erw [Hub.reindex_mid, Hub.reindex_mid]
  rfl

theorem side_incompressible (i : Side) : Incompressible (side i) := .retract forget (forget_side i)

theorem side_degree (i : Side) (x : Double) :
    Pages.degree Prod.fst (side i x) = Pages.degree id x := by
  rcases x with x | ⟨b, x⟩ | ⟨t, b, x⟩
  · rfl
  · rfl
  unfold side
  erw [Hub.reindex_mid]
  rfl

end TopologyByExample.CWOctagon
