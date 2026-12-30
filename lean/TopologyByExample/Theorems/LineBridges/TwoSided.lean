/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Loops
public import Mathlib.GroupTheory.FreeGroup.Basic
public import TopologyByExample.Theorems.FreeProductGroups

/-!
# An open cover by two-sided attachments

The initial open set may have arbitrary fundamental group.
Each other member meets it along two simply connected sides
and can meet another such member only inside the initial set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- A path connected root and a family of simply connected additions. -/
structure TwoSided (X ι : Type) [TopologicalSpace X] where
  /-- The path connected open set to which the other pieces are attached. -/
  root : Set X
  opened : IsOpen root
  paths : IsPathConnected root
  /-- The simply connected open pieces. -/
  body : ι → Set X
  open_body : ∀ i, IsOpen (body i)
  simple_body : ∀ i, IsSimplyConnected (body i)
  cover : ∀ x, x ∈ root ∨ ∃ i, x ∈ body i
  meet : ∀ i j, i ≠ j → body i ∩ body j ⊆ root
  /-- The two sides on which a piece meets the root. -/
  side : ι → Bool → Set X
  open_side : ∀ i b, IsOpen (side i b)
  simple_side : ∀ i b, IsSimplyConnected (side i b)
  disjoint : ∀ i, Disjoint (side i false) (side i true)
  overlap : ∀ i, body i ∩ root = side i false ∪ side i true

namespace TwoSided

variable {X ι : Type} [TopologicalSpace X] (C : TwoSided X ι)

/-- The family including the root. -/
def family : Option ι → Set X
  | none => C.root
  | some i => C.body i

theorem isOpen (i : Option ι) : IsOpen (C.family i) := by
  cases i
  · exact C.opened
  exact C.open_body _

theorem covers (x : X) : ∃ i, x ∈ C.family i := by
  rcases C.cover x with h | ⟨i, h⟩
  · exact ⟨none, h⟩
  exact ⟨some i, h⟩

theorem of_side {i : ι} {b : Bool} {x : X} (hx : x ∈ C.side i b) :
    x ∈ C.body i ∩ C.root := by
  rw [C.overlap]
  cases b
  · exact .inl hx
  exact .inr hx

/-- A path through an overlap remains on one side. -/
theorem one_side (i : ι) {x y : X} (p : Path x y)
    (hi : range p ⊆ C.body i) (hu : range p ⊆ C.root) :
    ∃ b, range p ⊆ C.side i b := by
  have h := subset_inter hi hu
  rw [C.overlap] at h
  rcases (isPreconnected_range p.continuous).subset_or_subset (C.open_side i false)
      (C.open_side i true) (C.disjoint i) h with hl | hr
  · exact ⟨false, hl⟩
  exact ⟨true, hr⟩

/-- A chosen point on each side of each piece. -/
def anchor (i : ι) (b : Bool) : X := (C.simple_side i b).nonempty.choose

theorem anchor_side (i : ι) (b : Bool) : C.anchor i b ∈ C.side i b :=
  (C.simple_side i b).nonempty.choose_spec

theorem anchor_root (i : ι) (b : Bool) : C.anchor i b ∈ C.root :=
  (C.of_side (C.anchor_side i b)).2

theorem anchor_body (i : ι) (b : Bool) : C.anchor i b ∈ C.body i :=
  (C.of_side (C.anchor_side i b)).1

theorem joined (i : ι) {x y : X} (hx : x ∈ C.body i) (hy : y ∈ C.body i) :
    JoinedIn (C.body i) x y :=
  (C.simple_body i).isPathConnected.joinedIn _ hx _ hy

/-- A path crossing the patch from right to left. -/
def crossing (i : ι) : Path (C.anchor i true) (C.anchor i false) :=
  (C.joined i (C.anchor_body i true) (C.anchor_body i false)).somePath

theorem crossing_mem (i : ι) : range (C.crossing i) ⊆ C.body i :=
  range_subset_iff.mpr
    (C.joined i (C.anchor_body i true) (C.anchor_body i false)).somePath_mem

include C in
theorem connected : IsPathConnected (univ : Set X) := by
  obtain ⟨r, hr⟩ := C.paths.nonempty
  refine ⟨r, mem_univ _, fun x _ ↦ ?_⟩
  rcases C.cover x with h | ⟨i, h⟩
  · exact (C.paths.joinedIn r hr x h).mono (subset_univ _)
  exact ((C.paths.joinedIn r hr _ (C.anchor_root i false)).mono (subset_univ _)).trans
    ((C.joined i (C.anchor_body i false) h).mono (subset_univ _))

end TwoSided

end TopologyByExample.LineBridges
