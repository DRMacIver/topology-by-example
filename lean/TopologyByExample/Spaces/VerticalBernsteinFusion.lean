/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinLimit

/-!
# Simultaneous realization

The scale constraint and all earlier matches are closed conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {m : Mode} {A : Set (V × V)} {T : Table}

theorem fits_closed (T : Table) : IsClosed {g | Fits g T} := by
  unfold Fits
  simp only [Set.ofPred_forall]
  exact isClosed_iInter fun p ↦ isClosed_iInter fun _ ↦ isClosed_eq
    (Motion.continuous_apply continuous_id continuous_const) continuous_const

theorem realize_tasks {g : Motion} (hg : g ∈ m.permits) (ht : Fits g T) (hl : Legal A T)
    {S : Set (Set Motion)} (hc : S.Countable) (he : ∀ E ∈ S, Task m A E) :
    ∃ f ∈ m.permits, Fits f T ∧ ∀ E ∈ S, f ∈ E := by
  obtain ⟨E, hE⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have htask (n) : Task m A (E n) := by
    have hn : E n ∈ insert univ S := hE.symm ▸ mem_range_self n
    rcases hn with h | h
    · rw [h]
      exact task_univ _ _
    · exact he _ h
  let s₀ : Stage m A := ⟨T, g, univ, ⟨hg, ht, isOpen_univ, trivial⟩, hl⟩
  obtain ⟨s, f, h₀, hm, hs, hf⟩ := task_limit s₀ E htask
  have hh (n) : Fits f (s n).T := by
    apply (fits_closed (s n).T).mem_of_tendsto hf
    exact (eventually_ge_atTop n).mono fun k hk p hp ↦ (s k).room.fits p ((hm n k hk).1 hp)
  have hp := m.closed.mem_of_tendsto hf (Eventually.of_forall fun n ↦ (s n).room.ok)
  refine ⟨f, hp, fun p h ↦ hh 0 p (h₀.1 h), ?_⟩
  intro U hu
  obtain ⟨n, rfl⟩ : U ∈ range E := hE ▸ mem_insert_of_mem _ hu
  apply hs n _ _ (hh n)
  exact isClosed_closure.mem_of_tendsto hf
    ((eventually_ge_atTop n).mono fun k hk ↦ subset_closure ((hm n k hk).2 (s k).room.mem))

end TopologyByExample.VerticalBernstein
