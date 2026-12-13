/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.PresentedGroup
public import TopologyByExample.Wip.FiniteT0FullEdgePathCharts

/-!
# The edge-path presentation of the fundamental group of a finite space

Let `X` be a partial order with the upper set topology; for instance a finite T₀ space with
its specialization order. Its fundamental group at `x₀` has the following presentation:

* one generator `e_ab` for each strictly comparable pair `a < b`;
* one relator `e_ab e_bc e_ac⁻¹` for each chain `a < b < c`;
* one relator `e` for each edge `e` of a chosen spanning tree of the comparability graph.

This is the classical edge-path description of the fundamental group. Barmak, *Algebraic
Topology of Finite Topological Spaces and Applications*, LNM 2032, §2.4 (Theorem 2.4.3 and
Corollary 2.4.4), identifies `π₁(X, x₀)` with the edge-path group of the order complex `K(X)`,
using the isomorphism between edge-path groups and fundamental groups of simplicial complexes
(Spanier, *Algebraic Topology*, §3.6, Corollary 3.6.17; not checked against the source).
Killing the edges of a spanning tree is the standard passage from the edge-path groupoid to a
presentation of its vertex group. The proof here does not pass through the order complex: it
works directly with the open cover of `X` by its minimal open sets.

The spanning tree is given as a `RootedTree`: a parent function and a depth function, with
each point other than the root comparable with, and deeper than, its parent. For a finite
space with decidable order, the generators, the relators and the tree conditions are all
finite and decidable.

## Main definitions and results

* `TopologyByExample.FinitePoset.EdgePath.RootedTree`: a rooted spanning tree of the
  comparability graph.
* `TopologyByExample.FinitePoset.EdgePath.EdgePathGroup`: the presented group above.
* `TopologyByExample.FinitePoset.EdgePath.fundamentalGroupMulEquiv`: the isomorphism
  `FundamentalGroup X x₀ ≃* EdgePathGroup T`, whose inverse sends `e_ab` to the class of the loop
  that runs from `x₀` to `b` in the tree, from `b` down to `a`, and back to `x₀` in the tree
  (`TopologyByExample.FinitePoset.EdgePath.fundamentalGroupMulEquiv_symm_gen`).

Spanning trees exist in every connected space of this kind; see
`TopologyByExample.FinitePoset.EdgePath.exists_fundamentalGroup_mulEquiv` and its finite T₀
form `TopologyByExample.FinitePoset.EdgePath.FiniteT0.exists_fundamentalGroup_mulEquiv`.

## Proof

The map to the fundamental group sends each generator to the loop above; the triangle
relators hold because a chain `a < b < c` lies in the contractible open set `Ici a`, and the
tree relators hold by the choice of the routes in the tree. The inverse is the holonomy of
the covering space with fibre the presented group whose transition functions are given by
the generators (`TopologyByExample.FinitePoset.EdgePath.holonomy`). One composite is the
identity on generators; the other is checked on paths inside a single minimal open set,
which suffices by the van Kampen induction principle
`TopologyByExample.FinitePoset.fundamentalGroupoid_functor_ext_of_openCover`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology

namespace TopologyByExample.FinitePoset.EdgePath

universe u

variable (X : Type u) [PartialOrder X]

