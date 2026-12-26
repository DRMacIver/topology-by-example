/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.OrdinalGuessCore

/-!
# Guessing every unbounded set of ordinals

This is Shelah's club-guessing argument by descending projections,
specialized to ω₁-ladders on ω₃. If each proposed system misses an
unbounded set, add that set to the list for the next projection.
Choose a point d approached by a ladder of common limits of all ω₂
sets. Eventually each entry of the original ladder at d has reached
its final projection. The thinned ladder at that stage therefore
consists of limit points of the very set it was supposed to miss.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests
open Guess

private def works (f : Big → OmegaOne → Big) (H : Set (Set Big))
    (d : Big) (s : OmegaOne → Big) : Prop :=
  Ladder d s ∧ ∀ i, ∃ k, s i = project H (f d k)

private theorem failure (hn : ¬ Nonempty (System Big OmegaOne))
    (f : Big → OmegaOne → Big) (H : Set (Set Big)) :
    ∃ A : Set Big, High A ∧
      ∀ d, (∃ s, works f H d s) → ∃ s, works f H d s ∧ ¬ ∀ i, Hit A (s i) := by
  classical
  have pick (d : Big) : ∃ s, (∃ t, works f H d t) → works f H d s := by
    by_cases hd : ∃ t, works f H d t
    · exact ⟨hd.choose, fun _ ↦ hd.choose_spec⟩
    · exact ⟨fun _ ↦ ⊥, fun h ↦ (hd h).elim⟩
  choose s hs using pick
  by_contra ha
  refine hn ⟨⟨{d | ∃ t, works f H d t}, s, fun d h ↦ (hs d h).1.1,
    fun d h ↦ (hs d h).1.2.1, fun d h ↦ (hs d h).1.2.2, ?_⟩⟩
  intro A hA
  by_contra hm
  refine ha ⟨A, hA, fun d hd ↦ ⟨s d, hs d hd, ?_⟩⟩
  intro hit
  refine hm ⟨d, hd, fun i j hij ↦ ?_⟩
  obtain ⟨a, h, hi, hj⟩ := hit j _ ((hs d hd).1.1 hij)
  exact ⟨a, h, hi, hj.le⟩

/-- Some ω₁-ladder system on ω₃ hits every unbounded set in all the
intervals of one ladder. -/
public theorem guessing : Nonempty (System Big OmegaOne) := by
  classical
  by_contra hn
  have seed (d : Big) : ∃ s, (∃ t, Ladder d t) → Ladder d s := by
    by_cases hd : ∃ t, Ladder d t
    · exact ⟨hd.choose, fun _ ↦ hd.choose_spec⟩
    · exact ⟨fun _ ↦ ⊥, fun h ↦ (hd h).elim⟩
  choose f hf using seed
  let step (j : Stage) (v : ∀ i, i < j → Set Big) :=
    (failure hn f (range fun i : Iio j ↦ v i i.property)).choose
  let A := wellFounded_lt.fix (C := fun _ : Stage ↦ Set Big) step
  let H (j : Stage) := range fun i : Iio j ↦ A i
  have hA (j) : High (A j) ∧ ∀ d, (∃ s, works f (H j) d s) →
      ∃ s, works f (H j) d s ∧ ¬ ∀ i, Hit (A j) (s i) := by
    have eq : A j = (failure hn f (H j)).choose := wellFounded_lt.fix_eq step j
    rw [eq]
    exact (failure hn f (H j)).choose_spec
  have hm : Monotone H := by
    rintro i j hij _ ⟨k, rfl⟩
    exact ⟨⟨k, k.property.trans_le hij⟩, rfl⟩
  obtain ⟨d, t, ht, hall⟩ := common A fun j ↦ (hA j).1
  obtain ⟨j, hj⟩ := stable H hm (f d)
  have hw : ∃ s, works f (H j) d s := by
    refine thin (H j) (hf d ⟨t, ht⟩) ht ?_
    rintro i _ ⟨k, rfl⟩
    exact hall i k
  obtain ⟨s, hs, miss⟩ := (hA j).2 d hw
  obtain ⟨k, hk⟩ := bound_stage (fun _ ↦ j)
  have mem : A j ∈ H k := ⟨⟨j, hk ⊥⟩, rfl⟩
  apply miss
  intro i
  obtain ⟨u, hu⟩ := hs.2 i
  rw [hu, hj k (hk ⊥).le u]
  exact project_hit (H k) _ _ mem

end TopologyByExample.OpenProblems.Resolved.OrdinalTests
