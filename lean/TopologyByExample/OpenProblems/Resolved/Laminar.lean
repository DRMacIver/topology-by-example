/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import all TopologyByExample.OpenProblems.Resolved.ThreeSpace
import TopologyByExample.OpenProblems.Resolved.LaminarRemainder

/-!
# A compact Hausdorff space with neither sequential compactness nor a copy of βℕ

We use Petr Simon's compactification (*Divergent sequences in bicompacta*, 1978),
as constructed for TBE-OP-2823 in `ThreeSpace`. A maximal family of sets of naturals
laminar modulo finite sets splits the range of every subsequence of the integers.
The remainder is sequentially compact, so it cannot contain a closed copy of βℕ ∖ ℕ.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Laminar

open ThreeSpace

/-- TBE-OP-1339. Simon's compactification is a ZFC witness. -/
public theorem op1339 : FrontierMined.ChZfcBoundary01NotSeqCompactAndNotBetaNat := by
  obtain ⟨𝒯, hT, hsplit⟩ := exists_laminar
  refine ⟨Space 𝒯, inferInstance, isCompact_iff_compactSpace.mp isClosed_closure.isCompact,
    inferInstance, ?_, not_containsBetaNat_of_seqCompact_remainder (seqCompact_rem hT)
      (fun _ hx ↦ ThreeSpace.isOpen_singleton hx)⟩
  intro h
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq (nat 𝒯)
  obtain ⟨t, ht, hin, hout⟩ := hsplit (range φ) (infinite_range_of_injective hφ.injective)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ThreeSpace.eventually_iff hx ⟨t, ht⟩)
  -- Both sides of the split occur beyond the point where this coordinate stabilizes.
  have htail (i : ℕ) (hi : φ i ∉ φ '' Iio N) : N ≤ i :=
    le_of_not_gt fun hlt ↦ hi ⟨i, hlt, rfl⟩
  obtain ⟨_, ⟨⟨i, rfl⟩, hi⟩, hi'⟩ := hin.exists_notMem_finite ((finite_Iio N).image φ)
  obtain ⟨_, ⟨⟨j, rfl⟩, hj⟩, hj'⟩ := hout.exists_notMem_finite ((finite_Iio N).image φ)
  exact hj ((hN j (htail j hj')).mpr ((hN i (htail i hi')).mp hi))

end TopologyByExample.OpenProblems.Resolved.Laminar
