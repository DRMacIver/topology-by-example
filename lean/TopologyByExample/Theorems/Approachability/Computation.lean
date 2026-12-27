/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Sketch

/-!
# Determinacy and bounds for finite computations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

namespace Sketch

variable {T : Type} [LinearOrder T] {D : ℕ → Query} {M : Frame T}
    {S H : Set T} {p v w u z : List T} {a b : Sketch}

theorem Run.join (h : a.Run M D S p v w) (g : b.Run M D S p u z) :
    (a.join b).Run M D S p (v ++ u) (w ++ z) := by
  rw [Run, ← h.shape.1, ← h.shape.2, List.take_left, List.take_left,
    List.drop_left, List.drop_left]
  exact ⟨h, g⟩

theorem Run.unique (h : a.Run M D S p v w) (g : a.Run M D H p v z) : w = z := by
  induction a generalizing v w z with
  | nil | input => exact h.2.trans g.2.symm
  | param _ => exact h.2.2.trans g.2.2.symm
  | join a b ih jh =>
    calc
      w = w.take a.width ++ w.drop a.width := (List.take_append_drop _ _).symm
      _ = z.take a.width ++ z.drop a.width := by rw [ih h.1 g.1, jh h.2 g.2]
      _ = z := List.take_append_drop _ _
  | step _ _ _ _ _ ih =>
    obtain ⟨x, _, _, hx, y, hy, _, hf, he⟩ := h
    obtain ⟨x', _, _, hx', y', hy', _, hf', he'⟩ := g
    obtain rfl := ih hx hx'
    obtain rfl := hf.unique hf' (hy.trans hy'.symm)
    exact he.2.trans he'.2.symm

theorem Run.mono (h : a.Run M D S p v w) (hs : S ⊆ H) : a.Run M D H p v w := by
  induction a generalizing v w with
  | nil | input | param => exact h
  | join _ _ ih jh => exact ⟨ih h.1, jh h.2⟩
  | step _ _ _ _ _ ih =>
    obtain ⟨x, hx, hi, he, y, hy, hu, hf⟩ := h
    exact ⟨x, hx, hi.mono hs, ih he, y, hy, hu.mono hs, hf⟩

theorem Run.inside (h : a.Run M D S p v w) (hp : Inside M.carrier p)
    (hv : Inside M.carrier v) : Inside M.carrier w := by
  induction a generalizing v w with
  | nil => rw [h.2]; exact inside_nil _
  | input => rwa [h.2]
  | param => exact h.2.2.symm ▸ hp.select _
  | join a b ih jh =>
    have hi := ih h.1 (fun _ hx ↦ hv _ (List.mem_of_mem_take hx))
    have hj := jh h.2 (fun _ hx ↦ hv _ (List.mem_of_mem_drop hx))
    rw [← List.take_append_drop a.width w]
    exact inside_append.mpr ⟨hi, hj⟩
  | step =>
    obtain ⟨_, _, _, _, _, _, _, hf, hs⟩ := h
    exact hs.2.symm ▸ hf.inside.select _

end Sketch

end TopologyByExample.Approachability
