/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02

/-!
# A topological group that is neither limit point compact nor realcompact (TBE-OP-7762)

The product of the discrete group of integers with the countably compact, non-realcompact
Σ-product `SigmaProduct.LargeIndex.Space` is a topological group. The copy of the integers at the
identity of the second factor is an infinite set without accumulation points, and the fibre over
the identity of the integers is a closed copy of the Σ-product, which is not realcompact; closed
subspaces of realcompact spaces are realcompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7762

open TopologyByExample.SigmaProduct

/-- The witness: the discrete integers times the large Σ-product. -/
abbrev Space : Type := Multiplicative ℤ × LargeIndex.Space

/-- The copy of the integers at the identity of the second factor has no accumulation point. -/
theorem not_accPt (x : Space) :
    ¬ AccPt x (𝓟 (range fun n : Multiplicative ℤ => ((n, 1) : Space))) := by
  rw [accPt_iff_nhds]
  push Not
  by_cases hx : x.2 = 1
  · refine ⟨Prod.fst ⁻¹' {x.1}, (isOpen_discrete _).preimage continuous_fst |>.mem_nhds rfl, ?_⟩
    rintro y ⟨hy1, n, rfl⟩
    simp only [mem_preimage, mem_singleton_iff] at hy1
    exact Prod.ext hy1 hx.symm
  · refine ⟨Prod.snd ⁻¹' {1}ᶜ, isClosed_singleton.isOpen_compl.preimage continuous_snd
      |>.mem_nhds hx, ?_⟩
    rintro y ⟨hy1, n, rfl⟩
    exact absurd rfl hy1

/-- The witness is not realcompact. -/
theorem not_realcompact : ¬ RealcompactSpace Space := fun _ =>
  LargeIndex.no_realcompact <| RealcompactSpace.of_closedEmbedding
    (f := (Prod.mk (1 : Multiplicative ℤ) : LargeIndex.Space → Space))
    ⟨isEmbedding_prodMkRight 1, by
      have : range (Prod.mk (1 : Multiplicative ℤ) : LargeIndex.Space → Space) =
          Prod.fst ⁻¹' {1} := by
        ext ⟨a, b⟩
        simp [eq_comm]
      rw [this]
      exact isClosed_singleton.preimage continuous_fst⟩

/-- TBE-OP-7762 holds. -/
theorem curated100Frontier7762 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7762 :=
  ⟨Space, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩,
    fun h => by
      obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective (f := fun n : Multiplicative ℤ =>
        ((n, 1) : Space)) fun _ _ h => (Prod.ext_iff.1 h).1)
      exact not_accPt x hx,
    not_realcompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp7762
