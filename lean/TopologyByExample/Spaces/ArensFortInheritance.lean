/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArensFortExtension
public import TopologyByExample.Theorems.LocallyCountableClopens
public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Further preservation results for Arens–Fort extensions

Outside the old subspace only countably many points are added. For
zero-dimensionality we use the ambient product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.ArensFortExtension

variable {Z : Type*} [TopologicalSpace Z] {S : Set Z} {d : ℕ → Z}

theorem zeroDimensional [ZeroDimensionalSpace Z] : ZeroDimensionalSpace (Space S d) := by
  have : LocallyCountableSpace ArensFort := LocallyCountableSpace.of_countable
  have : ZeroDimensionalSpace ArensFort := zeroDimensional_of_regular_locallyCountable
  infer_instance

theorem functionallyCountable (h : FunctionallyCountable S) :
    FunctionallyCountable (Space S d) := by
  intro f hf
  let i : S → Space S d := includeBase d
  have h' := h (f ∘ i) (hf.comp continuous_includeBase)
  refine (h'.union (countable_dots.image f)).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases hx : proj x = ArensFort.basePoint
  · obtain ⟨y, rfl⟩ := mem_base_iff.mpr hx
    exact Or.inl (mem_range_self y)
  exact Or.inr (mem_image_of_mem _ (mem_dots.mpr hx))

omit [TopologicalSpace Z] in
/-- Adding the isolated points does not change an infinite cardinality. -/
theorem cardinality (h : ℵ₀ ≤ #S) : #(Space S d) = #S := by
  let D := dots S d
  let i : S → Space S d := includeBase d
  let f : S ⊕ D → Space S d := Sum.elim i Subtype.val
  have hf : Function.Surjective f := by
    intro x
    by_cases hx : proj x = ArensFort.basePoint
    · obtain ⟨y, rfl⟩ := mem_base_iff.mpr hx
      exact ⟨Sum.inl y, rfl⟩
    exact ⟨Sum.inr ⟨x, mem_dots.mpr hx⟩, rfl⟩
  apply le_antisymm
  · refine (mk_le_of_surjective hf).trans ?_
    have hh : #D ≤ ℵ₀ := mk_le_aleph0_iff.mpr countable_dots.to_subtype
    rw [mk_sum, lift_id, lift_id, add_eq_left h (hh.trans h)]
  · exact mk_le_of_injective (show Function.Injective i from
      fun _ _ he ↦ Subtype.ext (congrArg (fun p : Space S d ↦ p.val.1) he))

end TopologyByExample.ArensFortExtension
