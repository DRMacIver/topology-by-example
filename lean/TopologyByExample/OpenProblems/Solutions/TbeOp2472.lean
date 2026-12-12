/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Solutions.TbeOp2472.Grid
import TopologyByExample.OpenProblems.Solutions.TbeOp0920.Realization

/-!
# TBE-OP-2472: a metric simple triod whose surjective semispan exceeds its surjective span

We disprove `HoustonAndNadlerContinua.LelekSimpleTriodSurjectiveSpanEqualsSurjectiveSemiSpan`,
the question attributed to Lelek (Houston Problem Book, Problem 83, part 4) whether every metric
simple triod `T` satisfies `σ*(T) = σ₀*(T)`.

`TbeOp2472.triod_relation` gives a continuum `K` in the square of the standard triod, a union of
thirteen products of segments, whose second projection is the whole triod, whose first
projection misses the top endpoint `o`, and which is disjoint from its transpose. The metric of
`TbeOp0920.realize_relation` (shared with TBE-OP-0920) makes `K` and its transpose the pairs at
maximal distance `r`, so `K` witnesses surjective semispan at least `r`, while by
`TbeOp0920.orientation_threshold` every connected relation at distance at least some `δ < r`
misses `o` in one projection and so cannot have both projections onto.

The metric is not induced by the planar embedding of the triod; the formal statement and the
catalogue quantify over all compatible metrics. The printed problem was not read. Hoehn and
Karassev, *Equivalent metrics and the spans of graphs*, Colloq. Math. 114 (2009), Example 6.5,
give the same strict inequality.
See their Theorem 3.2 for a related way to prescribe distances on closed relations.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2472

private theorem compact_triod : IsCompact simpleTriodSet := by
  have he : simpleTriodSet = (Icc (0 : ℝ) 1 ×ˢ {0}) ∪
      (Icc (-1 : ℝ) 0 ×ˢ {0}) ∪ ({0} ×ˢ Icc (0 : ℝ) 1) := by
    ext p
    simp [simpleTriodSet, and_assoc, or_assoc]
  rw [he]
  exact ((isCompact_Icc.prod isCompact_singleton).union
    (isCompact_Icc.prod isCompact_singleton)).union (isCompact_singleton.prod isCompact_Icc)

/-- A compatible metric on a simple triod gives strictly larger surjective semispan than span
with both projections surjective. -/
theorem disproved : ¬ LelekSimpleTriodSurjectiveSpanEqualsSurjectiveSemiSpan := by
  intro H
  let : CompactSpace simpleTriodSet := isCompact_iff_compactSpace.mp compact_triod
  obtain ⟨K, o, hK, hconn, hblue, hmiss, hrev⟩ := triod_relation
  have hd (p) (hp : p ∈ K) : p.1 ≠ p.2 := by
    obtain ⟨x, y⟩ := p
    change x ≠ y
    rintro rfl
    exact hrev _ hp hp
  obtain ⟨Y, _, e, r, hr, he⟩ := TbeOp0920.realize_relation K hK hconn.nonempty hd
  let g (p : simpleTriodSet × simpleTriodSet) := dist (e p.1) (e p.2)
  have hg : Continuous g := (e.continuous.comp continuous_fst).dist
    (e.continuous.comp continuous_snd)
  obtain ⟨δ, hδ, hδr, hside⟩ := TbeOp0920.orientation_threshold K hK o hmiss hrev g hg hr
    (fun p => (he p.1 p.2).mp)
  let E := e.prodCongr e
  have hsemi : HasSurjSemiSpanGe Y r := by
    have hc := hconn.image E E.continuous.continuousOn
    refine ⟨E '' K, hc, hc.nonempty, eq_univ_of_forall (fun y => ?_), ?_⟩
    · obtain ⟨x, hx⟩ := hblue (e.symm y)
      exact ⟨E (x, e.symm y), mem_image_of_mem E hx, e.apply_symm_apply y⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact (he p.1 p.2).mpr (Or.inl hp)
  obtain ⟨Z, hc, -, hfst, hsnd, hsep⟩ := H Y ⟨e.symm⟩ r hr hsemi δ hδ hδr
  have hZ := (hc.image E.symm E.symm.continuous.continuousOn).isPreconnected
  have hdZ : ∀ p ∈ E.symm '' Z, δ ≤ g p := by
    rintro _ ⟨q, hq, rfl⟩
    simpa [g, E] using hsep q hq
  rcases hside _ hZ hdZ with h | h
  · obtain ⟨q, hq, hqo⟩ := eq_univ_iff_forall.mp hfst (e o)
    apply h _ (mem_image_of_mem E.symm hq)
    exact e.symm_apply_eq.mpr hqo
  · obtain ⟨q, hq, hqo⟩ := eq_univ_iff_forall.mp hsnd (e o)
    apply h _ (mem_image_of_mem E.symm hq)
    exact e.symm_apply_eq.mpr hqo

end TopologyByExample.OpenProblems.Solutions.TbeOp2472
