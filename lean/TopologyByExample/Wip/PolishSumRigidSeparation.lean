/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic.TypeStar

/-!
# Rigid sums separated by a clopen-hereditary property

Let `X` be preconnected. If `X` does not embed onto a clopen subset of `Y`, then every
autohomeomorphism of `X ⊕ Y` maps the left summand onto itself
(`image_range_inl_eq_of_forall_not_isClopen`). The image of the left summand is preconnected,
so it lies in one summand; if it lay in the right one, it would be a clopen copy of `X` inside
`Y`. Hence, when `X` and `Y` are rigid, so is `X ⊕ Y`
(`rigidSpace_sum_of_forall_not_isClopen_left` and its mirror image).

A property `P` that passes from a space to every subspace onto which some space embeds as a
clopen set gives such a separation: if `P Y` holds and `P X` fails, then `X` has no clopen
copy in `Y`. The lemmas `*_of_isEmbedding_isClopen_range` prove this heredity for seventeen
properties (compactness, local compactness, σ-compactness, local connectedness, five
disconnectedness properties, a countable dispersion set, embeddability in the real line, four
dimension properties, discreteness and scatteredness). For each of them
`sum_rigid_*_separation` states both clauses "if one summand is preconnected, both are rigid,
and the other summand has `P`, then the first has `P` or the sum is rigid".

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.HomeoGroups

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Summand preservation -/

/-- If a preconnected space `X` has no embedding onto a clopen subset of `Y`, then every
autohomeomorphism of `X ⊕ Y` maps the left summand into itself. -/
theorem image_range_inl_subset_of_forall_not_isClopen [PreconnectedSpace X]
    (hX : ∀ f : X → Y, IsEmbedding f → IsClopen (range f) → False)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl ⊆ range Sum.inl := by
  have hconn : IsPreconnected (h '' range (Sum.inl : X → X ⊕ Y)) := by
    rw [← image_univ, image_image]
    exact isPreconnected_univ.image _ (h.continuous.comp continuous_inl).continuousOn
  rcases Sum.isPreconnected_iff.1 hconn with ⟨t, -, ht⟩ | ⟨t, -, ht⟩
  · rw [ht]
    exact image_subset_range _ _
  · exfalso
    have hmem : ∀ x : X, ∃ y : Y, Sum.inr y = h (Sum.inl x) := fun x ↦ by
      have hx : h (Sum.inl x) ∈ Sum.inr '' t := ht ▸ mem_image_of_mem h (mem_range_self x)
      obtain ⟨y, -, hy⟩ := hx
      exact ⟨y, hy⟩
    choose φ hφ using hmem
    have hcomp : Sum.inr ∘ φ = h ∘ Sum.inl := funext hφ
    refine hX φ ((IsEmbedding.inr.of_comp_iff).1 (hcomp ▸ h.isEmbedding.comp IsEmbedding.inl))
      ?_
    have hrange : range φ = Sum.inr ⁻¹' (h '' range Sum.inl) := by
      ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact ⟨Sum.inl x, mem_range_self x, (hφ x).symm⟩
      · rintro ⟨_, ⟨x, rfl⟩, hy⟩
        exact ⟨x, Sum.inr_injective ((hφ x).trans hy)⟩
    rw [hrange]
    exact IsClopen.preimage
      ⟨h.isClosedMap _ isClopen_range_inl.isClosed, h.isOpenMap _ isClopen_range_inl.isOpen⟩
      continuous_inr

