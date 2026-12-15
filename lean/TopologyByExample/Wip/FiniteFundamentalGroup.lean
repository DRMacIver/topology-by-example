/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0PosetFundamentalGroupoid
public import TopologyByExample.Wip.FiniteT0PosetGroupPresented
public import TopologyByExample.Wip.HomotopyGroupProduct
public import TopologyByExample.Spaces.BabelCubeHomotopy
public import TopologyByExample.Spaces.BabelCubeSelfSimilar
public import Mathlib.Topology.Specialization

/-!
# Fundamental groups of finite spaces

The fundamental group of a finite space is finitely presented, and the fundamental group of the
connected Babel cube is a product of fundamental groups of finite spaces in which every class
occurring at all occurs infinitely often.

## Main results

* `isUpperSet_specializationPreorder`: an Alexandrov-discrete space carries the upper set
  topology of its specialization preorder `x ≤ y ↔ y ⤳ x`;
* `isFinitelyPresented_fundamentalGroup`: the fundamental group of a finite space is finitely
  presented;
* `exists_finite_fundamentalGroup_of_vertexGroup`: a vertex group of the free groupoid of a
  finite partial order, at a point joined to every other, is the fundamental group of a finite
  path-connected T₀ space;
* `fundamentalGroupMulEquivOfHomeomorph`, `fundamentalGroupProdMulEquiv`,
  `nonempty_fundamentalGroup_prod_mulEquiv`: homeomorphisms induce isomorphisms of fundamental
  groups, the fundamental group of a binary product is the product, and a simply connected
  factor does not change the fundamental group;
* `ConnectedBabelCube.isFinitelyPresented_fundamentalGroup_factor`: the factor groups of the
  connected Babel cube are finitely presented;
* `ConnectedBabelCube.infinite_setOf_fundamentalGroup_mulEquiv`: the fundamental group of a
  finite path-connected space occurs as the fundamental group of infinitely many factors;
* `ConnectedBabelCube.nonempty_fundamentalGroup_mulEquiv_pi_prod`: given a system of
  representatives `G j` of the groups realised as fundamental groups of finite path-connected
  spaces, the fundamental group of the connected Babel cube is `∏_{(j, n) : J × ℕ} G j`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology Function

universe u v

/-! ### Transport of products of groups along an equivalence of indices -/

