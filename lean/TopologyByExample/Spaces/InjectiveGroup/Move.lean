/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Flip

/-!
# The action on simple events

At each horizontal point the sequence of indicators prescribes a flip of
vertical bits. This is an action by isometric group automorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

variable {B : Base}

/-- The event obtained by flipping at every position selected by the controls. -/
def move (b : ℕ → Event B) (e : Event B.extend) : Event B.extend :=
  Event.ofTest (fun x ↦ e.bit (x.1, twist (fun i ↦ (b i).bit x.1) x.2))
    e.finite.choose fun u ↦ (e.finite.choose_spec u).twisted (fun i ↦ (b i).bit u)

theorem bit_move (b : ℕ → Event B) (e : Event B.extend) (u : B.extend.X) (v : Stream) :
    (move b e).bit (u, v) = e.bit (u, twist (fun i ↦ (b i).bit u) v) := rfl

theorem move_zero (e : Event B.extend) : move (0 : ℕ → Event B) e = e := by
  apply Event.ext
  rintro ⟨u, v⟩
  rw [bit_move]
  rfl

theorem move_add (a b : ℕ → Event B) (e : Event B.extend) :
    move (a + b) e = move a (move b e) := by
  apply Event.ext
  rintro ⟨u, v⟩
  exact congrArg (fun w ↦ e.bit (u, w))
    (twist_add (fun i ↦ (a i).bit u) (fun i ↦ (b i).bit u) v)

theorem move_sum (a : ℕ → Event B) (e f : Event B.extend) :
    move a (e + f) = move a e + move a f := by
  apply Event.ext
  rintro ⟨u, v⟩
  simp only [bit_move, Event.bit_add]

theorem move_dist (a : ℕ → Event B) (e f : Event B.extend) :
    dist (move a e) (move a f) = dist e f := by
  obtain ⟨m, he⟩ := e.finite
  obtain ⟨n, hf⟩ := f.finite
  rw [Event.dist_eq, Event.dist_eq, Base.total, Mean.prod_eval, Mean.prod_eval]
  apply B.extend.mean.congr
  intro u
  have h := ((he u).mono (le_max_left m n)).map₂ ((hf u).mono (le_max_right m n))
    (fun x y ↦ if x = y then (0 : ℝ) else 1)
  exact avg_twist h (fun i ↦ (a i).bit u)

end
end TopologyByExample.InjectiveGroup
