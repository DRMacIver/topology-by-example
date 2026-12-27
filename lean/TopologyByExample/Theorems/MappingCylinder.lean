/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.CompactOpen

/-!
# Quotient presentations of mapping cylinders

We consider mapping cylinders of surjections. The space is
presented as a quotient of an interval times a space of labels,
where identifications are allowed only at height zero. Truncating
the height descends to a strong deformation retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]

/-- A quotient presentation of the mapping cylinder of the map
from the labels onto the bottom of the cylinder. -/
structure IsMappingCylinder (q : I × K → X) : Prop where
  /-- The whole space is the quotient of the cylinder. -/
  quotient : IsQuotientMap q
  /-- Every point of positive height has a unique representative. -/
  unique : ∀ p r, p.1 ≠ 0 → q p = q r → p = r

/-- The image of the bottom of a cylinder. -/
def cylinderBase (q : I × K → X) : Set X := range (fun s ↦ q (0, s))

namespace IsMappingCylinder

variable {q : I × K → X} (h : IsMappingCylinder q)

/-- Cut each vertical interval at height `t`, sliding points above
the cut down to it. -/
noncomputable def slide (h : IsMappingCylinder q) (t : I) (x : X) : X :=
  let p := surjInv h.quotient.surjective x
  q (min t p.1, p.2)

/-- The formula for sliding is independent of the representative. -/
theorem slide_apply (t u : I) (s : K) :
    h.slide t (q (u, s)) = q (min t u, s) := by
  let p := surjInv h.quotient.surjective (q (u, s))
  have he : q p = q (u, s) := surjInv_eq h.quotient.surjective _
  change q (min t p.1, p.2) = _
  by_cases hp : p.1 = 0
  · have hu : u = 0 := by
      by_contra hun
      exact hun ((congrArg Prod.fst (h.unique _ _ hun he.symm)).trans hp)
    rw [hp, hu, min_eq_right unitInterval.nonneg']
    exact (show q (0, p.2) = q p by rw [← hp]).trans (by rw [he, hu])
  · rw [h.unique _ _ hp he]

/-- Joint continuity follows by taking the product of the quotient
map with the identity on the interval. -/
theorem continuous_slide : Continuous (fun p : I × X ↦ h.slide p.1 p.2) := by
  apply h.quotient.continuous_lift_prod_right
  exact (h.quotient.continuous.comp
    ((continuous_fst.min continuous_snd.fst).prodMk continuous_snd.snd)).congr
      fun p ↦ (h.slide_apply p.1 p.2.1 p.2.2).symm

/-- The final stage of the expansion is the identity. -/
theorem slide_one (x : X) : h.slide 1 x = x := by
  obtain ⟨⟨t, s⟩, rfl⟩ := h.quotient.surjective x
  rw [h.slide_apply, min_eq_right unitInterval.le_one']

/-- The initial stage lands in the base. -/
theorem slide_zero_mem (x : X) : h.slide 0 x ∈ cylinderBase q := by
  obtain ⟨⟨t, s⟩, rfl⟩ := h.quotient.surjective x
  rw [h.slide_apply, min_eq_left unitInterval.nonneg']
  exact ⟨s, rfl⟩

/-- Every point in the base stays fixed during the deformation. -/
theorem slide_of_mem (t : I) {x : X} (hx : x ∈ cylinderBase q) : h.slide t x = x := by
  obtain ⟨s, rfl⟩ := hx
  rw [h.slide_apply, min_eq_right unitInterval.nonneg']

/-- Successive cuts give the smaller of the two heights. -/
theorem slide_slide (t u : I) (x : X) : h.slide t (h.slide u x) = h.slide (min t u) x := by
  obtain ⟨⟨v, s⟩, rfl⟩ := h.quotient.surjective x
  rw [h.slide_apply, h.slide_apply, h.slide_apply, min_assoc]

end IsMappingCylinder

end TopologyByExample
