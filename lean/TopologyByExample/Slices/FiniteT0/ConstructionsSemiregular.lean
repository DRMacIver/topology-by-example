/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Maps
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.FinitePosetDimension
public import TopologyByExample.Slices.FiniteT0.BeatDefs

/-!
# Making a finite poset semiregular by adjoining maximal points

Given a partial order `P` and a set `S` of its points, `Decoration P S` adjoins, for each `x ∈ S`,
a new maximal point `top x` whose strict lower set is the set of points below `x`. Each new point
is a down beat point, with `x` the greatest point strictly below it.

When `S` is the set of non-maximal points of `P`, the result `Semiregularization P` is
semiregular in the topology of upper sets: if `x ≤ y` fails, then either `y` is a new point or a
maximal point of `P`, and the only maximal points above `y` are then incompatible with `x`, or `y`
is non-maximal and the new point `top y` is a maximal point above `y` lying above `x` only when
`x ≤ y`.

The minimal points of the decoration are those of `P`, and those below `top x` are those below
`x`, so covering dimension at most one is unchanged. Every order automorphism of `P` that
preserves `S` extends to the decoration; for the non-maximal points this is every automorphism,
so a noncommutative automorphism group stays noncommutative.

## Main results

* `TopologyByExample.FinitePoset.Decoration.isDownBeatPoint_top`: each new point is a down beat
  point.
* `TopologyByExample.FinitePoset.Decoration.semiregularSpace`: adjoining a new point above each
  non-maximal point gives a semiregular space.
* `TopologyByExample.FinitePoset.Decoration.dimAtMostOneSpace_iff`: the decoration has covering
  dimension at most one exactly when `P` does.
* `TopologyByExample.FinitePoset.Decoration.extend`: the extension of an order automorphism
  preserving `S`.
* `TopologyByExample.FinitePoset.Decoration.not_abelianHomeomorphismGroup`: a noncommutative
  homeomorphism group stays noncommutative in the semiregularization.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-- The partial order `P` together with a new point `top x` for each `x ∈ S`, lying above exactly
the points below `x`. -/
inductive Decoration (P : Type*) (S : Set P) where
  /-- A point of `P`. -/
  | of (p : P) : Decoration P S
  /-- The new point attached to `x ∈ S`. -/
  | top (x : S) : Decoration P S

namespace Decoration

variable {P : Type*} {S : Set P}

/-- The decoration as a sum. -/
def equivSum : Decoration P S ≃ P ⊕ S where
  toFun
    | of p => .inl p
    | top x => .inr x
  invFun
    | .inl p => of p
    | .inr x => top x
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

instance [Finite P] : Finite (Decoration P S) := Finite.of_equiv _ equivSum.symm

/-- The order of the decoration. -/
protected def Le [LE P] : Decoration P S → Decoration P S → Prop
  | of p, of q => p ≤ q
  | of p, top x => p ≤ x
  | top _, of _ => False
  | top x, top y => x = y

instance [PartialOrder P] : PartialOrder (Decoration P S) where
  le := Decoration.Le
  le_refl x := by
    cases x
    · exact le_refl (α := P) _
    · exact rfl
  le_trans x y z hxy hyz := by
    cases x <;> cases y <;> cases z
    · exact le_trans (α := P) hxy hyz
    · exact le_trans (α := P) hxy hyz
    · exact hyz.elim
    · exact (show _ = _ from hyz) ▸ hxy
    · exact hxy.elim
    · exact hxy.elim
    · exact hyz.elim
    · exact Eq.trans hxy hyz
  le_antisymm x y hxy hyx := by
    cases x <;> cases y
    · exact congrArg of (le_antisymm (α := P) hxy hyx)
    · exact hyx.elim
    · exact hxy.elim
    · exact congrArg top hxy

theorem of_injective : Function.Injective (of : P → Decoration P S) := fun _ _ h ↦ of.inj h

/-- An order automorphism of `P` mapping `S` onto itself, extended to the decoration. -/
def extend (σ : Equiv.Perm P) (hσ : ∀ x, σ x ∈ S ↔ x ∈ S) : Equiv.Perm (Decoration P S) where
  toFun
    | of p => of (σ p)
    | top x => top ⟨σ x, (hσ x).2 x.property⟩
  invFun
    | of p => of (σ.symm p)
    | top x => top ⟨σ.symm x, (hσ _).1 (by rw [Equiv.apply_symm_apply]; exact x.property)⟩
  left_inv x := by cases x <;> simp
  right_inv x := by cases x <;> simp

@[simp] theorem extend_of (σ : Equiv.Perm P) (hσ : ∀ x, σ x ∈ S ↔ x ∈ S) (p : P) :
    extend σ hσ (of p) = of (σ p) := rfl

@[simp] theorem extend_top (σ : Equiv.Perm P) (hσ : ∀ x, σ x ∈ S ↔ x ∈ S) (x : S) :
    extend σ hσ (top x) = top ⟨σ x, (hσ x).2 x.property⟩ := rfl

