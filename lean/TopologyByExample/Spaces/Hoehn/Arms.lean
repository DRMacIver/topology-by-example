/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Blocks
import Mathlib.Tactic.Linarith

/-!
# Simultaneous motion along two arms

Every full arm can be traversed in synchrony with the blue arm. The only
shortened visits of the next route are on blue itself, so they can be matched
exactly with the identical partial motion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

private theorem stem_type (n i j : ℕ) : (stem n i j).arm = blue ∨ (stem n i j).t = 1 := by
  unfold stem
  split
  · exact .inl rfl
  · exact .inr rfl

theorem word_type (n : ℕ) (d : Arm) (j : ℕ) :
    (word n d j).arm = blue ∨ (word n d j).t = 1 := by
  have h (i : ℕ) : (initialPart n d i j).arm = blue ∨ (initialPart n d i j).t = 1 := by
    induction i with
    | zero =>
      rw [initialPart]
      split
      · exact .inr rfl
      · exact stem_type _ _ _
    | succ i ih =>
      rw [initialPart]
      split
      · exact ih
      · split <;> exact stem_type _ _ _
  rw [word]
  split
  · exact .inr rfl
  · split
    · exact h _
    · exact stem_type _ _ _

/-- Pairs of input radii on the designated arm and the reference blue arm. -/
def radialSquare (n : ℕ) (p : Peak) : Set (ℝ × ℝ) :=
  {z | z.1 ∈ Icc 0 (1 + p.t) ∧ z.2 ∈ Icc 0 2 ∧
    Near (tolerance n) (fold n (leg p.arm z.1)) (fold n (leg blue z.2))}

private theorem blue_match (n : ℕ) (p : Peak) (hp : p.arm = blue) :
    JoinedIn (radialSquare n p) (1 + p.t, 1 + p.t) (0, 0) := by
  let f (u : unitInterval) := ((1 - u.val) * (1 + p.t), (1 - u.val) * (1 + p.t))
  refine ⟨⟨⟨f, by unfold f; fun_prop⟩, by simp [f], by simp [f]⟩, ?_⟩
  intro u
  have h : (1 - u.val) * (1 + p.t) ∈ Icc (0 : ℝ) (1 + p.t) :=
    ⟨mul_nonneg (by linarith [u.property.2]) (by linarith [p.pos]),
      mul_le_of_le_one_left (by linarith [p.pos]) (by linarith [u.property.1])⟩
  change f u ∈ radialSquare _ _
  exact ⟨h, ⟨h.1, by linarith [h.2, p.le]⟩, .inl (by rw [hp])⟩

private theorem tip_match (n : ℕ) (p : Peak) (hp : p.t = 1) :
    JoinedIn (radialSquare n p) (1 + p.t, 1 + p.t) (0, 0) := by
  let f (z : ℝ × ℝ) := (input n p.arm z.1, input n blue z.2)
  have hc : Continuous f := by unfold f; fun_prop
  have h := JoinedIn.map (Sync.full n p.arm blue) hc.continuousOn
  have h₀ : f (2 * ((0 : ℕ) : ℝ), 2 * ((0 : ℕ) : ℝ)) = (1 + p.t, 1 + p.t) := by
    norm_num [f, hp]
  have h₁ : f (2 * (last n p.arm : ℝ), 2 * (last n blue : ℝ)) = (0, 0) := by
    change (input n p.arm (total n p.arm), input n blue (total n blue)) = _
    rw [input_end, input_end]
  rw [h₀, h₁] at h
  apply h.mono
  rintro _ ⟨z, ⟨hx, hy, hz⟩, rfl⟩
  refine ⟨?_, input_mem _ _ hy, ?_⟩
  · rw [hp, show (1 : ℝ) + 1 = 2 by norm_num]
    exact input_mem _ _ hx
  · dsimp only [f]
    rwa [fold_input hx, fold_input hy]

/-- A partial or complete visit can be matched with one on the blue arm. -/
theorem arm_match (n m : ℕ) (d : Arm) (j : ℕ) :
    let p := word m d j
    JoinedIn (radialSquare n p) (1 + p.t, 1 + p.t) (0, 0) := by
  rcases word_type m d j with h | h
  · exact blue_match _ _ h
  · exact tip_match _ _ h

end TopologyByExample.Hoehn
