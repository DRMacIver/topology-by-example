/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementEmbeddings
public import TopologyByExample.Spaces.LevelRefinementSeparation
public import TopologyByExample.Spaces.LevelRefinementPiCharacter
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.PiCharacterTransfers

/-!
# An open copy with distinct principal heights

Unbounded heights on the principal points supply an infinite subset with
distinct heights. Its ordinary closure yields an open copy of a refinement
where all the principal heights are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- An injection of the natural numbers induces an open embedding of their compactification. -/
theorem map_injection (q : ℕ → ℕ) (hq : Injective q) :
    IsOpenEmbedding (fun u : Ultrafilter ℕ ↦ u.map q) := by
  let r := invFun q
  have hr : LeftInverse r q := leftInverse_invFun hq
  have hi : Injective (fun u : Ultrafilter ℕ ↦ u.map q) :=
    (show LeftInverse (fun u : Ultrafilter ℕ ↦ u.map r) _
      from StoneCechRemainder.map_leftInverse q r hr).injective
  refine ⟨((StoneCechNaturals.continuous_map_nat q).isClosedEmbedding hi).isEmbedding, ?_⟩
  have he : range (fun u : Ultrafilter ℕ ↦ u.map q) = {v | range q ∈ v} := by
    ext v
    constructor
    · rintro ⟨u, rfl⟩
      exact Ultrafilter.mem_map.mpr (univ_mem' fun n ↦ mem_range_self n)
    intro hv
    by_cases hp : v ∈ principals
    · obtain ⟨n, rfl⟩ := hp
      obtain ⟨m, rfl⟩ := (show n ∈ range q from hv)
      exact ⟨pure m, Ultrafilter.map_pure _ _⟩
    let p : StoneCechRemainder := ⟨v, hp⟩
    have hm : p ∈ StoneCechRemainder.basicSet (range q) := hv
    rw [← StoneCechRemainder.range_mapInjection q r hr] at hm
    obtain ⟨u, hu⟩ := hm
    exact ⟨u.val, congrArg Subtype.val hu⟩
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- Unbounded principal heights give an open copy with distinct principal heights. -/
theorem distinct_copy (hp : (h '' principals).Infinite) :
    ∃ k : Ultrafilter ℕ → ℕ, InjOn k principals ∧
      ∃ f : Space k → Space h, IsOpenEmbedding f := by
  let g (n : ℕ) := h (pure n)
  have hi : (range g).Infinite := by
    intro hf
    apply hp
    refine hf.subset ?_
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    exact mem_range_self n
  let a := hi.natEmbedding
  choose q hq using fun i : ℕ ↦ (a i).property
  have hg : Injective (g ∘ q) :=
    fun i j he ↦ a.injective (Subtype.ext ((hq i).symm.trans (he.trans (hq j))))
  let f (p : Ultrafilter ℕ) := p.map q
  have hf := map_injection q (Injective.of_comp hg)
  refine ⟨h ∘ f, ?_, map h f, openEmbedding hf⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
  simp only [f, comp_apply, Ultrafilter.map_pure] at he
  exact congrArg pure (hg he)

/-- If the principal heights are distinct, there are infinitely many of them. -/
theorem unbounded_of_distinct (hp : InjOn h principals) : (h '' principals).Infinite :=
  fun hf ↦ principals_infinite (Finite.of_finite_image hf hp)

/-- Countable cellularity fails as soon as principal heights are unbounded. -/
theorem unbounded_not_ccc (hp : (h '' principals).Infinite) :
    ¬∀ S : Set (Set (Space h)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨k, hk, f, hf⟩ := distinct_copy hp
  exact fun hc ↦ not_ccc hk (ccc_of_isOpenEmbedding hf hc)

/-- Extremal disconnectedness fails as soon as principal heights are unbounded. -/
theorem unbounded_not_extremallyDisconnected (hp : (h '' principals).Infinite) :
    ¬ExtremallyDisconnected (Space h) := by
  obtain ⟨k, hk, f, hf⟩ := distinct_copy hp
  exact fun _ ↦ not_extremallyDisconnected hk (ExtremallyDisconnected.of_isOpenEmbedding hf)

/-- Countable π-character fails as soon as principal heights are unbounded. -/
theorem unbounded_not_countablePiCharacter (hp : (h '' principals).Infinite) :
    ¬CountablePiCharacter (Space h) := by
  obtain ⟨k, hk, f, hf⟩ := distinct_copy hp
  exact fun hc ↦ not_countablePiCharacter hk
    (CountablePiCharacter.pull hc hf.continuous hf.isOpenMap hf.injective)

end TopologyByExample.LevelRefinement.Beta
