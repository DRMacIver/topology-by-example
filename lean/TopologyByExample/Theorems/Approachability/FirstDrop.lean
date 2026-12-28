/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Systems

/-!
# Choosing a formula and the least domain of a missing restriction

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {F : Set (Frame T)} {M N : Frame T} {D : ℕ → Query}
    {b d e : T} {p : List T}

theorem Family.first_formula (h : Family R s d F) :
    ∃ (q : Query) (D : ℕ → Query), Tests D ∧ q.parts ⊆ range D ∧
      (∀ M ∈ F, Admissible R M D) ∧
      ∃ M ∈ F, ∃ b ∈ M.carrier, ¬Trace R M b (q.eval M) := by
  let P (q : Query) := ∀ M ∈ F, Local R M (q.eval M)
  have hn : ∃ q, ¬P q := by
    obtain ⟨M, hm⟩ := h.nonempty
    have g := h.system M hm
    obtain ⟨q, hq⟩ := g.gap
    exact ⟨q, fun he ↦ hq (Local.trace (he M hm) g.sub g.base)⟩
  obtain ⟨q, hq, ht⟩ := Query.first_failure hn
  obtain ⟨D, hd⟩ := q.tests
  refine ⟨q, D, q.tests_for hd, by rw [hd]; exact subset_union_right, ?_, ?_⟩
  · intro M hm
    have g := h.system M hm
    refine ⟨g.sub, g.lower, ?_⟩
    intro j b hb A v hv
    have hj : D j ∈ range Query.relation ∪ q.parts := hd ▸ mem_range_self j
    rcases hj with ⟨i, hi⟩ | hj
    · rw [← hi]; exact g.primitive i hb v hv
    · exact ht _ hj M hm hb v hv
  · by_contra! he
    apply hq
    intro M hm b hb A v hv
    exact Trace.restrict (he M hm b hb) hv

theorem Family.first_drop [WellFoundedLT T] (h : Family R s d F) :
    ∃ (q : Query) (D : ℕ → Query), Tests D ∧ q.parts ⊆ range D ∧
      (∀ M ∈ F, Admissible R M D) ∧
      ∃ (e : T) (M : Frame T), M ∈ F ∧ e ∈ M.carrier ∧ ¬Adequate R M D q e ∧
        ∀ N ∈ F, ∀ c ∈ N.carrier, c < e → Pulls R N D c := by
  obtain ⟨q, D, hd, hq, hh, M, hm, b, hb, hn⟩ := h.first_formula
  let S := {c | ∃ N ∈ F, c ∈ N.carrier ∧ ¬Adequate R N D q c}
  have hs : S.Nonempty := ⟨b, M, hm, hb, fun he ↦ hn he.1⟩
  let e := wellFounded_lt.min S hs
  obtain ⟨N, hN, he, ht⟩ := (show e ∈ S from wellFounded_lt.min_mem S hs)
  refine ⟨q, D, hd, hq, hh, e, N, hN, he, ht, fun P hp c hc hl ↦ ?_⟩
  have ha : Adequate R P D q c := by
    by_contra h'
    exact wellFounded_lt.not_lt_min S (show c ∈ S from ⟨P, hp, hc, h'⟩) hl
  exact ha.2

end TopologyByExample.Approachability
