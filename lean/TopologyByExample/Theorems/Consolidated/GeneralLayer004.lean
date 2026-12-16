/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Spaces.FilippovDisk
public import TopologyByExample.Theorems.SparseTwin017

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer004`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FilippovPlane/Basic.lean
section _Consolidated_001

/-!
# The full Filippov resolution of the plane

Every point of the complex plane is replaced by its circle of approach
directions. In the ambient product the equation for a direction is imposed at
every coordinate off its center, while at its center it imposes no restriction.
The projection is proper and its fibers are connected circles.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology

namespace TopologyByExample.FilippovPlane

open FilippovDiskConstructions (S1 norm_mul_unitDir oneS1 pathConnectedSpace_S1
  unitDir unitDir_eq_of_eq)

/-- The equations defining the resolution as a subset of a product. -/
def carrier : Set (ℂ × (ℂ → S1)) :=
  {p | ∀ a : ℂ, (‖p.1 - a‖ : ℂ) * (p.2 a : ℂ) = p.1 - a}

/-- The plane with every point replaced by a circle of approach directions. -/
abbrev Space := carrier

/-- The resolution is a closed subspace of the plane times the product of circles. -/
theorem isClosed_carrier : IsClosed carrier := by
  have heq : carrier = ⋂ a : ℂ, {p : ℂ × (ℂ → S1) |
      (‖p.1 - a‖ : ℂ) * (p.2 a : ℂ) = p.1 - a} := by
    ext p
    simp [carrier]
  rw [heq]
  refine isClosed_iInter fun a ↦ isClosed_eq ?_ (continuous_fst.sub continuous_const)
  exact (Complex.continuous_ofReal.comp (continuous_fst.sub continuous_const).norm).mul
    (continuous_subtypeVal.comp ((continuous_apply a).comp continuous_snd))

/-- The point of the plane over which a resolution point lies. -/
def projection (p : Space) : ℂ := p.val.1

/-- The direction coordinate associated to the center `a`. -/
def direction (a : ℂ) (p : Space) : S1 := p.val.2 a

/-- The projection to the plane is continuous. -/
theorem continuous_projection : Continuous projection :=
  continuous_fst.comp continuous_subtypeVal

/-- Each direction coordinate is continuous. -/
theorem continuous_direction (a : ℂ) : Continuous (direction a) :=
  (continuous_apply a).comp (continuous_snd.comp continuous_subtypeVal)

/-- Away from its center, a direction coordinate is prescribed by the base point. -/
theorem direction_eq_unitDir (p : Space) (a : ℂ) (h : projection p ≠ a) :
    direction a p = unitDir a (projection p) h :=
  unitDir_eq_of_eq h (p.property a)

/-- The direction is the normalized displacement from the center off its fiber. -/
theorem coe_direction_eq_div_norm (p : Space) (a : ℂ) (h : projection p ≠ a) :
    (direction a p : ℂ) = (projection p - a) / (‖projection p - a‖ : ℂ) := by
  rw [direction_eq_unitDir p a h]
  rfl

/-- Lift a point of the plane with a specified direction at its own coordinate. -/
def lift (z : ℂ) (u : S1) : Space := by
  classical
  refine ⟨(z, fun a ↦ if h : z = a then u else unitDir a z h), fun a ↦ ?_⟩
  change (‖z - a‖ : ℂ) * ((if h : z = a then u else unitDir a z h : S1) : ℂ) = z - a
  split
  · rename_i h
    subst a
    simp only [sub_self, norm_zero, Complex.ofReal_zero, zero_mul]
  · exact norm_mul_unitDir a z _

@[simp] theorem projection_lift (z : ℂ) (u : S1) : projection (lift z u) = z := rfl

@[simp] theorem direction_lift (z : ℂ) (u : S1) : direction z (lift z u) = u := by
  classical
  simp [direction, lift]

/-- Each fiber is parametrized continuously by its direction at the center. -/
theorem continuous_lift (z : ℂ) : Continuous (lift z) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun a ↦ ?_)) _
  change Continuous (fun u : S1 ↦ if h : z = a then u else unitDir a z h)
  by_cases h : z = a
  · subst a
    have heq : (fun u : S1 ↦ if h : z = z then u else unitDir z z h) = id := by
      funext u
      simp
    rw [heq]
    exact continuous_id
  · simpa [h] using (continuous_const : Continuous (fun _ : S1 ↦ unitDir a z h))

private theorem eq_lift (p : Space) : p = lift (projection p) (direction (projection p) p) := by
  apply Subtype.ext
  refine Prod.ext rfl (funext fun a ↦ ?_)
  by_cases h : projection p = a
  · subst a
    exact (direction_lift _ _).symm
  · change direction a p = direction a (lift (projection p) (direction (projection p) p))
    rw [direction_eq_unitDir p a h, direction_eq_unitDir _ a (by simpa using h)]
    rfl

/-- There is a lift of every point of the plane. -/
theorem projection_surjective : Function.Surjective projection := fun z ↦ ⟨lift z oneS1, rfl⟩

/-- Projection from the resolved plane is proper. -/
theorem isProperMap_projection : IsProperMap projection :=
  isProperMap_fst_of_compactSpace.comp isClosed_carrier.isClosedEmbedding_subtypeVal.isProperMap

instance : LocallyCompactSpace Space := isClosed_carrier.locallyCompactSpace

instance : SigmaCompactSpace Space := isClosed_carrier.sigmaCompactSpace

/-- Each fiber of the projection is preconnected. -/
theorem connectedFibers_projection : HasConnectedFibers projection := by
  intro a
  have heq : projection ⁻¹' {a} = range (lift a) := by
    ext p
    constructor
    · intro hp
      have hp' : projection p = a := hp
      exact ⟨direction a p, by simpa only [hp'] using (eq_lift p).symm⟩
    · rintro ⟨u, rfl⟩
      rfl
  rw [heq]
  let : PathConnectedSpace S1 := pathConnectedSpace_S1
  exact isPreconnected_range (continuous_lift a)

/-- Every preconnected planar set has preconnected full preimage. -/
theorem isPreconnected_preimage_projection {S : Set ℂ} (hS : IsPreconnected S) :
    IsPreconnected (projection ⁻¹' S) :=
  isPreconnected_preimage_of_connectedFibers isProperMap_projection.isClosedMap
    connectedFibers_projection hS (by rw [projection_surjective.range_eq]; exact subset_univ _)

instance : ConnectedSpace Space where
  toNonempty := ⟨lift 0 oneS1⟩
  isPreconnected_univ := by
    have h : IsPreconnected (projection ⁻¹' (univ : Set ℂ)) :=
      isPreconnected_preimage_projection isPreconnected_univ
    simpa using h

end TopologyByExample.FilippovPlane

end

end _Consolidated_001
