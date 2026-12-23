/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CoveringDimensionNormal

/-!
# Covering-dimension tools in normal spaces

Thin wrapper delegating to `TopologyByExample.CoveringDimensionNormal`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u

section Tools

variable {Y : Type u} [TopologicalSpace Y]

/-- The refinement form of covering dimension implies the shrinking form. -/
theorem coveringDimLe_shrink_of_coveringDimLe {n : ℕ}
    (h : OpenProblems.CoveringDimLe n Y) : TopologyByExample.CoveringDimLe Y n :=
  CoveringDimensionNormal.coveringDimLe_shrink_of_refinement h

/-- The shrinking form of covering dimension implies the refinement form. -/
theorem coveringDimLe_of_coveringDimLe_shrink {n : ℕ}
    (h : TopologyByExample.CoveringDimLe Y n) : OpenProblems.CoveringDimLe n Y :=
  CoveringDimensionNormal.refinement_of_coveringDimLe_shrink h

omit [TopologicalSpace Y] in
/-- Order transfer: if every set of indices whose `A`-sets meet also has meeting `B`-sets
(equivalently, the nerve of `B` is contained in that of `A`), then the order of `B` is bounded
by that of `A`. -/
theorem order_le_of_nerve {k N : ℕ} {A B : Fin k → Set Y}
    (hAB : ∀ J : Finset (Fin k), (⋂ j ∈ J, A j) = ∅ → (⋂ j ∈ J, B j) = ∅)
    (hA : ∀ x, {i : Fin k | x ∈ A i}.ncard ≤ N) (x : Y) :
    {i : Fin k | x ∈ B i}.ncard ≤ N :=
  CoveringDimensionNormal.order_le_of_nerve hAB hA x

/-- Nerve-preserving swelling, inductive form: the sets indexed by `D` can be enlarged to
closed neighbourhoods, inside the given open sets, without creating new intersections. -/
theorem exists_swelling_aux [NormalSpace Y] {k : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i)
    (D : Finset (Fin k)) :
    ∃ E : Fin k → Set Y, (∀ i, IsClosed (E i)) ∧ (∀ i, H i ⊆ E i) ∧ (∀ i, E i ⊆ U i) ∧
      (∀ i ∈ D, H i ⊆ interior (E i)) ∧
      ∀ J : Finset (Fin k), (⋂ j ∈ J, H j) = ∅ → (⋂ j ∈ J, E j) = ∅ :=
  CoveringDimensionNormal.exists_swelling_aux H U hH hU hHU D

/-- Nerve-preserving open swelling of finitely many closed sets in a normal space. -/
theorem exists_open_swelling [NormalSpace Y] {k : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i) :
    ∃ G : Fin k → Set Y, (∀ i, IsOpen (G i)) ∧ (∀ i, H i ⊆ G i) ∧
      (∀ i, closure (G i) ⊆ U i) ∧
      ∀ J : Finset (Fin k), (⋂ j ∈ J, H j) = ∅ → (⋂ j ∈ J, closure (G j)) = ∅ :=
  CoveringDimensionNormal.exists_open_swelling H U hH hU hHU

/-- Order-preserving open swelling of finitely many closed sets in a normal space. -/
theorem exists_open_swelling_order [NormalSpace Y] {k N : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i)
    (hord : ∀ x, {i : Fin k | x ∈ H i}.ncard ≤ N) :
    ∃ G : Fin k → Set Y, (∀ i, IsOpen (G i)) ∧ (∀ i, H i ⊆ G i) ∧
      (∀ i, closure (G i) ⊆ U i) ∧ ∀ x, {i : Fin k | x ∈ closure (G i)}.ncard ≤ N :=
  CoveringDimensionNormal.exists_open_swelling_order H U hH hU hHU hord

/-- Relative closed shrinking: in a normal space of covering dimension at most `n`, a finite
open cover of a closed set `R` has a closed refinement inside `R`, with the same index set,
of order at most `n + 1`. -/
theorem exists_closed_shrink_rel [NormalSpace Y] {n : ℕ}
    (hdim : TopologyByExample.CoveringDimLe Y n)
    {R : Set Y} (hR : IsClosed R) {k : ℕ} (W : Fin k → Set Y) (hW : ∀ i, IsOpen (W i))
    (hRW : R ⊆ ⋃ i, W i) :
    ∃ S : Fin k → Set Y, (∀ i, IsClosed (S i)) ∧ (∀ i, S i ⊆ R ∩ W i) ∧ R ⊆ (⋃ i, S i) ∧
      ∀ x, {i : Fin k | x ∈ S i}.ncard ≤ n + 1 :=
  CoveringDimensionNormal.exists_closed_shrink_rel hdim hR W hW hRW

/-- The extension lemma. In a normal space of covering dimension at most `n`, let `T ⊆ R` be
closed, `U` a finite open cover of `R`, and `H i ⊆ T ∩ U i` closed sets of order at most
`n + 1` covering `T`. Then there are closed sets `F i ⊆ R ∩ U i` covering `R`, of order at
most `n + 1`, such that at each point of `T` the family `H i ∪ F i` has order at most
`n + 1`. -/
theorem exists_closed_extension [NormalSpace Y] {n : ℕ}
    (hdim : TopologyByExample.CoveringDimLe Y n)
    {R T : Set Y} (hR : IsClosed R) (hT : IsClosed T) (hTR : T ⊆ R) {k : ℕ}
    (U H : Fin k → Set Y) (hU : ∀ i, IsOpen (U i)) (hRU : R ⊆ ⋃ i, U i)
    (hH : ∀ i, IsClosed (H i)) (hHT : ∀ i, H i ⊆ T) (hHU : ∀ i, H i ⊆ U i)
    (hTH : T ⊆ ⋃ i, H i) (hHord : ∀ x, {i : Fin k | x ∈ H i}.ncard ≤ n + 1) :
    ∃ F : Fin k → Set Y, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ R ∩ U i) ∧ R ⊆ (⋃ i, F i) ∧
      (∀ x, {i : Fin k | x ∈ F i}.ncard ≤ n + 1) ∧
      ∀ x ∈ T, {i : Fin k | x ∈ H i ∨ x ∈ F i}.ncard ≤ n + 1 :=
  CoveringDimensionNormal.exists_closed_extension hdim hR hT hTR U H hU hRU hH hHT hHU hTH hHord

end Tools

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
