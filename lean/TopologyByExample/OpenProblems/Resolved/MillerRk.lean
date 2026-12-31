/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NearCoherence
import all TopologyByExample.OpenProblems.Resolved.NearCoherence

/-!
# A small family of Rudin–Keisler comparisons

By near coherence every free ultrafilter has a common finite-to-one
image with one fixed free ultrafilter. The images of that ultrafilter
give a family of size at most continuum that every free ultrafilter
maps into.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.MillerImages

open Set Filter Topology Cardinal Function SelectionPrinciples

open PearlTopologyProceedings1

/-- TBE-OP-0987 fails under Miller's principles. -/
theorem not_op987 (h : MillerPrinciples) :
    ¬ PearlS15RkIncomparablePartnerFewerThanTwoPowC := by
  let F := {f : ℕ → ℕ | Tendsto f cofinite cofinite}
  let q (f : F) : BetaNatRemainder :=
    ⟨(hyperfilter ℕ).map f.val, f.property.mono_left hyperfilter_le_cofinite⟩
  have hf : #F ≤ 𝔠 := (mk_set_le F).trans_eq (by simp)
  intro hx
  obtain ⟨p, hp⟩ := hx (range q) ((mk_range_le.trans hf).trans_lt (cantor _))
  obtain ⟨f, ht, he⟩ := NearCoherence.coherent h.1 h.2.1 p.val (hyperfilter ℕ)
    p.property hyperfilter_le_cofinite
  exact (hp _ (mem_range_self (f := q) (⟨f, ht⟩ : F))).2 ⟨f, he⟩

end TopologyByExample.OpenProblems.Resolved.MillerImages
