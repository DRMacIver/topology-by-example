/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransitiveWreath.Group
import Mathlib.Tactic

/-!
# The action on a power and a copy of the original space

Label the coordinates by countably many copies of every point, with one
extra position. Changing the label at that position merely permutes the
coordinates. Acting there alone recovers the given action.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.TransitiveWreath

open Opit2Ch38To55

variable {G I X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]

/-- The wreath product action on the full power. -/
def move (act : G → X → X) (w : Wreath G I) (p : I → X) (i : I) :=
  act (w.val i) (p (w.perm⁻¹ i))

theorem isAction {act : G → X → X} (ha : IsGAction act) :
    IsGAction (move (I := I) act) := by
  refine ⟨continuous_pi fun i ↦ ?_, ?_, ?_⟩
  · exact ha.1.comp ((((continuous_apply i).comp Wreath.continuous_val).comp
      continuous_fst).prodMk
        (Wreath.vary continuous_fst (fun p ↦ p⁻¹ i) continuous_snd))
  · intro p
    funext i
    simp [move, ha.2.1]
  · intro g h p
    funext i
    simp [move, ha.2.2, Equiv.Perm.mul_apply]

/-- Coordinates of the power used for X. -/
abbrev Index (X : Type) := Option (X × ℕ)

/-- Include the group at the extra position. -/
def atExtra (X : Type) : G →* Wreath G (Index X) where
  toFun g := ⟨fun i ↦ i.elim g (fun _ ↦ 1), 1⟩
  map_one' := by ext i <;> cases i <;> simp
  map_mul' g h := by ext i <;> cases i <;> simp

omit [TopologicalSpace X] in
theorem continuous_extra : Continuous (atExtra (G := G) X) := by
  let : TopologicalSpace (Equiv.Perm (Index X)) := ⊥
  apply Wreath.continuous_iff.mpr
  refine ⟨?_, continuous_const⟩
  rintro (_ | i)
  · exact continuous_id
  · exact continuous_const

/-- The tuple with x at the extra position. -/
def tuple (x : X) (i : Index X) : X := i.elim x Prod.fst

theorem continuous_tuple : Continuous (tuple (X := X)) := by
  apply continuous_pi
  rintro (_ | i)
  · exact continuous_id
  · exact continuous_const

theorem extra_tuple {act : G → X → X} (ha : IsGAction act) (g : G) (x : X) :
    move act (atExtra X g) (tuple x) = tuple (act g x) := by
  funext i
  cases i with
  | none => rfl
  | some p => exact ha.2.1 p.1

/-- Absorb the extra position by shifting one row. -/
def shift (x : X) [DecidableEq X] : Index X → X × ℕ
  | none => (x, 0)
  | some (y, n) => (y, if y = x then n + 1 else n)

omit [TopologicalSpace X] in
theorem bijective_shift (x : X) [DecidableEq X] : Function.Bijective (shift x) := by
  constructor
  · rintro (_ | ⟨y, n⟩) (_ | ⟨z, m⟩) he
    · rfl
    · simp [shift] at he
      simp [← he.1] at he
    · simp [shift] at he
      simp [he.1] at he
    · obtain ⟨rfl, h⟩ := Prod.mk.inj he
      by_cases hy : y = x <;> simp_all
  · rintro ⟨y, n⟩
    by_cases hy : y = x
    · subst y
      cases n with
      | zero => exact ⟨none, rfl⟩
      | succ n => exact ⟨some (x, n), by simp [shift]⟩
    exact ⟨some (y, n), by simp [shift, hy]⟩

theorem in_orbit {act : G → X → X} (ha : IsGAction act) (x y : X) :
    ∃ w : Wreath G (Index X), move act w (tuple x) = tuple y := by
  classical
  let e (z : X) := Equiv.ofBijective (shift z) (bijective_shift z)
  have he (z : X) (i : Index X) : tuple z i = (e z i).1 := by cases i <;> rfl
  let p := (e x).trans (e y).symm
  refine ⟨⟨fun _ ↦ 1, p⟩, ?_⟩
  funext i
  change act 1 (tuple x ((e x).symm (e y i))) = tuple y i
  rw [ha.2.1, he x, he y, Equiv.apply_symm_apply]

end TopologyByExample.OpenProblems.Resolved.TransitiveWreath