variable [PartialOrder P]

@[simp] theorem of_le_of {p q : P} : (of p : Decoration P S) ≤ of q ↔ p ≤ q := Iff.rfl

@[simp] theorem of_le_top {p : P} {x : S} : (of p : Decoration P S) ≤ top x ↔ p ≤ x := Iff.rfl

@[simp] theorem not_top_le_of (x : S) (p : P) : ¬ (top x : Decoration P S) ≤ of p := id

@[simp] theorem top_le_top {x y : S} : (top x : Decoration P S) ≤ top y ↔ x = y := Iff.rfl

/-- The new points are maximal. -/
theorem isMax_top (x : S) : IsMax (top x : Decoration P S) := by
  intro y hy
  cases y with
  | of p => exact absurd hy (not_top_le_of x p)
  | top y => exact le_of_eq (congrArg top (top_le_top.1 hy)).symm

/-- Each new point `top x` is a down beat point: `x` is the greatest point strictly below it. -/
theorem isDownBeatPoint_top (x : S) : IsDownBeatPoint (top x : Decoration P S) := by
  refine ⟨of x, lt_of_le_not_ge (of_le_top.2 le_rfl) (not_top_le_of _ _), fun z hz ↦ ?_⟩
  cases z with
  | of p => exact of_le_of.2 (of_le_top.1 hz.le)
  | top y => exact absurd (top_le_top.2 (top_le_top.1 hz.le).symm) hz.not_ge

@[simp] theorem isMin_of {p : P} : IsMin (of p : Decoration P S) ↔ IsMin p := by
  refine ⟨fun h q hq ↦ of_le_of.1 (h (of_le_of.2 hq)), fun h y hy ↦ ?_⟩
  cases y with
  | of q => exact of_le_of.2 (h (of_le_of.1 hy))
  | top y => exact absurd hy (not_top_le_of y p)

theorem not_isMin_top (x : S) : ¬ IsMin (top x : Decoration P S) :=
  fun h ↦ not_top_le_of x x (h (of_le_top.2 le_rfl))

/-- The minimal points below a point of `P`. -/
theorem minimalBelow_of (p : P) : minimalBelow (of p : Decoration P S) = of '' minimalBelow p := by
  ext y
  cases y with
  | of q => simp [minimalBelow, of_injective.eq_iff]
  | top y => simp [minimalBelow, not_isMin_top]

/-- The minimal points below a new point are those below the point it is attached to. -/
theorem minimalBelow_top (x : S) :
    minimalBelow (top x : Decoration P S) = of '' minimalBelow (x : P) := by
  ext y
  cases y with
  | of q => simp [minimalBelow, of_injective.eq_iff]
  | top y => simp [minimalBelow, not_isMin_top]

