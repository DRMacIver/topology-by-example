/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.PrismCycles
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.GradientLaw
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Develop
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.LiftResidue

/-!
# Lifting twisted prism cycles

The potential of a prism cycle has an affine transformation law.
Once the crossed homomorphism lifts, its lifted potential yields
an integral prism cycle by differentiation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Product

variable {G A : Type} [Group G] [AddCommGroup A] (a : Rep G A)

theorem read_exists {S : Type} [MulAction G S] (f : S → A)
    (h : ∀ g x, f (g • x) = a g (f x)) :
    ∃ z : Orb G S A, ∀ x, read a x z = f x := by
  refine ⟨fun i ↦ f i.out, fun x ↦ ?_⟩
  rw [read_apply, ← h, transport_apply]

variable {t u : Signature} [Infinite t.W] [Infinite u.W] (R : Diagram t u G)

theorem gradient_transforms (z : Row R 3 A) (p : t.W × u.W → A)
    (hp : ∀ s, rowValue R a 3 s z = gradient p s) :
    ∃ c, Crossed a c ∧ Transforms a c (S := R.rows.B 4) p := by
  apply defect a (S := R.rows.B 4) p (1, 1)
  intro g w
  refine gradient_unique (p := p ∘ move (R.a g) (R.b g) 4) (q := a g ∘ p) ?_ w
  intro s
  rw [gradient_translate, gradient_apply, ← hp, ← hp]
  exact read_smul a (S := R.rows.B 3) g s z

theorem realize_gradient (p : t.W × u.W → A) {c}
    (hp : Transforms a c (S := R.rows.B 4) p) :
    ∃ z : Row R 3 A, ∀ s, rowValue R a 3 s z = gradient p s := by
  apply read_exists a (S := R.rows.B 3) (gradient p)
  intro g s
  have he : p ∘ move (R.a g) (R.b g) 4 = fun x ↦ c g + (a g ∘ p) x :=
    funext (hp g)
  change gradient p (move (R.a g) (R.b g) 3 s) = _
  erw [← gradient_translate, he, gradient_shift, gradient_apply]

variable [Finite (Orbits G (R.rows.B 3))]
  (ht : ∀ i, orderOf (t.rot i) = t.n i) (hu : ∀ i, orderOf (u.rot i) = u.n i)

include ht hu

theorem lift_prism_cycle (h : LiftsModulo a) (m : ℤ) (hm : m ≠ 0)
    (z : Row R 3 (Modulo A m)) (hz : differential R.rows (reduced a m) 2 z = 0) :
    ∃ w : Row R 3 A, differential R.rows a 2 w = 0 ∧
      z = vertical G (R.rows.B 3) (reduce A m) w := by
  obtain ⟨p, hp⟩ := prism_potential R (reduced a m) ht hu z hz
  obtain ⟨c, hc, ht'⟩ := gradient_transforms (reduced a m) R z p hp
  obtain ⟨e, he, hπ⟩ := h m hm c hc
  obtain ⟨q, hq, hr⟩ := ht'.lift (multiples A m).mkQ_surjective (reduce_equivariant a m) he hπ
  obtain ⟨w, hw⟩ := realize_gradient a R q hq
  refine ⟨w, cycle_of_gradient R a ht hu w q hw, ?_⟩
  have eq : reduce A m ∘ q = p := funext hr
  apply read_ext (reduced a m)
  intro s
  rw [(reduce_equivariant a m).read_vertical]
  change rowValue R (reduced a m) 3 s z = reduce A m (rowValue R a 3 s w)
  erw [hp, hw, ← gradient_apply, eq]

theorem prism_saturated [Module.IsTorsionFree ℤ A] (h : LiftsModulo a) :
    Saturated (differential R.rows a 2) := by
  apply saturated_by_cycles
  intro m hm x hx
  rw [← vertical_reduce, differential, (compatible R.rows _).commute (reduce_equivariant a m)] at hx
  obtain ⟨w, hw, he⟩ := lift_prism_cycle a R ht hu h m hm _ hx
  exact ⟨w, hw, (vertical_reduce_eq m x w).mp he⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
