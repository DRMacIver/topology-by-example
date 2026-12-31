/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Edges.Circuits
public import TopologyByExample.Spaces.PolygonCover.Code

/-!
# Character constraints on a group endomorphism

An integral lift supplies the extra information beyond the binary
presentation. Each nonadjacent pair has such a lift. Three more
come from splitting the disconnected heptagon support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

variable {H : Type*} [Group H]

/-- A prescribed parity lifts to an integer with the prescribed twist. -/
def Lifts (s y : H → F) : Prop := ∃ t : Crossed s, t.parity = y

/-- The sign and edge data used by the trace argument. -/
structure Action (H : Type*) [Group H] extends Edges H where
  /-- The sign bits of group elements. -/
  read : H → Bits
  /-- Each sign is a character. -/
  char : ∀ i, Character (fun g ↦ read g i)
  /-- The sign changes have zero total colour. -/
  kernel : ∀ g, colour (read g) = 0
  /-- Read the sign change of an edge in the chosen frame. -/
  edge : ∀ i, read (step 0 i) = word i
  /-- Integer lifts from the nonedges. -/
  pair : ∀ i j, i ≠ j → ¬graph i j →
    Lifts (fun g ↦ read g i + read g j) (fun g ↦ read g i)
  /-- The first heptagon component. -/
  single : Lifts (common ∘ read) (fun g ↦ read g 5)
  /-- The last heptagon component. -/
  last : Lifts (common ∘ read) (fun g ↦ read g 10)
  /-- Both singleton components. -/
  double : Lifts (common ∘ read) (fun g ↦ read g 5 + read g 10)

namespace Action

variable (D : Action H)

/-- The character shared by the three distinguished lifts. -/
def chi : H → F := common ∘ D.read

theorem character : Character D.chi := (D.char 0).add (D.char 2)

/-- The twelve sign rows pulled back by an endomorphism. -/
def rows (f : H →* H) (i : V) : Row := D.row (fun g ↦ D.read (f g) i)

/-- Their common sum. -/
def sum (f : H →* H) : Row := D.row (D.chi ∘ f)

theorem equations (f : H →* H) : ColourEquations (D.rows f) (D.sum f) := by
  have h (j : Fin 8) := colour_solve (D.kernel (f (D.step 0 (direction j))))
  exact ⟨funext fun j ↦ (h j).1, funext fun j ↦ (h j).2.1,
    funext fun j ↦ (h j).2.2.1, funext fun j ↦ (h j).2.2.2.1,
    funext fun j ↦ (h j).2.2.2.2⟩

theorem relation (f : H →* H) {s x : H → F} (hs : Character s) (h : Lifts s x) :
    Relations (D.row (x ∘ f)) (D.row (x ∘ f) + D.row (s ∘ f)) := by
  obtain ⟨t, ht⟩ := h
  subst x
  rw [add_comm]
  exact D.relations (t.comp f) (hs.comp f)

theorem nonedge (f : H →* H) (i j : V) (hi : i ≠ j) (h : ¬graph i j) :
    Relations (D.rows f i) (D.rows f j) := by
  have e : D.row ((fun g ↦ D.read g i + D.read g j) ∘ f) +
      D.rows f i = D.rows f j := by
    change D.rows f i + D.rows f j + D.rows f i = D.rows f j
    funext k
    simp only [Pi.add_apply, add_right_comm (D.rows f i k), add_same, zero_add]
  have r := D.relation f ((D.char i).add (D.char j)) (D.pair i j hi h)
  rw [add_comm] at r
  exact e ▸ r

theorem compatible (f : H →* H) : Compatible (D.rows f) (D.sum f) := by
  refine ⟨D.nonedge f _ _ (by decide) (by decide),
    D.relation f D.character D.single, D.relation f D.character D.last,
    D.relation f D.character D.double, ?_⟩
  repeat' first
    | exact D.nonedge f _ _ (by decide) (by decide)
    | apply And.intro

end Action

end TopologyByExample.PolygonCover
