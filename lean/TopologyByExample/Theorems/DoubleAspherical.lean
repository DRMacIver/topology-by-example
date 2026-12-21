/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle070
public import TopologyByExample.Theorems.DoubleCharts
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
import all TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Asphericity of an open double

The fold detects loops on each side and, when the attaching map is injective
on fundamental groups, on their intersection too. Local contractibility
supplies the simply connected covering needed for Whitehead's union theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AsphericalUnion

open Wedge Wedge.IsOpenWedge

variable {W X : Type} [TopologicalSpace W] [TopologicalSpace X]

/-- An ambient map whose restriction detects loops witnesses injectivity of
the inclusion on fundamental groups. -/
theorem piOneInjective_of_injectiveProjection {U : Set W} (r : C(W, X))
    (h : ∀ x : U, Function.Injective (FundamentalGroup.map (r.comp (incl U)) x)) :
    PiOneInjective U := by
  intro x f g hfg
  have he : GenLoop.Homotopic (mapGenLoop (r.comp (incl U)) f)
      (mapGenLoop (r.comp (incl U)) g) := mapGenLoop_homotopic r hfg
  rw [genLoop_homotopic_iff] at he ⊢
  apply Path.Homotopic.Quotient.eq.mp
  apply (show Function.Injective (@FundamentalGroup.fromPath U _ x) from
    fun _ _ eq ↦ congrArg FundamentalGroup.toPath eq)
  apply h x
  exact congrArg FundamentalGroup.fromPath (Path.Homotopic.Quotient.eq.mpr he)

/-- Whitehead's union theorem when local contractibility guarantees a
simply connected cover. -/
theorem aspherical_of_localContractible [PathConnectedSpace W]
    (hl : LocalHomotopy.LocalContractible W)
    {U V : Set W} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    [AsphericalSpace U] [AsphericalSpace V] [AsphericalSpace (U ∩ V : Set W)]
    (iu : PiOneInjective U) (iv : PiOneInjective V) (ii : PiOneInjective (U ∩ V)) :
    AsphericalSpace W := by
  have hs := LocalHomotopy.simple_of_local hl
  have := LocalHomotopy.local_of_one (LocalHomotopy.one_of_simple hs)
  choose c hm ho _ hsc using fun w : W ↦ hs w univ Filter.univ_mem
  let A : FinitePoset.SimplyConnectedAtlas W W := ⟨c, ho, hsc, id, fun w ↦ mem_of_mem_nhds (hm w)⟩
  let D := A.regularUniversalCover (Classical.arbitrary W)
  have := D.simplyConnectedSpace
  exact asphericalSpace hu hv hc iu iv ii D.isQuotientCoveringMap.isCoveringMap
    D.isQuotientCoveringMap.surjective hurewiczAcyclic

end TopologyByExample.AsphericalUnion

namespace TopologyByExample.OpenDouble

open AsphericalUnion CWComplexes Wedge Wedge.IsOpenWedge

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem injective_of_equiv (e : ContinuousMap.HomotopyEquiv Y X) (y : Y) :
    Function.Injective (FundamentalGroup.map e.toFun y) := by
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  intro a b hab
  apply CategoryTheory.End.ext
  apply E.functor.map_injective
  exact congrArg CategoryTheory.End.asHom hab

variable (f : C(Y, X))

/-- The fold is a homotopy equivalence on either side. -/
theorem injective_side (i : Bool) : PiOneInjective (side f i) :=
  piOneInjective_of_injectiveProjection (fold f) (injective_of_equiv (sideEquiv f i))

/-- On the intersection the fold detects loops through the attaching map. -/
theorem injective_inter (h : ∀ y, Function.Injective (FundamentalGroup.map f y)) :
    PiOneInjective (side f false ∩ side f true) := by
  apply piOneInjective_of_injectiveProjection (fold f)
  have he : (fold f).comp (incl (side f false ∩ side f true)) =
      f.comp (interEquiv f).toFun := ContinuousMap.ext (fold_inter f)
  rw [he]
  intro z a b hab
  apply injective_of_equiv (interEquiv f) z
  apply h
  have hc (p : FundamentalGroup _ z) : FundamentalGroup.map (f.comp (interEquiv f).toFun) z p =
      FundamentalGroup.map f (interEquiv f z) (FundamentalGroup.map (interEquiv f).toFun z p) := by
    rcases p with ⟨q⟩
    exact Quotient.inductionOn q fun _ ↦ rfl
  exact (hc a).symm.trans (hab.trans (hc b))

/-- The open double of a map between locally contractible aspherical spaces
is aspherical when the map induces injections of fundamental groups. -/
theorem aspherical [PathConnectedSpace X] [Nonempty Y] [AsphericalSpace X] [AsphericalSpace Y]
    (hX : LocalHomotopy.LocalContractible X) (hY : LocalHomotopy.LocalContractible Y)
    (h : ∀ y, Function.Injective (FundamentalGroup.map f y)) : AsphericalSpace (Space f) := by
  have := pathConnected f
  have hl := localContractible f hX hY
  have := (asphericalSpace_iff_of_homotopyEquiv (sideEquiv f false)).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv (sideEquiv f true)).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv (interEquiv f)).mpr inferInstance
  exact aspherical_of_localContractible hl (open_side f false) (open_side f true) (union f)
    (injective_side f false) (injective_side f true) (injective_inter f h)

end TopologyByExample.OpenDouble
