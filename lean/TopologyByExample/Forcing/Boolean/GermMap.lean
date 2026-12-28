/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.TruthFilter
public import TopologyByExample.Forcing.Boolean.Expressions

/-!
# Maps of names preserving Boolean equality

Consider a name taking values in a ground set. A Boolean homomorphism
determines, at each output generic, an equivalence relation on such
names by eventual equality. The map assigns distinct labels to distinct
germs and gives a constant germ its own value. Both requirements are
stable under composition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel Filter

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {S T U z : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion}

/-- A name taking values in a specified set. -/
structure ElementName (P : ForcingPoset M.carrier) (S : ZFSet.{u}) where
  /-- The set-theoretic name. -/
  name : P.Name
  /-- In every extension the value belongs to the same set. -/
  mem : ∀ x : P.Generics, name.eval x.property ∈ S

namespace ElementName

/-- Interpret the name at a generic point. -/
def eval (a : P.ElementName S) (x : P.Generics) := a.name.eval x.property

/-- The constant name of a member of a ground set. -/
def const (P : ForcingPoset M.carrier) (hs : S ∈ M.carrier) (hz : z ∈ S) :
    P.ElementName S :=
  ⟨P.checkName (trans hs hz), fun _ ↦ by rw [Name.eval_checkName]; exact hz⟩

theorem eval_const (hs : S ∈ M.carrier) (hz : z ∈ S) (x : P.Generics) :
    (const P hs hz).eval x = z := Name.eval_checkName (trans hs hz) _

/-- Eventual equality of two names is given by the Boolean value of equality. -/
theorem eventually_eq (a b : P.ElementName S) (v : BoundedLatticeHom P.completion Prop) :
    (∀ᶠ x in P.truthFilter v, a.eval x = b.eval x) ↔ v (a.name.equal b.name) :=
  eventually_truth_iff fun x ↦ Name.point_equal _ _ x.property

/-- Eventual inequality is precisely failure of eventual equality. -/
theorem eventually_ne (a b : P.ElementName S) (v : BoundedLatticeHom P.completion Prop) :
    (∀ᶠ x in P.truthFilter v, a.eval x ≠ b.eval x) ↔ ¬v (a.name.equal b.name) := by
  rw [← show v (a.name.equal b.name)ᶜ ↔ ¬v (a.name.equal b.name) from
    Iff.of_eq (map_compl' v _)]
  exact eventually_truth_iff fun x ↦
    (x.property.point_compl _).trans (not_congr (Name.point_equal _ _ x.property))

end ElementName

/-- Assign output names to input names, preserving the Boolean value of equality
and the labels of principal germs. -/
structure GermMap (f : BoundedLatticeHom Q.completion P.completion) (S T : ZFSet.{u}) where
  /-- Each input variable has a name for its label. -/
  label : Q.ElementName S → P.ElementName T
  /-- Two labels are equal precisely on the image of the equality event. -/
  equal : ∀ a b, (label a).name.equal (label b).name = f (a.name.equal b.name)
  /-- A principal germ receives its own label. -/
  fixed : ∀ a (x : P.Generics) z,
    (∀ᶠ y in Q.truthFilter (x.property.point.comp f), a.eval y = z) → (label a).eval x = z

namespace GermMap

/-- The identity projection keeps the original names. -/
def id (P : ForcingPoset M.carrier) (S : ZFSet.{u}) :
    GermMap (BoundedLatticeHom.id P.completion) S S where
  label a := a
  equal _ _ := rfl
  fixed _ x _ h := by
    obtain ⟨a, ha, hh⟩ := h
    exact hh x ha

/-- Composition uses only finite Boolean operations. -/
def comp (A : GermMap f T U) (B : GermMap g S T) : GermMap (f.comp g) S U where
  label a := A.label (B.label a)
  equal a b := by rw [A.equal, B.equal]; rfl
  fixed a x z h := by
    have hh := eventually_comp (b := x.property.point.comp f) (f := g) (R := fun y ↦ a.eval y = z) h
    exact A.fixed _ _ _ (hh.mono fun y hy ↦ B.fixed a y z hy)

variable (A : GermMap f S T) (a b : Q.ElementName S) (x : P.Generics)

/-- Equality of output labels both preserves and reflects equality of germs. -/
theorem eq_iff : (A.label a).eval x = (A.label b).eval x ↔
    ∀ᶠ y in Q.truthFilter (x.property.point.comp f), a.eval y = b.eval y := by
  rw [a.eventually_eq]
  unfold ElementName.eval
  rw [← Name.point_equal, A.equal]
  rfl

/-- Distinct labels mean that the inputs are eventually distinct. -/
theorem ne_iff : (A.label a).eval x ≠ (A.label b).eval x ↔
    ∀ᶠ y in Q.truthFilter (x.property.point.comp f), a.eval y ≠ b.eval y := by
  rw [a.eventually_ne, ne_eq, A.eq_iff, a.eventually_eq]

/-- In particular the projection fixes a ground label at every point. -/
theorem label_const (hs : S ∈ M.carrier) (hz : z ∈ S) :
    (A.label (ElementName.const Q hs hz)).eval x = z :=
  A.fixed _ _ _ (.of_forall (ElementName.eval_const hs hz))

end GermMap

end TopologyByExample.Forcing.ForcingPoset
