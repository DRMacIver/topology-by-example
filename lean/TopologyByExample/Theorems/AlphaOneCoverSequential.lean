/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneCoverOmega
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Operators.AlphaTransfers

/-!
# No countably infinite rows at infinity

On a sequentially compact ground space every ordinary sequence has
a subsequence converging there. If such a subsequence cannot also
converge to infinity, the new point satisfies every α-property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- On a sequentially compact space two alternative separation assumptions
exclude every convergent row at infinity. -/
theorem onePoint_sequentiallyCompact [SeqCompactSpace X] {k : Kind}
    (h : R1Space X ∨ UniqueSequentialLimitsSpace (OnePoint X)) (ha : Space k X) :
    Space k (OnePoint X) := by
  constructor
  intro y s hs hp
  cases y with
  | coe x => exact amalgamate isOpenEmbedding_coe ha x s hs hp
  | infty =>
    have he : Converges ∞ (s 0 \ {∞}) := fun U hu ↦
      ((hs 0).2.2 U hu).subset (sdiff_subset_sdiff_left sdiff_subset)
    obtain ⟨f, -, hf, ht⟩ := tendsto_of_infinite he ((hs 0).2.1.sdiff (finite_singleton ∞))
    have hmem (n : ℕ) : f n ∈ range ((↑) : X → OnePoint X) :=
      by_contra fun hn ↦ (hf n).2 (OnePoint.notMem_range_coe_iff.mp hn)
    choose v hv using hmem
    obtain ⟨z, φ, hφ, hz⟩ := SeqCompactSpace.tendsto_subseq v
    have hinf : Tendsto (fun n ↦ ((v ∘ φ) n : OnePoint X)) atTop (𝓝 ∞) := by
      simpa only [Function.comp_def, hv] using ht.comp hφ.tendsto_atTop
    exfalso
    rcases h with hr | hus
    · have hc := isClosed_image_coe.mpr ⟨isClosed_closure, hz.isCompact_insert_range.closure⟩
      exact infty_notMem_image_coe (hc.mem_of_tendsto hinf (Eventually.of_forall fun n ↦
        mem_image_of_mem _ (subset_closure (mem_insert_of_mem _ (mem_range_self n)))))
    exact coe_ne_infty z (UniqueSequentialLimitsSpace.eq_of_tendsto
      ((OnePoint.continuous_coe.tendsto z).comp hz) hinf)

end TopologyByExample.Alpha