namespace MulEquiv

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft'`
as a `MulEquiv`. -/
@[simps!]
def piCongrLeft' {ι ι' : Type*} (M : ι → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M i) ≃* ((i : ι') → M (e.symm i)) where
  toEquiv := Equiv.piCongrLeft' M e
  map_mul' _ _ := rfl

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft`
as a `MulEquiv`. -/
def piCongrLeft {ι ι' : Type*} (M : ι' → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M (e i)) ≃* ((i : ι') → M i) :=
  (piCongrLeft' M e.symm).symm

end MulEquiv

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

/-- Every finitely presented group is a vertex group of the free groupoid of a finite partial
order, at a point joined to every other point. -/
def FinitePosetModels : Prop :=
  ∀ (G : Type) [Group G] [Group.IsFinitelyPresented G], ∃ (P : Type) (_ : PartialOrder P)
    (_ : Fintype P) (x : P), (∀ y, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)) ∧
      Nonempty ((FreeGroupoid.mk x ⟶ FreeGroupoid.mk x) ≃* G)

/-- If every finitely presented group is a vertex group of the free groupoid of a finite partial
order (`FinitePosetModels`), then every finitely presented group is the fundamental group of a
finite path-connected T₀ space. -/
theorem exists_finite_fundamentalGroup_of_finitePosetModels (h : FinitePosetModels) (G : Type)
    [Group G] [Group.IsFinitelyPresented G] :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
      (_ : PathConnectedSpace X) (x : X), Nonempty (FundamentalGroup X x ≃* G) := by
  obtain ⟨P, _, _, x, hconn, ⟨e⟩⟩ := h G
  exact exists_finite_fundamentalGroup_of_vertexGroup G x hconn e

end Realisation

/-! ### Homeomorphisms and products -/

section Transfer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism induces an equivalence of fundamental groupoids. -/
def fundamentalGroupoidEquivOfHomeomorph (e : X ≃ₜ Y) :
    FundamentalGroupoid X ≌ FundamentalGroupoid Y :=
  .mk (FundamentalGroupoid.map e.toContinuousMap) (FundamentalGroupoid.map e.symm.toContinuousMap)
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp)
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp)

/-- A homeomorphism induces an isomorphism of fundamental groups. -/
def fundamentalGroupMulEquivOfHomeomorph (e : X ≃ₜ Y) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (e x) :=
  (fundamentalGroupoidEquivOfHomeomorph e).fullyFaithfulFunctor.mulEquivEnd
    (FundamentalGroupoid.mk x)

/-- The fundamental group of a binary product is the product of the fundamental groups: the
isomorphism sends a loop to its two coordinate loops. -/
def fundamentalGroupProdMulEquiv (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x × FundamentalGroup Y y where
  toFun g := (FundamentalGroup.map (ContinuousMap.fst) (x, y) g,
    FundamentalGroup.map (ContinuousMap.snd) (x, y) g)
  invFun g := .of (Path.Homotopic.prod g.1.toPath g.2.toPath)
  left_inv g := by
    ext1
    exact Path.Homotopic.prod_projLeft_projRight g.toPath
  right_inv g := by
    ext1
    · ext1
      exact Path.Homotopic.projLeft_prod _ _
    · ext1
      exact Path.Homotopic.projRight_prod _ _
  map_mul' g h := Prod.ext (map_mul _ g h) (map_mul _ g h)

/-- A simply connected factor does not change the fundamental group. -/
def fundamentalGroupProdMulEquivOfSimplyConnected [SimplyConnectedSpace Y] (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x :=
  letI : Unique (FundamentalGroup Y y) := uniqueOfSubsingleton 1
  (fundamentalGroupProdMulEquiv x y).trans MulEquiv.prodUnique

/-- If `X` is path connected and `Y` simply connected, the fundamental group of `X × Y` at any
point is isomorphic to that of `X` at any point. -/
theorem nonempty_fundamentalGroup_prod_mulEquiv [PathConnectedSpace X] [SimplyConnectedSpace Y]
    (p : X × Y) (x : X) : Nonempty (FundamentalGroup (X × Y) p ≃* FundamentalGroup X x) :=
  ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected p (x, p.2)).trans
    (fundamentalGroupProdMulEquivOfSimplyConnected x p.2)⟩

end Transfer

/-! ### Regrouping products of groups -/

section Regroup

variable {J : Type} (G : J → Type*) [∀ j, Mul (G j)]

/-- A countable product in which each factor is isomorphic to `G (c k)` and every fibre of `c`
is infinite is isomorphic to `∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod_of_fibre {K : Type} [Countable K] (H : K → Type*)
    [∀ k, Mul (H k)] (c : K → J) (hc : ∀ k, Nonempty (H k ≃* G (c k)))
    (hinf : ∀ j, {k | c k = j}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  have e1 : ∀ j, {k // c k = j} ≃ ℕ := fun j ↦
    have : Infinite {k // c k = j} := (hinf j).to_subtype
    (nonempty_denumerable {k // c k = j}).some.eqv
  let e : K ≃ J × ℕ :=
    (Equiv.sigmaFiberEquiv c).symm.trans ((Equiv.sigmaCongrRight e1).trans
      (Equiv.sigmaEquivProd J ℕ))
  exact ⟨(MulEquiv.piCongrRight fun k ↦ (hc k).some).trans
    (MulEquiv.piCongrLeft (fun p : J × ℕ ↦ G p.1) e)⟩

/-- A countable product in which every factor is isomorphic to some `G j`, for pairwise
non-isomorphic `G j`, each occurring infinitely often, is isomorphic to
`∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j') {K : Type}
    [Countable K] (H : K → Type*) [∀ k, Mul (H k)] (hex : ∀ k, ∃ j, Nonempty (H k ≃* G j))
    (h : ∀ j, {k | Nonempty (H k ≃* G j)}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  choose c hc using hex
  exact nonempty_mulEquiv_pi_prod_of_fibre G H c hc fun j ↦
    (h j).mono fun k hk ↦ huniq _ _ ⟨(hc k).some.symm.trans (Nonempty.some hk)⟩

end Regroup

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- The fundamental groups of the factors of the connected Babel cube are finitely presented. -/
theorem isFinitelyPresented_fundamentalGroup_factor (x : ConnectedBabelCube)
    (i : ConnectedIndex) : Group.IsFinitelyPresented (FundamentalGroup (Factor i.val) (x i)) :=
  isFinitelyPresented_fundamentalGroup _ _

/-- The fundamental group of a finite path-connected space `X` is the fundamental group of
infinitely many factors of the connected Babel cube: those of the classes of the spaces
`X × Indiscrete n`. -/
theorem infinite_setOf_fundamentalGroup_mulEquiv (x : ConnectedBabelCube) (X : Type*)
    [TopologicalSpace X] [Finite X] [PathConnectedSpace X] (x₀ : X) :
    {i : ConnectedIndex |
      Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* FundamentalGroup X x₀)}.Infinite := by
  let p : Index → Prop := fun i ↦ ∃ h : ConnectedSpace (Factor i),
    Nonempty (FundamentalGroup (Factor i) (x ⟨i, h⟩) ≃* FundamentalGroup X x₀)
  have hinj : Function.Injective fun n ↦ Nat.card (X × Indiscrete n) := fun m n hmn ↦ by
    simp only [Nat.card_prod, card_indiscrete] at hmn
    have := Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := X)) hmn
    omega
  have hp : {i | p i}.Infinite := infinite_of_card (Y := fun n ↦ X × Indiscrete n) hinj
    fun n i ⟨e⟩ ↦ ⟨connectedSpace_of_homeomorph e,
      ⟨(fundamentalGroupMulEquivOfHomeomorph e.symm _).trans
        (nonempty_fundamentalGroup_prod_mulEquiv _ x₀).some⟩⟩
  refine Set.Infinite.of_image Subtype.val (hp.mono ?_)
  rintro i ⟨h, hne⟩
  exact ⟨⟨i, h⟩, hne, rfl⟩

/-- A group realised as the fundamental group of a finite path-connected space is the
fundamental group of infinitely many factors of the connected Babel cube. -/
theorem infinite_setOf_fundamentalGroup_mulEquiv_of_exists (x : ConnectedBabelCube) (G : Type*)
    [Group G] (hG : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X)
      (_ : PathConnectedSpace X) (x₀ : X), Nonempty (FundamentalGroup X x₀ ≃* G)) :
    {i : ConnectedIndex | Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* G)}.Infinite := by
  obtain ⟨X, _, _, _, x₀, ⟨e⟩⟩ := hG
  refine (infinite_setOf_fundamentalGroup_mulEquiv x X x₀).mono ?_
  rintro i ⟨f⟩
  exact ⟨f.trans e⟩

/-- If every finitely presented group is a vertex group of the free groupoid of a finite partial
order (`FinitePosetModels`), then every finitely presented group is the fundamental group of
infinitely many factors of the connected Babel cube. -/
theorem infinite_setOf_fundamentalGroup_mulEquiv_of_finitePosetModels (h : FinitePosetModels)
    (x : ConnectedBabelCube) (G : Type) [Group G] [Group.IsFinitelyPresented G] :
    {i : ConnectedIndex | Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* G)}.Infinite := by
  obtain ⟨X, _, _, _, _, x₀, he⟩ := exists_finite_fundamentalGroup_of_finitePosetModels h G
  exact infinite_setOf_fundamentalGroup_mulEquiv_of_exists x G
    ⟨X, inferInstance, inferInstance, inferInstance, x₀, he⟩

/-- **Normal form of the fundamental group of the connected Babel cube.** Let `G j` be pairwise
non-isomorphic groups such that the fundamental group of every factor is isomorphic to some
`G j`, and each `G j` is the fundamental group of a finite path-connected space. Then the
fundamental group of the connected Babel cube is `∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_fundamentalGroup_mulEquiv_pi_prod (x : ConnectedBabelCube) {J : Type}
    (G : J → Type) [∀ j, Group (G j)] (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j')
    (hex : ∀ i : ConnectedIndex, ∃ j, Nonempty (FundamentalGroup (Factor i.val) (x i) ≃* G j))
    (hreal : ∀ j, ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X)
      (_ : PathConnectedSpace X) (x₀ : X), Nonempty (FundamentalGroup X x₀ ≃* G j)) :
    Nonempty (FundamentalGroup ConnectedBabelCube x ≃* ∀ p : J × ℕ, G p.1) := by
  obtain ⟨e⟩ := nonempty_mulEquiv_pi_prod G huniq
    (fun i : ConnectedIndex ↦ FundamentalGroup (Factor i.val) (x i)) hex
    fun j ↦ infinite_setOf_fundamentalGroup_mulEquiv_of_exists x (G j) (hreal j)
  exact ⟨(fundamentalGroupMulEquiv x).trans e⟩

/-- **Normal form of the fundamental group of the connected Babel cube**, for a system of
representatives `G j` of the isomorphism classes of finitely presented groups, assuming
`FinitePosetModels`: the fundamental group of the connected Babel cube is
`∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_fundamentalGroup_mulEquiv_pi_prod_of_finitePosetModels (h : FinitePosetModels)
    (x : ConnectedBabelCube) {J : Type} (G : J → Type) [∀ j, Group (G j)]
    [∀ j, Group.IsFinitelyPresented (G j)] (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j')
    (hall : ∀ (H : Type) [Group H] [Group.IsFinitelyPresented H], ∃ j, Nonempty (H ≃* G j)) :
    Nonempty (FundamentalGroup ConnectedBabelCube x ≃* ∀ p : J × ℕ, G p.1) := by
  refine nonempty_fundamentalGroup_mulEquiv_pi_prod x G huniq (fun i ↦ ?_) fun j ↦ ?_
  · have := isFinitelyPresented_fundamentalGroup_factor x i
    exact hall _
  · obtain ⟨X, _, _, _, _, x₀, he⟩ :=
      exists_finite_fundamentalGroup_of_finitePosetModels h (G j)
    exact ⟨X, inferInstance, inferInstance, inferInstance, x₀, he⟩

end ConnectedBabelCube

end TopologyByExample
