/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# Weak C-space questions with nonempty families at every index

In the original catalogue predicates a sequence may consist of one pair of disjoint
closed sets followed by empty families. An expanding cover for that sequence must
separate the pair by a clopen partition. These variants require a family at every
index, so all indices are available for open expansions. A family may contain the
empty set. The requirement is on the family itself.

The questions correspond to Chapter 58 of *Open Problems in Topology II*.
For the convention on closed systems see also V. V. Fedorchuk, *Weakly
infinite-dimensional spaces*, Definitions 1.11, 1.12 and 1.15.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.NonemptyClosedFamilies

open Opit2Ch57To70 TopologicalSpace

/-- The weak C condition tested on sequences of nonempty discrete closed families. -/
@[expose] public def WeakC (X : Type) [TopologicalSpace X] : Prop :=
  IsCollectionwiseNormal X ∧ T1Space X ∧
    ∀ Φ : ℕ → Set (Set X),
      (∀ n, (Φ n).Nonempty ∧ (∀ F ∈ Φ n, IsClosed F) ∧
        IsDiscreteFamily (fun F : Φ n => F.val)) → ¬ IsEssentialClosedSystems Φ

/-- The bounded condition using nonempty families of at most `m` disjoint closed sets. -/
@[expose] public def WeakMC (m : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ Φ : ℕ → Set (Set X),
      (∀ n, (Φ n).Nonempty ∧ (∀ F ∈ Φ n, IsClosed F) ∧ (Φ n).PairwiseDisjoint id ∧
        (Φ n).Finite ∧ (Φ n).ncard ≤ m) → ¬ IsEssentialClosedSystems Φ

/-- TBE-OP-1645 with a nonempty family at every index. -/
@[expose] public def compactMetric : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    WeakC X → IsCSpace X

/-- TBE-OP-2060 with a nonempty family at every index. -/
@[expose] public def paracompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], ParacompactSpace X → T2Space X →
    WeakC X → IsCSpace X

/-- TBE-OP-3350 with a nonempty family at every index. -/
@[expose] public def product : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    WeakC X → WeakC Y → WeakC (X × Y)

/-- TBE-OP-3632 with a nonempty family at every index. -/
@[expose] public def finiteDimension : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCollectionwiseNormal X → T1Space X →
    (∃ d : ℕ, CoveringDimLe d X) → WeakC X

/-- TBE-OP-4022 with a nonempty family at every index. -/
@[expose] public def bounded : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → WeakMC m X → IsMCSpace m X

/-- TBE-OP-4025 with a nonempty family at every index. -/
@[expose] public def lightMap : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, IsLightMap f → Function.Surjective f → WeakC Y → WeakC X

/-- TBE-OP-4219 with a nonempty family at every index. -/
@[expose] public def allBounds : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (∀ m : ℕ, 2 ≤ m → WeakMC m X) → ∀ m : ℕ, 2 ≤ m → IsMCSpace m X

/-- TBE-OP-4221 with a nonempty family at every index. -/
@[expose] public def boundedProduct : Prop :=
  ∀ (m : ℕ), 3 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    WeakMC m X → WeakMC m Y → WeakMC m (X × Y)

/-- TBE-OP-4460 with a nonempty family at every index. -/
@[expose] public def boundedLightMap : Prop :=
  ∀ (m : ℕ), 3 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, IsLightMap f → Function.Surjective f → WeakMC m Y → WeakMC m X

/-- The variable weak dimension tested only on systems of positive arity. -/
@[expose] public def positiveWeakDimLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  BorstOrdLe
    {σ : Set (Σ k : ℕ, Fin k → Set X) | σ.Finite ∧ σ.Nonempty ∧
      (∀ f ∈ σ, 0 < f.fst ∧ (∀ i, IsClosed (f.snd i)) ∧
        Pairwise (fun i j => Disjoint (f.snd i) (f.snd j))) ∧
      IsEssentialClosedSystems (fun f : σ => Set.range f.val.snd)} α

/-- TBE-OP-4595 with nonempty systems at every arity. -/
@[expose] public def positiveWeakDimensionGap : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Ordinal.{0}),
    CompactSpace X ∧ MetrizableSpace X ∧
    TransfiniteDimWmLe 2 α X ∧ ¬ positiveWeakDimLe α X

end TopologyByExample.OpenProblems.NonemptyClosedFamilies
