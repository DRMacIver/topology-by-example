/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Limit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Matching individual steps of the turning words

The two route times may move in the same or in opposite directions. Matching the
two successive pairs of letters suffices, thanks to the common timing chosen
for all the radial passages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

/-- Tolerance allowed between the two positions at level `n`. -/
def tolerance (n : ℕ) : ℝ := 1 / (blocks n : ℝ)

theorem tolerance_pos (n : ℕ) : 0 < tolerance n := by
  have h := blocks_pos n
  unfold tolerance
  positivity

/-- Letters on the same arm, at most one shade apart. -/
def Matched (n : ℕ) (p q : Peak) := p.arm = q.arm ∧ |p.t - q.t| ≤ tolerance n

variable {n i j k l : ℕ} {d e : Arm}

theorem Matched.refl (n : ℕ) (p : Peak) : Matched n p p :=
  ⟨rfl, by simpa using (tolerance_pos n).le⟩

theorem Matched.stem_step (hi : i < blocks n) (j : ℕ) :
    Matched n (stem n i j) (stem n (i + 1) j) := by
  by_cases hj : j = 1
  · rw [hj]
    refine ⟨by simp, ?_⟩
    rw [stem_one, stem_one, abs_sub_comm]
    exact shade_step hi
  · rw [stem_full hj, stem_full hj]
    exact .refl _ _

theorem Matched.arc {p q p' q' : Peak} (h : Matched n p p') (h' : Matched n q q')
    {s : ℝ} (hs : s ∈ Icc 0 2) :
    Near (tolerance n) (Hoehn.arc p q s) (Hoehn.arc p' q' s) := by
  unfold Hoehn.arc
  split
  · exact p.near_radius h.1 h.2 (by linarith [hs.1])
  · exact q.near_radius h'.1 h'.2 (by linarith [hs.2])

/-- Admissible pairs of route times. -/
def square (n : ℕ) (d e : Arm) : Set (ℝ × ℝ) :=
  {z | z.1 ∈ Icc 0 (total n d) ∧ z.2 ∈ Icc 0 (total n e) ∧
    Near (tolerance n) (track n d z.1) (track n e z.2)}

/-- A simultaneous path between two pairs of letters. -/
def Sync (n : ℕ) (d e : Arm) (j k l m : ℕ) : Prop :=
  JoinedIn (square n d e) (2 * (j : ℝ), 2 * (k : ℝ)) (2 * (l : ℝ), 2 * (m : ℝ))

namespace Sync

variable {m p q : ℕ}

theorem trans (h : Sync n d e j k l m) (h' : Sync n d e l m p q) : Sync n d e j k p q :=
  JoinedIn.trans h h'

theorem symm (h : Sync n d e j k l m) : Sync n d e l m j k := JoinedIn.symm h

theorem swap (h : Sync n d e j k l m) : Sync n e d k j m l := by
  apply (JoinedIn.map h continuous_swap.continuousOn).mono
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨hz.2.1, hz.1, hz.2.2.symm⟩

theorem refl (hj : j ≤ last n d) (hk : k ≤ last n e)
    (h : Matched n (word n d j) (word n e k)) : Sync n d e j k j k := by
  apply JoinedIn.refl
  refine ⟨⟨by positivity, letter_bound _ _ hj⟩, ⟨by positivity, letter_bound _ _ hk⟩, ?_⟩
  change Near _ (track _ _ (2 * (j : ℝ))) (track _ _ (2 * (k : ℝ)))
  rw [track_letter hj, track_letter hk]
  simpa [Peak.point] using (word n d j).near_radius h.1 h.2 (s := 1) le_rfl

private theorem step_mem (hj : j < last n d) {r : ℝ} (hr : r ∈ Icc 0 2) :
    2 * (j : ℝ) + r ∈ Icc 0 (total n d) := by
  have he := letter_bound _ _ (show j + 1 ≤ last n d from hj)
  push_cast at he
  exact ⟨add_nonneg (by positivity) hr.1, by linarith [hr.2]⟩

theorem parallel (hj : j < last n d) (hk : k < last n e)
    (h : Matched n (word n d j) (word n e k))
    (h' : Matched n (word n d (j + 1)) (word n e (k + 1))) :
    Sync n d e j k (j + 1) (k + 1) := by
  let f (u : unitInterval) := (2 * (j : ℝ) + 2 * u.val, 2 * (k : ℝ) + 2 * u.val)
  refine ⟨⟨⟨f, by unfold f; fun_prop⟩, by simp [f], by simp [f, mul_add]⟩, ?_⟩
  intro u
  have hr : 2 * u.val ∈ Icc (0 : ℝ) 2 := ⟨by linarith [u.property.1], by linarith [u.property.2]⟩
  change f u ∈ square _ _ _
  refine ⟨step_mem hj hr, step_mem hk hr, ?_⟩
  dsimp only [f]
  rw [track_step hj hr, track_step hk hr]
  exact h.arc h' hr

theorem opposite (hj : j < last n d) (hk : k < last n e)
    (h : Matched n (word n d j) (word n e (k + 1)))
    (h' : Matched n (word n d (j + 1)) (word n e k)) :
    Sync n d e j (k + 1) (j + 1) k := by
  let f (u : unitInterval) := (2 * (j : ℝ) + 2 * u.val, 2 * (k : ℝ) + (2 - 2 * u.val))
  refine ⟨⟨⟨f, by unfold f; fun_prop⟩, by simp [f, mul_add], by simp [f, mul_add]⟩, ?_⟩
  intro u
  have hr : 2 * u.val ∈ Icc (0 : ℝ) 2 := ⟨by linarith [u.property.1], by linarith [u.property.2]⟩
  have hr' : 2 - 2 * u.val ∈ Icc (0 : ℝ) 2 := ⟨by linarith [hr.2], by linarith [hr.1]⟩
  change f u ∈ square _ _ _
  refine ⟨step_mem hj hr, step_mem hk hr', ?_⟩
  dsimp only [f]
  rw [track_step hj hr, track_step hk hr', arc_reverse]
  exact h.arc h' hr

end Sync

end TopologyByExample.Hoehn
