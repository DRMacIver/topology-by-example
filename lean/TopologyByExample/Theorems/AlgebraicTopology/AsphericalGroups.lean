/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.GroupWithZero.Units.Equiv
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.PushoutI
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Slices.FiniteT0.BundlePart05

/-!
# `TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.AsphericalUnion
section _Consolidated_001

/-!
# Whitehead's union theorem for open covers

Let `X = U ∪ V` with `U` and `V` open. Suppose that `U`, `V` and `U ∩ V` are aspherical (at every
point, so they may be disconnected) and that each of them is `π₁`-injective in `X`: two loops in
the piece that are homotopic in `X` are already homotopic in the piece. Then `X` is aspherical.

This is the open-cover form of a theorem of J. H. C. Whitehead (1939) on unions of aspherical
complexes (not checked against the source). It covers both amalgamated free products (`U ∩ V`
connected) and HNN extensions (`U ∩ V` with two components), as in Hatcher, *Algebraic Topology*,
§1.B, Theorem 1B.11 and the preceding discussion of graphs of groups (statements checked, proofs
not checked against the source).

## Proof

Let `π : E → X` be a simply connected covering. For each piece `S`, the preimage `π⁻¹ S` covers
`S`, so its higher homotopy groups vanish. Its fundamental groups vanish too: a loop in `π⁻¹ S`
is null-homotopic in `E`, so its image is null-homotopic in `X`, hence, by `π₁`-injectivity, in
`S`, and the null-homotopy lifts to `π⁻¹ S`. So every path component of each preimage has
trivial homotopy groups, and hence trivial homology in positive degrees. The Mayer–Vietoris
sequence of the open cover of `E` by the preimages of `U` and `V` then shows that `E` has no
homology in degrees at least two, and it has none in degree one because it is simply connected.
So `E` is acyclic. The proof does not use that the nerve of the cover of `E` is a tree.

The Hurewicz theorem (a simply connected acyclic space is aspherical) is not yet available in
this library; it enters as the explicit hypothesis `TopologyByExample.HurewiczAcyclic`. With it
`E` is aspherical, hence so is `X`.

The wedge case (`U ∩ V` a point) is `Wip/FiniteT0FullWedgeAspherical.lean`, whose proof this
file follows.

## Main definitions and results

* `TopologyByExample.AsphericalUnion.PiOneInjective`: `π₁`-injectivity of a subspace.
* `TopologyByExample.AsphericalUnion.acyclicSpace_coveringSpace`: a simply connected covering
  of such a union is acyclic (no hypothesis).
* `TopologyByExample.AsphericalUnion.asphericalSpace`: the union is aspherical, given the
  Hurewicz input.
* `TopologyByExample.AsphericalUnion.asphericalSpace_of_finite`: the same for a path-connected
  finite T₀ space, using its regular universal cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory Limits

namespace TopologyByExample.AsphericalUnion

open Wedge Wedge.IsOpenWedge

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A subspace `S` is `π₁`-injective: loops in `S` that are homotopic in the whole space are
homotopic in `S`. -/
def PiOneInjective (S : Set X) : Prop :=
  ∀ (s : S) (f g : GenLoop (Fin 1) S s),
    GenLoop.Homotopic (mapGenLoop (incl S) f) (mapGenLoop (incl S) g) → GenLoop.Homotopic f g

variable {E : Type u} [TopologicalSpace E] {π : E → X}

/-- Over an aspherical `π₁`-injective subspace, a simply connected covering has trivial
homotopy groups in every positive degree at every point. -/
theorem subsingleton_homotopyGroup_preimage {S : Set X} (hS : PiOneInjective S)
    [hA : AsphericalSpace S] (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (e : π ⁻¹' S)
    (n : ℕ) (hn : 0 < n) : Subsingleton (HomotopyGroup.Pi n (π ⁻¹' S) e) := by
  have hπS : IsCoveringMap (S.restrictPreimage π) := hπ.restrictPreimage S
  rcases Nat.lt_or_ge n 2 with hn2 | hn2
  · obtain rfl : n = 1 := by omega
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨f, rfl⟩ := Quotient.exists_rep x
    obtain ⟨g, rfl⟩ := Quotient.exists_rep y
    apply Quotient.sound
    apply homotopic_of_isCoveringMap hπS zero_lt_one
    refine hS _ _ _ ?_
    have hE : Subsingleton (HomotopyGroup.Pi 1 E e.val) :=
      (HomotopyGroup.pi1EquivFundamentalGroup (x := e.val)).injective.subsingleton
    exact mapGenLoop_homotopic ⟨π, hπ.continuous⟩ (Quotient.exact
      (hE.elim (Quotient.mk _ (mapGenLoop (incl _) f)) (Quotient.mk _ (mapGenLoop (incl _) g))))
  · exact subsingleton_homotopyGroup_of_isCoveringMap hπS e n (by omega) (hA.out _ n hn2)

/-- Over an aspherical `π₁`-injective subspace, a simply connected covering has no
positive-degree singular homology. -/
theorem singularHomology_isZero_preimage {S : Set X} (hS : PiOneInjective S) [AsphericalSpace S]
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] (R : Type) [CommRing R] (n : ℕ) :
    IsZero (SingularHomology R (π ⁻¹' S) (n + 1)) :=
  singularHomology_isZero_succ_of_subsingleton_homotopyGroup R
    (fun e k hk ↦ subsingleton_homotopyGroup_preimage hS hπ e k hk) n

variable {U V : Set X}

/-- A simply connected covering of the union of two open sets which, with their intersection,
are aspherical and `π₁`-injective, has no singular homology in degrees at least two. -/
theorem subsingleton_singularHomology_coveringSpace (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) [AsphericalSpace U] [AsphericalSpace V]
    [AsphericalSpace (U ∩ V : Set X)] (iU : PiOneInjective U) (iV : PiOneInjective V)
    (iUV : PiOneInjective (U ∩ V)) (hπ : IsCoveringMap π) [SimplyConnectedSpace E]
    (R : Type) [CommRing R] (n : ℕ) : Subsingleton (SingularHomology R E (n + 2)) := by
  let U' : Set E := π ⁻¹' U
  let V' : Set E := π ⁻¹' V
  have hU' : IsOpen U' := hU.preimage hπ.continuous
  have hV' : IsOpen V' := hV.preimage hπ.continuous
  have hUV' : U' ∪ V' = univ := by rw [← preimage_union, hUV, preimage_univ]
  have hD : Subsingleton (SingularHomology R (U' ∩ V' : Set E) (n + 1)) := by
    have heq : U' ∩ V' = π ⁻¹' (U ∩ V) := by rw [← preimage_inter]
    rw [heq]
    exact ModuleCat.isZero_iff_subsingleton.mp (singularHomology_isZero_preimage iUV hπ R n)
  have hA0 := ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_preimage iU hπ R (n + 1))
  have hB0 := ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_preimage iV hπ R (n + 1))
  have hzero (z : SingularHomology R E (n + 2)) : z = 0 := by
    obtain ⟨⟨a, b⟩, hab⟩ := (mayerVietoris_exact_right R hU' hV' hUV' (n + 1) z).1
      (Subsingleton.elim _ _)
    rw [← hab, hA0.elim a 0, hB0.elim b 0]
    exact map_zero _
  exact ⟨fun x y ↦ (hzero x).trans (hzero y).symm⟩

/-- A simply connected covering of the union of two open sets which, with their intersection,
are aspherical and `π₁`-injective, is acyclic. -/
theorem acyclicSpace_coveringSpace (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V))
    (hπ : IsCoveringMap π) [SimplyConnectedSpace E] : AcyclicSpace E where
  pathConnected := inferInstance
  vanish n hn := by
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    cases k with
    | zero => exact (simplyConnected_trivialFirstHomology (X := E)).out
    | succ k =>
      exact subsingleton_singularHomology_coveringSpace hU hV hUV iU iV iUV hπ ℤ k

/-- **Whitehead's union theorem**, given the Hurewicz input: the union of two open sets which,
with their intersection, are aspherical and `π₁`-injective, is aspherical, provided it has a
surjective simply connected covering. -/
theorem asphericalSpace (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V))
    (hπ : IsCoveringMap π) (hsurj : Function.Surjective π) [SimplyConnectedSpace E]
    (hur : HurewiczAcyclic.{u}) : AsphericalSpace X where
  out x n hn := by
    obtain ⟨e, rfl⟩ := hsurj x
    have := (hur E (acyclicSpace_coveringSpace hU hV hUV iU iV iUV hπ) inferInstance).out e n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv hπ e hn).symm.injective.subsingleton

/-- **Whitehead's union theorem** for a path-connected finite T₀ space, given the Hurewicz
input. -/
theorem asphericalSpace_of_finite [Finite X] [T0Space X] [PathConnectedSpace X]
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set X)]
    (iU : PiOneInjective U) (iV : PiOneInjective V) (iUV : PiOneInjective (U ∩ V))
    (hur : HurewiczAcyclic.{u}) : AsphericalSpace X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let D := FinitePoset.regularUniversalCoverOfFiniteT0 x
  have := D.simplyConnectedSpace
  exact asphericalSpace hU hV hUV iU iV iUV D.isQuotientCoveringMap.isCoveringMap
    D.isQuotientCoveringMap.toIsQuotientMap.surjective hur

end TopologyByExample.AsphericalUnion

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.AsphericalUnionHolonomy
section _Consolidated_002

/-!
# `π₁`-injectivity of subposets from the holonomy of an edge labelling

Let `X` be a partial order with the upper-set topology and `L` a cocycle on its strictly
comparable pairs with values in a group `G`. Its holonomy is a functor from the fundamental
groupoid of `X` to `G`. For a subset `S`, the restriction of `L` is a cocycle on `S`, and the
holonomy of the restriction is the holonomy of `L` along the inclusion
(`TopologyByExample.AsphericalUnion.holonomy_restrict_map`). Hence, if the holonomy of the
restriction is faithful, loops in `S` that are homotopic in `X` are homotopic in `S`: `S` is
`π₁`-injective (`TopologyByExample.AsphericalUnion.piOneInjective_of_faithful`).

Faithfulness of a functor from a fundamental groupoid to a group may be checked at one point of
each path component (`TopologyByExample.AsphericalUnion.faithful_of_injective`).

This is the form in which `π₁`-injectivity enters Whitehead's union theorem
(`Wip/AsphericalUnion.lean`): one labelling of the whole space by a group in which the
fundamental groups of the pieces embed (for Higman's complex, Higman's group) certifies all the
pieces at once.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath Wedge Wedge.IsOpenWedge

universe u v

section Faithful

variable {Y : Type u} [TopologicalSpace Y] {G : Type v} [Group G]

/-- A functor from a fundamental groupoid to a group is faithful when it is injective on the
loops at one point of each path component. -/
theorem faithful_of_injective (F : FundamentalGroupoid Y ⥤ SingleObj G)
    (h : ∀ y : Y, ∃ s : Y, Joined s y ∧
      ∀ f g : FundamentalGroupoid.mk s ⟶ FundamentalGroupoid.mk s, F.map f = F.map g → f = g) :
    F.Faithful where
  map_injective {a b} f g hfg := by
    obtain ⟨s, hs, hinj⟩ := h a.as
    let p : FundamentalGroupoid.mk s ⟶ a :=
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk hs.somePath)
    have key : p ≫ f ≫ inv g ≫ inv p = 𝟙 _ := by
      apply hinj
      simp only [Functor.map_comp, Functor.map_inv, hfg, IsIso.hom_inv_id_assoc,
        IsIso.hom_inv_id]
      exact (F.map_id _).symm
    have : f ≫ inv g = 𝟙 _ := by
      have := congrArg (fun k ↦ inv p ≫ k ≫ p) key
      simpa using this
    simpa using congrArg (· ≫ g) this

end Faithful

section Restrict

variable {X : Type u} [PartialOrder X] {G : Type v} [Group G]

/-- The restriction of an edge labelling to a subset. -/
def restrictLabel (S : Set X) (L : Edge X → G) : Edge S → G :=
  fun e ↦ L ⟨(e.val.1.val, e.val.2.val), e.property⟩

