/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Outer

/-!
# Thinning neighbourhood families at isolated points of a subspace

Well-order a family of sets and retain those members with no earlier subset.
This produces a Noetherian family refining the original one. At relatively
isolated points these choices are independent of one another.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} {Y B : Set X} {F : Set (Set X)}

/-- Retain members of a family that have no earlier subset. -/
def thin (F : Set (Set X)) : Set (Set X) :=
  {A ∈ F | ∀ B ∈ F, B ⊆ A → ¬WellOrderingRel B A}

theorem exists_thin (h : B ∈ F) : ∃ A ∈ thin F, A ⊆ B := by
  obtain ⟨A, ⟨ha, hs⟩, ht⟩ := WellOrderingRel.isWellOrder.wf.has_min
    {A ∈ F | A ⊆ B} ⟨B, h, subset_rfl⟩
  exact ⟨A, ⟨ha, fun _ hv hl ↦ ht _ ⟨hv, hl.trans hs⟩⟩, hs⟩

theorem noetherian_thin (F : Set (Set X)) : Noetherian (thin F) := by
  intro S hs hn
  obtain ⟨A, ha, ht⟩ := WellOrderingRel.isWellOrder.wf.has_min S hn
  refine ⟨A, ha, fun B hb hl ↦ ?_⟩
  rcases trichotomous_of WellOrderingRel A B with h | rfl | h
  · exact ((hs hb).2 A (hs ha).1 hl h).elim
  · exact subset_rfl
  · exact (ht _ hb h).elim

variable [TopologicalSpace X]

/-- Points with a neighbourhood meeting the given subspace in only finitely many
points. In a `T₁` space these are precisely the isolated points of the subspace. -/
def isolated (Y : Set X) : Set X :=
  {x ∈ Y | ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ (U ∩ Y).Finite}

theorem isolated_outer [RegularSpace X] [T1Space X] (Y : Set X) : HasOuter (isolated Y) := by
  let F (x : X) := {A : Set X | IsRegularOpen A ∧ x ∈ A ∧ ∀ y ∈ A ∩ Y, y = x}
  let G := {A | ∃ x ∈ isolated Y, A ∈ thin (F x)}
  refine ⟨G, ⟨?_, ?_⟩, ?_⟩
  · rintro A ⟨x, _, h⟩
    exact h.1.1
  · rintro x hx U hxu hu
    obtain ⟨V, hxv, hv, ht⟩ := hx.2
    let E := (V ∩ Y) \ {x}
    have he : IsClosed E := (ht.subset sdiff_subset).isClosed
    have hm : x ∈ (U ∩ V) \ E := ⟨⟨hxu, hxv⟩, fun hn ↦ hn.2 rfl⟩
    obtain ⟨A, ha, hxa, hs⟩ := regular_inside ((hu.inter hv).sdiff he) hm
    have hf : A ∈ F x := by
      refine ⟨ha, hxa, fun y hy ↦ ?_⟩
      have hl := hs (subset_closure hy.1)
      exact by_contra fun hn ↦ hl.2 ⟨⟨hl.1.2, hy.2⟩, hn⟩
    obtain ⟨B, hb, hl⟩ := exists_thin hf
    exact ⟨B, ⟨x, hx, hb⟩, hb.1.2.1, fun _ hy ↦ (hs (subset_closure (hl hy))).1.1⟩
  · apply Noetherian.upper
    rintro A ⟨x, hx, ha⟩
    refine ⟨thin (F x), noetherian_thin _, ?_⟩
    rintro B ⟨y, _, hb⟩ hs
    have hxy : x = y := hb.1.2.2 _ ⟨hs ha.1.2.1, hx.1⟩
    exact hxy.symm ▸ hb

end TopologyByExample.NoetherianBase
