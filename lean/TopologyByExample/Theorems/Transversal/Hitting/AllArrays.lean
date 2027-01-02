/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.ChoiceDisplay
public import TopologyByExample.Theorems.Transversal.Hitting.ChoiceExtract
public import TopologyByExample.Theorems.Transversal.Hitting.ChoicePad
public import TopologyByExample.Theorems.Transversal.Hitting.Endpoints
public import TopologyByExample.Theorems.Transversal.Hitting.Interleave
public import TopologyByExample.Theorems.Transversal.Hitting.Representation
import Mathlib.Tactic.TypeStar

/-!
# Three ideals on an arbitrary array

The same triples occur on arbitrary arrays and on disjoint arrays in
countable almost discrete Fréchet–Urysohn spaces. This concerns the
three ideals on one array. Quantifying over all arrays at the given
point can still detect the disjointness restriction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
variable {B H T C I J : Set (Set ℕ)}

/-- Removing a finite set in each row and padding the single choices
recovers the original triple, even when points occur in infinitely many rows. -/
theorem presentation (hs : Rows x s) :
    ∃ F, Presents F (rowIdeal .cofinite x s) (rowIdeal .infinite x s) (rowIdeal .hit x s) := by
  obtain ⟨F, _, hi, p⟩ := extract hs
  exact p.enlarge (weakLaw hs .hit) hi

/-- An arbitrary triple on disjoint rows has a presentation. -/
theorem of_display (hd : Displays x B H T) : ∃ F, Presents F B H T := by
  obtain ⟨s, hs, -, rfl, rfl, rfl⟩ := hd
  exact presentation hs

/-- The criterion by avoidance of partial functions is exact in ZFC. -/
theorem presents_iff :
    (∃ F, Presents F B H T) ↔
      ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Ground y ∧ Displays y B H T := by
  constructor
  · rintro ⟨_, p⟩
    exact p.display
  rintro ⟨_, _, _, -, h⟩
  exact of_display h

/-- At the level of a single triple disjointness makes no difference. -/
theorem disjoint_model (hs : Rows x s) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Ground y ∧
      Displays y (rowIdeal .cofinite x s) (rowIdeal .infinite x s) (rowIdeal .hit x s) :=
  presents_iff.mp (presentation hs)

/-- Interleaving two triples intersects their first ideals and joins their
remaining ideals. The given arrays need not live in the same space. -/
theorem interleave_displays {Y : Type*} [TopologicalSpace Y] {y : Y}
    (hx : Displays x B H T) (hy : Displays y C I J) :
    ∃ (Z : Type) (_ : TopologicalSpace Z) (z : Z),
      Ground z ∧ Displays z (B ∩ C) (joinIdeal H I) (joinIdeal T J) := by
  obtain ⟨_, p⟩ := of_display hx
  obtain ⟨_, q⟩ := of_display hy
  exact presents_iff.mp (p.interleave q)

/-- The extreme ideals can be modified independently in the indicated
directions. On the left one may use any smaller bounded restriction ideal,
and on the right any larger ideal at all. -/
theorem adjust (hd : Displays x B H T) (hc : C ⊆ B) (hb : ∃ F, C = bounded F)
    (hj : WeakLaw J) (ht : T ⊆ J) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Ground y ∧ Displays y C H J := by
  obtain ⟨Y, _, y, -, hy⟩ := restriction_iff.mp hb
  obtain ⟨_, _, _, -, hz⟩ := interleave_displays hd hy
  have he := hd.nested
  have hs := hc.trans he.first
  have hl := hy.nested.cofinite
  rw [inter_eq_self_of_subset_right hc, joinIdeal_eq he.infinite hl hs,
    joinIdeal_eq he.hit hl (hs.trans he.second)] at hz
  obtain ⟨_, p⟩ := of_display hz
  exact presents_iff.mp (p.enlarge hj ht)

/-- If the middle ideal is a bounded restriction ideal, the necessary
condition on the first coordinate suffices. -/
theorem display_of_restrictions (hn : Nested B H T)
    (hb : ∃ F, B = bounded F) (hh : ∃ F, H = bounded F) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Ground y ∧ Displays y B H T := by
  obtain ⟨_, _, _, -, hd⟩ := restriction_iff.mp hh
  exact adjust hd hn.first hb hn.hit hn.second

/-- In particular the first two coordinates may be any nested bipolar
ideals, with the third coordinate arbitrary above them. -/
theorem display_of_bipolar_pair (hn : Nested B H T) (hb : Bipolar B) (hh : Bipolar H) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Ground y ∧ Displays y B H T :=
  display_of_restrictions hn (of_bipolar hb) (of_bipolar hh)

end RowGraphs

end TopologyByExample.Alpha
