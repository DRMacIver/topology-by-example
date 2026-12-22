/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DenseAttachment
public import TopologyByExample.Theorems.SparseTwin031

/-!
# The homotopy type of a repeated dense attachment

If the attached space contracts to each of its points with that point fixed, the repeated dense
attachment is homotopy equivalent to its core. In particular the two spaces have the same Euler
characteristic.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace ContinuousMap

universe u v

namespace TopologyByExample.DenseAttachment

/-- Attaching copies of a space with pointed contractions does not change the homotopy type. -/
theorem nonempty_homotopyEquiv {X : Type u} {T : Type v} [TopologicalSpace X] [TopologicalSpace T]
    [PolishSpace X] [Nontrivial X] [Nontrivial T]
    (h : ∀ t : T, (ContinuousMap.id T).HomotopicRel (ContinuousMap.const T t) {t}) :
    Nonempty (DenseAttachment X T ≃ₕ X) :=
  transfer (fun Y ↦ Nonempty (Y ≃ₕ X)) fun _ _ _ _ ↦
    ArclessAttachment.nonempty_homotopyEquiv _ _ h

/-- Attaching copies of a space with pointed contractions does not change whether the Euler
characteristic is zero. -/
theorem eulerCharacteristicZeroSpace_iff {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
    [PolishSpace X] [Nontrivial X] [Nontrivial T]
    (h : ∀ t : T, (ContinuousMap.id T).HomotopicRel (ContinuousMap.const T t) {t}) :
    EulerCharacteristicZeroSpace (DenseAttachment X T) ↔ EulerCharacteristicZeroSpace X :=
  (nonempty_homotopyEquiv h).elim CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv

end TopologyByExample.DenseAttachment