/-- Adjoining a new point above every non-maximal point and above no maximal point satisfies the
order test for semiregularity. -/
theorem common_upper_bounds (hS : ∀ x, x ∈ S ↔ ¬ IsMax x) (x y : Decoration P S)
    (h : ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) : x ≤ y := by
  cases y with
  | top t =>
    obtain ⟨w, hxw, htw⟩ := h (top t) le_rfl
    cases w with
    | of q => exact absurd htw (not_top_le_of t q)
    | top s => rwa [← top_le_top.1 htw] at hxw
  | of p =>
    by_cases hp : IsMax p
    · obtain ⟨w, hxw, hpw⟩ := h (of p) le_rfl
      cases w with
      | of q =>
        rwa [← hp.eq_of_le (of_le_of.1 hpw)] at hxw
      | top s => exact absurd (hp.mono (of_le_top.1 hpw)) ((hS s).1 s.property)
    · let t : S := ⟨p, (hS p).2 hp⟩
      obtain ⟨w, hxw, htw⟩ := h (top t) (of_le_top.2 le_rfl)
      cases w with
      | of q => exact absurd htw (not_top_le_of t q)
      | top s =>
        rw [← top_le_top.1 htw] at hxw
        cases x with
        | of q => exact of_le_of.2 (of_le_top.1 hxw)
        | top r =>
          exfalso
          obtain ⟨q, hpq⟩ := not_isMax_iff.1 hp
          obtain ⟨w, hxw', hqw⟩ := h (of q) (of_le_of.2 hpq.le)
          rw [top_le_top.1 hxw] at hxw'
          cases w with
          | of u => exact not_top_le_of t u hxw'
          | top u =>
            rw [← top_le_top.1 hxw'] at hqw
            exact hpq.not_ge (of_le_top.1 hqw)

/-- The extension of an order automorphism is an order automorphism. -/
theorem preservesOrder_extend {σ : Equiv.Perm P} (hσ : ∀ x, σ x ∈ S ↔ x ∈ S)
    (h : PreservesOrder σ) : PreservesOrder (extend σ hσ) := by
  intro a b
  cases a <;> cases b
  · exact h _ _
  · exact h _ _
  · exact Iff.rfl
  · simp only [extend_top, top_le_top, Subtype.ext_iff, σ.injective.eq_iff]

/-- An order automorphism maps the non-maximal points onto themselves. -/
theorem isMax_apply_iff_of_preservesOrder {σ : Equiv.Perm P} (h : PreservesOrder σ) (x : P) :
    IsMax (σ x) ↔ IsMax x := by
  constructor
  · intro hx y hy
    exact (h _ _).1 (hx ((h _ _).2 hy))
  · intro hx y hy
    have hy' : σ x ≤ σ (σ.symm y) := by rwa [Equiv.apply_symm_apply]
    have := (h _ _).2 (hx ((h _ _).1 hy'))
    rwa [Equiv.apply_symm_apply] at this

/-- Noncommuting order automorphisms of `P` give noncommuting order automorphisms of the
decoration attached to the non-maximal points. -/
theorem not_orderAutomorphismsCommute (hS : ∀ x, x ∈ S ↔ ¬ IsMax x)
    (h : ¬ OrderAutomorphismsCommute P) : ¬ OrderAutomorphismsCommute (Decoration P S) := by
  intro hc
  apply h
  intro e f he hf a
  have hS' {σ : Equiv.Perm P} (hσ : PreservesOrder σ) (x : P) : σ x ∈ S ↔ x ∈ S := by
    rw [hS, hS, isMax_apply_iff_of_preservesOrder hσ]
  have := hc (extend e (hS' he)) (extend f (hS' hf)) (preservesOrder_extend _ he)
    (preservesOrder_extend _ hf) (of a)
  simpa only [extend_of, of_injective.eq_iff] using this

/-- The decoration carries the topology of upper sets. -/
instance : TopologicalSpace (Decoration P S) := Topology.upperSet _

instance : Topology.IsUpperSet (Decoration P S) := ⟨rfl⟩

variable [TopologicalSpace (Decoration P S)] [Topology.IsUpperSet (Decoration P S)]

/-- Adjoining a new maximal point above each non-maximal point of a poset, lying above exactly the
points below it, gives a semiregular space. -/
theorem semiregularSpace (hS : ∀ x, x ∈ S ↔ ¬ IsMax x) : SemiregularSpace (Decoration P S) :=
  FiniteT0.semiregularSpace_iff_common_upper_bounds.2 (common_upper_bounds hS)

/-- The decoration has covering dimension at most one exactly when `P` does. -/
theorem dimAtMostOneSpace_iff [Finite P] [TopologicalSpace P] [Topology.IsUpperSet P] :
    DimAtMostOneSpace (Decoration P S) ↔ DimAtMostOneSpace P := by
  rw [FinitePoset.dimAtMostOneSpace_iff, FinitePoset.dimAtMostOneSpace_iff]
  constructor
  · intro h p
    have := h (of p)
    rwa [minimalBelow_of, ncard_image_of_injective _ of_injective] at this
  · intro h y
    cases y with
    | of p => rw [minimalBelow_of, ncard_image_of_injective _ of_injective]; exact h p
    | top x => rw [minimalBelow_top, ncard_image_of_injective _ of_injective]; exact h x

/-- A noncommutative homeomorphism group of a poset stays noncommutative after adjoining a new
point above each non-maximal point. -/
theorem not_abelianHomeomorphismGroup [TopologicalSpace P] [Topology.IsUpperSet P]
    (hS : ∀ x, x ∈ S ↔ ¬ IsMax x) (h : ¬ AbelianHomeomorphismGroup P) :
    ¬ AbelianHomeomorphismGroup (Decoration P S) := by
  rw [abelianHomeomorphismGroup_iff] at h ⊢
  exact not_orderAutomorphismsCommute hS h

end Decoration

/-- The semiregularization of `P`: a new maximal point above each non-maximal point. -/
abbrev Semiregularization (P : Type*) [PartialOrder P] : Type _ :=
  Decoration P {x | ¬ IsMax x}

namespace Semiregularization

variable {P : Type*} [PartialOrder P]

/-- The semiregularization of a poset is semiregular. -/
theorem semiregularSpace [TopologicalSpace (Semiregularization P)]
    [Topology.IsUpperSet (Semiregularization P)] : SemiregularSpace (Semiregularization P) :=
  Decoration.semiregularSpace fun _ ↦ Iff.rfl

/-- The semiregularization of a poset with a noncommutative homeomorphism group has a
noncommutative homeomorphism group. -/
theorem not_abelianHomeomorphismGroup [TopologicalSpace P] [Topology.IsUpperSet P]
    [TopologicalSpace (Semiregularization P)] [Topology.IsUpperSet (Semiregularization P)]
    (h : ¬ AbelianHomeomorphismGroup P) : ¬ AbelianHomeomorphismGroup (Semiregularization P) :=
  Decoration.not_abelianHomeomorphismGroup (fun _ ↦ Iff.rfl) h

end Semiregularization

example : SemiregularSpace (Semiregularization (Fin 3)) := Semiregularization.semiregularSpace

end TopologyByExample.FinitePoset
