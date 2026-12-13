/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastCylinderGlue
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Detecting first homology by abelian representations

A functor from the fundamental groupoid to a group has trivial restriction
to loops if it does at a single base point in each path component. This
condition is stable under homotopies and can be checked on the two pieces
of a path-connected open cover with path-connected overlap. For abelian
targets it detects the vanishing of integral first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.AsphericalUnion

open CategoryTheory Set Wedge.IsOpenWedge

variable {X Y G : Type} [TopologicalSpace X] [TopologicalSpace Y] [Group G]

/-- Every loop, at any base point, maps to the identity. -/
@[expose] def TrivialOnLoops (F : FundamentalGroupoid X ⥤ SingleObj G) : Prop :=
  ∀ x (p : FundamentalGroup X x), loopHom F x p = 1

namespace TrivialOnLoops

variable {F : FundamentalGroupoid X ⥤ SingleObj G}

theorem of_point [PathConnectedSpace X] (x : X)
    (h : ∀ p, loopHom F x p = 1) : TrivialOnLoops F := by
  intro y p
  let α := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
    (PathConnectedSpace.somePath x y))
  obtain ⟨q, rfl⟩ := (asIso α).conj.surjective p
  rw [loopHom_conj, h, map_one]

theorem pull (h : TrivialOnLoops F) (f : C(Y, X)) :
    TrivialOnLoops (FundamentalGroupoid.map f ⋙ F) :=
  fun y p ↦ h _ (FundamentalGroup.map f y p)

theorem homotopic {f g : C(Y, X)} (h : TrivialOnLoops (FundamentalGroupoid.map f ⋙ F))
    (e : f.Homotopic g) : TrivialOnLoops (FundamentalGroupoid.map g ⋙ F) := by
  let t := FundamentalGroupoidFunctor.homotopicMapsNatIso e.some
  intro y p
  have he := congrArg (fun a ↦ (F.map a : G)) (t.naturality p.asHom)
  have hp : (F.map ((FundamentalGroupoid.map f).map p.asHom) : G) = 1 := h y p
  rw [Functor.map_comp, Functor.map_comp, SingleObj.comp_as_mul, SingleObj.comp_as_mul,
    hp, mul_one] at he
  exact mul_right_cancel ((he.symm).trans (one_mul _).symm)

theorem of_equiv (e : ContinuousMap.HomotopyEquiv Y X)
    (h : TrivialOnLoops (FundamentalGroupoid.map e.toFun ⋙ F)) : TrivialOnLoops F := by
  have hh := h.pull e.invFun
  rw [← Functor.assoc, ← FundamentalGroupoid.map_comp] at hh
  have hi := hh.homotopic e.right_inv
  rwa [FundamentalGroupoid.map_id, Functor.id_comp] at hi

theorem union [PathConnectedSpace X] {U V : Set X}
    [PathConnectedSpace U] [PathConnectedSpace V] [PathConnectedSpace (U ∩ V : Set X)]
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (a : TrivialOnLoops (FundamentalGroupoid.map (incl U) ⋙ F))
    (b : TrivialOnLoops (FundamentalGroupoid.map (incl V) ⋙ F)) : TrivialOnLoops F := by
  let r : ↥(U ∩ V) := Classical.arbitrary _
  have eq := unique_loops hu hv hc r (loopHom F r.val) 1
    (MonoidHom.ext (fun p ↦ a _ p)) (MonoidHom.ext (fun p ↦ b _ p))
  exact of_point r.val fun p ↦ DFunLike.congr_fun eq p

end TrivialOnLoops

theorem trivialFirstHomology_iff_loops [PathConnectedSpace X] :
    TrivialFirstHomologySpace X ↔ ∀ (M : Type) [CommGroup M]
      (F : FundamentalGroupoid X ⥤ SingleObj M), TrivialOnLoops F := by
  constructor
  · intro ht M _ F x p
    have := ht.out
    have : Subsingleton (Multiplicative (SingularHomology ℤ X 1)) :=
      Equiv.subsingleton Multiplicative.toAdd
    have := (hurewiczH1 x).toEquiv.subsingleton
    rw [← Group.Abelianization.lift_apply_of (loopHom F x) p,
      Subsingleton.elim (Group.Abelianization.of p) 1, map_one]
  intro h
  let x : X := Classical.arbitrary _
  let M := Group.Abelianization (FundamentalGroup X x)
  let ρ (y : X) := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
    (PathConnectedSpace.somePath x y))
  have ht := h M (routeConjFunctor ρ ⋙ SingleObj.mapHom _ _ Group.Abelianization.of)
  have one (a : M) : a = 1 := by
    obtain ⟨p, rfl⟩ := Group.Abelianization.surjective_of (FundamentalGroup X x) a
    obtain ⟨q, rfl⟩ := (asIso (ρ x)).symm.conj.surjective p
    exact ht x q
  have : Subsingleton M := ⟨fun a b ↦ (one a).trans (one b).symm⟩
  have := (hurewiczH1 x).symm.toEquiv.subsingleton
  exact ⟨Equiv.subsingleton (α := SingularHomology ℤ X 1)
    (β := Multiplicative (SingularHomology ℤ X 1)) Multiplicative.ofAdd⟩

assert_standard_axioms trivialFirstHomology_iff_loops
assert_standard_axioms TrivialOnLoops.union

end TopologyByExample.AsphericalUnion
