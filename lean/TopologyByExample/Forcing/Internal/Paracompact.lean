/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Traces
public import TopologyByExample.Forcing.Internal.Separation

/-!
# Corson compacta and hereditary paracompactness

Use a point-countable family of pairs consisting of a closed set inside
an open set. For each two distinct points some pair contains one point
in its closed set and misses the other even in its open set. For compact
Hausdorff spaces this is equivalent to embedding in a Σ-product of lines.

Both the local finiteness test and the support condition count indices.
The open families need not be injectively indexed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable (M : Set ZFSet.{u}) [TransitiveZF M]

/-- A family of open sets covering the carrier, indexed by `I`. -/
def IndexedCover (X τ I s : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, apply s i ∈ τ) ∧ ∀ x ∈ X, ∃ i ∈ I, x ∈ apply s i

/-- Around every point there is an open set meeting only finitely many members. -/
def LocallyFiniteFamily (X τ I s : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∃ U ∈ τ, x ∈ U ∧ ∃ F ∈ finSubsetsIn M I,
    ∀ i ∈ I, (∃ y ∈ apply s i, y ∈ U) → i ∈ F

/-- Every indexed open cover has an internal locally finite open refinement. -/
def Paracompact (X τ : ZFSet.{u}) : Prop :=
  ∀ I ∈ M, ∀ s ∈ funsIn M I (powersetIn M X), IndexedCover X τ I s →
    ∃ J ∈ M, ∃ t ∈ funsIn M J (powersetIn M X), IndexedCover X τ J t ∧
      LocallyFiniteFamily M X τ J t ∧ ∀ j ∈ J, ∃ i ∈ I, apply t j ⊆ apply s i

/-- Paracompactness of every subspace in the model. -/
def HereditarilyParacompact (X τ : ZFSet.{u}) : Prop :=
  ∀ Y ∈ powersetIn M X, Paracompact M Y (subspaceOpens M τ Y)

/-- A point-countable separating family of closed-open pairs. -/
def CorsonFamily (X τ I F U : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, X \ apply F i ∈ τ ∧ apply U i ∈ τ ∧ apply F i ⊆ apply U i) ∧
    (∀ x ∈ X, ∃ J ∈ powersetIn M I, IsCountableIn M J ∧ ∀ i ∈ I, x ∈ apply U i → i ∈ J) ∧
    ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ i ∈ I,
      (x ∈ apply F i ∧ y ∉ apply U i) ∨ (y ∈ apply F i ∧ x ∉ apply U i)

/-- A witness for the Corson property in a compact Hausdorff space. -/
def HasCorsonFamily (X τ : ZFSet.{u}) : Prop :=
  ∃ I ∈ M, ∃ F ∈ funsIn M I (powersetIn M X), ∃ U ∈ funsIn M I (powersetIn M X),
    CorsonFamily M X τ I F U

/-- Every completely normal Corson compactum is hereditarily paracompact. -/
def Hp : Prop := ForSpaces M fun X τ ↦ Compact M X τ → Hausdorff X τ →
  CompletelyNormal M X τ → HasCorsonFamily M X τ → HereditarilyParacompact M X τ

end TopologyByExample.Forcing.Internal
