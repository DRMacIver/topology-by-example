/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence

/-!
# A dyadic compactum of size continuum without sequential compactness

The Cantor cube on ω₁ has cardinality 2^ℵ₁, which is the continuum in some
models where the splitting number is ℵ₁. In such a model use a splitting
family as the set of coordinates. The sequence whose n-th term records which
members of the family contain n has no convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined CantorCubeOmegaOne

/-- The positive consistency direction of TBE-OP-7786. -/
public theorem op7786_of_small_splitting
    (h : CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ aleph 1 = continuum) : Curated100Frontier7786 := by
  refine ⟨CantorCubeOmegaOne.Space, inferInstance, ?_, CantorCubeOmegaOne.dyadicSpace,
    not_seqCompactSpace_of_splittingNumber_eq_aleph_one h.1⟩
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType → Bool) = 𝔠
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_toType, Ordinal.card_omega, h.2]

end TopologyByExample.OpenProblems.Resolved
