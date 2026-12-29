/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Cofinal

/-!
# A filtration by intermediate algebras

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

/-- The reals of an increasing chain of models, continuous at ordinals
of uncountable cofinality, with countably generated cuts. -/
structure Filtration (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop where
  mem : T ∈ V
  func : ZFSet.IsFunc (aleph2In V) (powersetIn V (subsets V)) T
  zero : ∀ α ∈ aleph2In V, ∅ ∈ apply T α
  compl : ∀ α ∈ aleph2In V, ∀ a ∈ apply T α, ZFSet.omega \ a ∈ apply T α
  join : ∀ α ∈ aleph2In V, ∀ a ∈ apply T α, ∀ b ∈ apply T α, a ∪ b ∈ apply T α
  small : ∀ α ∈ aleph2In V, HasInjectionIn V (apply T α) (aleph1In V)
  mono : ∀ α ∈ aleph2In V, ∀ β ∈ aleph2In V, α ∈ β → apply T α ⊆ apply T β
  cover : ∀ a ∈ subsets V, ∃ α ∈ aleph2In V, a ∈ apply T α
  cont : ∀ δ ∈ aleph2In V, IsLimitOrdinal δ →
    (¬ ∃ I ∈ V, IsCountableIn V I ∧ I ⊆ δ ∧ ∀ β ∈ δ, ∃ γ ∈ I, β ∈ γ) →
    ∀ a ∈ apply T δ, ∃ β ∈ δ, a ∈ apply T β
  cuts : ∀ α ∈ aleph2In V, Cuts V (apply T α) (subsets V)

end TopologyByExample.Forcing.TraceAut
