/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset

/-!
# Embeddings into a common thin relation

A partial increasing map sends edges to edges and lifts all predecessors of any
point in its image. Its image has arbitrarily large points avoiding edges from
any prescribed finite set in the common relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel

/-- A partial increasing map from the relation `S` into `U`, with enough freedom to extend
finite free sets in `U`. -/
structure Embeds (V : Set ZFSet.{u}) [TransitiveModel V] (S e U : ZFSet.{u}) : Prop where
  /-- Both coordinates are countable ordinals. -/
  sub : e ⊆ ZFSet.prod (aleph1In V) (aleph1In V)
  /-- The relation is single-valued on its domain. -/
  func : IsFunction e
  /-- Strict order and edges are preserved. -/
  step : ∀ {α x β y}, ZFSet.pair α x ∈ e → ZFSet.pair β y ∈ e → α ∈ β →
    x ∈ y ∧ (ZFSet.pair α β ∈ S → ZFSet.pair x y ∈ U)
  /-- Every incoming edge at a point of the image comes from a source edge. -/
  pull : ∀ β ∈ aleph1In V, ∀ y ∈ aleph1In V, ∀ x ∈ aleph1In V,
    ZFSet.pair β y ∈ e → ZFSet.pair x y ∈ U →
      ∃ α ∈ aleph1In V, ZFSet.pair α x ∈ e ∧ ZFSet.pair α β ∈ S
  /-- Arbitrarily high graph entries avoid edges from any fixed finite set. -/
  above : ∀ t ∈ V, FinitePartIn V (aleph1In V) t → ∀ γ ∈ aleph1In V,
    ∃ β ∈ aleph1In V, ∃ y ∈ aleph1In V, ZFSet.pair β y ∈ e ∧ γ ∈ β ∧ γ ∈ y ∧
      ∀ x ∈ t, ZFSet.pair x y ∉ U

end TopologyByExample.Forcing.FreeBranches
