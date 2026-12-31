/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Compactum
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# A small completely normal compactum failing sequential compactness

Use the binary branch space of the tree splitting principle. Its cardinality
is exactly the number of binary sequences of length ω₁, and the topology is
induced from a Boolean cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace Topology Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.MixedCompacta

open EfimovTree SplittingCompacta CompactHausdorff

/-- The branch compactum for the mixed sums. -/
theorem branch_space (hpow : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (hr : TreeSplitting) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      CompletelyNormalSpace X ∧ #X ≤ 𝔠 ∧ SeparableSpace X ∧ ¬ SeqCompactSpace X ∧
      ZeroDimensionalSpace X := by
  obtain ⟨S, hs⟩ := hr
  have hsize : #S.Space = 𝔠 := by
    change #(OrdinalCombinatorics.OmegaOne → Bool) = 𝔠
    have ho : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by
      simp only [OrdinalCombinatorics.OmegaOne, RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
    rw [mk_arrow, ho, mk_bool, lift_id, lift_id, hpow]
  have := hs.hereditarilySeparableSpace
  refine ⟨S.Space, inferInstance, inferInstance, inferInstance, hs.completelyNormalSpace,
    hsize.le, hereditarilySeparable_separable, ?_,
    zeroDimensionalSpace_of_isInducing (f := System.sides (S := S)) ⟨rfl⟩⟩
  have : Infinite S.Space := aleph0_le_mk_iff.mp (hsize.symm ▸ aleph0_lt_continuum.le)
  intro hsc
  exact hs.not_hasNontrivialConvergentSequence
    (seqCompact_infinite_hasNontrivialConvergentSequence
      (not_finite_iff_infinite.mpr inferInstance))

end TopologyByExample.OpenProblems.Resolved.MixedCompacta
