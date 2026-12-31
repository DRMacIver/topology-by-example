/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Model
public import TopologyByExample.Theorems.FixedPointCubical.Inactive

/-!
# Active directions of a local figure

A sign matters if changing it alone can change membership. Upon
restriction to a nearby point, only relevant levels still passing
through that point can survive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {u v : Dir → Prop} {d e : Dir} {i j : Axis}

open Function

/-- The direction predicate depends on this coordinate. -/
def Active (u : Dir → Prop) (i : Axis) : Prop :=
  ¬∀ d t, u (update d i t) ↔ u d

theorem inactive (h : ¬Active u i) (d : Dir) (t : Option Bool) :
    u (update d i t) ↔ u d := not_not.mp h d t

theorem active_congr (h : ∀ i, Active u i → d i = e i) : u d ↔ u e := by
  have step (a : Dir) (i : Axis) (hi : a i = d i) : u (update a i (e i)) ↔ u a := by
    by_cases hu : Active u i
    · rw [← h i hu, ← hi, update_eq_self]
    exact inactive hu ..
  have hc : update (update (update d 0 (e 0)) 1 (e 1)) 2 (e 2) = e := by
    exact (cyclic 0).ext rfl rfl rfl
  rw [← hc]
  exact ((step _ 2 (by simp)).trans ((step _ 1 (by simp)).trans (step _ 0 rfl))).symm

theorem refine_update (d e : Dir) (i : Axis) (t : Option Bool) :
    refineDir d (update e i t) = update (refineDir d e) i ((d i).or t) := by
  funext j
  by_cases hj : j = i
  · subst j
    rw [update_self, refineDir, update_self]
  rw [update_of_ne hj, refineDir, update_of_ne hj]
  rfl

theorem Active.restrict (h : Active (fun e ↦ u (refineDir d e)) i) :
    Active u i ∧ d i = none := by
  constructor
  · by_contra hn
    exact h fun e t ↦ by simp only [refine_update, inactive hn]
  cases hi : d i with
  | none => rfl
  | some b =>
    apply False.elim
    apply h
    intro e t
    dsimp only
    rw [refine_update, hi]
    have he : update (refineDir d e) i ((some b).or t) = refineDir d e := by
      have he' : refineDir d e i = (some b).or t := by rw [refineDir, hi]; rfl
      rw [← he', update_eq_self]
    rw [he]

theorem Model.active (h : Model π S x u) (hp : Sheet π) :
    ∀ᶠ y in 𝓝 x, ∀ i, Active (figure π S y) i → Active u i ∧ π x i = π y i := by
  filter_upwards [h.near hp] with y hy i hi
  rw [hy] at hi
  exact ⟨hi.restrict.1, dir_eq.mp hi.restrict.2⟩

theorem active_mass (h : mass u ≠ 0) (i : Axis) : Active u i :=
  fun hn ↦ h (mass_inactive i hn)

theorem active_and (h : Active (fun d ↦ u d ∧ v d) i) : Active u i ∨ Active v i := by
  by_contra! hn
  exact h fun d t ↦ and_congr (inactive hn.1 ..) (inactive hn.2 ..)

theorem active_or (h : Active (fun d ↦ u d ∨ v d) i) : Active u i ∨ Active v i := by
  by_contra! hn
  exact h fun d t ↦ or_congr (inactive hn.1 ..) (inactive hn.2 ..)

theorem not_active (b : Prop) (i : Axis) : ¬Active (fun _ ↦ b) i :=
  fun h ↦ h fun _ _ ↦ Iff.rfl

end TopologyByExample.FixedPointIndex.Cubical