/-- If a preconnected space `X` has no embedding onto a clopen subset of `Y`, then every
autohomeomorphism of `X ⊕ Y` maps the left summand onto itself. -/
theorem image_range_inl_eq_of_forall_not_isClopen [PreconnectedSpace X]
    (hX : ∀ f : X → Y, IsEmbedding f → IsClopen (range f) → False)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl := by
  refine (image_range_inl_subset_of_forall_not_isClopen hX h).antisymm ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨x', hx'⟩ :=
    image_range_inl_subset_of_forall_not_isClopen hX h.symm ⟨Sum.inl x, mem_range_self x, rfl⟩
  exact ⟨Sum.inl x', mem_range_self x', by rw [hx', h.apply_symm_apply]⟩

/-- A sum of two rigid spaces is rigid when the left summand is preconnected and has no
embedding onto a clopen subset of the right summand. -/
theorem rigidSpace_sum_of_forall_not_isClopen_left [PreconnectedSpace X] [RigidSpace X]
    [RigidSpace Y] (hX : ∀ f : X → Y, IsEmbedding f → IsClopen (range f) → False) :
    RigidSpace (X ⊕ Y) :=
  sum_rigid_of_inv (image_range_inl_eq_of_forall_not_isClopen hX)

/-- A sum of two rigid spaces is rigid when the right summand is preconnected and has no
embedding onto a clopen subset of the left summand. -/
theorem rigidSpace_sum_of_forall_not_isClopen_right [PreconnectedSpace Y] [RigidSpace X]
    [RigidSpace Y] (hY : ∀ f : Y → X, IsEmbedding f → IsClopen (range f) → False) :
    RigidSpace (X ⊕ Y) :=
  (Homeomorph.rigidSpace_iff (Homeomorph.sumComm Y X)).1
    (rigidSpace_sum_of_forall_not_isClopen_left hY)

/-- The two clauses of a separation of rigid summands by a property that passes to clopen
copies: `PX` and `PY` are the property for `X` and for `Y`. -/
theorem sum_rigid_separation_clauses {PX PY : Prop}
    (hXY : ∀ f : X → Y, IsEmbedding f → IsClopen (range f) → PY → PX)
    (hYX : ∀ f : Y → X, IsEmbedding f → IsClopen (range f) → PX → PY) :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → PY → PX ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → PX → PY ∨ RigidSpace (X ⊕ Y)) := by
  refine ⟨fun _ _ _ hPY ↦ ?_, fun _ _ _ hPX ↦ ?_⟩
  · by_cases hPX : PX
    · exact Or.inl hPX
    · exact Or.inr
        (rigidSpace_sum_of_forall_not_isClopen_left fun f hf hc ↦ hPX (hXY f hf hc hPY))
  · by_cases hPY : PY
    · exact Or.inl hPY
    · exact Or.inr
        (rigidSpace_sum_of_forall_not_isClopen_right fun f hf hc ↦ hPY (hYX f hf hc hPX))

end TopologyByExample.HomeoGroups

/-! ### Properties inherited by clopen copies -/

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- An embedding with clopen range is a closed embedding. -/
theorem isClosedEmbedding_of_isEmbedding_isClopen_range (hf : IsEmbedding f)
    (hc : IsClopen (range f)) : IsClosedEmbedding f :=
  ⟨hf, hc.isClosed⟩

/-- An embedding with clopen range is an open embedding. -/
theorem isOpenEmbedding_of_isEmbedding_isClopen_range (hf : IsEmbedding f)
    (hc : IsClopen (range f)) : IsOpenEmbedding f :=
  ⟨hf, hc.isOpen⟩

theorem compactSpace_of_isEmbedding_isClopen_range [CompactSpace Y] (hf : IsEmbedding f)
    (hc : IsClopen (range f)) : CompactSpace X :=
  (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc).compactSpace

theorem locallyCompactSpace_of_isEmbedding_isClopen_range [LocallyCompactSpace Y]
    (hf : IsEmbedding f) (hc : IsClopen (range f)) : LocallyCompactSpace X :=
  (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc).locallyCompactSpace

theorem sigmaCompactSpace_of_isEmbedding_isClopen_range [SigmaCompactSpace Y]
    (hf : IsEmbedding f) (hc : IsClopen (range f)) : SigmaCompactSpace X :=
  (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc).sigmaCompactSpace

theorem locallyConnectedSpace_of_isEmbedding_isClopen_range [LocallyConnectedSpace Y]
    (hf : IsEmbedding f) (hc : IsClopen (range f)) : LocallyConnectedSpace X :=
  (isOpenEmbedding_of_isEmbedding_isClopen_range hf hc).locallyConnectedSpace

/-- A space with a continuous injection into a totally path disconnected space is totally path
disconnected. -/
theorem totallyPathDisconnectedSpace_of_injective [TotallyPathDisconnectedSpace Y]
    (hinj : Function.Injective f) (hf : Continuous f) : TotallyPathDisconnectedSpace X :=
  ⟨fun _ _ hxy ↦ hinj (TotallyPathDisconnectedSpace.eq_of_joined _ _ (hxy.map hf))⟩

/-- A space with a continuous injection into a punctiform space is punctiform. -/
theorem punctiformSpace_of_injective [PunctiformSpace Y] (hinj : Function.Injective f)
    (hf : Continuous f) : PunctiformSpace X :=
  ⟨fun K hK hKc ↦
    ((PunctiformSpace.out (f '' K) (hK.image hf) (hKc.image f hf.continuousOn)).preimage
      hinj).anti (subset_preimage_image f K)⟩

