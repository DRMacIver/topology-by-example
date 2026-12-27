/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.DiscreteCoversCategory
public import TopologyByExample.Theorems.EverySubsetGDeltaCompact
public import TopologyByExample.Theorems.Subspaces.Separation
import Mathlib.Tactic.TypeStar

/-!
# Scatteredness from complete Baireness and discrete covers

The closure of a nonempty subset of a completely Baire space is Baire.
Discrete covers and Q-space hypotheses can then supply isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- It suffices to test closed subspaces for isolated points. -/
theorem scattered_of_isolated_in_closed
    (h : ∀ F : Set X, IsClosed F → Nonempty F → HasIsolatedPoint F) : ScatteredSpace X := by
  constructor
  intro S hs
  by_contra hn
  obtain ⟨x, hx⟩ := (h (closure S) isClosed_closure
    (ne_empty_iff_nonempty.mp hn).closure.to_subtype).exists_isOpen_singleton
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hx
  have hxu : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U from he.symm ▸ mem_singleton x
  obtain ⟨y, ⟨hyu, hy⟩, hne⟩ := preperfect_iff_nhds.mp hs.perfect_closure.preperfect
    x.val x.property U (hu.mem_nhds hxu)
  have hm : (⟨y, hy⟩ : closure S) ∈ Subtype.val ⁻¹' U := hyu
  rw [he] at hm
  exact hne (congrArg Subtype.val (mem_singleton_iff.mp hm))

/-- Complete Baireness in a σ-discrete T_D space implies scatteredness. -/
theorem CompletelyBaire.scattered_of_sigmaDiscrete [TDSpace X] [SigmaDiscreteSpace X]
    (h : CompletelyBaire X) : ScatteredSpace X := by
  refine scattered_of_isolated_in_closed fun F hc hn ↦ ?_
  have := h F hc
  have : TDSpace F := Subspaces.td IsEmbedding.subtypeVal
  have : SigmaDiscreteSpace F := SigmaDiscreteSpace.of_injective continuous_subtypeVal
    Subtype.val_injective
  exact ⟨SigmaDiscreteSpace.dense_isolated.nonempty⟩

/-- A completely Baire first countable Q-space is scattered. -/
theorem CompletelyBaire.scattered_of_everySubsetGDelta [FirstCountableTopology X]
    (h : CompletelyBaire X) (hq : EverySubsetGDelta X) : ScatteredSpace X :=
  hq.scattered fun S hc ↦ ⟨h S hc, CountablePiCharacter.of_first⟩

end TopologyByExample
