/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPartitions
public import TopologyByExample.Operators.TwoOpenLoops
public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.Door

/-!
# Two-point extensions of small completely Baire spaces

The test for small essential loops applies to T₁ spaces of size below
the compact partition number. The cofinite topology gives an example
where complete Baireness and finiteness of discrete subspaces persist.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Proper closed subspaces of a cofinite space are finite. -/
theorem HasCofiniteTopology.completelyBaire {X : Type*} [TopologicalSpace X]
    [HasCofiniteTopology X] [BaireSpace X] : CompletelyBaire X := by
  intro F hf
  by_cases he : F = Set.univ
  · subst F
    exact isOpen_univ.baireSpace
  obtain ⟨x, hx⟩ := not_forall.mp (mt eq_univ_iff_forall.mpr he)
  have h : F.Finite := by
    simpa only [compl_compl] using (HasCofiniteTopology.out _).mp hf.isOpen_compl ⟨x, hx⟩
  have := h.to_subtype
  exact baire_of_finite

namespace TwoOpenPoints

variable {X : Type*} [TopologicalSpace X]

/-- Isolated additions preserve and reflect complete Baireness. -/
theorem completelyBaire_iff : CompletelyBaire (TwoOpenPoints X) ↔ CompletelyBaire X := by
  refine CompletelyBaire.iff_isolated_complement isClosedEmbedding_old ?_
  rintro (x | b) h
  · exact (h (mem_range_self x)).elim
  · exact isOpen_tip b

/-- Adjoining two points preserves and reflects finiteness of discrete subspaces. -/
theorem noInfiniteDiscrete_iff :
    NoInfiniteDiscreteSubspace (TwoOpenPoints X) ↔ NoInfiniteDiscreteSubspace X := by
  refine ⟨fun _ ↦ NoInfiniteDiscreteSubspace.of_embedding isClosedEmbedding_old.isEmbedding, ?_⟩
  intro h
  constructor
  intro D hd
  have hf := h.out _ (hd.preimage isClosedEmbedding_old.continuous.continuousOn
    isClosedEmbedding_old.injective)
  refine ((hf.image old).union (finite_range tip)).subset fun x hx ↦ ?_
  cases x with
  | old x => exact .inl ⟨x, hx, rfl⟩
  | tip b => exact .inr (mem_range_self b)

open CardinalCharacteristics

universe u

/-- Closed parts of the parameter square are compact Polish spaces. -/
theorem not_semiSimple_of_lt {X : Type u} [TopologicalSpace X] [T1Space X]
    (hs : #X < lift.{u} compactPartitionNumber) (h : ¬ DiscreteTopology X) :
    ¬ LocalHomotopy.SemiSimple (TwoOpenPoints X) := by
  apply not_semiSimple_of_partitionTest _ h
  intro C hc F hf hd ho D hp hk
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc.isCompact
  have : PolishSpace C := hc.polishSpace
  exact SmallPartitions.subsingleton_of_lt hs hf hd ho hp hk

/-- If the interval cannot be partitioned into ℵ₁ closed sets, the
test applies to nondiscrete T₁ inputs of size ℵ₁. -/
theorem not_semiSimple_of_not_partition {X : Type u} [TopologicalSpace X] [T1Space X]
    (hn : ¬ IntervalAlephOnePartition) (hs : #X = aleph 1)
    (h : ¬ DiscreteTopology X) : ¬ LocalHomotopy.SemiSimple (TwoOpenPoints X) := by
  apply not_semiSimple_of_lt _ h
  rw [hs]
  have hlt := lt_of_le_of_ne (aleph_one_le_boundingNumber.trans
    (boundingNumber_le_dominatingNumber.trans dominatingNumber_le_compactPartitionNumber))
    (fun e ↦ hn (compactPartitionNumber_eq_aleph_one_iff.mp e.symm))
  simpa using lift_lt.{0, u}.mpr hlt

/-- Under Martin's axiom for σ-centred orders the test works below the continuum. -/
theorem not_semiSimple_of_ma {X : Type u} [TopologicalSpace X] [T1Space X]
    (hma : SetTheory.MartinsAxiomSigmaCentredFull) (hs : #X < 𝔠)
    (h : ¬ DiscreteTopology X) : ¬ LocalHomotopy.SemiSimple (TwoOpenPoints X) :=
  not_semiSimple_of_lt (by simpa [compactPartitionNumber_eq_continuum_of_ma hma] using hs) h

end TwoOpenPoints

end TopologyByExample