/-- A space with a continuous injection into a space with a countable dispersion set has one.
(The same statement is proved in an open-problem helper that the main library cannot import; at
integration this lemma belongs in `Theorems/CountableDispersionSet.lean`.) -/
theorem hasCountableDispersionSet_of_injective [HasCountableDispersionSet Y]
    (hinj : Function.Injective f) (hf : Continuous f) : HasCountableDispersionSet X := by
  obtain ⟨D, hD, hDtd⟩ := HasCountableDispersionSet.exists_set (X := Y)
  refine ⟨⟨f ⁻¹' D, hD.preimage hinj, fun s hs hsc x hx y hy ↦ hinj ?_⟩⟩
  refine hDtd (f '' s) ?_ (hsc.image f hf.continuousOn) (mem_image_of_mem f hx)
    (mem_image_of_mem f hy)
  rintro _ ⟨z, hz, rfl⟩
  exact hs hz

/-- A space embedding into a space that embeds in the real line embeds in the real line. -/
theorem embeddableInRealLine_of_isEmbedding [EmbeddableInRealLine Y] (hf : IsEmbedding f) :
    EmbeddableInRealLine X := by
  obtain ⟨g, hg⟩ := EmbeddableInRealLine.out (X := Y)
  exact ⟨⟨g ∘ f, hg.comp hf⟩⟩

/-- A disjoint sum of two spaces, each with at least two points, is not connected. This is the
form of `not_preconnectedSpace_sum` with no side conditions: if the sum is preconnected then one
summand is a subsingleton. -/
theorem subsingleton_or_subsingleton_of_preconnectedSpace_sum {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] : PreconnectedSpace (X ⊕ Y) → Subsingleton X ∨ Subsingleton Y := by
  intro h
  by_contra hXY
  rw [not_or, not_subsingleton_iff_nontrivial, not_subsingleton_iff_nontrivial] at hXY
  obtain ⟨_, _⟩ := hXY
  exact not_preconnectedSpace_sum h

end TopologyByExample

/-! ### The seventeen separations -/

namespace TopologyByExample.HomeoGroups

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

theorem sum_rigid_compact_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → CompactSpace Y →
        CompactSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → CompactSpace X →
        CompactSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses (fun _ hf hc _ ↦ compactSpace_of_isEmbedding_isClopen_range hf hc)
    (fun _ hf hc _ ↦ compactSpace_of_isEmbedding_isClopen_range hf hc)

theorem sum_rigid_locallyCompact_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → LocallyCompactSpace Y →
        LocallyCompactSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → LocallyCompactSpace X →
        LocallyCompactSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf hc _ ↦ locallyCompactSpace_of_isEmbedding_isClopen_range hf hc)
    (fun _ hf hc _ ↦ locallyCompactSpace_of_isEmbedding_isClopen_range hf hc)

theorem sum_rigid_sigmaCompact_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → SigmaCompactSpace Y →
        SigmaCompactSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → SigmaCompactSpace X →
        SigmaCompactSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf hc _ ↦ sigmaCompactSpace_of_isEmbedding_isClopen_range hf hc)
    (fun _ hf hc _ ↦ sigmaCompactSpace_of_isEmbedding_isClopen_range hf hc)

theorem sum_rigid_locallyConnected_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → LocallyConnectedSpace Y →
        LocallyConnectedSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → LocallyConnectedSpace X →
        LocallyConnectedSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf hc _ ↦ locallyConnectedSpace_of_isEmbedding_isClopen_range hf hc)
    (fun _ hf hc _ ↦ locallyConnectedSpace_of_isEmbedding_isClopen_range hf hc)

theorem sum_rigid_totallyDisconnected_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → TotallyDisconnectedSpace Y →
        TotallyDisconnectedSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → TotallyDisconnectedSpace X →
        TotallyDisconnectedSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf _ _ ↦ totallyDisconnectedSpace_of_injective hf.continuous hf.injective)
    (fun _ hf _ _ ↦ totallyDisconnectedSpace_of_injective hf.continuous hf.injective)

theorem sum_rigid_totallyPathDisconnected_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → TotallyPathDisconnectedSpace Y →
        TotallyPathDisconnectedSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → TotallyPathDisconnectedSpace X →
        TotallyPathDisconnectedSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf _ _ ↦ totallyPathDisconnectedSpace_of_injective hf.injective hf.continuous)
    (fun _ hf _ _ ↦ totallyPathDisconnectedSpace_of_injective hf.injective hf.continuous)

