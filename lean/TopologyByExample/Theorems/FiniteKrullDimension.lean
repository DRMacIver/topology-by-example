/-
Copyright (c) 2026 The Formal Conjectures Authors, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Formal Conjectures Authors, David R. MacIver
-/
module

public import Mathlib.Topology.KrullDimension
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.FiniteT0

/-!
# Krull dimension of finite T₀ spaces

The specialization-order comparison and the strict drop on proper closed
subspaces are adapted from OpenAI's topology library (see LICENSING.md).
The finite-space criteria concern Krull dimension, distinct from covering dimension.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Order

namespace TopologyByExample

attribute [local instance] specializationOrder in
/-- On a sober space, the Krull dimension counts chains of points under specialisation. -/
lemma topologicalKrullDim_eq_krullDim (X : Type*) [TopologicalSpace X] [T0Space X]
    [QuasiSober X] : topologicalKrullDim X = Order.krullDim X :=
  Order.krullDim_eq_of_orderIso irreducibleSetEquivPoints

section

variable {X : Type*} [TopologicalSpace X] [IrreducibleSpace X]

/-- A proper closed subspace of an irreducible space has dimension strictly below any
finite upper bound for the ambient dimension. Empty subspaces have dimension `⊥`, so this
also includes the dimension-zero case. -/
theorem topologicalKrullDim_lt_of_isClosed_of_ne_univ {S : Set X}
    (hS : IsClosed S) (hproper : S ≠ Set.univ) {n : ℕ}
    (hdim : topologicalKrullDim X ≤ n) : topologicalKrullDim S < n := by
  apply krullDim_lt_coe_iff.mpr
  intro l
  let φ := IrreducibleCloseds.map (Subtype.val : S → X) continuous_subtypeVal
  have hφ : StrictMono φ :=
    IrreducibleCloseds.map_strictMono_of_isInducing IsInducing.subtypeVal
  let topX : IrreducibleCloseds X :=
    ⟨Set.univ, IrreducibleSpace.isIrreducible_univ X, isClosed_univ⟩
  have hlast : (l.map φ hφ).last < topX := by
    refine lt_of_le_of_ne (fun _ _ => Set.mem_univ _) ?_
    intro he
    have hsub : (φ l.last : Set X) ⊆ S :=
      closure_minimal (by rintro _ ⟨x, _, rfl⟩; exact x.property) hS
    have he' : φ l.last = topX := he
    rw [he'] at hsub
    exact hproper (Set.Subset.antisymm (Set.subset_univ S) hsub)
  have hle := (LTSeries.length_le_krullDim ((l.map φ hφ).snoc topX hlast)).trans hdim
  have hnat : l.length + 1 ≤ n := by
    have hlen : ((l.length + 1 : ℕ) : WithBot ℕ∞) ≤ n := by simpa using hle
    exact ENat.natCast_le_natCast.mp (WithBot.coe_le_coe.mp hlen)
  omega

end

namespace FiniteT0

variable (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The empty space has dimension bottom. All other discrete finite spaces have
Krull dimension zero. -/
theorem krullDim_nonpos_iff_discrete : topologicalKrullDim X ≤ 0 ↔ DiscreteTopology X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  let _ : SoberSpace X := soberSpace_of_finite_of_t0Space
  rw [topologicalKrullDim_eq_krullDim, krullDim_nonpos_iff_forall_isMax,
    discreteTopology_iff_isOpen_singleton]
  exact forall_congr' fun x ↦ (isOpen_singleton_iff_isMax x).symm

/-- A finite T₀ space has Krull dimension at most one precisely when each
singleton is closed or open. -/
theorem krullDim_le_one_iff_singletons :
    topologicalKrullDim X ≤ 1 ↔ ∀ x : X, IsClosed ({x} : Set X) ∨ IsOpen ({x} : Set X) := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  let _ : SoberSpace X := soberSpace_of_finite_of_t0Space
  rw [topologicalKrullDim_eq_krullDim, krullDim_le_one_iff]
  simp only [isClosed_singleton_iff_isMin, isOpen_singleton_iff_isMax]

end FiniteT0

end TopologyByExample
