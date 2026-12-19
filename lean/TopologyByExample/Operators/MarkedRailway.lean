/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkerTreeDimension
public import TopologyByExample.Theorems.MarkerTreeQuasi

/-!
# The marked railway tree without the point at infinity

Use the tree constructed by Deklan Webster over an infinite Polish base.
Before the point at infinity is added the tree over a totally separated base
is totally disconnected. Its finite markers are nontrivial quasicomponents,
which witness failure of total separation. Each covering dimension bound
at least one passes both ways between the tree and the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

namespace MarkedRailway

open Classical in
/-- Construct the tree on infinite Polish spaces and use a singleton otherwise. -/
def bundle (X : Type*) [TopologicalSpace X] : Σ Y : Type, TopologicalSpace Y :=
  if h : IsCompletelyMetrizableSpace X ∧ SeparableSpace X ∧ Infinite X then
    let := h.1
    let := h.2.1
    let := h.2.2
    ⟨MarkerSpace.W X, inferInstance⟩
  else ⟨Unit, inferInstance⟩

end MarkedRailway

/-- The marked railway tree before adjoining a dispersion point. -/
def MarkedRailway (X : Type*) [TopologicalSpace X] : Type :=
  (MarkedRailway.bundle X).1

namespace MarkedRailway

instance (X : Type*) [TopologicalSpace X] : TopologicalSpace (MarkedRailway X) :=
  (bundle X).2

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [SeparableSpace X]

open MarkerSpace

private theorem transfer (P : ∀ Y : Type, [TopologicalSpace Y] → Prop) (hi : ¬Finite X)
    (h : ∀ [Infinite X], P (W X)) : P (MarkedRailway X) := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  change @P (bundle X).1 (bundle X).2
  rw [bundle, dite_eq_left (show IsCompletelyMetrizableSpace X ∧ SeparableSpace X ∧ Infinite X from
    ⟨inferInstance, inferInstance, inferInstance⟩)]
  exact h

/-- The tree is a Gδ subspace of an ℓ¹ space and is completely metrizable. -/
theorem completelyMetrizable (hi : ¬Finite X) : IsCompletelyMetrizableSpace (MarkedRailway X) :=
  transfer IsCompletelyMetrizableSpace hi fun [_] ↦ (isGδ_W X).isCompletelyMetrizableSpace

/-- The tree is separable. -/
theorem separable (hi : ¬Finite X) : SeparableSpace (MarkedRailway X) :=
  transfer SeparableSpace hi fun [_] ↦ inferInstance

/-- The tree and base satisfy the same dimension bound one. -/
theorem dimAtMostOne_iff (hi : ¬Finite X) :
    DimAtMostOneSpace (MarkedRailway X) ↔ DimAtMostOneSpace X :=
  transfer (fun Y ↦ DimAtMostOneSpace Y ↔ DimAtMostOneSpace X) hi
    fun [_] ↦ dimAtMostOneSpace_W_iff X

/-- The tree is finite-dimensional exactly when the base is. -/
theorem finiteDimensional_iff (hi : ¬Finite X) :
    FiniteDimensionalSpace (MarkedRailway X) ↔ FiniteDimensionalSpace X :=
  transfer (fun Y ↦ FiniteDimensionalSpace Y ↔ FiniteDimensionalSpace X) hi
    fun [_] ↦ finiteDimensionalSpace_W_iff X

/-- The tree is countable-dimensional exactly when the base is. -/
theorem countableDimensional_iff (hi : ¬Finite X) :
    CountableDimensionalSpace (MarkedRailway X) ↔ CountableDimensionalSpace X := by
  refine transfer (fun Y ↦ CountableDimensionalSpace Y ↔ CountableDimensionalSpace X) hi ?_
  intro _
  exact ⟨fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding
    (isClosedEmbedding_rootEmb X).isEmbedding, fun _ ↦ countableDimensionalSpace_W X⟩

/-- The tree is weakly infinite-dimensional exactly when the base is. -/
theorem weaklyInfiniteDimensional_iff (hi : ¬Finite X) :
    WeaklyInfiniteDimensionalSpace (MarkedRailway X) ↔ WeaklyInfiniteDimensionalSpace X :=
  transfer (fun Y ↦ WeaklyInfiniteDimensionalSpace Y ↔ WeaklyInfiniteDimensionalSpace X) hi
    fun [_] ↦ weaklyInfiniteDimensionalSpace_W_iff X

variable [TotallySeparatedSpace X]

/-- The finite sizes of the markers distinguish them under homeomorphisms. -/
theorem rigid (hi : ¬Finite X) : RigidSpace (MarkedRailway X) :=
  transfer RigidSpace hi fun [_] ↦ rigidSpace_W X

/-- All quasicomponents are finite and hence all components are singletons. -/
theorem totallyDisconnected (hi : ¬Finite X) : TotallyDisconnectedSpace (MarkedRailway X) :=
  transfer TotallyDisconnectedSpace hi fun [_] ↦ totallyDisconnectedSpace_W X

/-- The marker at a child of the root is a nontrivial quasicomponent. -/
theorem not_totallySeparated (hi : ¬Finite X) : ¬TotallySeparatedSpace (MarkedRailway X) :=
  transfer (fun Y ↦ ¬TotallySeparatedSpace Y) hi fun [_] ↦ not_totallySeparated_W X

/-- Every nonempty clopen subset is unbounded in the ambient norm. -/
theorem nowhereLocallyCompact (hi : ¬Finite X) : NowhereLocallyCompactSpace (MarkedRailway X) :=
  transfer NowhereLocallyCompactSpace hi fun [_] ↦ nowhereLocallyCompact_W X

end MarkedRailway

end TopologyByExample
