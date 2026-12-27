/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphLocal
public import TopologyByExample.Spaces.JonesGraphFrozen

/-!
# Signed cycles of a draft among old maps

For a fixed pattern the horizontal solutions satisfy an equation
between increasing diffeomorphisms. Freezing all their inputs
preserves them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

/-- The real numbers attached to the edges of a cycle. -/
abbrev Coords (n : ℕ) := Edge n → ℝ

/-- Orientation and incoming connector at each edge of a cycle. -/
structure Pattern (G : Set Skew) (n : ℕ) where
  /-- True for a forward traversal, false for a backward traversal. -/
  sign : Edge n → Bool
  /-- The old map applied between two traversals of the draft. -/
  g : Edge n → G

namespace Pattern

variable {G : Set Skew} {n : ℕ} (p : Pattern G n)

instance [Countable G] : Countable (Pattern G n) :=
  Injective.countable (f := fun q : Pattern G n ↦ (q.sign, q.g)) (by
    rintro ⟨s, g⟩ ⟨t, f⟩ h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rfl)

/-- Use the horizontal action on every edge. -/
def horiz (d : Draft) : Loop n AxisMap :=
  ⟨p.sign, fun _ ↦ d.axis, fun i ↦ (p.g i).val.base⟩

/-- A vector of inputs solving the horizontal cycle equations. -/
def Solves (d : Draft) (u : Coords n) : Prop := (p.horiz d).Joined u

/-- The required output in the first equation. -/
def required (d : Draft) : AxisMap := (p.horiz d).required

/-- The slopes at the first input are different. -/
def Simple (d : Draft) (x : ℝ) : Prop := d.axis.slope x ≠ (p.required d).slope x

variable {p} {d e : Draft} {u v : Coords n} {P : Set ℝ}

namespace Solves

theorem root (h : p.Solves d u) : d.axis (u 0) = p.required d (u 0) :=
  Loop.Joined.root h

theorem unique (h : p.Solves d u) (h' : p.Solves d v) {j} (hj : u j = v j) : u = v :=
  Loop.Joined.unique h h' hj

theorem freeze (h : p.Solves d u) (hf : Draft.Frozen P d e) (hu : ∀ i, u i ∈ P) :
    p.Solves e u :=
  Loop.Joined.replace (e := fun _ ↦ e.axis) h (fun i ↦ (hf _ (hu i)).1.symm)

theorem agree (h : p.Solves d u) (h' : p.Solves e v) (k : Edge n)
    (he : ∀ i, i ≠ k → e.axis (u i) = d.axis (u i))
    {j : Edge n} (hj : j ≠ k) (hw : u j = v j) : e.axis (u k) = d.axis (u k) :=
  Loop.Joined.agree (e := fun _ ↦ e.axis) h h' k he hj hw

theorem local_required (h : p.Solves d u) (he : ∀ i, i ≠ 0 → d.axis.AgreeAt e.axis (u i)) :
    (p.required d).AgreeAt (p.required e) (u 0) := by
  have hz : (p.horiz d).Joined u := h
  have ht := hz.fits.agree_required (e := fun _ ↦ e.axis)
  rw [hz.input] at ht
  exact ht he

end Solves

end Pattern

end

end TopologyByExample.JonesGraph
