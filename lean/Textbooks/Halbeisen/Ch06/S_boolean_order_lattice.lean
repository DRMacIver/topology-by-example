/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.boolean_order_lattice: the Boolean operations in terms of the order

Halbeisen 6.S.boolean_order_lattice (unnumbered, in the text after the Lindenbaum algebra). The Boolean
order `booleanLe` of the glossary is used throughout, so that each clause is stated for the book's own
ordering and not for Mathlib's `≤`. The book's `+`, `·`, `-`, `0`, `1` are `⊔`, `⊓`, `ᶜ`, `⊥`, `⊤`.
Each clause below is one theorem: `⊤` dominates every element and `⊥` lies under every element; the join
`u ⊔ v` is a supremum of the pair and the meet `u ⊓ v` an infimum of the pair, both measured by `booleanLe`;
and the complement `uᶜ` is the only element that joins `u` to `⊤` while meeting it in `⊥`, and it is the
smallest element doing the joining. The book's closing remark that every Boolean operation is definable from
the order is stated last, as `boolean_ops_determined_by_order`: two Boolean algebra structures on one type
whose Boolean orders agree are equal, so all the operations and constants are fixed by `booleanLe`.

No deferred part of this item is omitted: the item has none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_order_lattice. The constant `⊤` (the book's `1`) is the greatest element of a
Boolean algebra for the Boolean order. -/
theorem boolean_top_greatest {B : Type u} [BooleanAlgebra B] (u : B) : booleanLe u ⊤ :=
  (booleanLe_iff_le u ⊤).2 le_top

/-- Halbeisen 6.S.boolean_order_lattice. The constant `⊥` (the book's `0`) is the least element of a
Boolean algebra for the Boolean order. -/
theorem boolean_bot_least {B : Type u} [BooleanAlgebra B] (u : B) : booleanLe ⊥ u :=
  (booleanLe_iff_le ⊥ u).2 bot_le

/-- Halbeisen 6.S.boolean_order_lattice. For `u, v` in a Boolean algebra, the sum `u ⊔ v` is an upper bound
of `{u, v}` for the Boolean order and lies below every upper bound of `{u, v}`, so it is their least upper
bound. -/
theorem boolean_sup_least_upper_bound {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe u (u ⊔ v) ∧ booleanLe v (u ⊔ v) ∧
      ∀ w : B, booleanLe u w → booleanLe v w → booleanLe (u ⊔ v) w := by
  simp only [booleanLe_iff_le] at *
  exact ⟨le_sup_left, le_sup_right, fun w hu hv => sup_le hu hv⟩

/-- Halbeisen 6.S.boolean_order_lattice. For `u, v` in a Boolean algebra, the product `u ⊓ v` is a lower
bound of `{u, v}` for the Boolean order and lies above every lower bound of `{u, v}`, so it is their
greatest lower bound. -/
theorem boolean_inf_greatest_lower_bound {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe (u ⊓ v) u ∧ booleanLe (u ⊓ v) v ∧
      ∀ w : B, booleanLe w u → booleanLe w v → booleanLe w (u ⊓ v) := by
  simp only [booleanLe_iff_le] at *
  exact ⟨inf_le_left, inf_le_right, fun w hu hv => le_inf hu hv⟩

/-- Halbeisen 6.S.boolean_order_lattice. For `u` in a Boolean algebra, an element `v` satisfies
`u ⊔ v = ⊤` and `u ⊓ v = ⊥` exactly when `v` is the complement `uᶜ`. Hence `uᶜ` is the unique element with
these two properties; in particular it has them. -/
theorem boolean_compl_unique {B : Type u} [BooleanAlgebra B] (u v : B) :
    (u ⊔ v = ⊤ ∧ u ⊓ v = ⊥) ↔ v = uᶜ := by
  constructor
  · rintro ⟨h1, h2⟩
    exact (compl_eq_iff_isCompl.2 (isCompl_iff.2 ⟨disjoint_iff.2 h2, codisjoint_iff.2 h1⟩)).symm
  · rintro rfl
    exact ⟨sup_compl_eq_top, inf_compl_eq_bot⟩

/-- Halbeisen 6.S.boolean_order_lattice. For `u` in a Boolean algebra, the complement `uᶜ` satisfies
`u ⊔ uᶜ = ⊤`, and it is the least element `v` for the Boolean order with `u ⊔ v = ⊤`. -/
theorem boolean_compl_least {B : Type u} [BooleanAlgebra B] (u : B) :
    u ⊔ uᶜ = ⊤ ∧ ∀ v : B, u ⊔ v = ⊤ → booleanLe uᶜ v := by
  refine ⟨sup_compl_eq_top, fun v hv => ?_⟩
  rw [booleanLe_iff_le]
  have h1 : uᶜ ⊓ (u ⊔ v) = uᶜ ⊓ v := by
    rw [inf_sup_left, compl_inf_eq_bot, bot_sup_eq]
  rw [hv, inf_top_eq] at h1
  exact (le_of_eq h1).trans inf_le_right

/-- Two distributive lattice structures on one type are equal when their lattices are. -/
private theorem distrib_ext_aux {B : Type u} (A C : DistribLattice B) (h : A.toLattice = C.toLattice) :
    A = C := by
  cases A
  cases C
  congr 1

/-- Two complement structures on one type agree when they agree pointwise. -/
private theorem compl_ext_aux {B : Type u} (A C : Compl B) (h : ∀ x : B, A.compl x = C.compl x) :
    A = C := by
  cases A
  cases C
  congr 1
  funext x
  exact h x

/-- If `x ⊓ a ≤ O` and `T ≤ x ⊔ b`, where `T` is a top and `O` a bottom, then `a ≤ b`. -/
private theorem compl_le_aux {B : Type u} [DistribLattice B] {T O x a b : B} (hT : ∀ z : B, z ≤ T)
    (hO : ∀ z : B, O ≤ z) (ha : x ⊓ a ≤ O) (hb : T ≤ x ⊔ b) : a ≤ b :=
  calc a ≤ a ⊓ (x ⊔ b) := le_inf le_rfl ((hT a).trans hb)
    _ = (a ⊓ x) ⊔ (a ⊓ b) := inf_sup_left a x b
    _ ≤ b := sup_le (((inf_comm a x).le.trans ha).trans (hO b)) inf_le_right

/-- Halbeisen 6.S.boolean_order_lattice (the closing remark). The Boolean-algebraic operations are defined
from the order: if `b₁` and `b₂` are two Boolean algebra structures on the same type `B` for which the
Boolean orders `booleanLe` agree, then they are equal, so the sum, product, complement, `0` and `1` of
the one are those of the other. -/
theorem boolean_ops_determined_by_order {B : Type u} (b₁ b₂ : BooleanAlgebra B)
    (h : ∀ u v : B, @booleanLe B b₁ u v ↔ @booleanLe B b₂ u v) :
    b₁ = b₂ := by
  have H : ∀ x y : B, (haveI := b₁.toDistribLattice.toLattice; x ≤ y) ↔
      (haveI := b₂.toDistribLattice.toLattice; x ≤ y) := fun x y =>
    (@booleanLe_iff_le B b₁ x y).symm.trans ((h x y).trans (@booleanLe_iff_le B b₂ x y))
  cases b₁
  rename_i dl c s hm t bo i1 i2 l1 l2 sd hh
  cases b₂
  rename_i dl' c' s' hm' t' bo' j1 j2 m1 m2 sd' hh'
  have hL : dl.toLattice = dl'.toLattice := Lattice.ext H
  have hDL : dl = dl' := distrib_ext_aux _ _ hL
  subst hDL
  have hT : t = t' := by
    have e : @Top.top B t = @Top.top B t' := le_antisymm (m1 _) (l1 _)
    exact congrArg (fun z : B => (⟨z⟩ : Top B)) e
  subst hT
  have hO : bo = bo' := by
    have e : @Bot.bot B bo = @Bot.bot B bo' := le_antisymm (l2 _) (m2 _)
    exact congrArg (fun z : B => (⟨z⟩ : Bot B)) e
  subst hO
  have hC : c = c' := compl_ext_aux _ _ fun x => le_antisymm
    (compl_le_aux l1 l2 (i1 x) (j2 x))
    (compl_le_aux l1 l2 (j1 x) (i2 x))
  subst hC
  have hS : s = s' := by
    refine congrArg (fun f : B → B → B => (⟨f⟩ : SDiff B)) (funext fun x => funext fun y => ?_)
    exact (sd x y).trans (sd' x y).symm
  subst hS
  have hM : hm = hm' := by
    refine congrArg (fun f : B → B → B => (⟨f⟩ : HImp B)) (funext fun x => funext fun y => ?_)
    exact (hh x y).trans (hh' x y).symm
  subst hM
  rfl

end Halbeisen
