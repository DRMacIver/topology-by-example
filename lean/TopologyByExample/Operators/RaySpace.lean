/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolution
public import Mathlib.Order.RelClasses
import TopologyByExample.Theorems.FiniteT0

/-!
# The rays of the specialisation order

Use strict specialisation to attach positive real rays to the points
of a topological space. The label projection is continuous and
surjective. Its quotient topology is the upper set topology of the
partial order obtained by adjoining equality to strict specialisation.
Thus it is a quotient map precisely for Alexandrov T₀ inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A positive real ray for every point, with higher rays approaching
each point on a lower ray according to strict specialisation. -/
def RaySpace (X : Type*) := RayResolution.Space X

namespace RaySpace

/-- Adjoin equality to strict specialisation. Distinct, topologically
indistinguishable points remain incomparable. -/
@[instance_reducible]
def rayOrder (X : Type*) [TopologicalSpace X] : PartialOrder X :=
  letI := specializationPreorder X
  partialOrderOfSO (· < · : X → X → Prop)

variable {X : Type*} [TopologicalSpace X]

instance : TopologicalSpace (RaySpace X) :=
  letI := rayOrder X
  inferInstanceAs (TopologicalSpace (RayResolution.Space X))

instance : T1Space (RaySpace X) :=
  letI := rayOrder X
  inferInstanceAs (T1Space (RayResolution.Space X))

/-- Forget the height and remember the original point. -/
def projection : C(RaySpace X, X) where
  toFun := RayResolution.Space.label
  continuous_toFun := by
    let := rayOrder X
    change Continuous (RayResolution.Space.label : RayResolution.Space X → X)
    rw [continuous_def]
    intro U hu
    apply RayResolution.isOpen_iff.mpr
    intro x hx
    refine ⟨univ, 1, isOpen_univ, trivial, zero_lt_one, ?_⟩
    rintro y (⟨he, -⟩ | ⟨hl, -⟩)
    · exact show y.label ∈ U from he.symm ▸ (show x.label ∈ U from hx)
    exact (show y.label ⤳ x.label from hl.1).mem_open hu hx

/-- Height one supplies a point of each fibre. -/
theorem projection_surjective : Function.Surjective (projection (X := X)) :=
  fun p ↦ ⟨⟨p, 1, zero_lt_one⟩, rfl⟩

/-- The quotient topology is the upper set topology of the ray order. -/
theorem coinduced_projection :
    TopologicalSpace.coinduced (projection (X := X)) inferInstance =
      @Topology.upperSet X (rayOrder X).toPreorder := by
  let := rayOrder X
  let := Topology.upperSet X
  have : Topology.IsUpperSet X := ⟨rfl⟩
  exact (RayResolution.isQuotientMap_label (P := X)).eq_coinduced.symm

/-- Projection is open over any Alexandrov T₀ space. -/
theorem isOpenMap_projection [T0Space X] [AlexandrovDiscrete X] :
    IsOpenMap (projection (X := X)) := by
  let := specializationOrder X
  have := FiniteT0.isUpperSet_specializationOrder X
  have h := RayResolution.isOpenMap_label (P := X)
  exact h

/-- Projection is a quotient over any Alexandrov T₀ space. -/
theorem isQuotientMap_projection [T0Space X] [AlexandrovDiscrete X] :
    IsQuotientMap (projection (X := X)) :=
  isOpenMap_projection.isQuotientMap projection.continuous projection_surjective

/-- The quotient map property characterises Alexandrov T₀ inputs. -/
theorem isQuotientMap_projection_iff :
    IsQuotientMap (projection (X := X)) ↔ T0Space X ∧ AlexandrovDiscrete X := by
  constructor
  · intro h
    let := rayOrder X
    have : Topology.IsUpperSet X := ⟨h.eq_coinduced.trans coinduced_projection⟩
    exact ⟨inferInstance, inferInstance⟩
  rintro ⟨_, _⟩
  exact isQuotientMap_projection

/-- The open map property also characterises Alexandrov T₀ inputs. -/
theorem isOpenMap_projection_iff :
    IsOpenMap (projection (X := X)) ↔ T0Space X ∧ AlexandrovDiscrete X :=
  ⟨fun h ↦ isQuotientMap_projection_iff.mp
    (h.isQuotientMap projection.continuous projection_surjective),
    fun ⟨_, _⟩ ↦ isOpenMap_projection⟩

end RaySpace

end TopologyByExample