variable {L : Edge X → G}

theorem isCocycle_restrictLabel (hL : IsCocycle L) (S : Set X) :
    IsCocycle (restrictLabel S L) :=
  fun a b c hab hbc ↦ hL a.val b.val c.val hab hbc

theorem eps_restrictLabel (S : Set X) (L : Edge X → G) (i z : S) :
    eps (restrictLabel S L) i z = eps L i.val z.val := by
  by_cases h : i < z
  · rw [eps_of_lt _ h, eps_of_lt _ (show i.val < z.val from h)]
    rfl
  · have h' : ¬ i.val < z.val := h
    simp [eps, h, h']

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The holonomy of the restriction of a cocycle to `S` is the holonomy of the cocycle along the
inclusion of `S`. -/
theorem holonomy_restrict_eq (hL : IsCocycle L) (S : Set X) :
    holonomy (isCocycle_restrictLabel hL S) = FundamentalGroupoid.map (incl S) ⋙ holonomy hL := by
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : S ↦ Ici i) isOpen_Ici'
    EdgePath.iUnion_Ici
  intro i a b γ hγ
  have hγ' : range (γ.map continuous_subtypeVal) ⊆ Ici i.val := by
    rintro _ ⟨t, rfl⟩
    exact hγ ⟨t, rfl⟩
  change _ = ((holonomy hL).map
    (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (γ.map continuous_subtypeVal))) : G)
  rw [holonomy_map_fromPath _ γ i hγ, holonomy_map_fromPath hL _ i.val hγ',
    eps_restrictLabel, eps_restrictLabel]

/-- The holonomy of the restriction along a path in `S` is the holonomy along its image. -/
theorem holonomy_restrict_map (hL : IsCocycle L) (S : Set X) {a b : S} (γ : Path a b) :
    ((holonomy (isCocycle_restrictLabel hL S)).map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
      (holonomy hL).map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (γ.map continuous_subtypeVal))) :=
  by rw [holonomy_restrict_eq hL S]; rfl

/-- A loop of generalized loops of dimension one as a path. -/
private theorem genLoop_homotopic_iff {Y : Type*} [TopologicalSpace Y] {y : Y}
    (f g : GenLoop (Fin 1) Y y) :
    GenLoop.Homotopic f g ↔
      (genLoopEquivOfUnique (Fin 1) f).Homotopic (genLoopEquivOfUnique (Fin 1) g) := by
  have e := (homotopyGroupEquivFundamentalGroupOfUnique (X := Y) (x := y) (Fin 1)).injective
  constructor
  · intro h
    have h1 : (Quotient.mk _ f : HomotopyGroup (Fin 1) Y y) = Quotient.mk _ g := Quotient.sound h
    have h2 := congrArg (homotopyGroupEquivFundamentalGroupOfUnique (X := Y) (x := y) (Fin 1)) h1
    exact Quotient.exact (End.homEquiv.symm.injective h2)
  · intro h
    have h2 : (homotopyGroupEquivFundamentalGroupOfUnique (X := Y) (x := y) (Fin 1))
        (Quotient.mk _ f) = homotopyGroupEquivFundamentalGroupOfUnique (Fin 1) (Quotient.mk _ g) :=
      congrArg End.homEquiv.symm (Quotient.sound h)
    exact Quotient.exact (e h2)

/-- If the holonomy of the restriction of a cocycle to `S` is faithful, then `S` is
`π₁`-injective. -/
theorem piOneInjective_of_faithful (hL : IsCocycle L) (S : Set X)
    [(holonomy (isCocycle_restrictLabel hL S)).Faithful] : PiOneInjective S := by
  refine fun s f g hfg ↦ ?_
  rw [genLoop_homotopic_iff] at hfg ⊢
  rw [← FundamentalGroupoid.fromPath_eq_iff_homotopic] at hfg ⊢
  apply (holonomy (isCocycle_restrictLabel hL S)).map_injective
  have hf := holonomy_restrict_map hL S (genLoopEquivOfUnique (Fin 1) f)
  have hg := holonomy_restrict_map hL S (genLoopEquivOfUnique (Fin 1) g)
  change ((holonomy (isCocycle_restrictLabel hL S)).map _ : G) =
    (holonomy (isCocycle_restrictLabel hL S)).map _
  rw [hf, hg]
  exact congrArg (fun k ↦ ((holonomy hL).map k : G)) hfg

end Restrict

end TopologyByExample.AsphericalUnion

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.AsphericalUnionCircle
section _Consolidated_003

/-!
# `π₁`-injectivity of pieces with cyclic fundamental groups

Whitehead's union theorem (`Wip/AsphericalUnion.lean`) needs each piece of an open cover to be
`π₁`-injective. For the pieces of a mapping-torus model of a Baumslag–Solitar group, every path
component has an infinite cyclic fundamental group. This file reduces `π₁`-injectivity of such a
piece to finitely many checks:

* a homomorphism from a cyclic group is injective as soon as some element has an image of
  infinite order (`TopologyByExample.AsphericalUnion.injective_of_isCyclic`);
* the holonomy of a cocycle gives a homomorphism on each fundamental group
  (`TopologyByExample.AsphericalUnion.loopHom`);
* a covering map is injective on fundamental groups
  (`TopologyByExample.AsphericalUnion.fundamentalGroup_map_injective`), which, with a covering
  of the four-point circle, shows that a fundamental group is cyclic;
* comparable points of a poset are joined by a path, so a chain of comparabilities joins its
  ends (`TopologyByExample.AsphericalUnion.joined_of_chain`).