theorem sum_rigid_totallySeparated_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → TotallySeparatedSpace Y →
        TotallySeparatedSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → TotallySeparatedSpace X →
        TotallySeparatedSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf _ _ ↦ totallySeparatedSpace_of_injective hf.continuous hf.injective)
    (fun _ hf _ _ ↦ totallySeparatedSpace_of_injective hf.continuous hf.injective)

theorem sum_rigid_zeroDimensional_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → ZeroDimensionalSpace Y →
        ZeroDimensionalSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → ZeroDimensionalSpace X →
        ZeroDimensionalSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses (fun _ hf _ _ ↦ zeroDimensionalSpace_of_isInducing hf.isInducing)
    (fun _ hf _ _ ↦ zeroDimensionalSpace_of_isInducing hf.isInducing)

theorem sum_rigid_punctiform_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → PunctiformSpace Y →
        PunctiformSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → PunctiformSpace X →
        PunctiformSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf _ _ ↦ punctiformSpace_of_injective hf.injective hf.continuous)
    (fun _ hf _ _ ↦ punctiformSpace_of_injective hf.injective hf.continuous)

theorem sum_rigid_hasCountableDispersionSet_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → HasCountableDispersionSet Y →
        HasCountableDispersionSet X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → HasCountableDispersionSet X →
        HasCountableDispersionSet Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf _ _ ↦ hasCountableDispersionSet_of_injective hf.injective hf.continuous)
    (fun _ hf _ _ ↦ hasCountableDispersionSet_of_injective hf.injective hf.continuous)

theorem sum_rigid_embeddableInRealLine_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → EmbeddableInRealLine Y →
        EmbeddableInRealLine X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → EmbeddableInRealLine X →
        EmbeddableInRealLine Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses (fun _ hf _ _ ↦ embeddableInRealLine_of_isEmbedding hf)
    (fun _ hf _ _ ↦ embeddableInRealLine_of_isEmbedding hf)

theorem sum_rigid_dimAtMostOne_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → DimAtMostOneSpace Y →
        DimAtMostOneSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → DimAtMostOneSpace X →
        DimAtMostOneSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf hc _ ↦ PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc))
    (fun _ hf hc _ ↦ PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc))

theorem sum_rigid_finiteDimensional_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → FiniteDimensionalSpace Y →
        FiniteDimensionalSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → FiniteDimensionalSpace X →
        FiniteDimensionalSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf hc _ ↦ PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
      (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc))
    (fun _ hf hc _ ↦ PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
      (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc))

theorem sum_rigid_countableDimensional_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → CountableDimensionalSpace Y →
        CountableDimensionalSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → CountableDimensionalSpace X →
        CountableDimensionalSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf _ _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding hf)
    (fun _ hf _ _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding hf)

theorem sum_rigid_weaklyInfiniteDimensional_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → WeaklyInfiniteDimensionalSpace Y →
        WeaklyInfiniteDimensionalSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → WeaklyInfiniteDimensionalSpace X →
        WeaklyInfiniteDimensionalSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf hc _ ↦ PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc))
    (fun _ hf hc _ ↦ PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (isClosedEmbedding_of_isEmbedding_isClopen_range hf hc))

theorem sum_rigid_discrete_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → DiscreteTopology Y →
        DiscreteTopology X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → DiscreteTopology X →
        DiscreteTopology Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses (fun _ hf _ _ ↦ hf.discreteTopology)
    (fun _ hf _ _ ↦ hf.discreteTopology)

theorem sum_rigid_scattered_separation :
    (PreconnectedSpace X → RigidSpace X → RigidSpace Y → ScatteredSpace Y →
        ScatteredSpace X ∨ RigidSpace (X ⊕ Y)) ∧
      (PreconnectedSpace Y → RigidSpace X → RigidSpace Y → ScatteredSpace X →
        ScatteredSpace Y ∨ RigidSpace (X ⊕ Y)) :=
  sum_rigid_separation_clauses
    (fun _ hf _ _ ↦ ScatteredSpace.of_injective hf.injective hf.continuous)
    (fun _ hf _ _ ↦ ScatteredSpace.of_injective hf.injective hf.continuous)

end TopologyByExample.HomeoGroups
