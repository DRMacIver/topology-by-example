/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Theorems.DyadicCardinalCriteria

/-!
# Dyadic compacta that are not sequentially compact

Under the continuum hypothesis a nonmetrizable dyadic compactum contains the Cantor cube of weight
`ℵ₁`, by the theorem of Gerlits and Efimov, and hence a copy of `βℕ`. So every dyadic compactum
without a copy of `βℕ` is metrizable, and it is sequentially compact. If the splitting number is
`ℵ₁` and the continuum is `ℵ₂`, then the Cantor cube of weight `ℵ₁` is not sequentially compact, and
its weight is too small for a copy of `βℕ`. Both hypotheses are certified consistent in the library.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DyadicSequences

/-- If the continuum is `ℵ₂` and the splitting number is `ℵ₁`, there is a dyadic compactum that is
not sequentially compact and contains no copy of `βℕ`. -/
public theorem op8183_of_splitting (h : Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
    CardinalCharacteristics.boundingNumber = Cardinal.aleph 1 ∧
    CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    ¬ CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier8183 := by
  refine ⟨CantorCubeOmegaOne.Space, inferInstance, CantorCubeOmegaOne.dyadicSpace,
    CantorCubeOmegaOne.not_containsBetaNat_of_not_ch ?_,
    CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one h.2.2.1⟩
  rw [h.1]
  exact Cardinal.aleph_lt_aleph.mpr (by norm_num)

/-- Under the continuum hypothesis every dyadic compactum without a copy of `βℕ` is sequentially
compact. -/
public theorem op8183_not_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FrontierMined.Curated100Frontier8183 := by
  rintro ⟨X, _, _, hb, hs⟩
  have hm : MetrizableSpace X := by
    by_contra hm
    exact hb (CompactHausdorff.containsBetaNat_of_dyadic_of_ch h hm)
  have : CompactSpace X := (‹DyadicSpace X›.out).1
  exact hs inferInstance

end TopologyByExample.OpenProblems.Resolved.DyadicSequences
