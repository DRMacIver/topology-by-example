/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceCover

/-!
# Assigning traces and ultrafilters in tandem

One recursion with countable predecessors suffices for both families.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces Function

/-- One trace coordinate and one member of the almost disjoint family.
The latter may be empty when its designated requirement was already met. -/
structure Entry (X : Type) where
  /-- The assigned trace. -/
  trace : Set ℕ
  /-- The assigned subset of the integers. -/
  support : Set ℕ
  /-- Its ultrafilter. -/
  point : Ultrafilter X

variable {X I : Type} (B : I → Set X) (S : I → Set ℕ)

/-- All requirements hold on this initial segment. -/
def Full (u : I → Entry X) (D : Set I) : Prop :=
  Aligned B (Entry.trace ∘ u) (Entry.support ∘ u) (Entry.point ∘ u) D D ∧
  Covered S (Entry.support ∘ u) D

variable {B S} {u v : I → Entry X} {D : Set I}

theorem Full.add [Nonempty X] [DecidableEq I] (h : Full B S u D) (hc : D.Countable)
    {i : I} (hi : i ∉ D) : ∃ a : Entry X, Full B S (update u i a) (insert i D) := by
  obtain ⟨a, ha⟩ := h.1.addTrace hc i
  obtain ⟨F, p, hf, hp⟩ := ha.addSet (hc.insert i) hi h.2
  refine ⟨⟨a, F, p⟩, ?_⟩
  unfold Full
  rw [comp_update, comp_update, comp_update]
  exact ⟨hf, hp⟩

theorem Full.congr (h : Full B S u D) (he : EqOn u v D) : Full B S v D := by
  have hg : EqOn (Entry.trace ∘ u) (Entry.trace ∘ v) D :=
    fun _ hi ↦ congrArg Entry.trace (he hi)
  refine ⟨⟨(h.1.represents.congr hg).models, ?_, ?_, ?_⟩, ?_⟩
  · intro T ht ht' L hl hl' x m
    obtain ⟨n, hn, hx, hf⟩ := h.1.repeats T ht ht' L hl hl' x m
    refine ⟨n, hn, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · rw [← hg (ht hi)]
      exact hx i hi
    rw [comp_apply, ← he (hl hi)]
    exact hf i hi
  · intro i hi j hj hij
    simp only [comp_apply, ← he hi, ← he hj]
    exact h.1.almost i hi j hj hij
  · intro i hi j hj
    simp only [comp_apply, ← he hi, ← he hj]
    exact h.1.decides i hi j hj
  intro i hi hs
  obtain ⟨j, hj, hh⟩ := h.2 i hi hs
  exact ⟨j, hj, by rw [comp_apply, ← he hj]; exact hh⟩

end TopologyByExample.EscapingTraces
