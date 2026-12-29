/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.PathClass
public import TopologyByExample.Spaces.Octagon.Thirds

/-!
# The class of a loop with a radial approach

Inserting a path to the base point and traversing it backwards on the
return does not change a homology class. Shrink the inserted paths to
their common endpoint, then undo the pauses at both ends of the loop.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel Thirds

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x y : X}

/-- A loop compared to the constant loop. -/
def loopClass (p : Path x x) : H X 1 := difference p (.refl x)

theorem loopClass_map (f : C(X, Y)) (p : Path x x) :
    hmap f 1 (loopClass p) = loopClass (p.map f.continuous) := by
  rw [loopClass, difference_map]
  rfl

theorem loopClass_homotopy {p : Path x x} {q : Path y y} (h : C(I × I, X))
    (h₀ : ∀ s, h (0, s) = h (1, s))
    (hp : ∀ t, h (t, 0) = p t) (hq : ∀ t, h (t, 1) = q t) :
    loopClass p = loopClass q := by
  let u (i : Bool) (s t : I) := if i then h (0, s) else h (t, s)
  have he : (pair p (.refl x)).Homotopic (pair q (.refl y)) := by
    apply Parallel.homotopic u
    · rintro (_ | _) <;> simp only [u, Bool.false_eq_true, ↓reduceIte] <;> fun_prop
    · intro s i j
      simp [u]
    · intro s i j
      simp [u, h₀]
    · rintro (_ | _) t <;> simp [u, hp]
    rintro (_ | _) t <;> simp [u, hq]
  rw [loopClass, loopClass, difference, difference, hmap_homotopic he]

theorem loopClass_reparam (p : Path x x) (f : C(I, I)) (h₀ : f 0 = 0) (h₁ : f 1 = 1) :
    loopClass (p.reparam f f.continuous h₀ h₁) = loopClass p := by
  let h := Path.Homotopy.reparam p f f.continuous h₀ h₁
  symm
  apply loopClass_homotopy ⟨fun z ↦ h (z.2, z.1), h.continuous.comp continuous_swap⟩
  · intro s
    exact (h.source s).trans (h.target s).symm
  · exact h.apply_zero
  exact h.apply_one

/-- The loop is traversed on the middle third and paused on the two outer thirds. -/
def paused : C(I, I) :=
  ⟨fun t ↦ clip (3 * t.val - 1), by fun_prop⟩

theorem paused_lower (t : I) : paused (lower t) = 0 := by
  apply projIcc_of_le_left zero_le_one
  rw [lower_val]
  linarith [t.property.2]

theorem paused_upper (t : I) : paused (upper t) = 1 := by
  apply projIcc_of_right_le zero_le_one
  rw [upper_val]
  linarith [t.property.2]

theorem paused_central (t : I) : paused (central t) = t := by
  change clip (3 * (central t).val - 1) = t
  rw [central_val, show 3 * ((1 + t.val) / 3) - 1 = t.val by ring, clip_val]

theorem paused_zero : paused 0 = 0 := by rw [← lower_zero, paused_lower, lower_zero]
theorem paused_one : paused 1 = 1 := by rw [← upper_zero, paused_upper, upper_zero]

theorem loopClass_radial (u : Path x x) (p : Path y y) (r : C(I, X))
    (h₀ : ∀ t, u (lower t) = r t) (h₁ : ∀ t, u (upper t) = r t)
    (hc : ∀ t, u (central t) = p t) : loopClass u = loopClass p := by
  have hr : r 1 = y := by rw [← h₀, ← central_zero, hc, p.source]
  let l : C(I × I, X) := ⟨fun z ↦ r (max z.1 z.2), by fun_prop⟩
  let m : C(I × I, X) := ⟨fun z ↦ p z.1, by fun_prop⟩
  have hl (s : I) : l (1, s) = m (0, s) := by
    change r (max 1 s) = p 0
    rw [max_eq_left unitInterval.le_one', hr, p.source]
  have hm (s : I) : l (1, s) = m (1, s) := by
    change r (max 1 s) = p 1
    rw [max_eq_left unitInterval.le_one', hr, p.target]
  let h := paste l m l hl hm
  rw [← loopClass_reparam p paused paused_zero paused_one]
  apply loopClass_homotopy h
  · intro s
    unfold h
    rw [← lower_zero, ← upper_zero, paste_lower, paste_upper]
  · intro t
    unfold h
    rcases cases_time t with ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨s, rfl⟩
    · rw [paste_lower, h₀]
      exact congrArg r (max_eq_left unitInterval.nonneg')
    · rw [paste_central, hc]
      rfl
    rw [paste_upper, h₁]
    exact congrArg r (max_eq_left unitInterval.nonneg')
  intro t
  change paste l m l hl hm (t, 1) = p (paused t)
  rcases cases_time t with ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨s, rfl⟩
  · rw [paste_lower, paused_lower, p.source]
    exact (congrArg r (max_eq_right unitInterval.le_one')).trans hr
  · rw [paste_central, paused_central]
    rfl
  rw [paste_upper, paused_upper, p.target]
  exact (congrArg r (max_eq_right unitInterval.le_one')).trans hr

end TopologyByExample.CWOctagon
