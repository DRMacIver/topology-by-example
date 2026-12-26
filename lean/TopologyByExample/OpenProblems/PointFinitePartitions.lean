/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.PartitionOfUnity

/-!
# Selection off zero on PF-normal domains

This formulation of the selection question uses normal point-finite
open covers in the sense of partitions of unity. It strengthens the
hypothesis of TBE-OP-3850, where a locally finite open refinement
alone was requested.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.QagtPartQ2

/-- A Hausdorff space whose point-finite open covers admit subordinate
partitions of unity. -/
abbrev HasPointFinitePartitions (X : Type*) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    (∀ x : X, {U ∈ 𝒰 | x ∈ U}.Finite) →
    ∃ ρ : PartitionOfUnity 𝒰 X univ, ρ.IsSubordinate Subtype.val

/-- Gutev's selection question for PF-normal domains, with PF-normality
expressed through subordinate partitions of unity
[qagt-v38n1-p1-gutev, Question 4, p. 6]. Does a continuous map
selecting on the part where zero is unavailable imply the existence
of a continuous selection everywhere? -/
def GutevPointFinitePartitionsBanachLscGlobalMapOffZeroSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    HasPointFinitePartitions X → CompleteSpace E →
    ∀ (φ : X → Set E) (h : X → E), IsLowerSemicontinuousMulti φ →
      (∀ x, (φ x).Nonempty ∧ IsClosed (φ x) ∧ IsRealConvex (φ x)) →
      Continuous h → (∀ x, (0 : E) ∉ φ x → h x ∈ φ x) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ φ x

end TopologyByExample.OpenProblems.QagtPartQ2
