/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Slices.FiniteT0.BundlePart02

/-!
# Homology and principal fibres of finite poset maps

For the upper-set topology, local homology comparisons on the inverse images of
principal filters give a global homology comparison. In particular, deleting a point
whose strict upper set is contractible preserves singular homology. The proof uses
the local-to-global argument of McCord.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.McCord

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A principal-fibre criterion for a map to preserve homology, with the local comparison
expressed by the map from each fibre to a point. -/
theorem quasiIso_of_principalOpen_toPoint [PartialOrder Y] [Finite Y] [Topology.IsUpperSet Y]
    (R : Type) [CommRing R] (f : C(X, Y))
    (hf : ∀ y : Y, QuasiIso (concreteSingularChainMap R
      (ContinuousMap.const (f ⁻¹' Ici y) (PUnit.unit : PUnit)))) :
    QuasiIso (concreteSingularChainMap R f) := by
  apply quasiIso_of_principalOpen R f
  intro y
  let p : C(Ici y, PUnit) := ContinuousMap.const (Ici y) PUnit.unit
  have := FinitePoset.contractibleSpace_Ici y
  have hp : QuasiIso (concreteSingularChainMap R p) :=
    quasiIso_concreteSingularChainMap_of_contractible R p
  have hcomp : p.comp (f.restrictPreimage (Ici y)) =
      ContinuousMap.const (f ⁻¹' Ici y) PUnit.unit := rfl
  rw [quasiIso_concreteSingularChainMap_iff] at hp ⊢
  have h := (quasiIso_concreteSingularChainMap_iff R _).mp (hf y)
  intro n
  have hn := h n
  rw [← hcomp, singularHomologyMap_comp] at hn
  have := hp n
  exact CategoryTheory.IsIso.of_isIso_comp_right
    (singularHomologyMap R (f.restrictPreimage (Ici y)) n) (singularHomologyMap R p n)

/-- Deleting a point with a contractible strict upper set induces isomorphisms
in singular homology. -/
theorem quasiIso_delete_of_contractible_Ioi [PartialOrder X] [Finite X] [Topology.IsUpperSet X]
    (R : Type) [CommRing R] (x : X) [ContractibleSpace (Ioi x)] :
    QuasiIso (concreteSingularChainMap R
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(({x}ᶜ : Set X), X))) := by
  let i : C(({x}ᶜ : Set X), X) := ⟨Subtype.val, continuous_subtypeVal⟩
  change QuasiIso (concreteSingularChainMap R i)
  apply quasiIso_of_principalOpen_toPoint
  intro y
  suffices ContractibleSpace (i ⁻¹' Ici y) by
    exact quasiIso_concreteSingularChainMap_of_contractible R _
  by_cases h : y = x
  · subst y
    let e : (i ⁻¹' Ici x) ≃ₜ Ioi x := {
      toFun w := ⟨w.val.val, lt_of_le_of_ne w.property (Ne.symm w.val.property)⟩
      invFun w := ⟨⟨w.val, ne_of_gt w.property⟩, w.property.le⟩
      left_inv _ := rfl
      right_inv _ := rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
    exact (Homeomorph.contractibleSpace_iff e).mpr inferInstance
  · refine FinitePoset.contractibleSpace_of_forall_specializes ⟨⟨y, h⟩, le_rfl⟩ (fun w ↦ ?_)
    have h' : w.val.val ⤳ y := Topology.IsUpperSet.specializes_iff_le.mpr w.property
    exact (subtype_specializes_iff _ _).2 ((subtype_specializes_iff _ _).2 h')

assert_standard_axioms quasiIso_of_principalOpen_toPoint
assert_standard_axioms quasiIso_delete_of_contractible_Ioi

end TopologyByExample.McCord
