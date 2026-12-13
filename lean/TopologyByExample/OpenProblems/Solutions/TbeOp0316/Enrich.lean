/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Closed maps to their ranges with compact fibers

Adding continuous coordinates preserves these two properties for maps into Hausdorff
spaces. They are also preserved under restriction to a closed subspace and a change
of codomain to any subspace containing the restricted image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology Function

private theorem range_fiber {X Y : Type} (p : X → Y) (y : range p) :
    rangeFactorization p ⁻¹' {y} = p ⁻¹' {y.val} := by
  ext x
  exact Subtype.ext_iff

/-- A continuous map into a Hausdorff space that refines a perfect map onto its
range is itself perfect onto its range. -/
theorem enrich {X Y M : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace M] [T2Space M] (π : X → Y) (hπ : Continuous π)
    (hc : IsClosedMap (rangeFactorization π)) (hk : ∀ y, IsCompact (π ⁻¹' {y}))
    (f : X → M) (hf : Continuous f) (q : M → Y) (hq : Continuous q)
    (he : ∀ x, q (f x) = π x) :
    IsClosedMap (rangeFactorization f) ∧ ∀ m, IsCompact (f ⁻¹' {m}) := by
  have hqπ (z : range f) : q z.val ∈ range π := by
    obtain ⟨x, hx⟩ := z.property
    exact ⟨x, by rw [← hx, he]⟩
  let Q : range f → range π := fun z ↦ ⟨q z.val, hqπ z⟩
  have hQ : Continuous Q := (hq.comp continuous_subtypeVal).subtype_mk _
  have eq : Q ∘ rangeFactorization f = rangeFactorization π :=
    funext fun x ↦ Subtype.ext (he x)
  have hcomp : IsProperMap (Q ∘ rangeFactorization f) := by
    rw [eq]
    exact isProperMap_iff_isClosedMap_and_compact_fibers.mpr
      ⟨hπ.rangeFactorization, hc, fun y ↦ by rw [range_fiber]; exact hk y.val⟩
  have h := isProperMap_of_comp_of_t2 hf.rangeFactorization hQ hcomp
  refine ⟨h.isClosedMap, fun m ↦ ?_⟩
  by_cases hm : m ∈ range f
  · rw [← range_fiber f ⟨m, hm⟩]
    exact h.isCompact_preimage isCompact_singleton
  · have he : f ⁻¹' {m} = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hm ⟨x, hx⟩
    rw [he]
    exact isCompact_empty

/-- Restricting a closed map onto its range with compact fibers to a closed
subspace preserves both properties. -/
theorem perfect_restrict {X M : Type} [TopologicalSpace X] [TopologicalSpace M]
    (f : X → M) (hc : IsClosedMap (rangeFactorization f))
    (hk : ∀ m, IsCompact (f ⁻¹' {m})) (F : Set X) (hF : IsClosed F)
    (T : Set M) (hT : MapsTo f F T) :
    IsClosedMap (rangeFactorization (MapsTo.restrict f F T hT)) ∧
      ∀ m, IsCompact ((MapsTo.restrict f F T hT) ⁻¹' {m}) := by
  let g := MapsTo.restrict f F T hT
  have hg (y : range g) : y.val.val ∈ range f := by
    obtain ⟨x, hx⟩ := y.property
    exact ⟨x.val, congrArg Subtype.val hx⟩
  let i : range g → range f := fun y ↦ ⟨y.val.val, hg y⟩
  have hi : Continuous i := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  constructor
  · intro C hC
    have he : rangeFactorization g '' C =
        i ⁻¹' (rangeFactorization f '' (Subtype.val '' C)) := by
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x.val, ⟨x, hx, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨x, hx, rfl⟩, he⟩
        exact ⟨x, hx, Subtype.ext (Subtype.ext (congrArg (Subtype.val : range f → M) he))⟩
    change IsClosed (rangeFactorization g '' C)
    rw [he]
    exact (hc _ (hF.isClosedEmbedding_subtypeVal.isClosedMap C hC)).preimage hi
  · intro m
    have he : g ⁻¹' {m} = (Subtype.val : F → X) ⁻¹' (f ⁻¹' {m.val}) := by
      ext x
      exact Subtype.ext_iff
    change IsCompact (g ⁻¹' {m})
    rw [he]
    exact hF.isClosedEmbedding_subtypeVal.isCompact_preimage (hk m.val)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
