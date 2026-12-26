/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Principal

/-!
# Diagrams of germs below a final order

Suppose the Boolean maps commute and maps of variable names have
already been constructed between all the proper cuts. The projection
of a final variable to a proper cut need not yet be known.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.ForcingPoset

open Filter

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {S : ZFSet.{u}} {ι : Type v}

/-- A linearly indexed family of orders receiving Boolean projections from
the final order, equipped with coherent maps of germs between family members. -/
structure GermDiagram (Q : ForcingPoset M.carrier) (S : ZFSet.{u}) (ι : Type v) where
  /-- Comparison of cuts, including equality. -/
  before : ι → ι → Prop
  /-- Any two proper cuts are comparable. -/
  total : ∀ i j, before i j ∨ before j i
  /-- Comparison is transitive. -/
  trans : ∀ {i j k}, before i j → before j k → before i k
  /-- The order at a proper cut. -/
  poset : ι → ForcingPoset M.carrier
  /-- The alphabet of labels at a cut. -/
  pool : ι → ZFSet.{u}
  /-- Each alphabet is internal. -/
  mem : ∀ i, pool i ∈ M.carrier
  /-- Final variables are available throughout. -/
  sub : ∀ i, S ⊆ pool i
  /-- The projection of truth from the final cut. -/
  upper : ∀ i, BoundedLatticeHom Q.completion (poset i).completion
  /-- The projection of truth between proper cuts. -/
  route : ∀ {i j}, before i j → BoundedLatticeHom (poset j).completion (poset i).completion
  /-- Composition with the projection from the final cut. -/
  upper_comp : ∀ {i j} (h : before i j), (route h).comp (upper j) = upper i
  /-- Composition between proper cuts. -/
  route_comp : ∀ {i j k} (h : before i j) (g : before j k),
    (route h).comp (route g) = route (trans h g)
  /-- Maps of labels between proper cuts. -/
  labels : ∀ {i j} (h : before i j), GermMap (route h) (pool j) (pool i)
  /-- Label projections agree pointwise, without requiring identical names. -/
  coherent : ∀ {i j k} (h : before i j) (g : before j k) a x,
    ((labels h).label ((labels g).label a)).eval x = ((labels (trans h g)).label a).eval x

namespace GermDiagram

variable (D : GermDiagram Q S ι) {i j k : ι}

/-- A variable name at the given proper cut. -/
abbrev Variable (i : ι) := (D.poset i).ElementName (D.pool i)

/-- Generic point of the order at a proper cut. -/
abbrev Point (i : ι) := (D.poset i).Generics

/-- Project one label to an earlier cut and evaluate it at the given point. -/
abbrev project (h : D.before i j) (a : D.Variable j) (x : D.Point i) :=
  ((D.labels h).label a).eval x

/-- A final event accepted at a cut is also accepted through any intervening cut. -/
theorem through (h : D.before i j) {x : D.Point i} {R : Q.Generics → Prop}
    (he : ∀ᶠ z in germFilter (D.upper i) x, R z) :
    ∀ᶠ y in germFilter (D.route h) x, ∀ᶠ z in germFilter (D.upper j) y, R z := by
  rw [← D.upper_comp h] at he
  exact eventually_comp (b := x.property.point.comp (D.route h)) (f := D.upper j) he

/-- The same implication between proper cuts. -/
theorem between (h : D.before i j) (g : D.before j k) {x : D.Point i}
    {R : D.Point k → Prop} (he : ∀ᶠ z in germFilter (D.route (D.trans h g)) x, R z) :
    ∀ᶠ y in germFilter (D.route h) x, ∀ᶠ z in germFilter (D.route g) y, R z := by
  rw [← D.route_comp h g] at he
  exact eventually_comp (b := x.property.point.comp (D.route h)) (f := D.route g) he

/-- Agreement of two labels tests exactly the final Boolean equality. -/
def Compares (a b : Q.ElementName S) (i : ι) (x : D.Point i) (r s : ZFSet.{u}) :=
  r = s ↔ ∀ᶠ z in germFilter (D.upper i) x, a.eval z = b.eval z

/-- Transfer a successful comparison at an intermediate cut to an earlier one. -/
theorem descend (h : D.before i j) {x : D.Point i} {a b : Q.ElementName S}
    {c d : D.Variable j}
    (he : ∀ᶠ y in germFilter (D.route h) x, D.Compares a b j y (c.eval y) (d.eval y)) :
    D.Compares a b i x (D.project h c x) (D.project h d x) := by
  unfold Compares
  rw [← D.upper_comp h]
  refine ((D.labels h).eq_iff c d x).trans ((eventually_congr he).trans ?_)
  exact (eventually_comp_iff (b := x.property.point.comp (D.route h)) (D.upper j)
    (R := fun z ↦ a.eval z = b.eval z) (fun z ↦ Name.point_equal a.name b.name z.property)).symm

end GermDiagram

end TopologyByExample.Forcing.ForcingPoset
