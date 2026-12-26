/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Pair
public import TopologyByExample.Spaces.TodorcevicPairs.Threshold
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Submetrizable

/-!
# Weak separation and countable networks in Todorčević's pair

The principal initial sets witness weak separation on each side. The mixed diagonal
obstructs both countable spread and the Lindelöf property in the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.TodorcevicPairs

/-- A countable network records weak separation by a different member at each point. -/
theorem WeaklySeparated.countable {X : Type*} [TopologicalSpace X] [CountableNetwork X]
    (h : WeaklySeparated X) : Countable X := by
  obtain ⟨U, hU, hsep⟩ := h
  obtain ⟨N, hc, hN⟩ := CountableNetwork.out (X := X)
  choose V hv hm hs using fun x ↦ hN x (U x) (hU x).1 (hU x).2
  have : Countable N := hc
  apply Function.Injective.countable (f := fun x ↦ (⟨V x, hv x⟩ : N))
  intro x y e
  have he : V x = V y := congrArg Subtype.val e
  by_contra hne
  rcases hsep x y hne with hn | hn
  · exact hn (hs y (he ▸ hm x))
  · exact hn (hs x (he.symm ▸ hm y))

namespace Side

/-- Cardinality of the left factor. -/
theorem cardinality_left : #(Side false) = ℵ₁ := cardinality false

/-- Cardinality of the right factor. -/
theorem cardinality_right : #(Side true) = ℵ₁ := cardinality true

variable (d : Bool)

instance : Uncountable (Side d) :=
  aleph0_lt_mk_iff.mp ((cardinality d).symm ▸ aleph0_lt_aleph_one)

instance : HereditarilySeparableSpace (Side d) :=
  (Homeomorph.hereditarilySeparableSpace_iff (_root_.Homeomorph.funUnique Unit (Side d))).mp
    (hereditarilySeparable d)

instance : HereditarilyLindelofSpace (Side d) :=
  (Homeomorph.hereditarilyLindelofSpace_iff (_root_.Homeomorph.funUnique Unit (Side d))).mp
    (hereditarilyLindelof d)

instance : SubmetrizableSpace (Side d) := by
  let : TopologicalSpace OmegaOne := coarse
  have he : IsEmbedding (fun x ↦ code x) := code.injective.isEmbedding_induced
  exact ⟨coarse, @OrderRefinement.topology_le OmegaOne coarse (Lex.Rel d),
    he.metrizableSpace⟩

/-- The principal neighbourhoods distinguish any two points in at least one direction. -/
theorem weaklySeparated : WeaklySeparated (Side d) := by
  refine ⟨fun x ↦ {y | Lex.Rel d (rank y) (rank x)},
    fun x ↦ ⟨isOpen_initial x, Lex.refl _ _⟩, fun x y hxy ↦ ?_⟩
  apply or_iff_not_imp_left.mpr
  intro hxy' hyx
  apply hxy
  have h : Lex.Rel d (rank x) (rank y) := not_not.mp hxy'
  change Lex.Rel d (rank y) (rank x) at hyx
  rcases hyx with he | hyx
  · exact he.symm
  cases d
  · exact Lex.antisymm h (.inr hyx)
  · exact Lex.antisymm (.inr hyx) h

/-- Neither side of the pair has a countable network. -/
theorem not_countableNetwork : ¬ CountableNetwork (Side d) :=
  fun _ ↦ not_countable (weaklySeparated d).countable

end Side

/-- The mixed diagonal is a closed discrete set of cardinality aleph one. -/
theorem mixed_diagonal : #diagonal = ℵ₁ ∧ IsClosed diagonal ∧ IsDiscrete diagonal :=
  ⟨cardinality_diagonal, isClosed_diagonal, isDiscrete_diagonal⟩

private theorem diagonal_uncountable : ¬ diagonal.Countable := by
  intro h
  exact aleph0_lt_aleph_one.not_ge (cardinality_diagonal ▸ le_aleph0_iff_set_countable.mpr h)

/-- The mixed product contains an uncountable discrete subspace. -/
theorem not_countableSpread_prod : ¬ CountableSpread (Side false × Side true) :=
  fun h ↦ diagonal_uncountable (h.out diagonal isDiscrete_diagonal)

/-- A closed discrete subspace of a Lindelöf space would be countable. -/
theorem not_lindelof_prod : ¬ LindelofSpace (Side false × Side true) :=
  fun _ ↦ diagonal_uncountable (isClosed_diagonal.isLindelof.countable_of_isDiscrete
    isDiscrete_diagonal)

end TopologyByExample.TodorcevicPairs
