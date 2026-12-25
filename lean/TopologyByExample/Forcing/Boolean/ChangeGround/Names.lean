/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.System.Over

/-!
# Functoriality on the original set-coded names

The recursive action on names commutes with composition of ground
arrows and with a change of ground. An arrow acting identically on all
conditions fixes every valid source name. These statements are
equalities of the actual names before evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

variable {τ : ZFSet.{u}} (i : CompleteEmbedding P Q)

/-- An inclusion of sets of conditions fixes each valid source name. -/
theorem mapName_fixed (h : ∀ p ∈ P.P, apply i.fn p = p) (ht : IsName P.P τ) :
    i.mapName τ = τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    have sub {σ p : ZFSet.{u}} (he : pair σ p ∈ τ) : i.mapName σ = σ :=
      ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, he⟩)) (ht.of_pair_mem he).1 rfl
    ext z
    rw [mem_mapName]
    constructor
    · rintro ⟨σ, p, he, hp, rfl⟩
      rwa [sub he, h p hp]
    · intro hz
      obtain ⟨σ, p, rfl, hp, _⟩ := isName_iff.mp ht z hz
      exact ⟨σ, p, hz, hp, by rw [sub hz, h p hp]⟩

theorem mapName_id (ht : IsName P.P τ) : (id P).mapName τ = τ :=
  (id P).mapName_fixed (fun _ hp => id_apply hp) ht

/-- Acting on a name via two consecutive arrows is literally the action
of their composite. -/
theorem mapName_comp (j : CompleteEmbedding Q R) (τ : ZFSet.{u}) :
    (j.comp i).mapName τ = j.mapName (i.mapName τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    have sub {σ p : ZFSet.{u}} (he : pair σ p ∈ τ) :
        (j.comp i).mapName σ = j.mapName (i.mapName σ) :=
      ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, he⟩)) σ rfl
    ext z
    rw [mem_mapName, mem_mapName]
    constructor
    · rintro ⟨σ, p, he, hp, rfl⟩
      exact ⟨_, _, i.mem_mapName.mpr ⟨σ, p, he, hp, rfl⟩, i.apply_mem_P hp,
        by rw [comp_apply _ _ hp, sub he]⟩
    · rintro ⟨ρ, q, he, _, rfl⟩
      obtain ⟨σ, p, hs, hp, heq⟩ := i.mem_mapName.mp he
      obtain ⟨rfl, rfl⟩ := pair_inj.mp heq
      exact ⟨σ, p, hs, hp, by rw [comp_apply _ _ hp, sub hs]⟩

/-- The graph and the recursion over a name are unchanged on enlarging
the ground. This equality even holds on arbitrary input sets. -/
theorem over_mapName (h : M ⊆ N) (τ : ZFSet.{u}) : (i.over h).mapName τ = i.mapName τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    have sub {σ p : ZFSet.{u}} (he : pair σ p ∈ τ) : (i.over h).mapName σ = i.mapName σ :=
      ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, he⟩)) σ rfl
    ext z
    rw [mem_mapName, mem_mapName]
    constructor
    · rintro ⟨σ, p, he, hp, rfl⟩
      exact ⟨σ, p, he, hp, by rw [sub he]; rfl⟩
    · rintro ⟨σ, p, he, hp, rfl⟩
      exact ⟨σ, p, he, hp, by rw [sub he]; rfl⟩

end TopologyByExample.Forcing.CompleteEmbedding
