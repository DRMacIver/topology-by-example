/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.CategoryTheory.Groupoid.FreeGroupoidOfCategory
public import Mathlib.CategoryTheory.Groupoid.VertexGroup
public import Mathlib.CategoryTheory.SingleObj
public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.GroupTheory.FinitelyPresentedGroup
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Tactic.DeriveFintype

/-!
# Test
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.PresentationModel

universe u

variable {S R : Type u}

/-- The points of the bouquet of pseudocircles. -/
inductive Bouquet (S : Type u) : Type u
  | base
  | low (s : S)
  | up (e : Bool) (s : S)
  deriving Fintype

namespace Bouquet

/-- The order of the bouquet. -/
protected def Le : Bouquet S → Bouquet S → Prop
  | base, base => True
  | base, low _ => False
  | base, up _ _ => True
  | low _, base => False
  | low s, low t => s = t
  | low s, up _ t => s = t
  | up _ _, base => False
  | up _ _, low _ => False
  | up e s, up e' t => e = e' ∧ s = t

instance : PartialOrder (Bouquet S) where
  le := Bouquet.Le
  le_refl x := by cases x <;> simp [Bouquet.Le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp +contextual [Bouquet.Le]
  le_antisymm x y := by
    cases x <;> cases y <;> simp +contextual [Bouquet.Le]

lemma le_def {x y : Bouquet S} : x ≤ y ↔ Bouquet.Le x y := Iff.rfl

end Bouquet

/-- The image in the bouquet of the four points of the cylinder over one letter `(s, ε)`. -/
def img (a : S × Bool) : Fin 4 → Bouquet S
  | 0 => .base
  | 1 => .up a.2 a.1
  | 2 => .low a.1
  | 3 => .up (!a.2) a.1

/-- The order on the cycle of `4 n` points: `(j, k) ≤ (j', k')`. -/
def CycLe (n j : ℕ) (k : Fin 4) (j' : ℕ) (k' : Fin 4) : Prop :=
  (j = j' ∧ k = k') ∨ (j = j' ∧ k = 0 ∧ k' = 1) ∨ (j = j' ∧ k = 2 ∧ k' = 1) ∨
    (j = j' ∧ k = 2 ∧ k' = 3) ∨ ((j' + 1) % n = j ∧ k = 0 ∧ k' = 3)

namespace CycLe

variable {n j j' j'' : ℕ} {k k' k'' : Fin 4}

lemma refl : CycLe n j k j k := Or.inl ⟨rfl, rfl⟩

/-- A strict relation of the cycle ends at an odd index. -/
lemma odd_of_ne (h : CycLe n j k j' k') (hne : ¬(j = j' ∧ k = k')) : k' = 1 ∨ k' = 3 := by
  rcases h with h | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩
  exacts [absurd h hne, .inl rfl, .inl rfl, .inr rfl, .inr rfl]

/-- A strict relation of the cycle starts at an even index. -/
lemma even_of_ne (h : CycLe n j k j' k') (hne : ¬(j = j' ∧ k = k')) : k = 0 ∨ k = 2 := by
  rcases h with h | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩
  exacts [absurd h hne, .inl rfl, .inr rfl, .inr rfl, .inl rfl]

lemma trans (h₁ : CycLe n j k j' k') (h₂ : CycLe n j' k' j'' k'') : CycLe n j k j'' k'' := by
  by_cases e₁ : j = j' ∧ k = k'
  · obtain ⟨rfl, rfl⟩ := e₁; exact h₂
  by_cases e₂ : j' = j'' ∧ k' = k''
  · obtain ⟨rfl, rfl⟩ := e₂; exact h₁
  rcases h₁.odd_of_ne e₁ with rfl | rfl <;> rcases h₂.even_of_ne e₂ with h | h <;>
    exact absurd h (by decide)

lemma antisymm (h₁ : CycLe n j k j' k') (h₂ : CycLe n j' k' j k) : j = j' ∧ k = k' := by
  by_contra e₁
  have e₂ : ¬(j' = j ∧ k' = k) := fun h ↦ e₁ ⟨h.1.symm, h.2.symm⟩
  rcases h₁.odd_of_ne e₁ with rfl | rfl <;> rcases h₂.even_of_ne e₂ with h | h <;>
    exact absurd h (by decide)

end CycLe

variable (w : R → List (S × Bool))

/-- The points of the presentation model of the words `w`. -/
inductive Pt : Type u
  | ofB (x : Bouquet S)
  | cyc (r : R) (j : Fin (w r).length) (k : Fin 4)
  | cone (r : R)
  deriving Fintype

namespace Pt

variable {w}

/-- The order of the presentation model. -/
protected def Le : Pt w → Pt w → Prop
  | ofB x, ofB y => x ≤ y
  | ofB _, cyc .. => False
  | ofB _, cone _ => False
  | cyc r j k, ofB y => img (w r)[j] k ≤ y
  | cyc r j k, cyc r' j' k' => r = r' ∧ CycLe (w r).length j k j' k'
  | cyc r _ _, cone r' => r = r'
  | cone _, ofB _ => False
  | cone _, cyc .. => False
  | cone r, cone r' => r = r'

lemma img_mono {r : R} {j j' : Fin (w r).length} {k k' : Fin 4}
    (h : CycLe (w r).length j k j' k') : img (w r)[j] k ≤ img (w r)[j'] k' := by
  rcases h with ⟨h1, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨-, rfl, rfl⟩
  · rw [Fin.ext h1]
  all_goals try rw [Fin.ext h1]
  all_goals simp [img, Bouquet.le_def, Bouquet.Le]

instance : PartialOrder (Pt w) where
  le := Pt.Le
  le_refl x := by
    cases x <;> simp [Pt.Le, CycLe]
  le_trans x y z h₁ h₂ := by
    cases x <;> cases y <;> cases z <;> (try exact (h₁ : False).elim) <;>
      (try exact (h₂ : False).elim)
    case ofB.ofB.ofB => exact le_trans (α := Bouquet S) h₁ h₂
    case cyc.ofB.ofB => exact le_trans (α := Bouquet S) h₁ h₂
    case cyc.cyc.ofB =>
      obtain ⟨rfl, h₁⟩ := h₁
      exact (img_mono h₁).trans h₂
    case cyc.cyc.cyc =>
      obtain ⟨rfl, h₁⟩ := h₁
      obtain ⟨rfl, h₂⟩ := h₂
      exact ⟨rfl, h₁.trans h₂⟩
    case cyc.cyc.cone => exact h₁.1.trans h₂
    case cyc.cone.cone => exact h₁.trans h₂
    case cone.cone.cone => exact h₁.trans h₂
  le_antisymm x y h₁ h₂ := by
    cases x <;> cases y <;> (try exact (h₁ : False).elim) <;> (try exact (h₂ : False).elim)
    case ofB.ofB => rw [le_antisymm (α := Bouquet S) h₁ h₂]
    case cyc.cyc =>
      obtain ⟨rfl, h₁⟩ := h₁
      obtain ⟨h, rfl⟩ := h₁.antisymm h₂.2
      rw [Fin.ext h]
    case cone.cone => rw [(h₁ : _ = _)]

end Pt

end TopologyByExample.FinitePoset.PresentationModel
