/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Hierarchy
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Thin

/-!
# Consequences of a one-dimensional subspace with no compact curves

Suppose a compact metrizable space has a one-dimensional subspace and all of
its weakly infinite-dimensional compact subspaces are totally disconnected.
The one-dimensional subspace has property C, yet every compact subspace with
property C has dimension zero. This answers the three questions by separating
arbitrary subspaces from compact ones.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

open CoverTests

/-- The example needed for TBE-OP-1176, TBE-OP-3346 and TBE-OP-4021. -/
def ExampleExists : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ MetrizableSpace X ∧
    (∃ S : Set X, CoveringDimLe 1 S ∧ ¬ CoveringDimLe 0 S) ∧
    ∀ K : Set X, IsCompact K → IsWeaklyInfiniteDimensional K → IsTotallyDisconnected K

variable {X : Type} [TopologicalSpace X] [MetrizableSpace X]

private theorem propertyC_of_one [SecondCountableTopology X] (h : CoveringDimLe 1 X) :
    RecentProgress3Part1.IsCSpace X := by
  have : FiniteDimensionalSpace X :=
    ⟨1, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact propertyC_of_countableDimensional

private theorem weak_of_C (h : RecentProgress3Part1.IsCSpace X) :
    IsWeaklyInfiniteDimensional X :=
  weak_iff_binary_screens.mpr fun _ hu ↦ screens_of_propertyC h hu

private theorem compact_dim_zero {K : Set X} (hk : IsCompact K)
    (ht : IsTotallyDisconnected K) : CoveringDimLe 0 K := by
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  have : TotallyDisconnectedSpace ↥K := totallyDisconnectedSpace_subtype_iff.mpr ht
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥K))

private theorem strong_of_example [CompactSpace X] {S : Set X} (hs : ¬ CoveringDimLe 0 S)
    (ht : ∀ K : Set X, IsCompact K → IsWeaklyInfiniteDimensional K → IsTotallyDisconnected K) :
    ¬ IsWeaklyInfiniteDimensional X := by
  intro hw
  have : TotallyDisconnectedSpace X :=
    ⟨ht univ isCompact_univ (weak_of_isClosed hw isClosed_univ)⟩
  exact hs (Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥S)))

/-- The compactum contains a one-dimensional subspace but no compact such subspace. -/
theorem not_1176_of_example (h : ExampleExists) :
    ¬ ContinuaAndDimension.CompactMetricOneDimSubsetImpliesCompactOneDimSubset := by
  obtain ⟨X, _, hc, hm, hs, ht⟩ := h
  intro h₁
  obtain ⟨K, hk, hd, hn⟩ := h₁ X hc hm hs
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  exact hn (compact_dim_zero hk (ht K hk (weak_of_coveringDimLe hd)))

/-- The closed-subspace condition for strong infinite dimension need not extend
to arbitrary subspaces. -/
theorem not_3346_of_example (h : ExampleExists) :
    ¬ Opit2Ch57To70.FedorchukCompactHereditarilyNonWidIsStrongly := by
  obtain ⟨X, _, hc, hm, ⟨S, hd, hn⟩, ht⟩ := h
  intro h₁
  have hw := strong_of_example hn ht
  have hclosed : ∀ F : Set X, IsClosed F → CoveringDimLe 0 F ∨ ¬ IsWeaklyInfiniteDimensional F :=
    fun F hf ↦ or_iff_not_imp_left.mpr fun h₀ hF ↦
      h₀ (compact_dim_zero hf.isCompact (ht F hf.isCompact hF))
  exact (h₁ X hc hm ⟨hw, hclosed⟩ S).resolve_left hn (weak_of_C (propertyC_of_one hd))

/-- The closed-subspace condition for failure of property C need not extend to
arbitrary subspaces. -/
theorem not_4021_of_example (h : ExampleExists) :
    ¬ Opit2Ch57To70.FedorchukCompactHereditarilyNonCIsStrongly := by
  obtain ⟨X, _, hc, hm, ⟨S, hd, hn⟩, ht⟩ := h
  intro h₁
  have hw : ¬ Opit2Ch57To70.IsCSpace X :=
    fun hC ↦ strong_of_example hn ht (weak_of_C (opit_C_iff.mp hC))
  have hclosed : ∀ F : Set X, IsClosed F → CoveringDimLe 0 F ∨ ¬ Opit2Ch57To70.IsCSpace F :=
    fun F hf ↦ or_iff_not_imp_left.mpr fun h₀ hF ↦
      h₀ (compact_dim_zero hf.isCompact (ht F hf.isCompact (weak_of_C (opit_C_iff.mp hF))))
  exact (h₁ X hc hm ⟨hw, hclosed⟩ S).resolve_left hn (opit_C_iff.mpr (propertyC_of_one hd))

end TopologyByExample.OpenProblems.SingularFibers
