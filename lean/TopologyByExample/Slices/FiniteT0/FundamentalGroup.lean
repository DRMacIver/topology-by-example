/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PosetFundamentalGroupoid
public import TopologyByExample.Slices.FiniteT0.PosetGroupPresented
public import TopologyByExample.Slices.FiniteT0.PresentationModel
public import Mathlib.Topology.Specialization

/-!
# Fundamental groups of finite spaces

The fundamental group of a finite space is finitely presented, and every finitely presented
group occurs.

* `isUpperSet_specializationPreorder`: an Alexandrov-discrete space carries the upper set
  topology of its specialization preorder `x ≤ y ↔ y ⤳ x`;
* `isFinitelyPresented_fundamentalGroup`: the fundamental group of a finite space is finitely
  presented;
* `exists_finite_fundamentalGroup_of_vertexGroup`: a vertex group of the free groupoid of a
  finite partial order, at a point joined to every other, is the fundamental group of a finite
  path-connected T₀ space;
* `exists_finite_fundamentalGroup`: every finitely presented group is the fundamental group of a
  finite path-connected T₀ space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology Function

universe u v

/-! ### Vertex groups and endomorphism groups -/

namespace CategoryTheory.Groupoid

variable {C : Type u} [Groupoid.{v} C]

/-- In a groupoid, the vertex group `c ⟶ c` (multiplication `f * g = f ≫ g`) is isomorphic to
the group `End c` (multiplication `f * g = g ≫ f`) by inversion. -/
def vertexGroupMulEquivEnd (c : C) : (c ⟶ c) ≃* End c where
  toFun f := .of (Groupoid.inv f)
  invFun g := Groupoid.inv g.asHom
  left_inv f := by simp
  right_inv g := by ext; simp
  map_mul' f g := by
    ext
    simp [vertexGroup_mul]

end CategoryTheory.Groupoid

namespace TopologyByExample

/-! ### Alexandrov spaces and their specialization preorder -/

section Alexandrov

/-- An Alexandrov-discrete space carries the upper set topology of its specialization preorder
`x ≤ y ↔ y ⤳ x`. -/
theorem isUpperSet_specializationPreorder (X : Type u) [TopologicalSpace X]
    [AlexandrovDiscrete X] : @Topology.IsUpperSet X _ (specializationPreorder X) :=
  let := specializationPreorder X
  ⟨TopologicalSpace.ext <| funext fun _ ↦ propext <|
    isOpen_iff_forall_specializes.trans forall_comm⟩

/-- The fundamental group of a finite space is finitely presented. -/
theorem isFinitelyPresented_fundamentalGroup (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) : Group.IsFinitelyPresented (FundamentalGroup X x) := by
  let := specializationPreorder X
  have := isUpperSet_specializationPreorder X
  have := FreeGroupoid.isFinitelyPresented_vertexGroup x
  exact .equiv ((Groupoid.vertexGroupMulEquivEnd _).trans
    (FinitePoset.fundamentalGroupMulEquiv x).symm)

end Alexandrov

/-! ### Finite posets with prescribed vertex group -/

section Realisation

variable {P : Type u} [PartialOrder P]

instance : T0Space (WithUpperSet P) :=
  letI : PartialOrder (WithUpperSet P) := ‹PartialOrder P›
  (t0Space_iff_inseparable _).2 fun _ _ h ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.1 h.specializes')
      (Topology.IsUpperSet.specializes_iff_le.1 h.specializes)

/-- If every object of the free groupoid of a preorder is joined to a fixed one, then the
preorder is path connected in the upper set topology. -/
theorem pathConnectedSpace_withUpperSet {Q : Type u} [Preorder Q] (x : Q)
    (hconn : ∀ y : Q, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)) :
    PathConnectedSpace (WithUpperSet Q) where
  nonempty := ⟨WithUpperSet.toUpperSet x⟩
  joined y z := by
    let f : FreeGroupoid.mk (WithUpperSet.ofUpperSet y) ⟶
        FreeGroupoid.mk (WithUpperSet.ofUpperSet z) :=
      Groupoid.inv (hconn _).some ≫ (hconn _).some
    let q : Path.Homotopic.Quotient y z :=
      (FinitePoset.toFundamentalGroupoid (X := WithUpperSet Q)).map f
    induction q using Path.Homotopic.Quotient.ind with
    | mk p => exact ⟨p⟩

/-- A vertex group of the free groupoid of a finite partial order, at a point joined to every
other point, is the fundamental group of a finite path-connected T₀ space. -/
theorem exists_finite_fundamentalGroup_of_vertexGroup (G : Type u) [Group G] [Finite P] (x : P)
    (hconn : ∀ y : P, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y))
    (e : (FreeGroupoid.mk x ⟶ FreeGroupoid.mk x) ≃* G) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
      (_ : PathConnectedSpace X) (x : X), Nonempty (FundamentalGroup X x ≃* G) :=
  ⟨WithUpperSet P, inferInstance, Finite.of_equiv P WithUpperSet.toUpperSet, inferInstance,
    pathConnectedSpace_withUpperSet x hconn, WithUpperSet.toUpperSet x,
    ⟨(FinitePoset.withUpperSetFundamentalGroupMulEquiv x).trans
      ((Groupoid.vertexGroupMulEquivEnd _).symm.trans e)⟩⟩

/-- **Every finitely presented group is the fundamental group of a finite space**: of a finite
path-connected T₀ space. -/
theorem exists_finite_fundamentalGroup (G : Type) [Group G] [Group.IsFinitelyPresented G] :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
      (_ : PathConnectedSpace X) (x : X), Nonempty (FundamentalGroup X x ≃* G) := by
  obtain ⟨P, _, _, x, hconn, ⟨e⟩⟩ := FinitePoset.exists_finite_poset_vertexGroup G
  exact exists_finite_fundamentalGroup_of_vertexGroup G x hconn e

end Realisation

end TopologyByExample
