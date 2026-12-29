/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.InvariantCore.TriodArms
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer055

/-!
# Coincidence of commuting maps of the triod and the surjective case

If two commuting maps have no coincidence, restrict to a common
invariant continuum on which both maps are onto. The continuum is
itself a triod, as the alternative would force a coincidence by
the intermediate value theorem.

The equivalence is stated in E. L. McDowell, *Coincidence values of commuting functions*,
Topology Proc. 34 (2009), 365–384.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TriodCoincidence

open Opit2Ch18To37 PearlTopologyProceedings2

private theorem triod :
    CompactSpace simpleTriodSet ∧ ConnectedSpace simpleTriodSet := by
  have he : simpleTriodSet = (Icc (-1 : ℝ) 1 ×ˢ {0}) ∪ ({0} ×ˢ Icc (0 : ℝ) 1) := by
    ext p
    simp only [simpleTriodSet, mem_ofPred_eq, mem_union, mem_prod, mem_Icc, mem_singleton_iff]
    grind
  rw [← isCompact_iff_compactSpace, ← isConnected_iff_connectedSpace, he]
  exact ⟨(isCompact_Icc.prod isCompact_singleton).union (isCompact_singleton.prod isCompact_Icc),
    IsConnected.union ⟨(0, 0), ⟨by norm_num, rfl⟩, rfl, by norm_num⟩
      ((isConnected_Icc (by norm_num)).prod isConnected_singleton)
      (isConnected_singleton.prod (isConnected_Icc zero_le_one))⟩

/-- TBE-OP-3370 and TBE-OP-0931 ask opposite sides of the same question. -/
theorem op3370 :
    Lewis39BellamyCommutingMapsSimpleTriodCoincidencePoint ↔
      ¬ DyerHagopianCommutingSurjectionsTriodNoCoincidence := by
  let e : simpleTriodSet ≃ₜ SimpleModSpace 3 := Solutions.OdLike.Od3.planarEquiv
  constructor
  · rintro hp ⟨f, g, hf, -, hg, -, hc, ha⟩
    have h : Pair f g := ⟨hf, hg, hc, ha⟩
    have p := h.move e.symm
    obtain ⟨x, hx⟩ := hp _ _ p.left p.right p.comm
    exact p.apart x hx
  · intro hn f g hf hg hc
    by_contra! ha
    have h : Pair f g := ⟨hf, hg, hc, ha⟩
    have := triod.1
    have := triod.2
    have ht : CompactSpace (SimpleModSpace 3) := e.compactSpace
    have : ConnectedSpace (SimpleModSpace 3) := e.surjective.connectedSpace e.continuous
    obtain ⟨K, hK, hk, u, v, p, hu, hv⟩ := (h.move e).core
    obtain ⟨b⟩ := shrink ht hK hk p hu
    have q := p.move b.symm
    exact hn ⟨_, _, q.left, move_onto _ hu, q.right, move_onto _ hv, q.comm, q.apart⟩

end TopologyByExample.OpenProblems.Resolved.TriodCoincidence
