/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinCuts
public import TopologyByExample.Theorems.ArtinianMinNormal

/-!
# Choosing cut points using predecessor chains

Chains below the isolated points remove all cuts except those at closed
points. They preserve the main covering and separation properties,
including complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open ChainAttachment
open MarkedFibres.InfiniteBase (Controlled)

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [Infinite X] [PreconnectedSpace X]

namespace MinChains

/-- All the principal tests for extending the isolated points of an infinite
connected Artinian T₀ space. Only closed cut points remain. -/
theorem suppression (k : ℕ) :
    Agreement (Extension X k) X ∧ InitialChains (Extension X k) k ∧
    (HasClosedPoint (Extension X k) ↔ HasClosedPoint X) ∧
    (HasCutPoint (Extension X k) ↔ ∃ x : X, IsClosed ({x} : Set X) ∧ ¬IsPreconnected {x}ᶜ) ∧
    (UltraconnectedSpace (Extension X k) ↔ UltraconnectedSpace X) ∧
    (CompletelyNormalSpace (Extension X k) ↔ CompletelyNormalSpace X) ∧
    (NormalSpace (Extension X k) ↔ NormalSpace X) ∧
    (PseudonormalSpace (Extension X k) ↔ PseudonormalSpace X) ∧
    (CollectionwiseHausdorffSpace (Extension X k) ↔ CollectionwiseHausdorffSpace X) ∧
    (ExtremallyDisconnected (Extension X k) ↔ ExtremallyDisconnected X) ∧
    (∀ d, CoveringDimLe (Extension X k) d ↔ CoveringDimLe X d) ∧
    (DimAtMostOneSpace (Extension X k) ↔ DimAtMostOneSpace X) ∧
    ((∀ S : Set (Extension X k), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set X, IsClosed S → S.Nonempty → ¬S.Countable) ∧
    (¬HasClosedPoint X → ¬HasCutPoint (Extension X k) ∧
      Controlled (univ : Set (Extension X k))) := by
  have : Finite (Marks X) := finite_marks
  exact ⟨agreement, initial, closedPoint_iff rfl, cut_iff, ultra_iff, completelyNormal_iff rfl,
    normal_iff rfl, pseudonormal_iff rfl, collectionwise_iff rfl, extremal_iff,
    fun _ ↦ dimension_iff rfl,
    ⟨fun h ↦ ⟨(dimension_iff rfl).mp h.out⟩, fun h ↦ ⟨(dimension_iff rfl).mpr h.out⟩⟩,
    uncountableClosed_iff, fun hn ↦ ⟨fun h ↦ (cut_iff.mp h).elim
      (fun x hx ↦ hn ⟨x, hx.1⟩), controlled hn⟩⟩

end MinChains

end TopologyByExample