/-- Strict chains `a < b < c`: the triangles of the order complex. -/
abbrev Triangle : Type u := {t : X × X × X // t.1 < t.2.1 ∧ t.2.1 < t.2.2}

variable {X}

/-- The relator `e_ab e_bc e_ac⁻¹` of a triangle `a < b < c`. -/
def triangleRelator : Triangle X → FreeGroup (Edge X)
  | ⟨(a, b, c), hab, hbc⟩ =>
    FreeGroup.of ⟨(a, b), hab⟩ * FreeGroup.of ⟨(b, c), hbc⟩ *
      (FreeGroup.of ⟨(a, c), hab.trans hbc⟩)⁻¹

/-- A spanning tree of the comparability graph, rooted at `x₀`: every other point is
comparable with its parent and has larger depth, so that following parents leads to `x₀`. -/
structure RootedTree (x₀ : X) where
  /-- The parent of a point; its value at the root is irrelevant. -/
  parent : X → X
  /-- A depth function, decreasing along parents. -/
  depth : X → ℕ
  comparable : ∀ v, v ≠ x₀ → parent v < v ∨ v < parent v
  depth_lt : ∀ v, v ≠ x₀ → depth (parent v) < depth v

namespace RootedTree

variable {x₀ : X} (T : RootedTree x₀) [DecidableLT X]

/-- The edge joining a point other than the root to its parent. -/
def edge (v : X) (hv : v ≠ x₀) : Edge X :=
  if h : T.parent v < v then ⟨(T.parent v, v), h⟩
  else ⟨(v, T.parent v), (T.comparable v hv).resolve_left h⟩

/-- The relators of the edge-path presentation, indexed by the triangles and by the points
other than the root (one tree edge each). -/
def relator : Triangle X ⊕ {v : X // v ≠ x₀} → FreeGroup (Edge X)
  | .inl t => triangleRelator t
  | .inr ⟨v, hv⟩ => FreeGroup.of (T.edge v hv)

/-- The set of relators of the edge-path presentation. -/
def relators : Set (FreeGroup (Edge X)) := range T.relator

end RootedTree

/-- The edge-path group: generated by the strictly comparable pairs, subject to the triangle
relators and to the tree edges. -/
abbrev EdgePathGroup {x₀ : X} (T : RootedTree x₀) [DecidableLT X] : Type u :=
  PresentedGroup T.relators

section Group

variable {x₀ : X} (T : RootedTree x₀) [DecidableLT X]

/-- The generator of the edge-path group attached to a strictly comparable pair. -/
abbrev gen (e : Edge X) : EdgePathGroup T := PresentedGroup.of e

theorem isCocycle_gen : IsCocycle (gen T) := by
  intro a b c hab hbc
  have h : (PresentedGroup.mk T.relators) (triangleRelator ⟨(a, b, c), hab, hbc⟩) = 1 :=
    PresentedGroup.one_of_mem ⟨.inl ⟨(a, b, c), hab, hbc⟩, rfl⟩
  simp only [triangleRelator, map_mul, map_inv] at h
  exact mul_inv_eq_one.mp h

theorem gen_edge (v : X) (hv : v ≠ x₀) : gen T (T.edge v hv) = 1 :=
  PresentedGroup.one_of_mem ⟨.inr ⟨v, hv⟩, rfl⟩

end Group

namespace RootedTree

variable {x₀ : X} (T : RootedTree x₀)

/-- The lower of a point and its parent: both lie in its principal upper set. -/
noncomputable def base (v : X) : X := by
  classical
  exact if T.parent v < v then T.parent v else v

theorem base_le_parent (v : X) (hv : v ≠ x₀) : T.base v ≤ T.parent v := by
  unfold base
  split_ifs with h
  · exact le_rfl
  · exact ((T.comparable v hv).resolve_left h).le

theorem base_le_self (v : X) : T.base v ≤ v := by
  unfold base
  split_ifs with h
  · exact h.le
  · exact le_rfl

end RootedTree

variable [TopologicalSpace X] [Topology.IsUpperSet X]

namespace RootedTree

variable {x₀ : X} (T : RootedTree x₀)

/-- The step from the parent of a point to the point, inside a minimal open set. -/
noncomputable def step (v : X) (hv : v ≠ x₀) :
    FundamentalGroupoid.mk (T.parent v) ⟶ FundamentalGroupoid.mk v :=
  chartArrow (T.base v) (T.base_le_parent v hv) (T.base_le_self v)

open scoped Classical in
/-- The route from the root to a point along the tree. -/
noncomputable def route (v : X) : FundamentalGroupoid.mk x₀ ⟶ FundamentalGroupoid.mk v :=
  if h : v = x₀ then eqToHom (by rw [h]) else route (T.parent v) ≫ T.step v h
termination_by T.depth v
decreasing_by exact T.depth_lt v h

theorem route_root : T.route x₀ = 𝟙 _ := by
  rw [route, dite_eq_left_of_eq_true (eq_self x₀), eqToHom_refl]

theorem route_of_ne (v : X) (hv : v ≠ x₀) : T.route v = T.route (T.parent v) ≫ T.step v hv := by
  rw [route, dite_eq_right_of_eq_false (eq_false hv)]

end RootedTree

section Maps

variable {x₀ : X} (T : RootedTree x₀)

/-- The loop at `x₀` attached to a strictly comparable pair `a < b`: along the tree to `b`,
down to `a` in `Ici a`, and back along the tree. -/
noncomputable def edgeLoop : Edge X → FundamentalGroup X x₀
  | ⟨(a, b), h⟩ => End.of (T.route b ≫ chartArrow a h.le le_rfl ≫ inv (T.route a))

/-- The loop attached to `i ≤ z`, trivial when `i = z`. -/
theorem edgeLoop_eps {i z : X} (h : i ≤ z) :
    eps (edgeLoop T) i z = End.of (T.route z ≫ chartArrow i h le_rfl ≫ inv (T.route i)) := by
  rcases h.eq_or_lt with rfl | h
  · rw [eps_self, chartArrow_self]
    apply End.ext
    simp
  · rw [eps_of_lt _ h]
    rfl

theorem isCocycle_edgeLoop : IsCocycle (edgeLoop T) := by
  intro a b c hab hbc
  apply End.ext
  simp only [edgeLoop, End.mul_asHom, Category.assoc, IsIso.inv_hom_id_assoc]
  rw [← Category.assoc (chartArrow b _ _), chartArrow_of_le hab.le hbc.le le_rfl,
    chartArrow_comp]

variable [DecidableLT X]

theorem edgeLoop_edge (v : X) (hv : v ≠ x₀) : edgeLoop T (T.edge v hv) = 1 := by
  apply End.ext
  unfold RootedTree.edge
  have hs := T.route_of_ne v hv
  unfold RootedTree.step RootedTree.base at hs
  split_ifs with h
  · simp only [h, ite_true] at hs
    simp [edgeLoop, hs, chartArrow_comp_assoc, chartArrow_self]
  · simp only [h, ite_false] at hs
    simp [edgeLoop, hs]

/-- The map from the edge-path group to the fundamental group. -/
noncomputable def toFundamentalGroup : EdgePathGroup T →* FundamentalGroup X x₀ :=
  PresentedGroup.toGroup (f := edgeLoop T) (rels := T.relators) <| by
    rintro _ ⟨r | ⟨v, hv⟩, rfl⟩
    · obtain ⟨⟨a, b, c⟩, hab, hbc⟩ := r
      simp only [RootedTree.relator, triangleRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [isCocycle_edgeLoop T a b c hab hbc, mul_inv_cancel]
    · simp only [RootedTree.relator, FreeGroup.lift_apply_of]
      exact edgeLoop_edge T v hv

@[simp]
theorem toFundamentalGroup_gen (e : Edge X) : toFundamentalGroup T (gen T e) = edgeLoop T e :=
  PresentedGroup.toGroup.of _

/-- The holonomy of the covering space defined by the generators of the edge-path group. -/
noncomputable def ofFundamentalGroup : FundamentalGroup X x₀ →* EdgePathGroup T where
  toFun g := (holonomy (isCocycle_gen T)).map g.asHom
  map_one' := (holonomy (isCocycle_gen T)).map_id _
  map_mul' g h := (holonomy (isCocycle_gen T)).map_comp h.asHom g.asHom

theorem holonomy_route (v : X) : ((holonomy (isCocycle_gen T)).map (T.route v) :
    EdgePathGroup T) = (1 : EdgePathGroup T) := by
  induction hd : T.depth v using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases hv : v = x₀
    · subst v
      rw [T.route_root]
      exact (holonomy (isCocycle_gen T)).map_id _
    rw [T.route_of_ne v hv, Functor.map_comp, SingleObj.comp_as_mul,
      ih _ (hd ▸ T.depth_lt v hv) _ rfl]
    refine (mul_one (_ : EdgePathGroup T)).trans ?_
    rw [RootedTree.step, holonomy_map_chartArrow]
    have he := gen_edge T v hv
    unfold RootedTree.edge at he
    unfold RootedTree.base
    split_ifs with h
    · simp only [h, ↓reduceDIte] at he
      simp [eps_of_lt _ h, he]
    · simp only [h, ↓reduceDIte] at he
      simp [eps_of_lt _ ((T.comparable v hv).resolve_left h), he]

theorem ofFundamentalGroup_toFundamentalGroup :
    (ofFundamentalGroup T).comp (toFundamentalGroup T) = MonoidHom.id _ := by
  apply PresentedGroup.ext
  rintro ⟨⟨a, b⟩, h⟩
  simp only [MonoidHom.comp_apply, toFundamentalGroup_gen, MonoidHom.id_apply]
  change ((holonomy (isCocycle_gen T)).map
    (T.route b ≫ chartArrow a h.le le_rfl ≫ inv (T.route a)) :
      EdgePathGroup T) = gen T ⟨(a, b), h⟩
  rw [Functor.map_comp, Functor.map_comp, Functor.map_inv, SingleObj.comp_as_mul,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv, holonomy_route, holonomy_route,
    holonomy_map_chartArrow, eps_self, eps_of_lt _ h]
  change (1 : EdgePathGroup T) * gen T ⟨(a, b), h⟩ * 1 = gen T ⟨(a, b), h⟩
  simp

/-- Conjugation by the tree routes, as a functor to the fundamental group. -/
noncomputable def routeConj : FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X x₀) where
  obj _ := SingleObj.star _
  map {x y} γ := End.of (T.route x.as ≫ γ ≫ inv (T.route y.as))
  map_id x := by
    apply End.ext
    simp only [Category.id_comp, IsIso.hom_inv_id]
    rfl
  map_comp f g := by
    apply End.ext
    rw [SingleObj.comp_as_mul, End.mul_asHom]
    simp

theorem toFundamentalGroup_ofFundamentalGroup :
    (toFundamentalGroup T).comp (ofFundamentalGroup T) = MonoidHom.id _ := by
  have hF : holonomy (isCocycle_gen T) ⋙ SingleObj.mapHom _ _ (toFundamentalGroup T) =
      routeConj T := by
    apply fundamentalGroupoid_functor_ext_of_openCover (fun i : X ↦ Ici i) isOpen_Ici' iUnion_Ici
    intro i x y γ hγ
    have hx : i ≤ x := hγ ⟨0, γ.source⟩
    have hy : i ≤ y := hγ ⟨1, γ.target⟩
    change toFundamentalGroup T ((holonomy (isCocycle_gen T)).map _) = _
    rw [holonomy_map_fromPath _ γ i hγ, map_mul, map_inv, map_eps, map_eps]
    simp only [toFundamentalGroup_gen]
    rw [edgeLoop_eps T hx, edgeLoop_eps T hy]
    apply End.ext
    change (T.route x ≫ chartArrow i hx le_rfl ≫ inv (T.route i)) ≫
        Groupoid.inv (T.route y ≫ chartArrow i hy le_rfl ≫ inv (T.route i)) =
      T.route x ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) ≫
        inv (T.route y)
    rw [fromPath_eq_chartArrow i γ hγ, Groupoid.inv_eq_inv]
    simp [inv_chartArrow, chartArrow_comp_assoc]
  refine MonoidHom.ext fun g ↦ ?_
  have h := congrArg (fun F ↦ (F.map g.asHom : FundamentalGroup X x₀)) hF
  change toFundamentalGroup T ((holonomy (isCocycle_gen T)).map g.asHom) =
    End.of (T.route x₀ ≫ g.asHom ≫ inv (T.route x₀)) at h
  rw [MonoidHom.comp_apply, MonoidHom.id_apply]
  change toFundamentalGroup T ((holonomy (isCocycle_gen T)).map g.asHom) = g
  rw [h]
  apply End.ext
  simp [RootedTree.route_root]

/-- **Edge-path presentation of the fundamental group.** The fundamental group of a partial
order with the upper set topology is the edge-path group of a rooted spanning tree. -/
noncomputable def fundamentalGroupMulEquiv : FundamentalGroup X x₀ ≃* EdgePathGroup T :=
  MonoidHom.toMulEquiv (ofFundamentalGroup T) (toFundamentalGroup T)
    (toFundamentalGroup_ofFundamentalGroup T) (ofFundamentalGroup_toFundamentalGroup T)

@[simp]
theorem fundamentalGroupMulEquiv_symm_gen (e : Edge X) :
    (fundamentalGroupMulEquiv T).symm (gen T e) = edgeLoop T e :=
  toFundamentalGroup_gen T e

end Maps

end TopologyByExample.FinitePoset.EdgePath
