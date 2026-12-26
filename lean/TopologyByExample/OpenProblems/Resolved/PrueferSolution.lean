/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Spaces.PrueferScale

/-!
# A pseudonormal nonmetrizable Moore surface

The countable subfamilies of the graphs of a bounding scale admit
partitioners. Their characteristic functions therefore yield an uncountable
λ-set, giving the centres for the counterexample to TBE-OP-3676.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.PrueferSolution

open Set Topology TopologicalSpace Opit1SetTheoretic Pruefer

private theorem isMoore {X : Type} [TopologicalSpace X] (h : Develop.Moore X) :
    IsMooreSpace X := by
  have : T2Space X := h.out.1.2
  obtain ⟨V, hv, hs⟩ := h.out.2.out
  refine ⟨h.out.1.1, inferInstance, fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hv n p).1
  · exact eq_univ_of_forall fun p ↦ mem_sUnion.mpr ⟨_, mem_range_self p, (hv n p).2⟩
  intro p U hu hp
  obtain ⟨n, hn⟩ := hs p U (hu.mem_nhds hp)
  refine ⟨n, ?_⟩
  rintro q ⟨W, ⟨⟨x, rfl⟩, hx⟩, hq⟩
  exact hn x hx hq

/-- TBE-OP-3676. The Prüfer surface over the graph codes of a bounding
scale satisfies all four hypotheses and is nonmetrizable. -/
theorem op3676 : ¬ReedLocallyCompactLocallyConnectedPseudonormalMoore := by
  intro h
  obtain ⟨hm, hk, hl, hp, hn⟩ :=
    counterexample (uncountable_of_bounding cardinality_example) lambda_example
  apply hn
  refine h _ (isMoore hm) hk hl ?_
  intro F K hf hk hd hc
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := hp.out hc hf hk hd
  exact ⟨U, V, hu, hv, huv, hU, hV⟩

end TopologyByExample.OpenProblems.Resolved.PrueferSolution
