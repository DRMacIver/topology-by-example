/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.WellFounded

/-!
# A rigid poset over a well-order

Let `W` be a linearly ordered set. The poset `TopologyByExample.GadgetPoset W` has a point `v a`
for each `a : W` and, for each pair `a < b`, two points `m a b < v b` and `n a b < m a b`, with
also `n a b < v a`.

* Every point has finitely many points above it (`TopologyByExample.GadgetPoset.finite_Ici`).
* An order automorphism preserves the maximal points `v a`, the points `n a b` (minimal, not
  maximal) and the points `m a b` (neither). The gadget over a pair `a < b` records which of
  `v a`, `v b` is the larger, so when `W` is well-ordered the induced permutation of `W` is
  strictly monotone in both directions, hence the identity, and then the automorphism is the
  identity (`TopologyByExample.GadgetPoset.eq_refl`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- The points of the poset: a vertex `v a` for each `a`, and two points `m a b`, `n a b` for each
pair `a < b`. -/
inductive GadgetPoset (W : Type) [LT W] : Type
  /-- The vertex attached to `a`. -/
  | v (a : W) : GadgetPoset W
  /-- The middle point of the pair `a < b`, below `v b`. -/
  | m (a b : W) (h : a < b) : GadgetPoset W
  /-- The bottom point of the pair `a < b`, below `m a b` and `v a`. -/
  | n (a b : W) (h : a < b) : GadgetPoset W

namespace GadgetPoset

variable {W : Type} [LinearOrder W]

/-- The order relation of `GadgetPoset W`. -/
def le : GadgetPoset W → GadgetPoset W → Prop
  | .v a, .v b => a = b
  | .m _ b _, .v c => b = c
  | .m a b _, .m c d _ => a = c ∧ b = d
  | .n a b _, .v c => a = c ∨ b = c
  | .n a b _, .m c d _ => a = c ∧ b = d
  | .n a b _, .n c d _ => a = c ∧ b = d
  | _, _ => False

instance : PartialOrder (GadgetPoset W) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le, false_imp_iff] <;> grind
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le, false_imp_iff] <;> grind

theorem le_def {x y : GadgetPoset W} : x ≤ y ↔ le x y := Iff.rfl

/-- The indices involved in a point. -/
def support : GadgetPoset W → Set W
  | .v a => {a}
  | .m _ b _ => {b}
  | .n a b _ => {a, b}

theorem support_finite (x : GadgetPoset W) : x.support.Finite := by
  cases x <;> simp [support]

theorem finite_Ici (x : GadgetPoset W) : (Ici x).Finite := by
  cases x with
  | v a =>
    refine (Set.finite_singleton (v a)).subset fun y hy ↦ ?_
    cases y <;> simp_all [le_def, le]
  | m a b h =>
    refine (Set.toFinite {m a b h, v b}).subset fun y hy ↦ ?_
    cases y <;> simp_all [le_def, le]
  | n a b h =>
    refine (Set.toFinite {n a b h, m a b h, v a, v b}).subset fun y hy ↦ ?_
    cases y <;> simp_all [le_def, le, eq_comm]

theorem isMax_iff (x : GadgetPoset W) : IsMax x ↔ ∃ a, x = v a := by
  constructor
  · intro hx
    cases x with
    | v a => exact ⟨a, rfl⟩
    | m a b h => exact absurd (hx (show m a b h ≤ v b from rfl)) (by simp [le_def, le])
    | n a b h => exact absurd (hx (show n a b h ≤ v a from Or.inl rfl)) (by simp [le_def, le])
  · rintro ⟨a, rfl⟩ y hy
    cases y <;> simp_all [le_def, le]

theorem isMin_n {a b : W} (h : a < b) : IsMin (n a b h) := by
  intro y hy
  cases y <;> simp_all [le_def, le]

theorem not_isMin_m {a b : W} (h : a < b) : ¬IsMin (m a b h) := fun hx ↦ by
  simpa [le_def, le] using hx (show n a b h ≤ m a b h from ⟨rfl, rfl⟩)

/-- An order automorphism sends the point `m a b` to a point `m c d`. -/
theorem exists_m (e : GadgetPoset W ≃o GadgetPoset W) {a b : W} (h : a < b) :
    ∃ c d h', e (m a b h) = m c d h' := by
  have h1 : ¬IsMax (e (m a b h)) := by
    rw [e.isMax_apply, isMax_iff]; simp
  have h2 : ¬IsMin (e (m a b h)) := by
    rw [e.isMin_apply]; exact not_isMin_m h
  generalize e (m a b h) = y at h1 h2
  cases y with
  | v c => exact absurd ((isMax_iff _).2 ⟨c, rfl⟩) h1
  | m c d h' => exact ⟨c, d, h', rfl⟩
  | n c d h' => exact absurd (isMin_n h') h2

