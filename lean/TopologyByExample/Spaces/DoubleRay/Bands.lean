/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# The open cover by the pole-free part and two caps

The pole-free part retracts onto the base by specialisation. The caps
are contractible and meet the pole-free part in copies of the wing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space SpecializationContractions

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] (q : Link W X)

/-- Removing the poles leaves a space projecting to the base. -/
def projection (U : Set X) : band q U → U
  | ⟨base x, h⟩ => ⟨x, base_mem_band.mp h⟩
  | ⟨wing _ y, h⟩ => ⟨q.map y, wing_mem_band.mp h⟩
  | ⟨pole _ _, h⟩ => (pole_notMem_band h).elim

theorem projection_continuous (U : Set X) : Continuous (projection q U) := by
  apply continuous_induced_rng.mpr
  apply continuous_def.mpr
  intro V hv
  have e : (Subtype.val ∘ projection q U) ⁻¹' V = Subtype.val ⁻¹' band q V := by
    ext ⟨z, hz⟩
    cases z with
    | base _ | wing _ _ => simp [projection]
    | pole _ _ => exact (pole_notMem_band hz).elim
  rw [e]
  exact (band_open hv).preimage continuous_subtypeVal

/-- The section in the base is a homotopy inverse to the projection. -/
def bandEquiv (U : Set X) : ContinuousMap.HomotopyEquiv (band q U) U where
  toFun := ⟨projection q U, projection_continuous q U⟩
  invFun := ⟨fun x ↦ ⟨base x, base_mem_band.mpr x.prop⟩,
    (base_cont.comp continuous_subtypeVal).subtype_mk _⟩
  left_inv := (homotopic_of_specializes (by
    rintro ⟨z, hz⟩
    apply (subtype_specializes_iff _ _).mpr
    cases z with
    | base _ => exact specializes_refl _
    | wing b y => exact wing_base b y
    | pole _ _ => exact (pole_notMem_band hz).elim)).symm
  right_inv := ContinuousMap.Homotopic.refl _

/-- The pole-free part is homotopy equivalent to the base. -/
def coreEquiv : ContinuousMap.HomotopyEquiv (band q univ) X :=
  (bandEquiv q univ).trans (Homeomorph.Set.univ X).toHomotopyEquiv

theorem cap_contractible (b : Bool) : ContractibleSpace (cap (q := q) b) :=
  contractible_of_extremum ⟨pole b false, by simp⟩
    (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (spec_pole y.prop false))

theorem overlap_contractible [ContractibleSpace W] (b : Bool) :
    ContractibleSpace (band q univ ∩ cap b : Set (Space q)) := by
  have e : band q univ ∩ cap b = range (wing b) := by
    ext z
    cases z <;> simp [eq_comm]
  rw [e]
  exact (wing_emb b).isEmbedding.toHomeomorph.contractibleSpace_iff.mp inferInstance

theorem cap_disjoint : Disjoint (cap (q := q) false) (cap true) := by
  apply disjoint_left.mpr
  intro z
  cases z <;> simp

theorem cover : band q univ ∪ cap false ∪ cap true = univ := by
  ext z
  cases z with
  | base _ => simp
  | wing b _ | pole b _ => cases b <;> simp

end TopologyByExample.DoubleRay
