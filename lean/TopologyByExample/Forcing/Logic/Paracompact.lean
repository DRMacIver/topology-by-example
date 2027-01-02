/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Operations
public import TopologyByExample.Forcing.Logic.Separation

/-!
# Indexed covers and the Corson family principle

Local finiteness counts indices. A refinement need only refine the old
cover pointwise. Choosing a map of index sets could require Choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

/-- The values of s are open and cover X. -/
def IndexedCover (X τ I s : M.Domain) : Prop :=
  (∀ i ∈ I, At M s i fun U => U ∈ τ) ∧ ∀ x ∈ X, ∃ i ∈ I, At M s i fun U => x ∈ U

derive_membership IndexedCover unfolding At

/-- Each point has a neighbourhood meeting only finitely many indexed members. -/
def LocallyFiniteFamily (w X τ I s : M.Domain) : Prop :=
  ∀ x ∈ X, ∃ U ∈ τ, x ∈ U ∧ ∃ D, FinitePart M w I D ∧
    ∀ i ∈ I, At M s i fun V => (∃ y ∈ V, y ∈ U) → i ∈ D

derive_membership LocallyFiniteFamily unfolding At

/-- Every member of t is included in a member of s. -/
def Refines (J t I s : M.Domain) : Prop :=
  ∀ j ∈ J, ∃ i ∈ I, At M t j fun V => At M s i fun U => V ⊆ U

derive_membership Refines unfolding At

/-- Each indexed open cover has a locally finite indexed open refinement. -/
def Paracompact (w X τ : M.Domain) : Prop :=
  ∀ I s, Subsets M I X s → IndexedCover M X τ I s →
    ∃ J t, Subsets M J X t ∧ IndexedCover M X τ J t ∧
      LocallyFiniteFamily M w X τ J t ∧ Refines M J t I s

derive_membership Paracompact

/-- The opens in σ are precisely the traces of opens in τ on Y. -/
def Subspace (τ Y σ : M.Domain) : Prop :=
  ∀ V, V ∈ σ ↔ ∃ U ∈ τ, Intersection M U Y V

derive_membership Subspace

/-- Every subspace has a topology witnessing paracompactness. -/
def HereditarilyParacompact (w X τ : M.Domain) : Prop :=
  ∀ Y, Y ⊆ X → ∃ σ, Subspace M τ Y σ ∧ Paracompact M w Y σ

derive_membership HereditarilyParacompact

/-- A separating family of closed and open pairs with point-countable open part. -/
def CorsonFamily (w X τ I f g : M.Domain) : Prop :=
  (∀ i ∈ I, At M f i fun F => At M g i fun U => Closed M X τ F ∧ U ∈ τ ∧ F ⊆ U) ∧
    (∀ x ∈ X, ∃ J, J ⊆ I ∧ M.BoundedBy J w ∧
      ∀ i ∈ I, At M g i fun U => x ∈ U → i ∈ J) ∧
    ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ i ∈ I, At M f i fun F => At M g i fun U =>
      (x ∈ F ∧ y ∉ U) ∨ (y ∈ F ∧ x ∉ U)

derive_membership CorsonFamily unfolding At

/-- There is an indexed family satisfying the Corson conditions. -/
def HasCorsonFamily (w X τ : M.Domain) : Prop :=
  ∃ I f, Subsets M I X f ∧ ∃ g, Subsets M I X g ∧ CorsonFamily M w X τ I f g

derive_membership HasCorsonFamily

/-- Completely normal compact Hausdorff spaces with Corson families are hereditarily
paracompact. -/
def Hp : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  Compact M w X τ → Hausdorff M X τ → CompletelyNormal M X τ →
    HasCorsonFamily M w X τ → HereditarilyParacompact M w X τ

derive_membership Hp unfolding ForSpaces

end TopologyByExample.Forcing.MembershipModel.Topology