/-- An order automorphism sends the point `n a b` to a point `n c d`. -/
theorem exists_n (e : GadgetPoset W ≃o GadgetPoset W) {a b : W} (h : a < b) :
    ∃ c d h', e (n a b h) = n c d h' := by
  have h1 : ¬IsMax (e (n a b h)) := by
    rw [e.isMax_apply, isMax_iff]; simp
  have h2 : IsMin (e (n a b h)) := by
    rw [e.isMin_apply]; exact isMin_n h
  generalize e (n a b h) = y at h1 h2
  cases y with
  | v c => exact absurd ((isMax_iff _).2 ⟨c, rfl⟩) h1
  | m c d h' => exact absurd h2 (not_isMin_m h')
  | n c d h' => exact ⟨c, d, h', rfl⟩

/-- An order automorphism sends each vertex to a vertex. -/
theorem exists_v (e : GadgetPoset W ≃o GadgetPoset W) (a : W) : ∃ c, e (v a) = v c :=
  (isMax_iff _).1 ((e.isMax_apply).2 ((isMax_iff _).2 ⟨a, rfl⟩))

/-- If `e` fixes the vertices `v a` and `v b`, it fixes `m a b` and `n a b`. Otherwise it still
respects the order of the indices of vertices. -/
theorem image_pair (e : GadgetPoset W ≃o GadgetPoset W) {a b c d : W} (h : a < b)
    (hc : e (v a) = v c) (hd : e (v b) = v d) :
    ∃ h' : c < d, e (m a b h) = m c d h' ∧ e (n a b h) = n c d h' := by
  obtain ⟨c₁, d₁, h₁, hm⟩ := exists_m e h
  obtain ⟨c₂, d₂, h₂, hn⟩ := exists_n e h
  have hnm : e (n a b h) ≤ e (m a b h) := e.monotone (show n a b h ≤ m a b h from ⟨rfl, rfl⟩)
  have hmv : e (m a b h) ≤ e (v b) := e.monotone (show m a b h ≤ v b from rfl)
  have hnv : e (n a b h) ≤ e (v a) := e.monotone (show n a b h ≤ v a from Or.inl rfl)
  rw [hm, hn] at hnm
  rw [hm, hd] at hmv
  rw [hn, hc] at hnv
  obtain ⟨hc₁, hd₁⟩ : c₂ = c₁ ∧ d₂ = d₁ := hnm
  have hd' : d₁ = d := hmv
  rcases (hnv : c₂ = c ∨ d₂ = c) with hc' | hc'
  · have e₁ : c₁ = c := hc₁ ▸ hc'
    have e₂ : d₂ = d := hd₁.trans hd'
    refine ⟨by subst e₁ hd'; exact h₁, by subst e₁ hd'; exact hm, by subst hc' e₂; exact hn⟩
  · have hcd : c = d := hc'.symm.trans (hd₁.trans hd')
    exact absurd (v.inj <| e.injective (hc.trans ((congrArg v hcd).trans hd.symm))) h.ne

variable [WellFoundedLT W]

/-- The only order automorphism of `GadgetPoset W` is the identity. -/
theorem eq_refl (e : GadgetPoset W ≃o GadgetPoset W) : e = OrderIso.refl _ := by
  choose σ hσ using exists_v e
  choose τ hτ using exists_v e.symm
  have hσm : StrictMono σ := fun a b h ↦ (image_pair e h (hσ a) (hσ b)).1
  have hτm : StrictMono τ := fun a b h ↦ (image_pair e.symm h (hτ a) (hτ b)).1
  have hτσ : ∀ a, τ (σ a) = a := fun a ↦ by
    have := hτ (σ a)
    rw [← hσ a, OrderIso.symm_apply_apply] at this
    exact (v.inj this).symm
  have hfix : ∀ a, e (v a) = v a := fun a ↦ by
    rw [hσ a, le_antisymm (by simpa [hτσ] using hτm.le_apply (x := σ a)) hσm.le_apply]
  ext x
  cases x with
  | v a => exact hfix a
  | m a b h => exact (image_pair e h (hfix a) (hfix b)).2.1
  | n a b h => exact (image_pair e h (hfix a) (hfix b)).2.2

end GadgetPoset

end TopologyByExample
