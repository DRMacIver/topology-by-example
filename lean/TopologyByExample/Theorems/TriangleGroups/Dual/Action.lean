/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Resolution
public import TopologyByExample.Theorems.TriangleGroups.Dual.Translation

/-!
# Free actions on products of two triangle complexes

Suppose an element mapping to conjugates of vertex rotations in
both factors must be the identity. Then all the bases of the product
resolution carry free actions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Product

variable {t u : Signature}

/-- Translate all the product cells. -/
def move (d : t.D) (e : u.D) : ∀ n, Cells t u n → Cells t u n
  | 0 => Prod.map (tr₀ d) (tr₀ e)
  | 1 => Sum.map (Prod.map (tr₁ d) (tr₀ e)) (Prod.map (tr₀ d) (tr₁ e))
  | 2 => Sum.map (Prod.map (tr₂ d) (tr₀ e))
    (Sum.map (Prod.map (tr₁ d) (tr₁ e)) (Prod.map (tr₀ d) (tr₂ e)))
  | 3 => Sum.map (Prod.map (tr₂ d) (tr₁ e)) (Prod.map (tr₁ d) (tr₂ e))
  | 4 => Prod.map (tr₂ d) (tr₂ e)
  | _ + 5 => id

theorem move_one (n) (x : Cells t u n) : move 1 1 n x = x := by
  match n with
  | 0 => change C₀ t u at x; simp [move, Prod.map]
  | 1 => change C₁ t u at x; cases x <;> simp [move, Prod.map]
  | 2 =>
    change C₂ t u at x
    rcases x with x | x | x <;> simp [move, Prod.map]
  | 3 => change C₃ t u at x; cases x <;> simp [move, Prod.map]
  | 4 => change C₄ t u at x; simp [move, Prod.map]
  | _ + 5 => rfl

theorem move_mul (d d' : t.D) (e e' : u.D) (n) (x : Cells t u n) :
    move (d * d') (e * e') n x = move d e n (move d' e' n x) := by
  match n with
  | 0 => change C₀ t u at x; simp [move, Prod.map]
  | 1 => change C₁ t u at x; cases x <;> simp [move, Prod.map]
  | 2 =>
    change C₂ t u at x
    rcases x with x | x | x <;> simp [move, Prod.map]
  | 3 => change C₃ t u at x; cases x <;> simp [move, Prod.map]
  | 4 => change C₄ t u at x; simp [move, Prod.map]
  | _ + 5 => rfl

theorem move_fixed {d : t.D} {e : u.D} {n} {x : Cells t u n}
    (h : move d e n x = x) : AtCorner d ∧ AtCorner e := by
  match n with
  | 0 =>
    change C₀ t u at x
    exact ⟨tr₀_fixed (congrArg Prod.fst h), tr₀_fixed (congrArg Prod.snd h)⟩
  | 1 =>
    change C₁ t u at x
    rcases x with x | x
    · exact ⟨tr₁_fixed (congrArg Prod.fst (Sum.inl.inj h)),
        tr₀_fixed (congrArg Prod.snd (Sum.inl.inj h))⟩
    · exact ⟨tr₀_fixed (congrArg Prod.fst (Sum.inr.inj h)),
        tr₁_fixed (congrArg Prod.snd (Sum.inr.inj h))⟩
  | 2 =>
    change C₂ t u at x
    rcases x with x | x | x
    · exact ⟨tr₂_fixed (congrArg Prod.fst (Sum.inl.inj h)),
        tr₀_fixed (congrArg Prod.snd (Sum.inl.inj h))⟩
    · exact ⟨tr₁_fixed (congrArg Prod.fst (Sum.inl.inj (Sum.inr.inj h))),
        tr₁_fixed (congrArg Prod.snd (Sum.inl.inj (Sum.inr.inj h)))⟩
    · exact ⟨tr₀_fixed (congrArg Prod.fst (Sum.inr.inj (Sum.inr.inj h))),
        tr₂_fixed (congrArg Prod.snd (Sum.inr.inj (Sum.inr.inj h)))⟩
  | 3 =>
    change C₃ t u at x
    rcases x with x | x
    · exact ⟨tr₂_fixed (congrArg Prod.fst (Sum.inl.inj h)),
        tr₁_fixed (congrArg Prod.snd (Sum.inl.inj h))⟩
    · exact ⟨tr₁_fixed (congrArg Prod.fst (Sum.inr.inj h)),
        tr₂_fixed (congrArg Prod.snd (Sum.inr.inj h))⟩
  | 4 =>
    change C₄ t u at x
    exact ⟨tr₂_fixed (congrArg Prod.fst h), tr₂_fixed (congrArg Prod.snd h)⟩
  | _ + 5 => exact Empty.elim x

/-- Two compatible actions with simultaneous vertex stabilizers trivial. -/
structure Diagram (t u : Signature) (G : Type) [Group G] where
  /-- The left action in the first factor. -/
  a : G →* t.D
  /-- The left action in the second factor. -/
  b : G →* u.D
  /-- No nonidentity element fixes a vertex in each factor. -/
  free : ∀ g, AtCorner (a g) → AtCorner (b g) → g = 1

namespace Diagram

variable {G : Type} [Group G] (R : Diagram t u G)

/-- The induced action in each degree. -/
@[instance_reducible] def act (n) : MulAction G (Cells t u n) where
  smul g := move (R.a g) (R.b g) n
  one_smul x := by
    change move (R.a 1) (R.b 1) n x = _
    rw [map_one, map_one]
    exact move_one _ _
  mul_smul g h x := by
    change move (R.a (g * h)) (R.b (g * h)) n x = _
    rw [map_mul, map_mul]
    exact move_mul _ _ _ _ _ _

theorem free_action (n) : letI := R.act n; IsCancelSMul G (Cells t u n) := by
  let _ := R.act n
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g x h
  exact (move_fixed (d := R.a g) (e := R.b g) (n := n) (x := x) h).elim (R.free g)

/-- There are finitely many orbits on pairs of chambers. -/
def Cocompact : Prop :=
  ∃ S : Set (t.W × u.W), S.Finite ∧
    ∀ w, ∃ x ∈ S, ∃ g, ((R.a g).val, (R.b g).val) * x = w

end Diagram

end TopologyByExample.TriangleGroups.Dual
