/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Values

/-!
# Independent tests in every nonempty open set

Reserve the repetitions of the empty request. Any countable list
of these tests outside a suitable countable support can take all
possible answers inside a given nonempty graph open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

/-- Stage numbers of the repetitions of the empty request. -/
def spare : Stage ↪ Stage := by
  have := seed_infinite
  refine ⟨fun j ↦ ClopenRefinement.listing Seed ((∅,univ),j),fun _ _ h ↦ ?_⟩
  exact (Prod.mk.inj ((ClopenRefinement.listing Seed).injective h)).2

/-- Every spare test is permitted everywhere. -/
theorem spare_unrestricted (j : Stage) : construction.region (spare j) = univ := by
  have := seed_infinite
  have hs : ClopenRefinement.schedule Seed (spare j) = (∅,univ) := by
    change ((ClopenRefinement.listing Seed).symm
      (ClopenRefinement.listing Seed ((∅,univ),j))).1 = (∅,univ)
    rw [Equiv.symm_apply_apply]
  change (requestAt _ (ClopenRefinement.schedule Seed (spare j))).2 = univ
  rw [hs,requestAt]
  split <;> rfl

/-- A spare Boolean test on the graph. -/
def test (j : Stage) (x : Space) := construction.bit (spare j) (graph.base x)

/-- Each fibre of a spare test is clopen. -/
theorem clopen_test (j : Stage) (b : Bool) : IsClopen {x | test j x = b} := by
  have h : IsClopen {x | test j x = true} := by
    have hcl : @IsClopen Base inferInstance {x | construction.bit (spare j) x = true} :=
      coordinate_clopen initial construction.bit univ _ (mem_univ _)
    exact hcl.preimage graph.continuous_base
  cases b
  · simpa only [compl_ofPred,Bool.not_eq_true] using h.compl
  exact h

variable {κ : Type} [Countable κ] {P : Pattern Marker Stage}

/-- Extend a good prescription by fresh spare tests. -/
theorem extend_spare (hp : construction.Good univ P)
    (e : κ ↪ Stage) (hf : ∀ k, spare (e k) ∉ sites P) (b : κ → Bool) :
    construction.Good univ (P ∪ range (fun k ↦ (Sum.inr (spare (e k)),b k))) := by
  refine ⟨hp.countable.union (countable_range _),?_,?_,?_⟩
  · rintro q (hq | ⟨k,rfl⟩)
    · exact hp.uses q hq
    exact mem_univ (spare (e k))
  · intro i a d ha hd
    rcases ha with ha | ⟨j,hj⟩
    · rcases hd with hd | ⟨k,hk⟩
      · exact hp.consistent _ _ _ ha hd
      exact (hf k ⟨_,ha,(congrArg Prod.fst hk).symm⟩).elim
    rcases hd with hd | ⟨k,hk⟩
    · exact (hf j ⟨_,hd,(congrArg Prod.fst hj).symm⟩).elim
    have he : j = k := e.injective (spare.injective (Sum.inr.inj
      ((congrArg Prod.fst hj).trans (congrArg Prod.fst hk).symm)))
    exact (congrArg Prod.snd hj).symm.trans
      ((congrArg b he).trans (congrArg Prod.snd hk))
  intro j hj
  rcases hj with hj | ⟨k,hk⟩
  · exact hp.supported.retain subset_union_left hj
  rw [← Sum.inr.inj (show Sum.inr (α := Marker) (spare (e k)) = .inr j from
    congrArg Prod.fst hk),spare_unrestricted]
  exact subset_univ _

/-- Except for a countable support, every countable subfamily of tests
can be prescribed arbitrarily inside a given nonempty open set. -/
theorem free_outside {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ S : Set Stage, S.Countable ∧ ∀ {κ : Type} [Countable κ] (e : κ ↪ Stage),
      (∀ k, e k ∉ S) → ∀ b : κ → Bool, ∃ x ∈ U, ∀ k, test (e k) x = b k := by
  obtain ⟨x,hx⟩ := hn
  obtain ⟨H,K,hh,-,hm,hs⟩ := graph.rectangle ho hx
  obtain ⟨P,hp,-,ht⟩ := construction.neighbourhood isLowerSet_univ hh
    (show graph.base x ∈ H from hm.1)
  refine ⟨_,(sites_countable hp.countable).preimage spare.injective,?_⟩
  intro κ _ e hf b
  obtain ⟨d,hd,hcol⟩ := construction_independent.fill (graph.value x) isLowerSet_univ
    (extend_spare hp e hf b)
  let y := projection.symm d
  have hy : graph.value y = graph.value x := hcol
  exact ⟨y,hs ⟨ht (box_anti subset_union_left hd),
    show graph.value y ∈ K from hy.symm ▸ hm.2⟩,fun k ↦ hd _ (Or.inr (mem_range_self k))⟩

end TopologyByExample.ColourGraph
