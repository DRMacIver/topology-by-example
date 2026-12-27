/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.GenericLift
public import TopologyByExample.Forcing.Proper.GenericSubmodel

/-!
# Lifting elementary submodels through a ccc order

Bundle the parameters needed to lift an elementary model through a
forcing. For ccc orders there is no need to choose a master condition.
Every generic gives an elementary extension with the same trace on
old sets, in particular the same height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A : ZFSet.{u}}

/-- The order belongs to the elementary submodel, and all old sets
of conditions belong to the ambient hereditary structure. -/
structure ForcingModel (P : ForcingPoset V) (θ K : ZFSet.{u}) : Prop
    extends ElemModel V θ K where
  points : P.P ∈ K
  order : P.le ∈ K
  one : P.one ∈ K
  power : powersetIn V P.P ∈ HThetaSpace V θ

namespace ForcingModel

/-- Every condition of a ccc order is generic over the submodel. -/
theorem master {P : ForcingPoset V} (h : ForcingModel P θ K)
    (hc : HasCCC V P) {q : ZFSet.{u}} (hq : q ∈ P.P) : IsNGenericIn V P K q := by
  refine ⟨hq, fun E he hs hd p hp ↦ ?_⟩
  obtain ⟨A, -, ha, hk, -, hm⟩ := exists_elem_maxAntichain hc h.toElemModel
    h.points h.order he hs hd
  obtain ⟨a, hA, hh⟩ := hm.2 p hp.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨ha hA, hk hA⟩, hh⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  (h : ForcingModel P θ K) (hc : HasCCC M.carrier P) (hg : IsGeneric P G)
include h hc hg

/-- The trace of every generic is generic over the elementary submodel. -/
theorem generic : IsElemGeneric P K {p | p ∈ G ∧ p ∈ K} :=
  isElemGeneric_inter_of_ccc hc h.toElemModel h.points h.order h.one hg

/-- The generic submodel is elementary at the original ambient cardinal. -/
theorem lift : ElemModel (M.extend _ hg).carrier θ (genericSubmodel P K G) := by
  have ht : HThetaSize (M.extend _ hg).carrier θ :=
    ⟨subset_genericExtension _ hg.one_mem h.mem,
      isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular h.omega (h.member h.points) hg,
      (ccc_aleph1In_eq M P hc hg).symm ▸ h.large⟩
  exact genericSubmodel_elem M P h.toElemModel h.power h.points h.order
    (h.master hc P.one_mem_P) hg hg.one_mem ht

/-- The countable case of the lifting theorem. -/
theorem lift_countable (hk : IsCountableIn M.carrier K) :
    CountableElemModel (M.extend _ hg).carrier θ (genericSubmodel P K G) :=
  (h.lift hc hg).toCountable (genericSubmodel_isCountableIn P h.internal hk hg)

/-- Intersect the lifted model with any old set. -/
theorem trace (ha : A ∈ M.carrier) : genericSubmodel P K G ∩ A = K ∩ A := by
  ext x
  have he := genericSubmodel_inter_ground M P h.toElemModel h.power h.points h.order h.one
    hg (h.generic hc hg) (x := x)
  rw [ZFSet.mem_inter, ZFSet.mem_inter]
  exact ⟨fun ⟨hx, hx'⟩ ↦ ⟨he.mp ⟨hx, trans ha hx'⟩, hx'⟩,
    fun ⟨hx, hx'⟩ ↦ ⟨(he.mpr hx).1, hx'⟩⟩

/-- The first uncountable ordinal cut is unchanged. -/
theorem height_eq :
    genericSubmodel P K G ∩ aleph1In (M.extend _ hg).carrier = K ∩ aleph1In M.carrier := by
  rw [ccc_aleph1In_eq M P hc hg]
  exact h.trace hc hg aleph1In_mem

end ForcingModel

end TopologyByExample.Forcing.Elementary
