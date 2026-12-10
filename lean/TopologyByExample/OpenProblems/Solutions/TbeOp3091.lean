/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3091.Limit

/-!
# TBE-OP-3091: a compatible metric with a σ-discrete base of open balls

We prove `RecentProgress2.NagataMetrizableSigmaDiscreteOpenBallBase`. At stage `n` a locally
finite open cover with discrete colour classes, small for the current distance, and with a private
centre in each member is chosen (`colored_cover_exists`); bounded peak functions give a
pseudometric `gauge` whose unit ball at each centre is exactly the member (`gauge_ball`). The
stages are combined as `max (D n) (radius n * gauge)` and the final metric is their supremum
(`finalMetric`); later corrections are smaller than `radius n`, so the stage-`n` members remain
open balls of radius `radius n` (`exact_ball`), and the members of all stages form a base.

The construction was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open RecentProgress2

/-- Every metrizable space admits a compatible metric with a σ-discrete open-ball basis. -/
theorem proved : NagataMetrizableSigmaDiscreteOpenBallBase := by
  classical
  intro X t h
  let := metrizableSpaceMetric X
  let C (n : ℕ) := nextCover (stage X n) n
  let B (n k : ℕ) := {(C n).U i | (i : (C n).I) (_ : (C n).color i = k)}
  let family (j : ℕ) := B (Nat.unpair j).1 (Nat.unpair j).2
  refine ⟨finalMetric X, family, final_spec.1, ?_, ?_, ?_⟩
  · intro j x
    let n := (Nat.unpair j).1
    let k := (Nat.unpair j).2
    obtain ⟨W, ho, hx, hw⟩ := (C n).discrete k x
    refine ⟨W, ho, hx, fun u v hu hv ↦ ?_⟩
    obtain ⟨i, hi, hei⟩ := u.property
    obtain ⟨l, hl, hel⟩ := v.property
    have eqi := hw i l hi hl (hei.symm ▸ hu) (hel.symm ▸ hv)
    exact Subtype.ext (hei.symm.trans (eqi ▸ hel))
  · rintro j U ⟨i, -, rfl⟩
    let n := (Nat.unpair j).1
    refine ⟨(C n).center i, radius n, radius_pos n, ?_⟩
    ext x
    change x ∈ (C n).U i ↔ @dist X (finalMetric X).toDist ((C n).center i) x < radius n
    rw [final_spec.2]
    exact (exact_ball n i x).symm
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · intro U hU
      obtain ⟨j, hj⟩ := mem_iUnion.mp hU
      obtain ⟨i, -, rfl⟩ := hj
      exact (C _).opened i
    · intro x U hx ho
      obtain ⟨n, i, hi, hs⟩ := cover_basis ho hx
      refine ⟨(C n).U i, mem_iUnion.mpr ⟨Nat.pair n ((C n).color i), ?_⟩, hi, hs⟩
      simp only [family, Nat.unpair_pair]
      exact ⟨i, rfl, rfl⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

