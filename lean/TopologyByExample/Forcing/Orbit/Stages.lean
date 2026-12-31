/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Book
import TopologyByExample.Forcing.MixedIteration.CccOrder

/-!
# Correctness and the countable chain condition at every stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

namespace Plan

variable {p : Plan M}

theorem At.zero {h₀ : ∅ ∈ κ} (s : p.At B h₀) (G) (hG : IsGeneric (B.poset (B.index_lt h₀)) G) :
    B.rel h₀ G = p.R := by
  rcases s G hG with ⟨-, h⟩ | ⟨hn, -⟩
  exacts [h, (hn rfl).elim]

theorem At.later {hα : α ∈ κ} (s : p.At B hα) (hn : α ≠ ∅)
    (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    B.rel hα G = OrbitProduct.order (aleph1In (M.extend _ hG).carrier)
      (finSubsetsIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier)) p.e
      (p.orders (M.extend _ hG).carrier α (genericSet (B.poset (B.index_lt hα)) G)) := by
  rcases s G hG with ⟨h, -⟩ | ⟨-, h⟩
  · exact (hn h).elim
  rwa [fsDomain_eq_of_subset (show M.carrier ⊆ (M.extend _ hG).carrier from B.subset_ext _ hG)
    (B.aleph1_stage _ hG) (trans aleph2In_mem hα)] at h

private theorem At.preorder {hα : α ∈ κ} (s : p.At B hα)
    (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    StageRule.IsCountablePreorder (M.extend _ hG).carrier (B.rel hα G) := by
  have hw := B.aleph1_stage _ hG
  by_cases hn : α = ∅
  · subst α
    rw [s.zero _ hG]
    have hr := p.layout.start.order
    constructor
    · rw [hw]
      exact hr.refl
    · rw [hw]
      exact hr.top
    · rw [hw]
      exact hr.trans
    rw [hw]
    intro A hA hsub ha
    exact (hr.countable A (Book.no_new_zero hG aleph1In_mem hA hsub) hsub ha).in_larger_model
      (B.subset_ext _ hG)
  rw [s.later hn hG]
  exact factors_ccc (p.layout.codes.up (B.subset_ext _ hG) hw)

theorem At.good {hα : α ∈ κ} (s : p.At B hα) : B.Good α := by
  refine (B.good_iff hα).mpr fun G hG ↦ ?_
  have hp := s.preorder hG
  have hs : B.rel hα G ⊆ ZFSet.prod W W := B.rel_subset hα G
  rw [← B.aleph1_stage _ hG] at hs ⊢
  refine ⟨hp.refl, hp.top, fun _ _ _ hab hbc ↦ ?_, hp.countable⟩
  obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hs hab)
  exact hp.trans _ ha _ hb _ (ZFSet.pair_mem_prod.mp (hs hbc)).2 hab hbc

theorem At.first {h₀ : ∅ ∈ κ} (s : p.At B h₀) : First B p.R :=
  ⟨s.good, fun _ ↦ s.zero⟩

end Plan

end TopologyByExample.Forcing.Orbit
