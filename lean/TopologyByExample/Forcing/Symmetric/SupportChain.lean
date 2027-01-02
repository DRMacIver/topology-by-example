/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.HighFinite
public import TopologyByExample.Forcing.Symmetric.Include

/-!
# Three extensions of one ground by the same generic

Finite supports, supports of size at most κ, and unrestricted names
give successively larger models. Countable choice separates the first
two and full Choice separates the last two. On the other hand, all
three have exactly the old subsets of each small ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.High

open TransitiveModel

namespace FiniteSupport

variable {M : CTM.{u}} (κ : InfiniteCardinalIn M.carrier) {G : Set ZFSet.{u}}

theorem included : (High.system κ).Includes (system κ) := by
  refine System.Includes.of_subset (S := system κ) (T := High.system κ) rfl ?_
  intro a ha
  obtain ⟨hm, hs, hf⟩ := ((SizeBound.finite M.carrier).mem_subsets (matrix κ).names_mem).mp ha
  exact (κ.bound.mem_subsets (High.matrix κ).names_mem).mpr
    ⟨hm, hs, κ.of_countable hm (isCountableIn_of_isFiniteIn hm hf)⟩

/-- A single generic supplies all three strict extensions. -/
theorem chain (hg : IsGeneric (forcing κ) G) :
    M.carrier ⊂ (model κ hg).carrier ∧
    (model κ hg).carrier ⊂ (High.model κ hg).carrier ∧
    (High.model κ hg).carrier ⊂ (M.extend (forcing κ) hg).carrier := by
  have hm : M.carrier ⊆ (model κ hg).carrier := (system κ).subset hg
  have hs : (model κ hg).carrier ⊆ (High.model κ hg).carrier := (included κ).subset G
  have hf : (High.model κ hg).carrier ⊆ (M.extend (forcing κ) hg).carrier :=
    (High.system κ).subset_generic G
  refine ⟨⟨hm, fun h ↦ not_countableChoice κ hg ?_⟩,
    ⟨hs, fun h ↦ not_countableChoice κ hg ?_⟩, ⟨hf, fun h ↦ High.no_choice κ hg ?_⟩⟩
  · rw [Set.Subset.antisymm h hm]
    exact TransitiveModel.countableChoice
  · rw [Set.Subset.antisymm hs h]
    exact (High.model κ hg).holds.countableChoice
  · rw [Set.Subset.antisymm hf h]
    exact TransitiveModel.choice

theorem powersets (hg : IsGeneric (forcing κ) G) {X : ZFSet.{u}} (hx : X ∈ M.carrier)
    (hi : HasInjectionIn M.carrier X κ.val) :
    powersetIn (model κ hg).carrier X = powersetIn M.carrier X ∧
    powersetIn (High.model κ hg).carrier X = powersetIn M.carrier X ∧
    powersetIn (M.extend (forcing κ) hg).carrier X = powersetIn M.carrier X := by
  have hk := mem_cardSuccIn_of_isOrdinal κ.mem κ.card.1
  have ht : ShortSequences M.carrier (M.extend (forcing κ) hg).carrier (side κ) :=
    (closed κ).sequences (side_mem κ) (isOrdinal_cardSuccIn κ.mem) hg
  exact ⟨(agreement κ hg).short.powersetIn_eq hk hx hi, High.powerset_eq κ hg hx hi,
    ht.powersetIn_eq hk hx hi⟩

/-- The same forcing and top condition give opposite answers about
countable choice as the permitted supports change. -/
theorem forces_split :
    (system κ).Forces (forcing κ).one
      (RealChoiceIn.statement.and CountableChoiceIn.statement.not) ∧
    (High.system κ).Forces (forcing κ).one
      (DependentChoiceIn.statement.and ChoiceIn.statement.not) ∧
    (forcing κ).Forces (forcing κ).one ChoiceIn.statement := by
  refine ⟨System.force_top M ?_, System.force_top M ?_, ForcingPoset.force_top M ?_⟩
  · exact fun _ hg ↦ ⟨(model κ hg).holds, not_countableChoice κ hg⟩
  · exact fun _ hg ↦ ⟨(High.model κ hg).holds, High.no_choice κ hg⟩
  · exact fun _ hg ↦ (M.extend (forcing κ) hg).holds

end FiniteSupport

end TopologyByExample.Forcing.Symmetric.High