The main result, `TopologyByExample.AsphericalUnion.piOneInjective_of_isCyclic`, assembles them:
a subset `S` is `π₁`-injective if every point of `S` is joined in `S` to a point at which the
fundamental group of `S` is cyclic and the holonomy of a cocycle of the whole poset takes a value
of infinite order on some loop in `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

universe u v

section Cyclic

variable {Γ G : Type*} [Group Γ] [Group G]

/-- A homomorphism from a cyclic group is injective as soon as the image of some element has
infinite order. -/
theorem injective_of_isCyclic [IsCyclic Γ] (ρ : Γ →* G) (δ : Γ) (hδ : ¬ IsOfFinOrder (ρ δ)) :
    Function.Injective ρ := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Γ)
  rw [injective_iff_map_eq_one]
  intro γ hγ
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg γ)
  obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg δ)
  rcases eq_or_ne n 0 with rfl | hn
  · exact zpow_zero g
  refine absurd ?_ hδ
  rw [map_zpow] at hγ ⊢
  have hfin : IsOfFinOrder (ρ g) := isOfFinOrder_iff_zpow_eq_one.mpr ⟨n, hn, hγ⟩
  exact hfin.zpow

end Cyclic

section Loop

variable {X : Type u} [TopologicalSpace X] {G : Type v} [Group G]

/-- A functor from the fundamental groupoid to a group, restricted to the loops at a point. -/
def loopHom (F : FundamentalGroupoid X ⥤ SingleObj G) (x : X) : FundamentalGroup X x →* G where
  toFun p := F.map p.asHom
  map_one' := F.map_id _
  map_mul' p q := by
    change F.map (q.asHom ≫ p.asHom) = _
    rw [F.map_comp, SingleObj.comp_as_mul]

theorem loopHom_apply (F : FundamentalGroupoid X ⥤ SingleObj G) (x : X)
    (p : FundamentalGroup X x) : loopHom F x p = F.map p.asHom :=
  rfl

end Loop

section Covering

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X]

/-- A covering map is injective on fundamental groups. -/
theorem fundamentalGroup_map_injective (p : C(E, X)) (hp : IsCoveringMap p) (e : E) :
    Function.Injective (FundamentalGroup.map p e) := by
  rintro ⟨a⟩ ⟨b⟩ hab
  replace hab := congrArg End.asHom hab
  congr 1
  induction a using Path.Homotopic.Quotient.ind with | mk γ =>
  induction b using Path.Homotopic.Quotient.ind with | mk δ =>
  have h : (γ.map p.continuous).Homotopic (δ.map p.continuous) :=
    Path.Homotopic.Quotient.exact hab
  exact Path.Homotopic.Quotient.eq.mpr <| (hp.homotopicRel_iff_comp
    (f₀ := γ.toContinuousMap) (f₁ := δ.toContinuousMap) (S := {0, 1})
    ⟨0, Or.inl rfl, by simp⟩).mpr h

/-- A space with a covering map to a space with cyclic fundamental groups has cyclic
fundamental groups. -/
theorem isCyclic_of_isCoveringMap (p : C(E, X)) (hp : IsCoveringMap p) (e : E)
    [IsCyclic (FundamentalGroup X (p e))] : IsCyclic (FundamentalGroup E e) :=
  isCyclic_of_injective _ (fundamentalGroup_map_injective p hp e)

end Covering

section Joined

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Comparable points of a poset with the upper-set topology are joined by a path. -/
theorem joined_of_le {x y : X} (h : x ≤ y) : Joined x y :=
  ⟨chartPath x le_rfl h⟩

/-- Comparable points are joined by a path. -/
theorem joined_of_comparable {x y : X} (h : x ≤ y ∨ y ≤ x) : Joined x y :=
  h.elim joined_of_le fun h ↦ (joined_of_le h).symm

/-- Every point of a chain of comparabilities is joined to its first point. -/
theorem joined_of_chain : ∀ (x : X) (l : List X),
    List.IsChain (fun a b ↦ a ≤ b ∨ b ≤ a) (x :: l) → ∀ y ∈ x :: l, Joined x y
  | x, [], _, y, hy => by
    rw [List.mem_singleton.mp hy]
  | x, z :: l, h, y, hy => by
    rw [List.isChain_cons_cons] at h
    have hz := joined_of_comparable h.1
    rcases List.mem_cons.mp hy with rfl | hy
    · exact Joined.refl _
    exact hz.trans (joined_of_chain z l h.2 y hy)

end Joined

section Piece

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {G : Type v} [Group G] {L : Edge X → G}

/-- **`π₁`-injectivity from cyclic fundamental groups.** A subset `S` is `π₁`-injective if every
point of `S` is joined in `S` to a point `s` at which the fundamental group of `S` is cyclic and
the holonomy of the restriction of a cocycle has a value of infinite order on some loop. -/
theorem piOneInjective_of_isCyclic (hL : IsCocycle L) (S : Set X)
    (h : ∀ y : S, ∃ s : S, Joined s y ∧ IsCyclic (FundamentalGroup S s) ∧
      ∃ δ : FundamentalGroup S s,
        ¬ IsOfFinOrder (loopHom (holonomy (isCocycle_restrictLabel hL S)) s δ)) :
    PiOneInjective S := by
  have : (holonomy (isCocycle_restrictLabel hL S)).Faithful := by
    refine faithful_of_injective _ fun y ↦ ?_
    obtain ⟨s, hs, hcyc, δ, hδ⟩ := h y
    refine ⟨s, hs, fun f g hfg ↦ ?_⟩
    have := injective_of_isCyclic _ δ hδ (a₁ := .of f) (a₂ := .of g) hfg
    exact congrArg End.asHom this
  exact piOneInjective_of_faithful hL S

end Piece

end TopologyByExample.AsphericalUnion

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.AsphericalUnionVanKampen
section _Consolidated_004

/-!
# Generation of fundamental groups by an open cover, and holonomy isomorphisms

Let `X = U ∪ V` with `U` and `V` open, and let `r` be a point joined to every point of `U`
inside `U`, to every point of `V` inside `V`, and to every point of `U ∩ V` inside `U ∩ V`. Then
the fundamental group `π₁(X, r)` is generated by the loops at `r` inside `U` and inside `V`: two
homomorphisms out of `π₁(X, r)` that agree on such loops are equal
(`TopologyByExample.AsphericalUnion.fundamentalGroup_hom_ext_of_cover`). This is the easy half of
the Seifert–van Kampen theorem; it is proved by conjugating with routes chosen inside the pieces
and using that a functor out of a fundamental groupoid is determined by its values on paths
inside the members of an open cover.

The consequence used for the finite models of Higman's group: if a homomorphism
`F : π₁(X, r) → PushoutI φ` sends the loops of `U` and of `V` into the two factors through
isomorphisms `π₁(U, r) ≃* G₀` and `π₁(V, r) ≃* G₁`, compatibly with the amalgamated subgroup,
then `F` is an isomorphism (`TopologyByExample.AsphericalUnion.pushoutMulEquiv`): the inverse is
assembled from the inverses of the two isomorphisms by the universal property of the pushout.

The file also records three facts about the holonomy of an edge labelling of a poset: it
commutes with group homomorphisms (`holonomy_mapLabel`), it is natural along order embeddings
(`holonomy_pullLabel`), and when the labelling is trivial on the edges of a rooted spanning tree
the loop of an edge has holonomy the label of the edge (`loopHom_holonomy_edgeLoop`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

universe u v w

/-! ### Generation by an open cover -/

section Generation

variable {X : Type u} [TopologicalSpace X]

/-- Conjugation by routes from a base point, as a functor to the fundamental group. -/
def routeConjFunctor {r : X} (ρ : ∀ x : X, FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x) :
    FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X r) where
  obj _ := SingleObj.star _
  map {x y} γ := End.of (ρ x.as ≫ γ ≫ inv (ρ y.as))
  map_id x := by
    apply End.ext
    simp only [Category.id_comp, IsIso.hom_inv_id]
    rfl
  map_comp f g := by
    apply End.ext
    rw [SingleObj.comp_as_mul, End.mul_asHom]
    simp

theorem fromPath_trans {a b c : X} (p : Path a b) (q : Path b c) :
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (p.trans q)) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p) ≫
        FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk q) :=
  rfl

theorem inv_fromPath {a b : X} (p : Path a b) :
    inv (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p.symm) := by
  rw [← Groupoid.inv_eq_inv]
  rfl

/-- **Generation by an open cover.** If `X = U ∪ V` with `U`, `V` open and every point is
joined to `r` by a path inside each piece that contains it, then homomorphisms out of
`π₁(X, r)` that agree on the loops inside `U` and inside `V` are equal. -/
theorem fundamentalGroup_hom_ext_of_cover {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) {r : X}
    (route : ∀ x : X, ∃ γ : Path r x, (x ∈ U → range γ ⊆ U) ∧ (x ∈ V → range γ ⊆ V))
    {M : Type w} [Group M] (f g : FundamentalGroup X r →* M)
    (hfU : ∀ γ : Path r r, range γ ⊆ U →
      f (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) =
        g (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))))
    (hfV : ∀ γ : Path r r, range γ ⊆ V →
      f (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) =
        g (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))) :
    f = g := by
  choose R hR using route
  let ρ : ∀ x : X, FundamentalGroupoid.mk r ⟶ FundamentalGroupoid.mk x := fun x ↦
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (R x))
  let C : Bool → Set X := fun b ↦ bif b then U else V
  have hC : ∀ b, IsOpen (C b) := fun b ↦ by cases b <;> assumption
  have hCU : (⋃ b, C b) = univ := by
    rw [← hUV]
    ext x
    simp only [mem_iUnion, mem_union]
    constructor
    · rintro ⟨b, hb⟩
      cases b
      · exact Or.inr hb
      · exact Or.inl hb
    · rintro (h | h)
      · exact ⟨true, h⟩
      · exact ⟨false, h⟩
  have key := fundamentalGroupoid_functor_ext_of_openCover C hC hCU
    (routeConjFunctor ρ ⋙ SingleObj.mapHom _ _ f) (routeConjFunctor ρ ⋙ SingleObj.mapHom _ _ g)
    (by
      intro b a c γ hγ
      have ha : a ∈ C b := hγ ⟨0, γ.source⟩
      have hc : c ∈ C b := hγ ⟨1, γ.target⟩
      have hRa : range (R a) ⊆ C b := by
        cases b
        · exact (hR a).2 ha
        · exact (hR a).1 ha
      have hRc : range (R c) ⊆ C b := by
        cases b
        · exact (hR c).2 hc
        · exact (hR c).1 hc
      have hloop : range ((R a).trans (γ.trans (R c).symm)) ⊆ C b := by
        rw [Path.trans_range, Path.trans_range, Path.symm_range]
        exact union_subset hRa (union_subset hγ hRc)
      change f (End.of (ρ a ≫ _ ≫ inv (ρ c))) = g (End.of (ρ a ≫ _ ≫ inv (ρ c)))
      have he : ρ a ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) ≫
          inv (ρ c) = FundamentalGroupoid.fromPath
            (Path.Homotopic.Quotient.mk ((R a).trans (γ.trans (R c).symm))) := by
        rw [fromPath_trans, fromPath_trans, ← inv_fromPath]
      rw [he]
      cases b
      · exact hfV _ hloop
      · exact hfU _ hloop)
  refine MonoidHom.ext fun q ↦ ?_
  have h := congrArg (fun F ↦ (F.map (inv (ρ r) ≫ q.asHom ≫ ρ r) : M)) key
  change f (End.of (ρ r ≫ (inv (ρ r) ≫ q.asHom ≫ ρ r) ≫ inv (ρ r))) =
    g (End.of (ρ r ≫ (inv (ρ r) ≫ q.asHom ≫ ρ r) ≫ inv (ρ r))) at h
  simpa using h

end Generation

/-! ### Isomorphisms onto amalgamated products -/

section Pushout

variable {X : Type u} [TopologicalSpace X] {G : Bool → Type v} [∀ i, Group (G i)]
  {H : Type v} [Group H] {φ : ∀ i, H →* G i}

/-- **The fundamental group of a union is an amalgamated product.** Let `X = U₀ ∪ U₁` be an
open cover as in `fundamentalGroup_hom_ext_of_cover`, with `r ∈ U₀ ∩ U₁`, and let
`F : π₁(X, r) → PushoutI φ` send the loops of `Uᵢ` into the factor `i` through an isomorphism
`hᵢ : π₁(Uᵢ, r) ≃* Gᵢ`. If the inverses of `h₀` and `h₁` agree on the amalgamated subgroup,
then `F` is an isomorphism. -/
def pushoutMulEquiv (U : Bool → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : U false ∪ U true = univ)
    {r : X} (hr : ∀ i, r ∈ U i)
    (route : ∀ x : X, ∃ γ : Path r x, ∀ i, x ∈ U i → range γ ⊆ U i)
    (F : FundamentalGroup X r →* Monoid.PushoutI φ)
    (h : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ ≃* G i)
    (hF : ∀ i, F.comp (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr i⟩) =
      (Monoid.PushoutI.of i).comp (h i).toMonoidHom)
    (hcompat : ((FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr false⟩).comp
        (h false).symm.toMonoidHom).comp (φ false) =
      ((FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr true⟩).comp
        (h true).symm.toMonoidHom).comp (φ true)) :
    FundamentalGroup X r ≃* Monoid.PushoutI φ :=
  let ψi : ∀ i, G i →* FundamentalGroup X r := fun i ↦
    (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr i⟩).comp
      (h i).symm.toMonoidHom
  let ψ : Monoid.PushoutI φ →* FundamentalGroup X r :=
    Monoid.PushoutI.lift ψi ((ψi false).comp (φ false)) (fun i ↦ by
      cases i
      · rfl
      · exact hcompat.symm)
  have hFψ : ∀ i (x : G i), F (ψi i x) = Monoid.PushoutI.of i x := fun i x ↦ by
    have := congrArg (fun k ↦ k ((h i).symm x)) (hF i)
    simpa [ψi] using this
  have hloop : ∀ i (γ : Path r r), range γ ⊆ U i →
      ψ (F (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))) =
        .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := fun i γ hγ ↦ by
    let γ' : Path (⟨r, hr i⟩ : U i) ⟨r, hr i⟩ :=
      { toFun := fun t ↦ ⟨γ t, hγ ⟨t, rfl⟩⟩
        continuous_toFun := by fun_prop
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    have hmap : FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨r, hr i⟩
        (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ'))) =
        .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := by
      apply End.ext
      change Path.Homotopic.Quotient.mk (γ'.map continuous_subtypeVal) = _
      congr 1
    have := congrArg (fun k ↦ k (.of (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk γ')))) (hF i)
    simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom] at this
    rw [← hmap, this, Monoid.PushoutI.lift_of]
    simp [ψi]
  have hroute : ∀ x : X, ∃ γ : Path r x, (x ∈ U true → range γ ⊆ U true) ∧
      (x ∈ U false → range γ ⊆ U false) := fun x ↦
    let ⟨γ, hγ⟩ := route x
    ⟨γ, hγ true, hγ false⟩
  have hcov' : U true ∪ U false = univ := by rw [union_comm]; exact hcov
  have left : ψ.comp F = MonoidHom.id _ :=
    fundamentalGroup_hom_ext_of_cover (hU true) (hU false) hcov' hroute _ _
      (fun γ hγ ↦ hloop true γ hγ) (fun γ hγ ↦ hloop false γ hγ)
  have right : F.comp ψ = MonoidHom.id _ :=
    Monoid.PushoutI.hom_ext_nonempty fun i ↦ MonoidHom.ext fun x ↦ by
      simp only [MonoidHom.comp_apply, Monoid.PushoutI.lift_of, MonoidHom.id_apply, ψ]
      exact hFψ i x
  MonoidHom.toMulEquiv F ψ left right

theorem pushoutMulEquiv_apply (U : Bool → Set X) (hU : ∀ i, IsOpen (U i))
    (hcov : U false ∪ U true = univ) {r : X} (hr : ∀ i, r ∈ U i)
    (route : ∀ x : X, ∃ γ : Path r x, ∀ i, x ∈ U i → range γ ⊆ U i)
    (F : FundamentalGroup X r →* Monoid.PushoutI φ)
    (h : ∀ i, FundamentalGroup (U i) ⟨r, hr i⟩ ≃* G i) (hF) (hcompat)
    (p : FundamentalGroup X r) :
    pushoutMulEquiv U hU hcov hr route F h hF hcompat p = F p :=
  rfl

end Pushout

/-! ### Holonomy along homomorphisms and order embeddings -/

section Holonomy

variable {P : Type u} [PartialOrder P] {G : Type v} [Group G] {K : Type w} [Group K]

/-- The image of an edge labelling under a group homomorphism. -/
def mapLabel (f : G →* K) (L : Edge P → G) : Edge P → K := fun e ↦ f (L e)

variable {L : Edge P → G}

theorem isCocycle_mapLabel (f : G →* K) (hL : IsCocycle L) : IsCocycle (mapLabel f L) :=
  fun a b c hab hbc ↦ by simp only [mapLabel, ← map_mul, hL a b c hab hbc]

theorem eps_mapLabel (f : G →* K) (L : Edge P → G) (i z : P) :
    eps (mapLabel f L) i z = f (eps L i z) := by
  rw [map_eps]
  rfl

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The holonomy of the image of a cocycle under a homomorphism is the image of its
holonomy. -/
theorem holonomy_mapLabel (f : G →* K) (hL : IsCocycle L) :
    holonomy (isCocycle_mapLabel f hL) = holonomy hL ⋙ SingleObj.mapHom _ _ f := by
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : P ↦ Ici i) isOpen_Ici'
    EdgePath.iUnion_Ici
  intro i a b γ hγ
  change _ = f ((holonomy hL).map _ : G)
  rw [holonomy_map_fromPath _ γ i hγ, holonomy_map_fromPath hL γ i hγ, eps_mapLabel,
    eps_mapLabel, map_mul, map_inv]

theorem loopHom_holonomy_mapLabel (f : G →* K) (hL : IsCocycle L) (x : P) :
    loopHom (holonomy (isCocycle_mapLabel f hL)) x = f.comp (loopHom (holonomy hL) x) := by
  rw [holonomy_mapLabel]
  rfl

end Holonomy

section Pull

variable {P : Type u} [PartialOrder P] {Q : Type v} [PartialOrder Q] {G : Type w} [Group G]

/-- The pullback of an edge labelling along an order embedding. -/
def pullLabel (f : P ↪o Q) (L : Edge Q → G) : Edge P → G :=
  fun e ↦ L ⟨(f e.val.1, f e.val.2), f.lt_iff_lt.mpr e.property⟩

variable {L : Edge Q → G}

theorem isCocycle_pullLabel (f : P ↪o Q) (hL : IsCocycle L) : IsCocycle (pullLabel f L) :=
  fun a b c hab hbc ↦ hL (f a) (f b) (f c) (f.lt_iff_lt.mpr hab) (f.lt_iff_lt.mpr hbc)

theorem eps_pullLabel (f : P ↪o Q) (L : Edge Q → G) (i z : P) :
    eps (pullLabel f L) i z = eps L (f i) (f z) := by
  by_cases h : i < z
  · rw [eps_of_lt _ h, eps_of_lt _ (f.lt_iff_lt.mpr h)]
    rfl
  · have h' : ¬ f i < f z := fun h' ↦ h (f.lt_iff_lt.mp h')
    simp [eps, h, h']

variable [TopologicalSpace P] [Topology.IsUpperSet P] [TopologicalSpace Q]
  [Topology.IsUpperSet Q]

/-- An order embedding as a continuous map of upper-set topologies. -/
def embMap (f : P ↪o Q) : C(P, Q) :=
  ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone⟩

/-- The holonomy of the pullback of a cocycle along an order embedding is the holonomy of the
cocycle along the embedding. -/
theorem holonomy_pullLabel (f : P ↪o Q) (hL : IsCocycle L) :
    holonomy (isCocycle_pullLabel f hL) = FundamentalGroupoid.map (embMap f) ⋙ holonomy hL := by
  apply fundamentalGroupoid_functor_ext_of_openCover (fun i : P ↦ Ici i) isOpen_Ici'
    EdgePath.iUnion_Ici
  intro i a b γ hγ
  have hγ' : range (γ.map (embMap f).continuous) ⊆ Ici (f i) := by
    rintro _ ⟨t, rfl⟩
    exact f.monotone (hγ ⟨t, rfl⟩)
  change _ = ((holonomy hL).map
    (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (γ.map (embMap f).continuous))) : G)
  rw [holonomy_map_fromPath _ γ i hγ, holonomy_map_fromPath hL _ (f i) hγ', eps_pullLabel,
    eps_pullLabel]
  rfl

theorem loopHom_holonomy_pullLabel (f : P ↪o Q) (hL : IsCocycle L) (x : P) :
    loopHom (holonomy (isCocycle_pullLabel f hL)) x =
      (loopHom (holonomy hL) (f x)).comp (FundamentalGroup.map (embMap f) x) := by
  rw [holonomy_pullLabel]
  rfl

end Pull

/-! ### Labellings that are trivial on a spanning tree -/

section Tree

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {G : Type v} [Group G] {L : Edge X → G} {x₀ : X} (T : RootedTree x₀) [DecidableLT X]

/-- A cocycle that is trivial on the edges of a rooted spanning tree has trivial holonomy along
the routes of the tree. -/
theorem holonomy_route_eq_one (hL : IsCocycle L) (hT : ∀ v (hv : v ≠ x₀), L (T.edge v hv) = 1)
    (v : X) : ((holonomy hL).map (T.route v) : G) = 1 := by
  induction hd : T.depth v using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases hv : v = x₀
    · subst v
      rw [T.route_root]
      exact (holonomy hL).map_id _
    rw [T.route_of_ne v hv, Functor.map_comp, SingleObj.comp_as_mul,
      ih _ (hd ▸ T.depth_lt v hv) _ rfl, mul_one, RootedTree.step, holonomy_map_chartArrow]
    have he := hT v hv
    unfold RootedTree.edge at he
    unfold RootedTree.base
    have hid : 𝟙 ((holonomy hL).obj { as := x₀ }) = (1 : G) := rfl
    split_ifs with h
    · simp only [h, ↓reduceDIte] at he
      simp [eps_of_lt _ h, he, hid]
    · simp only [h, ↓reduceDIte] at he
      simp [eps_of_lt _ ((T.comparable v hv).resolve_left h), he, hid]

/-- For a cocycle that is trivial on the edges of a rooted spanning tree, the holonomy of the
loop of an edge is its label. -/
theorem loopHom_holonomy_edgeLoop (hL : IsCocycle L)
    (hT : ∀ v (hv : v ≠ x₀), L (T.edge v hv) = 1) (e : Edge X) :
    loopHom (holonomy hL) x₀ (edgeLoop T e) = L e := by
  obtain ⟨⟨a, b⟩, h⟩ := e
  rw [loopHom_apply]
  change ((holonomy hL).map (T.route b ≫ chartArrow a h.le le_rfl ≫ inv (T.route a)) : G) = _
  rw [Functor.map_comp, Functor.map_comp, Functor.map_inv, SingleObj.comp_as_mul,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv, holonomy_route_eq_one T hL hT,
    holonomy_route_eq_one T hL hT, holonomy_map_chartArrow, eps_self, eps_of_lt _ h]
  simp only [inv_one, one_mul, mul_one]

end Tree

end TopologyByExample.AsphericalUnion

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.GroupTheoryBaumslagSolitar
section _Consolidated_005

/-!
# The Baumslag–Solitar group `BS(1, 2)`

The Baumslag–Solitar group `BS(1, 2) = ⟨b, s | s b s⁻¹ = b²⟩` is presented here as Mathlib's
`PresentedGroup` on `Fin 2`, the generator `0` being `b` and `1` being `s`, with the single
relator `s b s⁻¹ b⁻¹ b⁻¹`. (This is the convention of the relators of Higman's group in
`GroupTheoryHigman`: the second generator conjugates the first to its square.)

The group acts faithfully on `ℚ` by affine maps, `b` acting as `x ↦ x + 1` and `s` as `x ↦ 2x`.
Faithfulness is proved directly from the normal form `s⁻ᵐ bᵏ sⁿ` (`m n : ℕ`, `k : ℤ`), which every
element has. Consequences:

* `BaumslagSolitar12.isMulTorsionFree`: `BS(1, 2)` is torsion-free (an affine map
  `x ↦ αx + β` with `α > 0` of finite order is the identity);
* `BaumslagSolitar12.zpowers_b_injective`, `BaumslagSolitar12.zpowers_s_injective`: `b` and `s`
  have infinite order;
* `BaumslagSolitar12.range_s_inf_range_b`: the cyclic subgroups generated by `s` and `b` meet
  trivially.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupTheory

open Equiv

/-- The relator `s b s⁻¹ b⁻¹ b⁻¹` of `BS(1, 2)`, where `b = 0` and `s = 1`. -/
def bs12Relator : FreeGroup (Fin 2) :=
  FreeGroup.of 1 * FreeGroup.of 0 * (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0)⁻¹ * (FreeGroup.of 0)⁻¹

/-- The Baumslag–Solitar group `BS(1, 2) = ⟨b, s | s b s⁻¹ = b²⟩`. -/
abbrev BaumslagSolitar12 : Type :=
  PresentedGroup ({bs12Relator} : Set (FreeGroup (Fin 2)))

namespace BaumslagSolitar12

/-- The generator `b` of `BS(1, 2)`. -/
def b : BaumslagSolitar12 := PresentedGroup.of 0

/-- The generator `s` of `BS(1, 2)`, which conjugates `b` to its square. -/
def s : BaumslagSolitar12 := PresentedGroup.of 1

theorem s_mul_b_mul_inv_s : s * b * s⁻¹ = b ^ 2 := by
  have h := PresentedGroup.one_of_mem (rels := ({bs12Relator} : Set (FreeGroup (Fin 2))))
    (Set.mem_singleton bs12Relator)
  simp only [bs12Relator] at h
  change s * b * s⁻¹ * b⁻¹ * b⁻¹ = 1 at h
  rw [pow_two, ← mul_inv_eq_one, mul_inv_rev, ← mul_assoc]
  exact h

/-- Conjugation by `s` squares every power of `b`. -/
theorem s_mul_b_zpow (j : ℤ) : s * b ^ j = b ^ (2 * j) * s := by
  rw [← mul_inv_eq_iff_eq_mul, ← conj_zpow, s_mul_b_mul_inv_s, ← zpow_natCast, ← zpow_mul]
  norm_num

theorem s_pow_mul_b_zpow (n : ℕ) (j : ℤ) : s ^ n * b ^ j = b ^ (2 ^ n * j) * s ^ n := by
  induction n generalizing j with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc, s_mul_b_zpow, ← mul_assoc, ih, mul_assoc, pow_succ', mul_assoc]
    congr 2
    ring

theorem b_zpow_mul_inv_s (k : ℤ) : b ^ k * s⁻¹ = s⁻¹ * b ^ (2 * k) := by
  rw [eq_inv_mul_iff_mul_eq, ← mul_assoc, s_mul_b_zpow, mul_assoc, mul_inv_cancel, mul_one]

/-- A homomorphism out of `BS(1, 2)`, given images `x` of `b` and `y` of `s` with
`y x y⁻¹ = x²`. -/
def lift {G : Type*} [Group G] (x y : G) (h : y * x * y⁻¹ = x ^ 2) : BaumslagSolitar12 →* G :=
  PresentedGroup.toGroup (f := ![x, y]) (by
    rintro r rfl
    simp only [bs12Relator, map_mul, map_inv, FreeGroup.lift_apply_of,
      Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [h]
    group)

@[simp]
theorem lift_b {G : Type*} [Group G] (x y : G) (h : y * x * y⁻¹ = x ^ 2) : lift x y h b = x :=
  PresentedGroup.toGroup.of (f := ![x, y]) _ (x := 0)

@[simp]
theorem lift_s {G : Type*} [Group G] (x y : G) (h : y * x * y⁻¹ = x ^ 2) : lift x y h s = y :=
  PresentedGroup.toGroup.of (f := ![x, y]) _ (x := 1)

theorem hom_ext {G : Type*} [Group G] {f g : BaumslagSolitar12 →* G} (hb : f b = g b)
    (hs : f s = g s) : f = g :=
  PresentedGroup.ext fun i => by
    fin_cases i
    · exact hb
    · exact hs

/-- Every element of `BS(1, 2)` has the form `s⁻ᵐ bᵏ sⁿ`. -/
theorem exists_normalForm (g : BaumslagSolitar12) :
    ∃ m n : ℕ, ∃ k : ℤ, g = s⁻¹ ^ m * b ^ k * s ^ n := by
  have hg : g ∈ Subgroup.closure (Set.range (PresentedGroup.of :
      Fin 2 → BaumslagSolitar12)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hg using Subgroup.closure_induction_right with
  | one => exact ⟨0, 0, 0, by simp⟩
  | mul_right x _ y hy ih =>
    obtain ⟨m, n, k, rfl⟩ := ih
    obtain ⟨i, rfl⟩ := hy
    fin_cases i
    · refine ⟨m, n, k + 2 ^ n, ?_⟩
      change _ * b = _
      have := s_pow_mul_b_zpow n 1
      rw [zpow_one] at this
      rw [mul_assoc, this, ← mul_assoc, mul_assoc _ (b ^ k), ← zpow_add, mul_one]
    · exact ⟨m, n + 1, k, by change _ * s = _; rw [pow_succ, mul_assoc]⟩
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨m, n, k, rfl⟩ := ih
    obtain ⟨i, rfl⟩ := hy
    fin_cases i
    · refine ⟨m, n, k - 2 ^ n, ?_⟩
      change _ * b⁻¹ = _
      have := s_pow_mul_b_zpow n (-1)
      rw [zpow_neg_one] at this
      rw [mul_assoc, this, ← mul_assoc, mul_assoc _ (b ^ k), ← zpow_add]
      congr 3
      ring
    · change ∃ _ _ _, _ * s⁻¹ = _
      rcases n with _ | n
      · refine ⟨m + 1, 0, 2 * k, ?_⟩
        simp only [pow_zero, mul_one]
        rw [mul_assoc, b_zpow_mul_inv_s, ← mul_assoc, ← pow_succ]
      · exact ⟨m, n, k, by rw [pow_succ]; group⟩

/-! ### The affine model -/

/-- The doubling map `x ↦ 2x` of `ℚ`. -/
abbrev dbl : Perm ℚ := Equiv.mulLeft₀ 2 two_ne_zero

/-- The translation `x ↦ x + 1` of `ℚ`. -/
abbrev tr : Perm ℚ := Equiv.addRight 1

theorem dbl_apply (x : ℚ) : dbl x = 2 * x := rfl

theorem dbl_inv_apply (x : ℚ) : dbl⁻¹ x = x / 2 := by
  rw [Perm.inv_eq_iff_eq, dbl_apply]; ring

theorem tr_apply (x : ℚ) : tr x = x + 1 := rfl

theorem tr_inv_apply (x : ℚ) : tr⁻¹ x = x - 1 := by
  rw [Perm.inv_eq_iff_eq, tr_apply]; ring

theorem dbl_zpow_apply (n : ℤ) (x : ℚ) : (dbl ^ n) x = 2 ^ n * x := by
  induction n using Int.induction_on generalizing x with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Perm.mul_apply, ih, dbl_apply, zpow_add_one₀ two_ne_zero]
    ring
  | pred n ih =>
    rw [zpow_sub_one, Perm.mul_apply, ih, dbl_inv_apply, zpow_sub_one₀ two_ne_zero]
    ring

theorem tr_zpow_apply (k : ℤ) (x : ℚ) : (tr ^ k) x = x + k := by
  induction k using Int.induction_on generalizing x with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Perm.mul_apply, ih, tr_apply]
    push_cast; ring
  | pred n ih =>
    rw [zpow_sub_one, Perm.mul_apply, ih, tr_inv_apply]
    push_cast; ring

/-- The affine action of `BS(1, 2)` on `ℚ`: `b` acts as `x ↦ x + 1` and `s` as `x ↦ 2x`. -/
def model : BaumslagSolitar12 →* Perm ℚ :=
  lift tr dbl (by
    ext x
    simp only [Perm.mul_apply, pow_two, dbl_inv_apply, tr_apply, dbl_apply]
    ring)

@[simp] theorem model_b : model b = tr := lift_b _ _ _

@[simp] theorem model_s : model s = dbl := lift_s _ _ _

theorem model_normalForm_apply (m n : ℕ) (k : ℤ) (x : ℚ) :
    model (s⁻¹ ^ m * b ^ k * s ^ n) x = (2 ^ n * x + k) / 2 ^ m := by
  rw [map_mul, map_mul, map_pow, map_inv, map_zpow, map_pow, model_s, model_b, Perm.mul_apply,
    Perm.mul_apply, ← zpow_natCast, ← zpow_natCast dbl, ← zpow_neg_one, ← zpow_mul,
    dbl_zpow_apply, tr_zpow_apply, dbl_zpow_apply]
  simp only [zpow_natCast, neg_one_mul, zpow_neg]
  ring

/-- The affine action of `BS(1, 2)` on `ℚ` is faithful. -/
theorem model_injective : Function.Injective model := by
  rw [injective_iff_map_eq_one]
  intro g hg
  obtain ⟨m, n, k, rfl⟩ := exists_normalForm g
  have h0 := model_normalForm_apply m n k 0
  have h1 := model_normalForm_apply m n k 1
  rw [hg, Perm.one_apply] at h0 h1
  have hk : (k : ℚ) = 0 := by
    have : (2 : ℚ) ^ m ≠ 0 := by positivity
    field_simp at h0
    linarith
  have hk' : k = 0 := by exact_mod_cast hk
  rw [hk, mul_one, add_zero, eq_comm, div_eq_one_iff_eq (by positivity)] at h1
  have hmn : m = n := Nat.pow_right_injective (le_refl 2) (by exact_mod_cast h1.symm)
  subst hk' hmn
  rw [zpow_zero, mul_one, inv_pow, inv_mul_cancel]

/-- An affine permutation `x ↦ αx + β` of `ℚ` with `α > 0` and finite order is the identity. -/
theorem affine_eq_one_of_pow_eq_one {f : Perm ℚ} {α β : ℚ} (hα : 0 < α)
    (hf : ∀ x, f x = α * x + β) {N : ℕ} (hN : N ≠ 0) (h : f ^ N = 1) : f = 1 := by
  have key : ∀ N : ℕ, ∀ x, (f ^ N) x = α ^ N * x + β * ∑ i ∈ Finset.range N, α ^ i := by
    intro N
    induction N with
    | zero => simp
    | succ N ih =>
      intro x
      rw [pow_succ, Perm.mul_apply, ih, hf, Finset.sum_range_succ]
      ring
  have h0 := key N 0
  have h1 := key N 1
  rw [h, Perm.one_apply] at h0 h1
  have hαN : α ^ N = 1 := by linarith
  have hα1 : α = 1 := (pow_eq_one_iff_of_nonneg hα.le hN).1 hαN
  subst hα1
  simp only [one_pow, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, mul_zero,
    zero_add] at h0
  have hβ : β = 0 := by
    rcases mul_eq_zero.1 h0.symm with h | h
    · exact h
    · exact absurd (by exact_mod_cast h) hN
  ext x
  simp [hf, hβ]

/-- `BS(1, 2)` is torsion-free. -/
instance isMulTorsionFree : IsMulTorsionFree BaumslagSolitar12 := by
  rw [isMulTorsionFree_iff_not_isOfFinOrder]
  intro g hg hfin
  obtain ⟨N, hNpos, hN⟩ := isOfFinOrder_iff_pow_eq_one.1 hfin
  obtain ⟨m, n, k, rfl⟩ := exists_normalForm g
  refine hg (model_injective ?_)
  rw [map_one]
  refine affine_eq_one_of_pow_eq_one (α := 2 ^ n / 2 ^ m) (β := k / 2 ^ m) (by positivity)
    (fun x => by rw [model_normalForm_apply]; ring) hNpos.ne' ?_
  rw [← map_pow, hN, map_one]

theorem model_b_zpow_apply (k : ℤ) (x : ℚ) : model (b ^ k) x = x + k := by
  rw [map_zpow, model_b, tr_zpow_apply]

theorem model_s_zpow_apply (n : ℤ) (x : ℚ) : model (s ^ n) x = 2 ^ n * x := by
  rw [map_zpow, model_s, dbl_zpow_apply]

/-- `b` has infinite order. -/
theorem zpowers_b_injective : Function.Injective (zpowersHom BaumslagSolitar12 b) := by
  intro j k h
  have := congrArg (fun g => model g 0) h
  simp only [zpowersHom_apply, model_b_zpow_apply, zero_add] at this
  exact Multiplicative.toAdd.injective (by exact_mod_cast this)

/-- `s` has infinite order. -/
theorem zpowers_s_injective : Function.Injective (zpowersHom BaumslagSolitar12 s) := by
  intro j k h
  have := congrArg (fun g => model g 1) h
  simp only [zpowersHom_apply, model_s_zpow_apply, mul_one] at this
  exact Multiplicative.toAdd.injective (zpow_right_injective₀ (by norm_num) (by norm_num) this)

/-- The cyclic subgroups generated by `s` and by `b` meet trivially. -/
theorem range_s_inf_range_b :
    (zpowersHom BaumslagSolitar12 s).range ⊓ (zpowersHom BaumslagSolitar12 b).range = ⊥ := by
  rw [eq_bot_iff]
  rintro g ⟨⟨n, rfl⟩, ⟨k, hk⟩⟩
  have h0 := congrArg (fun g => model g 0) hk
  simp only [zpowersHom_apply, model_b_zpow_apply, model_s_zpow_apply, zero_add,
    mul_zero] at h0
  have : Multiplicative.toAdd k = 0 := by exact_mod_cast h0
  rw [Subgroup.mem_bot, ← hk, zpowersHom_apply, this, zpow_zero]

end BaumslagSolitar12

end TopologyByExample.GroupTheory

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.GroupTheoryPushoutI
section _Consolidated_006

/-!
# Free subgroups and torsion in amalgamated products

Let `P = Monoid.PushoutI φ` be the amalgamated product of groups `G i` over a group `H`, with
every `φ i : H →* G i` injective. Building on Mathlib's normal form for `P`
(`Monoid.PushoutI.Reduced.eq_empty_of_mem_range`), this file proves two standard facts.

* `PushoutI.lift_comp_injective`: if `f i : M i →* G i` are injective homomorphisms whose ranges
  meet the range of `φ i` trivially, then the induced map from the free product of the `M i` into
  `P` is injective: the images generate their free product.
* `PushoutI.isMulTorsionFree`: if every factor is torsion-free (and there is at least one factor),
  so is `P`. The proof is the usual cyclic-reduction argument: every element of `P` is conjugate
  either into a factor or to the product of a reduced word whose first and last letters lie in
  different factors, and the powers of such a word are again reduced and nonempty. This is the
  argument for the torsion theorem for free products with amalgamation (Lyndon–Schupp,
  *Combinatorial Group Theory*, Ch. IV, §2, Theorem 2.7): every element of finite order is
  conjugate into a factor.

Words are handled as lists of letters `Σ i, G i`, with `IsReducedList φ l` saying that no letter
lies in the image of `H` and that adjacent letters come from different factors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupTheory.PushoutI

open Monoid Monoid.PushoutI Function

variable {ι : Type*} {G : ι → Type*} {H : Type*} [∀ i, Group (G i)] [Group H]
  {φ : ∀ i, H →* G i}

variable (φ) in
/-- A list of letters is *reduced* when no letter lies in the image of the base group and
adjacent letters come from different factors. -/
structure IsReducedList (l : List (Σ i, G i)) : Prop where
  not_mem_range : ∀ p ∈ l, p.2 ∉ (φ p.1).range
  isChain : (l.map Sigma.fst).IsChain (· ≠ ·)

/-- The product in the amalgamated product of a list of letters. -/
def listProd (l : List (Σ i, G i)) : PushoutI φ :=
  (l.map fun p => of p.1 p.2).prod

@[simp]
theorem listProd_nil : listProd (φ := φ) [] = 1 := rfl

@[simp]
theorem listProd_cons (p : Σ i, G i) (l : List (Σ i, G i)) :
    listProd (φ := φ) (p :: l) = of p.1 p.2 * listProd l := by
  simp [listProd]

@[simp]
theorem listProd_append (l l' : List (Σ i, G i)) :
    listProd (φ := φ) (l ++ l') = listProd l * listProd l' := by
  simp [listProd]

/-- A nonempty reduced list does not multiply out to an element of the base group. -/
theorem IsReducedList.listProd_not_mem_range (hφ : ∀ i, Injective (φ i))
    {l : List (Σ i, G i)} (hl : IsReducedList φ l) (hne : l ≠ []) :
    listProd (φ := φ) l ∉ (base φ).range := by
  intro hmem
  let w : CoprodI.Word G :=
    ⟨l, fun p hp h1 => hl.not_mem_range p hp (by rw [h1]; exact one_mem _),
      (List.isChain_map _).1 hl.isChain⟩
  have hw : Reduced φ w := hl.not_mem_range
  have hprod : ofCoprodI w.prod = listProd (φ := φ) l := by
    simp [w, CoprodI.Word.prod, listProd, map_list_prod, Function.comp_def]
  have := hw.eq_empty_of_mem_range hφ (hprod ▸ hmem)
  exact hne (congrArg CoprodI.Word.toList this)

theorem IsReducedList.listProd_ne_one (hφ : ∀ i, Injective (φ i))
    {l : List (Σ i, G i)} (hl : IsReducedList φ l) (hne : l ≠ []) :
    listProd (φ := φ) l ≠ 1 := fun h =>
  hl.listProd_not_mem_range hφ hne ⟨1, by rw [map_one, h]⟩

/-! ### Free subgroups -/

/-- If `f i : M i →* G i` are injective and the range of each `f i` meets the range of `φ i`
trivially, then the free product of the `M i` embeds in the amalgamated product. -/
theorem lift_comp_injective {M : ι → Type*} [∀ i, Group (M i)] (f : ∀ i, M i →* G i)
    (hφ : ∀ i, Injective (φ i)) (hf : ∀ i, Injective (f i))
    (hdisj : ∀ i, (f i).range ⊓ (φ i).range = ⊥) :
    Injective (CoprodI.lift fun i => (of (φ := φ) i).comp (f i)) := by
  classical
  rw [injective_iff_map_eq_one]
  intro x hx
  set w := CoprodI.Word.equiv x
  have hxw : x = w.prod := (CoprodI.Word.equiv.symm_apply_apply x).symm
  let l : List (Σ i, G i) := w.toList.map fun p => ⟨p.1, f p.1 p.2⟩
  have hl : IsReducedList φ l := by
    refine ⟨?_, ?_⟩
    · simp only [l, List.mem_map]
      rintro _ ⟨p, hp, rfl⟩ hmem
      have : f p.1 p.2 ∈ (f p.1).range ⊓ (φ p.1).range := ⟨⟨_, rfl⟩, hmem⟩
      rw [hdisj, Subgroup.mem_bot, ← map_one (f p.1)] at this
      exact w.ne_one p hp (hf _ this)
    · simpa [l, Function.comp_def] using (List.isChain_map Sigma.fst).2 w.chain_ne
  have hprod : CoprodI.lift (fun i => (of (φ := φ) i).comp (f i)) w.prod = listProd l := by
    simp [l, CoprodI.Word.prod, listProd, map_list_prod, Function.comp_def]
  by_contra hne
  have hlne : l ≠ [] := by
    intro hl0
    simp only [l, List.map_eq_nil_iff] at hl0
    apply hne
    rw [hxw, CoprodI.Word.prod, hl0, List.map_nil, List.prod_nil]
  exact hl.listProd_ne_one hφ hlne (by rw [← hprod, ← hxw, hx])

/-! ### Torsion -/

/-- The powers of a cyclically reduced list are reduced and nonempty, so it has infinite order. -/
theorem listProd_pow_ne_one (hφ : ∀ i, Injective (φ i)) {p q : Σ i, G i}
    {m : List (Σ i, G i)} (hl : IsReducedList φ (p :: (m ++ [q]))) (hpq : p.1 ≠ q.1) {N : ℕ}
    (hN : N ≠ 0) : listProd (φ := φ) (p :: (m ++ [q])) ^ N ≠ 1 := by
  set l := p :: (m ++ [q]) with hl_def
  let L := (List.replicate N l).flatten
  have hprod : ∀ N, listProd (φ := φ) (List.replicate N l).flatten = listProd l ^ N := by
    intro N
    induction N with
    | zero => simp
    | succ N ih => rw [List.replicate_succ, List.flatten_cons, listProd_append, ih, pow_succ']
  have hfst : ∀ N, ((List.replicate (N + 1) l).flatten.map Sigma.fst).IsChain (· ≠ ·) := by
    intro N
    induction N with
    | zero => simpa using hl.isChain
    | succ N ih =>
      rw [List.replicate_succ, List.flatten_cons, List.map_append, List.isChain_append]
      refine ⟨hl.isChain, ih, ?_⟩
      intro x hx y hy
      rw [List.replicate_succ, List.flatten_cons, List.map_append, List.head?_append] at hy
      simp only [hl_def, List.map_cons, List.head?_cons, Option.some_or, Option.mem_def,
        Option.some.injEq] at hy
      simp only [hl_def, List.map_cons, List.map_append, List.map_nil, ← List.cons_append,
        List.getLast?_append, List.getLast?_singleton, Option.some_or, Option.mem_def,
        Option.some.injEq] at hx
      rw [← hx, ← hy]
      exact hpq.symm
  obtain ⟨N, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hN
  rw [← hprod]
  refine IsReducedList.listProd_ne_one hφ ⟨?_, hfst N⟩ ?_
  · intro r hr
    simp only [List.mem_flatten, List.mem_replicate] at hr
    obtain ⟨_, ⟨-, rfl⟩, hr⟩ := hr
    exact hl.not_mem_range r hr
  · simp [List.replicate_succ, hl_def]

theorem not_mem_range_of_mul_mem {i : ι} {x : G i} (hx : x ∉ (φ i).range) (h : H) :
    φ i h * x ∉ (φ i).range ∧ x * φ i h ∉ (φ i).range := by
  refine ⟨fun hm => hx ?_, fun hm => hx ?_⟩
  · have := mul_mem (inv_mem (⟨h, rfl⟩ : φ i h ∈ (φ i).range)) hm
    rwa [inv_mul_cancel_left] at this
  · have := mul_mem hm (inv_mem (⟨h, rfl⟩ : φ i h ∈ (φ i).range))
    rwa [mul_inv_cancel_right] at this

/-- Every element of the amalgamated product lies in a factor or is the product of a reduced list
of length at least two. -/
theorem mem_factor_or_exists_reducedList [Nonempty ι] (hφ : ∀ i, Injective (φ i))
    (g : PushoutI φ) :
    (∃ i x, g = of i x) ∨
      ∃ l : List (Σ i, G i), IsReducedList φ l ∧ 2 ≤ l.length ∧ g = listProd l := by
  classical
  obtain ⟨d⟩ := NormalWord.transversal_nonempty φ hφ
  set w := NormalWord.equiv (d := d) g
  have hg : g = base φ w.head * listProd w.toList := by
    have : (NormalWord.equiv (d := d)).symm w = g := (NormalWord.equiv (d := d)).symm_apply_apply g
    rw [← this]
    change w.prod = _
    simp [NormalWord.prod, CoprodI.Word.prod, listProd, map_list_prod, Function.comp_def]
  have hnot : ∀ p ∈ w.toList, p.2 ∉ (φ p.1).range := by
    intro p hp hmem
    apply w.ne_one p hp
    have hset : p.2 ∈ d.set p.1 := w.normalized p.1 p.2 hp
    have hc := (d.compl p.1).1 (a₁ := (⟨p.2, hmem⟩, ⟨1, d.one_mem p.1⟩))
      (a₂ := (⟨1, one_mem _⟩, ⟨p.2, hset⟩)) (by simp)
    simpa using congrArg (fun z => (z.1 : G p.1)) hc
  have hchain : (w.toList.map Sigma.fst).IsChain (· ≠ ·) :=
    (List.isChain_map Sigma.fst).2 w.chain_ne
  rcases hw : w.toList with _ | ⟨p, _ | ⟨q, r⟩⟩
  · left
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact ⟨i, φ i w.head, by rw [hg, hw, listProd_nil, mul_one, of_apply_eq_base]⟩
  · left
    refine ⟨p.1, φ p.1 w.head * p.2, ?_⟩
    rw [hg, hw, listProd_cons, listProd_nil, mul_one, map_mul, of_apply_eq_base]
  · right
    refine ⟨⟨p.1, φ p.1 w.head * p.2⟩ :: q :: r, ⟨?_, ?_⟩, by simp, ?_⟩
    · rintro x (_ | ⟨_, hx⟩)
      · exact (not_mem_range_of_mul_mem (hnot p (by simp [hw])) _).1
      · exact hnot x (by rw [hw]; exact List.mem_cons_of_mem _ hx)
    · simpa [hw] using hchain
    · rw [hg, hw]
      simp only [listProd_cons, map_mul, of_apply_eq_base, mul_assoc]

/-- Cyclic reduction: every product of a reduced list of length at least two is conjugate into a
factor or to the product of a reduced list whose first and last letters lie in different
factors. -/
theorem exists_conj_cyclicallyReduced :
    ∀ n, ∀ l : List (Σ i, G i), l.length = n → IsReducedList φ l → 2 ≤ n →
      ∃ c : PushoutI φ, (∃ i x, c * listProd l * c⁻¹ = of i x) ∨
        ∃ p q m, IsReducedList φ (p :: (m ++ [q])) ∧ p.1 ≠ q.1 ∧
          c * listProd l * c⁻¹ = listProd (p :: (m ++ [q])) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro l hlen hl hn
  rcases l with _ | ⟨p, t⟩
  · simp at hlen; omega
  rcases List.eq_nil_or_concat t with rfl | ⟨m, q, rfl⟩
  · simp at hlen; omega
  rw [List.concat_eq_append] at hl hlen ⊢
  by_cases hpq : p.1 ≠ q.1
  · exact ⟨1, Or.inr ⟨p, q, m, hl, hpq, by simp⟩⟩
  push Not at hpq
  obtain ⟨i, x⟩ := p
  obtain ⟨j, y⟩ := q
  simp only at hpq
  subst hpq
  have hchain := hl.isChain
  simp only [List.map_cons, List.map_append, List.map_nil] at hchain
  have hnot := hl.not_mem_range
  rcases m with _ | ⟨r0, m1⟩
  · simp at hchain
  have hr0 : i ≠ r0.1 := by
    simp only [List.cons_append, List.map_cons, List.isChain_cons_cons] at hchain
    exact hchain.1
  have htail := hchain.tail
  simp only [List.tail_cons] at htail
  have hconj : (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
      (of (φ := φ) i x)⁻¹⁻¹ = listProd (r0 :: m1) * of i (y * x) := by
    simp only [listProd_cons, listProd_append, listProd_nil, map_mul, inv_inv]
    group
  by_cases hz : y * x ∈ (φ i).range
  · obtain ⟨h, hh⟩ := hz
    -- absorb the base element into the last letter of `r0 :: m1`
    obtain ⟨m', ⟨k, z⟩, hm'⟩ : ∃ m' r, r0 :: m1 = m' ++ [r] := by
      rcases List.eq_nil_or_concat (r0 :: m1) with h0 | ⟨m', r, h1⟩
      · simp at h0
      · exact ⟨m', r, by simpa using h1⟩
    have hnotm : ∀ r ∈ m' ++ [⟨k, z⟩], r.2 ∉ (φ r.1).range := by
      rw [← hm']
      exact fun r hr => hnot r (List.mem_cons_of_mem _ (List.mem_append_left _ hr))
    have hz' : z ∉ (φ k).range := hnotm ⟨k, z⟩ (by simp)
    set l' : List (Σ i, G i) := m' ++ [⟨k, z * φ k h⟩] with hl'
    have hl'red : IsReducedList φ l' := by
      refine ⟨?_, ?_⟩
      · intro r hr
        rcases List.mem_append.1 hr with hr | hr
        · exact hnotm r (List.mem_append_left _ hr)
        · simp only [List.mem_singleton] at hr
          subst hr
          exact (not_mem_range_of_mul_mem hz' h).2
      · have : (l'.map Sigma.fst) = ((r0 :: m1).map Sigma.fst) := by simp [hl', hm']
        rw [this]
        exact (List.isChain_append.1 htail).1
    have hprod : (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
        (of (φ := φ) i x)⁻¹⁻¹ = listProd l' := by
      rw [hconj, hm', ← hh, of_apply_eq_base, hl']
      simp only [listProd_append, listProd_cons, listProd_nil, mul_one, map_mul,
        of_apply_eq_base, mul_assoc]
    have hlen' : l'.length + 2 = n := by
      rw [← hlen]
      have := congrArg List.length hm'
      simp [hl'] at this ⊢
      omega
    rcases m' with _ | ⟨r1, m''⟩
    · exact ⟨_, Or.inl ⟨k, z * φ k h, by rw [hprod, hl']; simp⟩⟩
    · obtain ⟨c, hc⟩ := ih l'.length (by omega) l' rfl hl'red (by simp [hl'])
      refine ⟨c * (of (φ := φ) i x)⁻¹, ?_⟩
      have : c * (of (φ := φ) i x)⁻¹ * listProd (⟨i, x⟩ :: (r0 :: m1 ++ [⟨i, y⟩])) *
          (c * (of (φ := φ) i x)⁻¹)⁻¹ = c * listProd l' * c⁻¹ := by
        rw [← hprod]; group
      rw [this]
      exact hc
  · refine ⟨(of (φ := φ) i x)⁻¹, Or.inr ⟨r0, ⟨i, y * x⟩, m1, ⟨?_, ?_⟩, hr0.symm, ?_⟩⟩
    · intro r hr
      simp only [List.mem_cons, List.mem_append, List.not_mem_nil, or_false] at hr
      rcases hr with rfl | hr | rfl
      · exact hnot _ (by simp)
      · exact hnot _ (by simp [hr])
      · exact hz
    · simpa using htail
    · rw [hconj]; simp [mul_assoc]

/-- An amalgamated product of torsion-free groups along injective maps is torsion-free. -/
theorem isMulTorsionFree [Nonempty ι] (hφ : ∀ i, Injective (φ i))
    [∀ i, IsMulTorsionFree (G i)] : IsMulTorsionFree (PushoutI φ) := by
  rw [isMulTorsionFree_iff_not_isOfFinOrder]
  intro g hg hfin
  obtain ⟨N, hNpos, hN⟩ := isOfFinOrder_iff_pow_eq_one.1 hfin
  have hfactor : ∀ i (x : G i), of (φ := φ) i x ^ N = 1 → of (φ := φ) i x = 1 := by
    intro i x hx
    rw [← map_pow, ← map_one (of (φ := φ) i)] at hx
    rw [(pow_eq_one_iff_left hNpos.ne').1 (of_injective hφ i hx), map_one]
  rcases mem_factor_or_exists_reducedList hφ g with ⟨i, x, rfl⟩ | ⟨l, hl, hlen, rfl⟩
  · exact hg (hfactor i x hN)
  obtain ⟨c, hc⟩ := exists_conj_cyclicallyReduced l.length l rfl hl hlen
  have hconj : (c * listProd (φ := φ) l * c⁻¹) ^ N = 1 := by
    rw [conj_pow, hN, mul_one, mul_inv_cancel]
  rcases hc with ⟨i, x, hx⟩ | ⟨p, q, m, hred, hpq, hx⟩
  · rw [hx] at hconj
    have := hfactor i x hconj
    rw [← hx, mul_inv_eq_one, mul_eq_left] at this
    exact hg this
  · rw [hx] at hconj
    exact listProd_pow_ne_one hφ hred hpq hNpos.ne' hconj

end TopologyByExample.GroupTheory.PushoutI

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.GroupTheoryHigman
section _Consolidated_007

/-!
# Higman's group

Higman's group is
`⟨a, b, c, d | b a b⁻¹ = a², c b c⁻¹ = b², d c d⁻¹ = c², a d a⁻¹ = d²⟩`
(G. Higman, *A finitely generated infinite simple group*, J. London Math. Soc. 26 (1951),
not checked against the source). Here it is `HigmanGroup`, Mathlib's `PresentedGroup` on `Fin 4`
with the relators `xᵢ₊₁ xᵢ xᵢ₊₁⁻¹ xᵢ⁻¹ xᵢ⁻¹` (indices modulo 4; `a, b, c, d = 0, 1, 2, 3`), in the
order and orientation of the presentation used for the finite model of its presentation complex.

## The amalgam decomposition

Write `BS = BS(1, 2) = ⟨b, s | s b s⁻¹ = b²⟩` (`GroupTheoryBaumslagSolitar`). For a chain
`u, v, w` with `v u v⁻¹ = u²` and `w v w⁻¹ = v²`, the group `Triple` is the amalgamated product of
two copies of `BS` (in the first `u = b`, `v = s`; in the second `v = b`, `w = s`) over the infinite
cyclic group generated by `v`. In `Triple` the elements `u` and `w` generate a free group of rank
two (`Triple.embed_injective`), because `⟨s⟩ ∩ ⟨b⟩ = 1` in `BS`. Higman's group is the amalgamated
product `HigmanModel` of two copies of `Triple`, for the chains `a, b, c` and `c, d, a`, over that
free group, with `a` and `c` exchanging roles (`higmanEquiv`). This is the standard decomposition
(Serre, *Trees*, Ch. I, §1.4, not checked against the source).

## Main results

* `HigmanGroup.isMulTorsionFree`: Higman's group is torsion-free (amalgams of torsion-free groups
  are torsion-free, `PushoutI.isMulTorsionFree`; `BS(1, 2)` is torsion-free);
* `HigmanGroup.not_isOfFinOrder_x`: every generator has infinite order;
* `HigmanGroup.infinite`: Higman's group is infinite;
* `HigmanGroup.not_commute_x`: consecutive generators do not commute, so the group is nonabelian
  (`HigmanGroup.exists_mul_ne_mul`);
* `HigmanGroup.isPerfect`: Higman's group is perfect: each relation exhibits `xᵢ` as the commutator
  `⁅xᵢ₊₁, xᵢ⁆`.

## Literature on acyclicity and asphericity (not formalised here)

Baumslag, Dyer and Heller, *The topology of discrete groups*, J. Pure Appl. Algebra 16 (1980),
§3 ("Some examples of acyclic groups"), pp. 11–12, write Higman's group with the relations
`b⁻¹ab = a², c⁻¹bc = b², d⁻¹cd = c², a⁻¹da = d²`, state the amalgam decomposition above (the two
rank-two free subgroups are asserted, not proved there), and say that a Mayer–Vietoris computation
shows the group to be acyclic. They attribute this to Dyer and Vasquez, *Some small aspherical
spaces*, J. Austral. Math. Soc. 16 (1973), 332–352 (not checked against the source), who, they
say, also show that the cell complex of the given presentation is aspherical, whence
`gf dim H = 2`. Replacing every generator by its inverse turns their relators into inverses of
cyclic conjugates of ours, so the two presentation complexes are homeomorphic.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupTheory

open Monoid Function
open scoped commutatorElement

local notation "BS" => BaumslagSolitar12

/-! ### The group `Triple` -/

/-- The two maps of the infinite cyclic group into `BS(1, 2)` along which `Triple` is formed: onto
the powers of `s` (first copy) and of `b` (second copy). -/
def tripleφ (i : Bool) : Multiplicative ℤ →* BS :=
  bif i then zpowersHom BS BaumslagSolitar12.b else zpowersHom BS BaumslagSolitar12.s

/-- The amalgamated product of two copies of `BS(1, 2)` identifying `s` of the first with `b` of
the second: `⟨u, v, w | v u v⁻¹ = u², w v w⁻¹ = v²⟩`. -/
abbrev Triple : Type := PushoutI tripleφ

namespace Triple

open BaumslagSolitar12

theorem tripleφ_injective (i : Bool) : Injective (tripleφ i) := by
  cases i
  · exact zpowers_s_injective
  · exact zpowers_b_injective

/-- The first generator `u` of `Triple`. -/
def u : Triple := PushoutI.of false b

/-- The middle generator `v` of `Triple`. -/
def v : Triple := PushoutI.of false s

/-- The last generator `w` of `Triple`. -/
def w : Triple := PushoutI.of true s

theorem of_true_b : PushoutI.of (φ := tripleφ) true b = v := by
  have h1 := PushoutI.of_apply_eq_base tripleφ true (Multiplicative.ofAdd 1)
  have h2 := PushoutI.of_apply_eq_base tripleφ false (Multiplicative.ofAdd 1)
  simp only [tripleφ, Bool.cond_true, Bool.cond_false, zpowersHom_apply, toAdd_ofAdd,
    zpow_one] at h1 h2
  rw [h1, ← h2]; rfl

theorem v_mul_u_mul_inv_v : v * u * v⁻¹ = u ^ 2 := by
  simp only [u, v, ← map_inv, ← map_mul, ← map_pow, s_mul_b_mul_inv_s]

theorem w_mul_v_mul_inv_w : w * v * w⁻¹ = v ^ 2 := by
  simp only [w, ← of_true_b, ← map_inv, ← map_mul, ← map_pow, s_mul_b_mul_inv_s]

/-- The free group of rank two, as a free product of two infinite cyclic groups. -/
abbrev F2 : Type := CoprodI fun _ : Bool => Multiplicative ℤ

/-- The maps of the two infinite cyclic factors of `F2` onto the powers of `b` in the first copy
of `BS(1, 2)` and of `s` in the second. -/
def embedφ (i : Bool) : Multiplicative ℤ →* BS :=
  bif i then zpowersHom BS s else zpowersHom BS b

/-- The free subgroup of `Triple` generated by `u` and `w`. -/
def embed : F2 →* Triple :=
  CoprodI.lift fun i => (PushoutI.of (φ := tripleφ) i).comp (embedφ i)

theorem embed_injective : Injective embed := by
  refine PushoutI.lift_comp_injective _ tripleφ_injective (fun i => ?_) (fun i => ?_)
  · cases i
    · exact zpowers_b_injective
    · exact zpowers_s_injective
  · cases i
    · rw [inf_comm]; exact range_s_inf_range_b
    · exact range_s_inf_range_b

/-- The generator of the first factor of `F2`. -/
def e₀ : F2 := CoprodI.of (i := false) (Multiplicative.ofAdd 1)

/-- The generator of the second factor of `F2`. -/
def e₁ : F2 := CoprodI.of (i := true) (Multiplicative.ofAdd 1)

@[simp] theorem embed_e₀ : embed e₀ = u := by
  simp [embed, e₀, embedφ, u]

@[simp] theorem embed_e₁ : embed e₁ = w := by
  simp [embed, e₁, embedφ, w]

/-- The automorphism of `F2` exchanging the two generators. -/
def swap : F2 →* F2 :=
  CoprodI.lift fun i => CoprodI.of (M := fun _ : Bool => Multiplicative ℤ) (i := !i)

@[simp] theorem swap_e₀ : swap e₀ = e₁ := by simp [swap, e₀, e₁]

@[simp] theorem swap_e₁ : swap e₁ = e₀ := by simp [swap, e₀, e₁]

theorem F2_hom_ext {K : Type*} [Group K] {f g : F2 →* K} (h₀ : f e₀ = g e₀)
    (h₁ : f e₁ = g e₁) : f = g := by
  refine CoprodI.ext_hom _ _ fun i => MonoidHom.ext_mint ?_
  cases i
  · exact h₀
  · exact h₁

theorem swap_swap (y : F2) : swap (swap y) = y := by
  rw [← MonoidHom.comp_apply]
  conv_rhs => rw [← MonoidHom.id_apply F2 y]
  congr 1
  exact F2_hom_ext (by simp) (by simp)

theorem swap_injective : Injective swap :=
  Function.LeftInverse.injective swap_swap

instance : IsMulTorsionFree Triple :=
  PushoutI.isMulTorsionFree tripleφ_injective

/-- A homomorphism out of `Triple`, given images of `u`, `v`, `w` satisfying the relations. -/
def lift {K : Type*} [Group K] (x y z : K) (h₁ : y * x * y⁻¹ = x ^ 2)
    (h₂ : z * y * z⁻¹ = y ^ 2) : Triple →* K :=
  PushoutI.lift (fun i => bif i then BaumslagSolitar12.lift y z h₂ else
    BaumslagSolitar12.lift x y h₁) (zpowersHom K y) (fun i => by
      cases i <;> exact MonoidHom.ext_mint (by simp [tripleφ]))

section lift

variable {K : Type*} [Group K] (x y z : K) (h₁ : y * x * y⁻¹ = x ^ 2)
  (h₂ : z * y * z⁻¹ = y ^ 2)

@[simp] theorem lift_u : lift x y z h₁ h₂ u = x := by simp [lift, u]

@[simp] theorem lift_v : lift x y z h₁ h₂ v = y := by simp [lift, v]

@[simp] theorem lift_w : lift x y z h₁ h₂ w = z := by simp [lift, w]

end lift

theorem hom_ext {K : Type*} [Group K] {f g : Triple →* K} (hu : f u = g u) (hv : f v = g v)
    (hw : f w = g w) : f = g := by
  refine PushoutI.hom_ext_nonempty fun i => ?_
  cases i
  · exact BaumslagSolitar12.hom_ext hu hv
  · refine BaumslagSolitar12.hom_ext ?_ hw
    simpa [of_true_b] using hv

theorem u_ne_one : u ≠ 1 := by
  intro h
  have : (PushoutI.of (φ := tripleφ) false) b = PushoutI.of false 1 := by
    rw [map_one]; exact h
  have hb := PushoutI.of_injective tripleφ_injective false this
  have := zpowers_b_injective (a₁ := Multiplicative.ofAdd 1) (a₂ := 1) (by simpa using hb)
  simp at this

theorem v_ne_one : v ≠ 1 := by
  intro h
  have : (PushoutI.of (φ := tripleφ) false) s = PushoutI.of false 1 := by
    rw [map_one]; exact h
  have hb := PushoutI.of_injective tripleφ_injective false this
  have := zpowers_s_injective (a₁ := Multiplicative.ofAdd 1) (a₂ := 1) (by simpa using hb)
  simp at this

theorem w_ne_one : w ≠ 1 := by
  intro h
  have : (PushoutI.of (φ := tripleφ) true) s = PushoutI.of true 1 := by
    rw [map_one]; exact h
  have hb := PushoutI.of_injective tripleφ_injective true this
  have := zpowers_s_injective (a₁ := Multiplicative.ofAdd 1) (a₂ := 1) (by simpa using hb)
  simp at this

end Triple

/-! ### Higman's group -/

/-- The relator `xᵢ₊₁ xᵢ xᵢ₊₁⁻¹ xᵢ⁻¹ xᵢ⁻¹` of Higman's group (indices modulo 4). -/
def higmanRelator (i : Fin 4) : FreeGroup (Fin 4) :=
  FreeGroup.of (i + 1) * FreeGroup.of i * (FreeGroup.of (i + 1))⁻¹ * (FreeGroup.of i)⁻¹ *
    (FreeGroup.of i)⁻¹

/-- Higman's group `⟨a, b, c, d | b a b⁻¹ = a², c b c⁻¹ = b², d c d⁻¹ = c², a d a⁻¹ = d²⟩`. -/
abbrev HigmanGroup : Type := PresentedGroup (Set.range higmanRelator)

/-- The amalgamated product of two copies of `Triple` (for the chains `a, b, c` and `c, d, a`)
over the free group on `a` and `c`. -/
def higmanφ (j : Bool) : Triple.F2 →* Triple :=
  bif j then Triple.embed.comp Triple.swap else Triple.embed

/-- The amalgam model of Higman's group. -/
abbrev HigmanModel : Type := PushoutI higmanφ

namespace HigmanGroup

open Triple

/-- The generators `a, b, c, d` of Higman's group are `x 0, x 1, x 2, x 3`. -/
def x (i : Fin 4) : HigmanGroup := PresentedGroup.of i

theorem x_succ_mul_x_mul_inv (i : Fin 4) : x (i + 1) * x i * (x (i + 1))⁻¹ = x i ^ 2 := by
  have h := PresentedGroup.one_of_mem (rels := Set.range higmanRelator) ⟨i, rfl⟩
  simp only [higmanRelator, map_mul, map_inv] at h
  change x (i + 1) * x i * (x (i + 1))⁻¹ * (x i)⁻¹ * (x i)⁻¹ = 1 at h
  rw [pow_two, ← mul_inv_eq_one, mul_inv_rev, ← mul_assoc]
  exact h

theorem higmanφ_false (y : F2) : higmanφ false y = embed y := rfl

theorem higmanφ_true (y : F2) : higmanφ true y = embed (swap y) := rfl

theorem higmanφ_injective (j : Bool) : Injective (higmanφ j) := by
  cases j
  · exact embed_injective
  · exact embed_injective.comp swap_injective

theorem of_false_u : PushoutI.of (φ := higmanφ) false u = PushoutI.of true w := by
  calc PushoutI.of (φ := higmanφ) false u = PushoutI.of false (higmanφ false e₀) := by
        rw [higmanφ_false, embed_e₀]
    _ = PushoutI.of true (higmanφ true e₀) := by
        rw [PushoutI.of_apply_eq_base, PushoutI.of_apply_eq_base]
    _ = PushoutI.of true w := by rw [higmanφ_true, swap_e₀, embed_e₁]

theorem of_false_w : PushoutI.of (φ := higmanφ) false w = PushoutI.of true u := by
  calc PushoutI.of (φ := higmanφ) false w = PushoutI.of false (higmanφ false e₁) := by
        rw [higmanφ_false, embed_e₁]
    _ = PushoutI.of true (higmanφ true e₁) := by
        rw [PushoutI.of_apply_eq_base, PushoutI.of_apply_eq_base]
    _ = PushoutI.of true u := by rw [higmanφ_true, swap_e₁, embed_e₀]

theorem relator_eq_one {K : Type*} [Group K] {p q : K} (h : q * p * q⁻¹ = p ^ 2) :
    q * p * q⁻¹ * p⁻¹ * p⁻¹ = 1 := by
  rw [h]; group

theorem map_rel {K L : Type*} [Group K] [Group L] (f : K →* L) {p q : K}
    (h : q * p * q⁻¹ = p ^ 2) : f q * f p * (f q)⁻¹ = f p ^ 2 := by
  rw [← map_inv, ← map_mul, ← map_mul, h, map_pow]

/-- The images of `a, b, c, d` in the amalgam model. -/
def toModelGen : Fin 4 → HigmanModel :=
  ![PushoutI.of false u, PushoutI.of false v, PushoutI.of false w, PushoutI.of true v]

theorem toModelGen_rel (i : Fin 4) :
    toModelGen (i + 1) * toModelGen i * (toModelGen (i + 1))⁻¹ = toModelGen i ^ 2 := by
  have h0 : toModelGen 0 = PushoutI.of false u := rfl
  have h1 : toModelGen 1 = PushoutI.of false v := rfl
  have h2 : toModelGen 2 = PushoutI.of true u := of_false_w
  have h3 : toModelGen 3 = PushoutI.of true v := rfl
  have h0' : toModelGen 0 = PushoutI.of true w := of_false_u
  have h2' : toModelGen 2 = PushoutI.of false w := rfl
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.isValue, Fin.reduceFinMk, Fin.reduceAdd]
  · rw [h0, h1]; exact map_rel _ v_mul_u_mul_inv_v
  · rw [h1, h2']; exact map_rel _ w_mul_v_mul_inv_w
  · rw [h2, h3]; exact map_rel _ v_mul_u_mul_inv_v
  · rw [h3, h0']; exact map_rel _ w_mul_v_mul_inv_w

/-- The map from Higman's group to its amalgam model. -/
def toModel : HigmanGroup →* HigmanModel :=
  PresentedGroup.toGroup (f := toModelGen) (by
    rintro _ ⟨i, rfl⟩
    simp only [higmanRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
    exact relator_eq_one (toModelGen_rel i))

@[simp] theorem toModel_x (i : Fin 4) : toModel (x i) = toModelGen i :=
  PresentedGroup.toGroup.of _

/-- The map from the copy of `Triple` for the chain `a, b, c`. -/
def fromTripleABC : Triple →* HigmanGroup :=
  Triple.lift (x 0) (x 1) (x 2) (x_succ_mul_x_mul_inv 0) (x_succ_mul_x_mul_inv 1)

/-- The map from the copy of `Triple` for the chain `c, d, a`. -/
def fromTripleCDA : Triple →* HigmanGroup :=
  Triple.lift (x 2) (x 3) (x 0) (x_succ_mul_x_mul_inv 2) (x_succ_mul_x_mul_inv 3)

/-- The map from the free group on `a` and `c`. -/
def fromF2 : F2 →* HigmanGroup :=
  CoprodI.lift fun i => bif i then zpowersHom _ (x 2) else zpowersHom _ (x 0)

@[simp] theorem fromF2_e₀ : fromF2 e₀ = x 0 := by simp [fromF2, e₀]

@[simp] theorem fromF2_e₁ : fromF2 e₁ = x 2 := by simp [fromF2, e₁]

/-- The map from the amalgam model back to Higman's group. -/
def fromModel : HigmanModel →* HigmanGroup :=
  PushoutI.lift (fun j => bif j then fromTripleCDA else fromTripleABC) fromF2 (fun j => by
    cases j
    · exact F2_hom_ext (by simp [higmanφ_false, fromTripleABC])
        (by simp [higmanφ_false, fromTripleABC])
    · exact F2_hom_ext (by simp [higmanφ_true, fromTripleCDA])
        (by simp [higmanφ_true, fromTripleCDA]))

theorem fromModel_comp_toModel : fromModel.comp toModel = MonoidHom.id _ := by
  refine PresentedGroup.ext fun i => ?_
  fin_cases i <;> simp [x, fromModel, fromTripleABC, fromTripleCDA] <;> rfl

theorem toModel_comp_fromModel : toModel.comp fromModel = MonoidHom.id _ := by
  refine PushoutI.hom_ext_nonempty fun j => ?_
  cases j
  · refine Triple.hom_ext ?_ ?_ ?_ <;>
      simp [fromModel, fromTripleABC, toModelGen]
  · refine Triple.hom_ext ?_ ?_ ?_ <;>
      simp [fromModel, fromTripleCDA, toModelGen, of_false_u, of_false_w]

/-- Higman's group is isomorphic to its amalgam model. -/
def higmanEquiv : HigmanGroup ≃* HigmanModel :=
  MonoidHom.toMulEquiv toModel fromModel fromModel_comp_toModel toModel_comp_fromModel

theorem toModel_injective : Injective toModel :=
  higmanEquiv.injective

instance : IsMulTorsionFree HigmanModel :=
  PushoutI.isMulTorsionFree higmanφ_injective

/-- Higman's group is torsion-free. -/
instance isMulTorsionFree : IsMulTorsionFree HigmanGroup :=
  toModel_injective.isMulTorsionFree toModel

theorem x_ne_one (i : Fin 4) : x i ≠ 1 := by
  intro h
  have h' := congrArg toModel h
  rw [toModel_x, map_one] at h'
  have hof : ∀ (j : Bool) (t : Triple), PushoutI.of (φ := higmanφ) j t = 1 → t = 1 :=
    fun j t ht => PushoutI.of_injective higmanφ_injective j (by rw [ht, map_one])
  fin_cases i
  · exact u_ne_one (hof _ _ h')
  · exact v_ne_one (hof _ _ h')
  · exact w_ne_one (hof _ _ h')
  · exact v_ne_one (hof _ _ h')

/-- Every generator of Higman's group has infinite order. -/
theorem not_isOfFinOrder_x (i : Fin 4) : ¬IsOfFinOrder (x i) :=
  isMulTorsionFree_iff_not_isOfFinOrder.1 isMulTorsionFree (x_ne_one i)

/-- Higman's group is infinite. -/
instance infinite : Infinite HigmanGroup :=
  not_finite_iff_infinite.1 fun _ => not_isOfFinOrder_x 0 (isOfFinOrder_of_finite _)

/-- Consecutive generators of Higman's group do not commute. -/
theorem not_commute_x (i : Fin 4) : ¬Commute (x (i + 1)) (x i) := by
  intro h
  have := x_succ_mul_x_mul_inv i
  rw [h.eq, mul_inv_cancel_right, pow_two, left_eq_mul] at this
  exact x_ne_one i this

/-- Higman's group is nonabelian. -/
theorem exists_mul_ne_mul : ∃ g h : HigmanGroup, g * h ≠ h * g :=
  ⟨x 1, x 0, not_commute_x 0⟩

/-- Higman's group is perfect: each relation exhibits `xᵢ` as the commutator `⁅xᵢ₊₁, xᵢ⁆`. -/
instance isPerfect : Group.IsPerfect HigmanGroup := by
  rw [Group.isPerfect_def, eq_top_iff]
  intro g _
  refine PresentedGroup.generated_by _ _ (fun i => ?_) g
  have : x i = ⁅x (i + 1), x i⁆ := by
    rw [commutatorElement_def, x_succ_mul_x_mul_inv, pow_two, mul_inv_cancel_right]
  change x i ∈ _
  rw [this]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)

/-- The abelianisation of Higman's group is trivial. -/
instance : Subsingleton (Group.Abelianization HigmanGroup) :=
  Group.subsingleton_abelianization_iff_isPerfect.2 isPerfect

end HigmanGroup

end TopologyByExample.GroupTheory

end

end _Consolidated_007
