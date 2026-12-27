/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Small neighbourhood bases on `ω₂`

We consider systems of countable neighbourhood bases of clopen sets on `ω₂` inside a model. We
define what it means that disjoint families of basic sets have size at most `ℵ₁`, that covers by
basic sets have subcovers of size at most `ℵ₁`, and that some closed discrete set has size `ℵ₂`.
These give the two principles of this directory.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section InternalPredicates

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A countable clopen neighborhood-base system `B : (ω₂^M × ω) → 𝒫^M(ω₂^M)` inside `M`. -/
def IsFirstCountableOmegaTwoBaseIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ZFSet.prod (aleph2In M) ZFSet.omega)
    (TransitiveModel.powersetIn M (aleph2In M)) B ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega, α ∈ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega,
    apply B (ZFSet.pair α (zfSucc n)) ⊆ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n),
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ⊆ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega, ∀ β ∈ aleph2In M,
    β ∉ apply B (ZFSet.pair α n) →
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ∩ apply B (ZFSet.pair α n) = ∅) ∧
  (∀ α ∈ aleph2In M, ∀ β ∈ aleph2In M, α ≠ β →
    ∃ n ∈ ZFSet.omega, β ∉ apply B (ZFSet.pair α n))

/-- Every pairwise disjoint family of basic neighborhoods from `B` has size `≤ ℵ₁^M`. -/
def HasBasicCellularityAleph1In (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, A ⊆ ZFSet.prod (aleph2In M) ZFSet.omega →
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → apply B p ∩ apply B q = ∅) →
    HasInjectionIn M A (aleph1In M)

/-- Every basic open cover `{ B(α, f(α)) : α ∈ ω₂^M }` in `M` has a subcover of size `≤ ℵ₁^M`. -/
def HasBasicLindelofAleph1In (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ∀ f ∈ TransitiveModel.funsIn M (aleph2In M) ZFSet.omega,
    ∃ S ∈ M, S ⊆ aleph2In M ∧ HasInjectionIn M S (aleph1In M) ∧
      ∀ β ∈ aleph2In M, ∃ α ∈ S, β ∈ apply B (ZFSet.pair α (apply f α))

/-- There exists a closed discrete subset `E ⊆ ω₂^M` of size `ℵ₂^M` for `B`. -/
def HasClosedDiscreteAleph2In (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : Prop :=
  ∃ E ∈ M, E ⊆ aleph2In M ∧ HasInjectionIn M (aleph2In M) E ∧
    ∀ α ∈ aleph2In M, ∃ n ∈ ZFSet.omega, ∀ β ∈ E, β ∈ apply B (ZFSet.pair α n) → β = α

/-- `B` is a first-countable clopen base on `ω₂^M` whose disjoint families of basic sets have size
at most `ℵ₁^M` and whose basic covers have subcovers of size at most `ℵ₁^M`. -/
def IsSmallLindelofBaseIn (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : Prop :=
  IsFirstCountableOmegaTwoBaseIn M B ∧
  HasBasicCellularityAleph1In M B ∧
  HasBasicLindelofAleph1In M B

/-- The first principle: some `B ∈ M` satisfies `IsSmallLindelofBaseIn M B`. -/
def ExistsSmallLindelofBaseIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ B ∈ M, IsSmallLindelofBaseIn M B

/-- `B` is a first-countable clopen base on `ω₂^M` whose disjoint families of basic sets have size
at most `ℵ₁^M` and which has a closed discrete set of size `ℵ₂^M`. -/
def IsClosedDiscreteBaseIn (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : Prop :=
  IsFirstCountableOmegaTwoBaseIn M B ∧
  HasBasicCellularityAleph1In M B ∧
  HasClosedDiscreteAleph2In M B

/-- The second principle: some `B ∈ M` satisfies `IsClosedDiscreteBaseIn M B`. -/
def ExistsClosedDiscreteBaseIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ B ∈ M, IsClosedDiscreteBaseIn M B

end InternalPredicates

end TopologyByExample.Forcing
