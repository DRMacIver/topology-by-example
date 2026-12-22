/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# An obstruction to semiregularity of a wedge

A regular open set meeting the punctured hyperconnected summand contains the
whole punctured summand. A regular open basis would therefore make its points
indistinguishable, whereas deleting a closed point leaves at least two points
in a space without isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClosedPointWedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem obstruction [PreirreducibleSpace X] [T0Space X] {x : X}
    (hx : IsClosed ({x} : Set X)) (hi : ¬ HasIsolatedPoint X)
    {f : X → Y} (hf : IsEmbedding f) (ho : IsOpen (f '' {x}ᶜ)) : ¬ SemiregularSpace Y := by
  intro h
  have transfer {a b : X} (hb : b ≠ x) {U : Set Y} (hu : IsOpen U)
      (ha : f a ∈ U) : f b ∈ U := by
    obtain ⟨V, hv, hav, hs⟩ :=
      (semiregularSpace_iff_isRegularOpen.mp h).exists_subset_of_mem_open ha hu
    have hr : IsRegularOpen V := hv
    have hd := (hr.isOpen.preimage hf.continuous).dense ⟨a, hav⟩
    have hsub : f '' {x}ᶜ ⊆ closure V := by
      rintro _ ⟨z, _, rfl⟩
      exact hf.continuous.closure_preimage_subset V (hd z)
    apply hs
    rw [← isRegularOpen_iff.mp hr]
    exact interior_maximal hsub ho (mem_image_of_mem f hb)
  by_cases he : ∃ a : X, a ≠ x
  · obtain ⟨a, ha⟩ := he
    have heq : ({x}ᶜ : Set X) = {a} := by
      refine Subset.antisymm (fun b hb ↦ ?_) (singleton_subset_iff.mpr ha)
      apply inseparable_iff_eq.mp
      apply hf.isInducing.inseparable_iff.mp
      exact inseparable_iff_forall_isOpen.mpr fun _ hu ↦ ⟨transfer ha hu, transfer hb hu⟩
    exact hi ⟨a, heq ▸ hx.isOpen_compl⟩
  have hall : ({x} : Set X) = univ := eq_univ_of_forall fun a ↦ by
    by_contra hn
    exact he ⟨a, hn⟩
  exact hi ⟨x, hall.symm ▸ isOpen_univ⟩

open WedgeAt

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A hyperconnected T₀ left summand without isolated points obstructs semiregularity. -/
theorem not_semiregular_left [PreirreducibleSpace X] [T0Space X]
    (hi : ¬ HasIsolatedPoint X) : ¬ SemiregularSpace (ClosedPointWedge X Y) := by
  rw [Homeomorph.semiregularSpace_iff equivWedgeAt]
  have hx := isClosed_canonicalBasepoint hX
  exact obstruction hx hi
    (isClosedEmbedding_inl (x₀ := canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY)).isEmbedding
    (isOpen_image_inl_of_notMem hx.isOpen_compl (by simp))

/-- A hyperconnected T₀ right summand without isolated points obstructs semiregularity. -/
theorem not_semiregular_right [PreirreducibleSpace Y] [T0Space Y]
    (hi : ¬ HasIsolatedPoint Y) : ¬ SemiregularSpace (ClosedPointWedge X Y) := by
  rw [Homeomorph.semiregularSpace_iff equivWedgeAt]
  have hy := isClosed_canonicalBasepoint hY
  exact obstruction hy hi
    (isClosedEmbedding_inr (y₀ := canonicalBasepoint hY)
      (isClosed_canonicalBasepoint hX)).isEmbedding
    (isOpen_image_inr_of_notMem hy.isOpen_compl (by simp))

end TopologyByExample.ClosedPointWedge
