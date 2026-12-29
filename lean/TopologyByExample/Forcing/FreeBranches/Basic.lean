/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset

/-!
# Simultaneously adding free sets

An order adds a cofinal free set for every thin relation in the ground model.
Cofinality is tested using the ground model's countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

/-- The generic extension contains a cofinal free set for each thin ground relation. -/
@[expose] def AddsFree (N : CTM.{u}) (P : ForcingPoset N.carrier) : Prop :=
  ∀ S ∈ N.carrier, FreePoset.Thin N.carrier S → ∀ G, ∀ hg : IsGeneric P G,
    ∃ A ∈ (N.extend _ hg).carrier, A ⊆ aleph1In N.carrier ∧ IsCofinalAleph1In N.carrier A ∧
      ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S

end TopologyByExample.Forcing.FreeBranches
