/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Layout

/-!
# Naming cells from a corner

A negative sign in a coordinate asks for one backward step to get
to the lower corner. The two backward steps commute wherever the
vertex has a full neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

open Function

variable {i j k : Axis} {x y : α} {d e : Dir} {t u : Bool} {b c : Bits}

/-- Find the lower endpoint of a ray from the vertex. -/
def low (s : Steps α) (i : Axis) (t : Bool) (x : α) : α := if t then x else s⁻¹ i x

/-- The edge indexed by a ray. -/
def line (s : Steps α) (x : α) (i : Axis) (t : Bool) : Entry α := (i, s.low i t x)

/-- The face indexed by a quadrant. -/
def panel (s : Steps α) (x : α) (k : Axis) (b : Bits) : Entry α :=
  (k, s.low (prevAxis k) (b (prevAxis k)) (s.low (nextAxis k) (b (nextAxis k)) x))

theorem panel_congr (s : Steps α) (x : α) (h : quad i b = quad j c) :
    s.panel x i b = s.panel x j c := by
  obtain ⟨rfl, he⟩ := quad_ext h
  rw [panel, panel, he _ (cyclic _).ij.symm, he _ (cyclic _).ik.symm]

theorem panel_on (s : Steps α) (x : α) (k : Axis) (b : Bits) :
    s.onFace x (s.panel x k b) := by
  simp only [onFace, panel, low]
  split_ifs <;> simp only [forward_back, true_or, or_true]

theorem panel_of_on {f : Entry α} (h : s.onFace x f) : ∃ k b, f = s.panel x k b := by
  obtain ⟨k, y⟩ := f
  have ht := cyclic k
  rcases h with rfl | rfl | rfl | rfl
  · exact ⟨k, plus, rfl⟩
  · exact ⟨k, update plus (nextAxis k) false, by
      simp only [panel, update_self, update_of_ne ht.jk.symm, low, plus,
        Bool.false_eq_true, ↓reduceIte, back_forward]⟩
  · exact ⟨k, update plus (prevAxis k) false, by
      simp only [panel, update_self, update_of_ne ht.jk, low, plus,
        Bool.false_eq_true, ↓reduceIte, back_forward]⟩
  exact ⟨k, fun _ ↦ false, by
    simp only [panel, low, Bool.false_eq_true, ↓reduceIte, back_forward]⟩

variable {m : Mesh α}

theorem low_comm (h : m.Fits s) (hx : m.Room x) (i j : Axis) (t u : Bool) :
    s.low i t (s.low j u x) = s.low j u (s.low i t x) := by
  cases t <;> cases u
  · exact h.rev.commute hx.rev i j
  all_goals rfl

theorem panel_eq (h : m.Fits s) (hx : m.Room x) (ht : Tri i j k) (b : Bits) :
    s.panel x k b = (k, s.low j (b j) (s.low i (b i) x)) := by
  have ha := cyclic k
  have hij : (i = nextAxis k ∧ j = prevAxis k) ∨ (i = prevAxis k ∧ j = nextAxis k) := by
    have hi := ha.covers i
    have hj := ha.covers j
    have := ht.ij
    have := ht.ik
    have := ht.jk
    grind
  rcases hij with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  unfold panel
  rw [low_comm h hx]

end TopologyByExample.FixedPointIndex.Cubical.Steps
