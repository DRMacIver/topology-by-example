/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClubDiagonal.Rows
public import TopologyByExample.Theorems.GDeltaProperties

/-!
# Continuous images of Good's ordinal Dowker space

A continuous map into a space with Gδ diagonal is constant off
a countable set in every stationary level. The values on different
levels agree because two uncountable closed sets intersect.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ClubDiagonal

open GoodManifold OrdinalCombinatorics Order

open GoodDowker

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- On a club of indices in the next stationary level, the prescribed
ladders accumulate from below on each given uncountable subset. -/
theorem level_closure (n : ℕ) :
    ClubClosure {x | S.level x = n} {x | S.level x = n + 1}
      (ofOrdinal G S.level) (ofOrdinal G S.level) := by
  intro B hb hu
  obtain ⟨C,hC,hc⟩ := G.guesses B hu
  refine ⟨C,hC,fun c h ↦ ?_⟩
  obtain ⟨hl,hh⟩ := hc c h.2
  refine mem_closure_of_hits G S ⟨c,hl⟩ n h.1 ?_ ?_
  · rintro _ ⟨x,⟨hx,_⟩,rfl⟩
    exact hb hx
  intro b hbc
  obtain ⟨i,hi,hi'⟩ := hh b hbc
  exact ⟨i,hi,_,⟨hi',(G.ladder ⟨c,hl⟩).below i⟩,rfl⟩

variable {Y : Type*} [TopologicalSpace Y]

/-- A continuous map into a space with Gδ diagonal has a cocountable
fibre, for any witnessing ladders and any stationary levels. -/
theorem constant (f : Space G S.level → Y) (hf : Continuous f)
    (hd : IsGδ (diagonal Y)) : ∃ y : Y, {x | f x ≠ y}.Countable := by
  have := t1Space_of_gdeltaPoints (gdeltaPoints_of_gdeltaDiagonal hd)
  choose y hy using fun n ↦ ((level_closure G S n).map hf).constant
    (S.stationary (n + 1)) (uncountable_of_isStationary (S.stationary n)) hd
  let B (n : ℕ) := {x | f x = y n}
  have hc (n : ℕ) : IsClosed (B n) := isClosed_singleton.preimage hf
  have hu (n : ℕ) : ¬ (B n).Countable := by
    intro h
    apply uncountable_of_isStationary (S.stationary n)
    refine ((hy n).union h).mono fun x hx ↦ ?_
    exact (eq_or_ne (f x) (y n)).elim Or.inr fun hn ↦ Or.inl ⟨hx,hn⟩
  have he (n : ℕ) : y n = y 0 := by
    obtain ⟨x,hx,hx'⟩ := closed_inter_nonempty G S (hc n) (hc 0) (hu n) (hu 0)
    exact (show f x = y n from hx).symm.trans hx'
  refine ⟨y 0,(countable_iUnion hy).mono fun x hx ↦ mem_iUnion.mpr ?_⟩
  exact ⟨S.level x,rfl,fun h ↦ hx (h.trans (he _))⟩

/-- No choice of the witnessing ladders and stationary levels can
give Good's ordinal example a Gδ diagonal. -/
theorem not_gdelta : ¬ IsGδ (diagonal (Space G S.level)) := by
  intro hd
  obtain ⟨y,hy⟩ := constant G S id continuous_id hd
  apply uncountable_of_isStationary (S.stationary 0)
  exact (hy.insert y).mono fun x _ ↦ (eq_or_ne x y).elim Or.inl Or.inr

end TopologyByExample.ClubDiagonal
