/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contracting open subsets of closed-ray powers

Pointwise maximum with a fixed point continuously dominates the
identity and a constant map in the specialisation order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace SpecializationContractions

variable {I A : Type} [LinearOrder A]

theorem max_continuous (z : Space I A) :
    Continuous (fun x : Space I A ↦ fun i ↦ max (x i) (z i)) := by
  refine continuous_pi fun i ↦ Continuous.comp (g := fun a ↦ max a (z i)) ?_
    (continuous_apply i)
  refine continuous_def.mpr fun V hv ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  exact fun _ _ hab ha ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
    (max_le_max hab (le_refl (z i))) ha

theorem contractible_open {U : Set (Space I A)} (ho : IsOpen U) (hn : U.Nonempty) :
    ContractibleSpace U := by
  obtain ⟨z, hz⟩ := hn
  let f : C(U, U) := ⟨fun x ↦ ⟨fun i ↦ max (x.val i) (z i),
    upper ho (fun _ ↦ le_max_left _ _) x.property⟩,
      ((max_continuous z).comp continuous_subtypeVal).subtype_mk _⟩
  refine (contractible_iff_id_nullhomotopic U).mpr ⟨⟨z, hz⟩, ?_⟩
  refine (homotopic_of_specializes (f := f) (g := ContinuousMap.id U) ?_).symm.trans
    (homotopic_of_specializes ?_)
  · exact fun x ↦ IsInducing.subtypeVal.specializes_iff.mp
      (specializes.mpr fun _ ↦ le_max_left _ _)
  · exact fun x ↦ IsInducing.subtypeVal.specializes_iff.mp
      (specializes.mpr fun _ ↦ le_max_right _ _)

theorem contractible [Nonempty A] : ContractibleSpace (Space I A) := by
  obtain ⟨a⟩ := ‹Nonempty A›
  let z : Space I A := fun _ ↦ WithUpperSet.toUpperSet a
  let f : C(Space I A, Space I A) := ⟨_, max_continuous z⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨z, ?_⟩
  refine (homotopic_of_specializes (f := f) (g := ContinuousMap.id _) ?_).symm.trans
    (homotopic_of_specializes ?_)
  · exact fun _ ↦ specializes.mpr fun _ ↦ le_max_left _ _
  · exact fun _ ↦ specializes.mpr fun _ ↦ le_max_right _ _

theorem locally_contractible : LocalHomotopy.LocalContractible (Space I A) := by
  intro x V hv
  obtain ⟨U, hs, ho, hx⟩ := mem_nhds_iff.mp hv
  exact ⟨U, ho.mem_nhds hx, ho, hs, contractible_open ho ⟨x, hx⟩⟩

end TopologyByExample.RayPowers
