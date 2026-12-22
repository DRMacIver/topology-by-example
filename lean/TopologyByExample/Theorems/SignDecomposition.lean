/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignFaceCovers
import all TopologyByExample.Theorems.SignFaceCovers
import all TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Successive covers of the octahedron's finite face space

Expose the two contractible covers in the sign model. The last intersection
retracts onto the two signs along the first coordinate, giving the homotopy
type of the zero-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.SignTriples.Face

open Sign

private theorem decided {P : Prop} {z : Sign} (h : P ∨ z ≠ zero) :
    (P ∨ z = mark false) ∨ (P ∨ z = mark true) := by
  rcases h with hp | hz
  · exact .inl (.inl hp)
  cases z with
  | zero => exact (hz rfl).elim
  | mark b => cases b <;> simp

/-- A cap retains the specified third sign and all triples supported
in at least one of the first two coordinates. -/
def cap (b : Bool) : Set Sheet := SignTriples.cap b

/-- The intersection of the two caps. -/
abbrev Band := ↥(cap false ∩ cap true)

theorem open_cap (b : Bool) : IsOpen (cap b) := SignTriples.open_cap b

theorem contractible_cap (b : Bool) : ContractibleSpace (cap b) := cap_contractible b

theorem cap_cover : cap false ∪ cap true = univ := by
  refine eq_univ_of_forall fun v ↦ ?_
  have h := decided ((or_assoc).mpr v.property)
  simpa only [or_assoc, mem_union, cap, SignTriples.cap, mem_ofPred_eq] using h

theorem band_pc : PathConnectedSpace Band := SignTriples.band_pc

/-- On the band a strip retains the specified second sign and all
triples supported on the first coordinate. -/
def strip (b : Bool) : Set Band := SignTriples.strip b

/-- The two blocks with nonzero first coordinate. -/
abbrev Core := ↥(strip false ∩ strip true)

theorem open_strip (b : Bool) : IsOpen (strip b) := SignTriples.open_strip b

theorem contractible_strip (b : Bool) : ContractibleSpace (strip b) :=
  SignTriples.contractible_strip b

theorem strip_cover : strip false ∪ strip true = univ :=
  eq_univ_of_forall fun v ↦ decided (band_mem v)

private theorem first_mark (v : Core) : ∃ b, v.val.val.val.1 = mark b := by
  cases he : v.val.val.val.1 with
  | mark b => exact ⟨b, rfl⟩
  | zero =>
    have bad (b : Bool) (h : v.val ∈ strip b) : v.val.val.val.2.1 = mark b :=
      Or.resolve_left h (not_not.mpr he)
    exact (Bool.false_ne_true (mark.inj
      ((bad false v.property.1).symm.trans (bad true v.property.2)))).elim

private def label (v : Core) := (first_mark v).choose

private theorem label_spec (v : Core) : v.val.val.val.1 = mark (label v) :=
  (first_mark v).choose_spec

private theorem core_upper : Topology.IsUpperSet Core := by
  have : Topology.IsUpperSet Band := band_upper
  exact inherited ((open_strip false).inter (open_strip true))

private theorem continuous_label : Continuous label := by
  have := core_upper
  refine continuous_def.mpr fun U _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  intro x y h hx
  have he : x.val.val.val.1 = y.val.val.val.1 :=
    persist h.1 (by simp [label_spec x])
  rw [label_spec x, label_spec y] at he
  change label y ∈ U
  exact (mark.inj he : label x = label y) ▸ (show label x ∈ U from hx)

private def axis (b : Bool) : Core :=
  ⟨east b, by
    have h : (east b).val.val.1 ≠ zero := by simp [east]
    exact ⟨Or.inl h, Or.inl h⟩⟩

private def coreBool : ContinuousMap.HomotopyEquiv Core Bool where
  toFun := ⟨label, continuous_label⟩
  invFun := ⟨axis, continuous_of_discreteTopology⟩
  left_inv := by
    have := core_upper
    apply ContinuousMap.Homotopic.symm
    refine SpecializationContractions.homotopic_of_specializes fun v ↦ ?_
    exact Topology.IsUpperSet.specializes_iff_le.mpr
      (show axis (label v) ≤ v from ⟨le_of_eq (label_spec v).symm, bottom _, bottom _⟩)
  right_inv := by
    refine SpecializationContractions.homotopic_of_specializes fun b ↦ ?_
    have he : label (axis b) = b := mark.inj (label_spec (axis b)).symm
    change label (axis b) ⤳ b
    rw [he]

/-- The intersection of the strips retracts onto the two first-axis signs. -/
def coreEquiv : ContinuousMap.HomotopyEquiv Core (EuclSphere 0) :=
  coreBool.trans euclSphereZeroHomeomorphBool.symm.toHomotopyEquiv

end TopologyByExample.SignTriples.Face
