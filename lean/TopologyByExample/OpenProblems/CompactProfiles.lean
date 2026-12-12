/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined

/-!
# Compact Hausdorff spaces with prescribed properties

Each conjunction singles out one candidate in the compact Hausdorff study.
The digits in the name give its truth values in the study's property order.
Each proposition states existence. The consistency question asks for a model
satisfying that proposition, or a proof that no such space exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.CompactProfiles

/-- Disconnected non-ccc completely normal compacta with weight > 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0000000000000000010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has weight greater than
$\mathfrak{c}$, has uncountable tightness, has no nontrivial convergent sequence, is completely
normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0000000000000000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal compacta with weight > 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0000000000000000010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has weight greater than
$\mathfrak{c}$, has uncountable tightness, has no nontrivial convergent sequence, is completely
normal, and is connected? -/
def CompactProfile0000000000000000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal compacta with weight > 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0000000000000000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has weight
greater than $\mathfrak{c}$, has uncountable tightness, has no nontrivial convergent sequence, is
completely normal, and is zero-dimensional? -/
def CompactProfile0000000000000000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc completely normal Corson compacta with weight > 𝔠 and a nonparacompact
subspace [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0000000011111100010000000010; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has weight greater than $\mathfrak{c}$, is not
hereditarily paracompact, is completely normal, is not zero-dimensional, is not Eberlein compact,
is Corson compact, and is not connected? -/
def CompactProfile0000000011111100010000000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal Corson compacta with weight > 𝔠 and a nonparacompact
subspace [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0000000011111100010000000011; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has weight greater than $\mathfrak{c}$, is not
hereditarily paracompact, is completely normal, is not Eberlein compact, is Corson compact, and is
connected? -/
def CompactProfile0000000011111100010000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      PreconnectedSpace X

/-- Disconnected non-ccc completely normal Eberlein compacta with weight > 𝔠 and a nonparacompact
subspace [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0000000011111100010000000110; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has weight greater than $\mathfrak{c}$, is not
hereditarily paracompact, is completely normal, is not zero-dimensional, is Eberlein compact, and
is not connected? -/
def CompactProfile0000000011111100010000000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      TopologyByExample.EberleinCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal Eberlein compacta with weight > 𝔠 and a nonparacompact
subspace [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0000000011111100010000000111; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has weight greater than $\mathfrak{c}$, is not
hereditarily paracompact, is completely normal, is Eberlein compact, and is connected? -/
def CompactProfile0000000011111100010000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.EberleinCompactSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal Corson compacta with weight > 𝔠 and a
nonparacompact subspace [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0000000011111100010010000010; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has weight greater than
$\mathfrak{c}$, is not hereditarily paracompact, is completely normal, is zero-dimensional, is not
Eberlein compact, and is Corson compact? -/
def CompactProfile0000000011111100010010000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X

/-- Zero-dimensional non-ccc completely normal Eberlein compacta with weight > 𝔠 and a
nonparacompact subspace (not scattered) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0000000011111100010010000110; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has weight
greater than $\mathfrak{c}$, is not hereditarily paracompact, is completely normal, is not
scattered, is zero-dimensional, and is Eberlein compact? -/
def CompactProfile0000000011111100010010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.ScatteredSpace X) ∧
      ZeroDimensionalSpace X ∧
      TopologyByExample.EberleinCompactSpace X

/-- Zero-dimensional non-ccc completely normal Eberlein compacta with weight > 𝔠 and a
nonparacompact subspace (scattered) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0000000011111100010110000110; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has weight
greater than $\mathfrak{c}$, is not hereditarily paracompact, is completely normal, is scattered,
and is Eberlein compact? -/
def CompactProfile0000000011111100010110000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologyByExample.WeightAtMostContinuum X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.ScatteredSpace X ∧
      TopologyByExample.EberleinCompactSpace X

/-- Disconnected non-ccc completely normal compacta with size > 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001000000000000010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, has weight at most $\mathfrak{c}$, does not satisfy the countable chain condition,
has uncountable tightness, has no nontrivial convergent sequence, is completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0001000000000000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal compacta with size > 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001000000000000010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, has weight at most $\mathfrak{c}$, does not satisfy the countable chain condition,
has uncountable tightness, has no nontrivial convergent sequence, is completely normal, and is
connected? -/
def CompactProfile0001000000000000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal compacta with size > 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001000000000000010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, has weight at most $\mathfrak{c}$, does not satisfy the countable chain condition,
has uncountable tightness, has no nontrivial convergent sequence, is completely normal, and is
zero-dimensional? -/
def CompactProfile0001000000000000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc compacta with size > 𝔠 and countable tightness (weight ≤ 𝔠, sequentially
compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0001000000101100000000000000; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, has
weight at most $\mathfrak{c}$, does not satisfy the countable chain condition, has countable
tightness, is sequentially compact, is not completely normal, is not zero-dimensional, and is not
connected? -/
def CompactProfile0001000000101100000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc compacta with size > 𝔠 and countable tightness (weight ≤ 𝔠, sequentially
compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0001000000101100000000000001; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, has
weight at most $\mathfrak{c}$, does not satisfy the countable chain condition, has countable
tightness, is sequentially compact, is not completely normal, and is connected? -/
def CompactProfile0001000000101100000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc compacta with size > 𝔠 and countable tightness (weight ≤ 𝔠,
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001000000101100000010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, has weight at most $\mathfrak{c}$, does not satisfy the countable chain condition,
has countable tightness, is sequentially compact, is not completely normal, and is
zero-dimensional? -/
def CompactProfile0001000000101100000010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc completely normal compacta with size > 𝔠 and countable tightness (weight
≤ 𝔠, sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0001000000101100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, has weight at most $\mathfrak{c}$, does not satisfy the countable chain condition,
has countable tightness, is sequentially compact, is completely normal, is not zero-dimensional,
and is not connected? -/
def CompactProfile0001000000101100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal compacta with size > 𝔠 and countable tightness (weight ≤
𝔠, sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001000000101100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, has weight at most $\mathfrak{c}$, does not satisfy the countable chain condition,
has countable tightness, is sequentially compact, is completely normal, and is connected? -/
def CompactProfile0001000000101100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal compacta with size > 𝔠 and countable tightness
(weight ≤ 𝔠, sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001000000101100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, has weight at most $\mathfrak{c}$, does not satisfy the countable chain condition,
has countable tightness, is sequentially compact, is completely normal, and is zero-dimensional?
-/
def CompactProfile0001000000101100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologyByExample.WeightAtMostContinuum X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000000000010000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has uncountable tightness, has no nontrivial convergent sequence, is completely normal,
is not zero-dimensional, and is not connected? -/
def CompactProfile0001001000000000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000000000010000000001; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has uncountable tightness, has no nontrivial convergent sequence, is completely normal,
and is connected? -/
def CompactProfile0001001000000000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000000000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has uncountable tightness, has no nontrivial convergent sequence, is completely normal,
and is zero-dimensional? -/
def CompactProfile0001001000000000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size > 𝔠 and uncountable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000000100010000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has uncountable tightness, is not sequentially compact, has a nontrivial convergent
sequence, is completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0001001000000100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size > 𝔠 and uncountable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0001001000000100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, is not sequentially compact, has a nontrivial convergent sequence, is completely
normal, and is connected? -/
def CompactProfile0001001000000100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size > 𝔠 and uncountable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000000100010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has uncountable tightness, is not sequentially compact, has a nontrivial convergent
sequence, is completely normal, and is zero-dimensional? -/
def CompactProfile0001001000000100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size > 𝔠 and uncountable
tightness (sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001001000001100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, is sequentially compact, is completely normal, is not zero-dimensional, and is not
connected? -/
def CompactProfile0001001000001100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size > 𝔠 and uncountable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001001000001100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, is sequentially compact, is completely normal, and is connected? -/
def CompactProfile0001001000001100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size > 𝔠 and uncountable
tightness (sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001001000001100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, is sequentially compact, is completely normal, and is zero-dimensional? -/
def CompactProfile0001001000001100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000100000010000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has countable tightness, has no nontrivial convergent sequence, is completely normal,
is not zero-dimensional, and is not connected? -/
def CompactProfile0001001000100000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000100000010000000001; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has countable tightness, has no nontrivial convergent sequence, is completely normal,
and is connected? -/
def CompactProfile0001001000100000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001001000100000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is not separable, satisfies the countable chain
condition, has countable tightness, has no nontrivial convergent sequence, is completely normal,
and is zero-dimensional? -/
def CompactProfile0001001000100000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc compacta with size > 𝔠 and countable tightness (sequentially
compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0001001000101100000000000000; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is not
separable, satisfies the countable chain condition, has countable tightness, is sequentially
compact, is not completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0001001000101100000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc compacta with size > 𝔠 and countable tightness (sequentially
compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0001001000101100000000000001; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is not
separable, satisfies the countable chain condition, has countable tightness, is sequentially
compact, is not completely normal, and is connected? -/
def CompactProfile0001001000101100000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc compacta with size > 𝔠 and countable tightness (sequentially
compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0001001000101100000010000000; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is not
separable, satisfies the countable chain condition, has countable tightness, is sequentially
compact, is not completely normal, and is zero-dimensional? -/
def CompactProfile0001001000101100000010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size > 𝔠 and countable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001001000101100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, is sequentially compact, is completely normal, is not zero-dimensional, and is not
connected? -/
def CompactProfile0001001000101100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size > 𝔠 and countable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001001000101100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, is sequentially compact, is completely normal, and is connected? -/
def CompactProfile0001001000101100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size > 𝔠 and countable
tightness (sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001001000101100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, is sequentially compact, is completely normal, and is zero-dimensional? -/
def CompactProfile0001001000101100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size > 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001011000000000010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, has no nontrivial convergent sequence, is
completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0001011000000000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size > 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001011000000000010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, has no nontrivial convergent sequence, is
completely normal, and is connected? -/
def CompactProfile0001011000000000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0001011000000000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality greater than $\mathfrak{c}$, is separable, has uncountable tightness, has no
nontrivial convergent sequence, is completely normal, and is zero-dimensional? -/
def CompactProfile0001011000000000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size > 𝔠 and uncountable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000000100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, is not zero-dimensional, and is not
connected? -/
def CompactProfile0001011000000100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size > 𝔠 and uncountable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000000100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, and is connected? -/
def CompactProfile0001011000000100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size > 𝔠 and uncountable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0001011000000100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, and is zero-dimensional? -/
def CompactProfile0001011000000100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size > 𝔠 and uncountable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000001100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, is sequentially compact, is completely
normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0001011000001100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size > 𝔠 and uncountable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000001100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, is sequentially compact, is completely
normal, and is connected? -/
def CompactProfile0001011000001100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size > 𝔠 and uncountable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000001100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has uncountable tightness, is sequentially compact, is completely
normal, and is zero-dimensional? -/
def CompactProfile0001011000001100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size > 𝔠 and no nontrivial convergent
sequence (countable tightness, not hereditarily separable) [Topology by Example 2, Compact
Hausdorff Spaces, Open Problems and Their Mathematical Lineage, profile
0001011000100000010000000000; Type C (Consistency)]. Is it consistent with ZFC that there is a
compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is separable, has
countable tightness, has no nontrivial convergent sequence, is completely normal, is not
hereditarily separable, is not zero-dimensional, and is not connected? -/
def CompactProfile0001011000100000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size > 𝔠 and no nontrivial convergent
sequence (countable tightness, not hereditarily separable) [Topology by Example 2, Compact
Hausdorff Spaces, Open Problems and Their Mathematical Lineage, profile
0001011000100000010000000001; Type C (Consistency)]. Is it consistent with ZFC that there is a
compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is separable, has
countable tightness, has no nontrivial convergent sequence, is completely normal, is not
hereditarily separable, and is connected? -/
def CompactProfile0001011000100000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size > 𝔠 and no nontrivial
convergent sequence (countable tightness, not hereditarily separable) [Topology by Example 2,
Compact Hausdorff Spaces, Open Problems and Their Mathematical Lineage, profile
0001011000100000010010000000; Type C (Consistency)]. Is it consistent with ZFC that there is a
compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is separable, has
countable tightness, has no nontrivial convergent sequence, is completely normal, is not
hereditarily separable, and is zero-dimensional? -/
def CompactProfile0001011000100000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected separable compacta with size > 𝔠 and countable tightness (sequentially compact)
[Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical Lineage,
profile 0001011000101100000000000000; Type C (Consistency)]. Is it consistent with ZFC that there
is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is separable, has
countable tightness, is sequentially compact, is not completely normal, is not hereditarily
separable, is not zero-dimensional, and is not connected? -/
def CompactProfile0001011000101100000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable compacta with size > 𝔠 and countable tightness (sequentially compact)
[Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical Lineage,
profile 0001011000101100000000000001; Type C (Consistency)]. Is it consistent with ZFC that there
is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is separable, has
countable tightness, is sequentially compact, is not completely normal, is not hereditarily
separable, and is connected? -/
def CompactProfile0001011000101100000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional separable compacta with size > 𝔠 and countable tightness (sequentially
compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0001011000101100000010000000; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is
separable, has countable tightness, is sequentially compact, is not completely normal, is not
hereditarily separable, and is zero-dimensional? -/
def CompactProfile0001011000101100000010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected hereditarily separable compacta with size > 𝔠 and countable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000101100001000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is sequentially compact, is not completely normal, is hereditarily separable, is
not zero-dimensional, and is not connected? -/
def CompactProfile0001011000101100001000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected hereditarily separable compacta with size > 𝔠 and countable tightness (sequentially
compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0001011000101100001000000001; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality greater than $\mathfrak{c}$, is
sequentially compact, is not completely normal, is hereditarily separable, and is connected? -/
def CompactProfile0001011000101100001000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional hereditarily separable compacta with size > 𝔠 and countable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000101100001010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is sequentially compact, is not completely normal, is hereditarily separable, and
is zero-dimensional? -/
def CompactProfile0001011000101100001010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      SeqCompactSpace X ∧
      ¬(CompletelyNormalSpace X) ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size > 𝔠 and countable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000101100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has countable tightness, is sequentially compact, is completely
normal, is not hereditarily separable, is not zero-dimensional, and is not connected? -/
def CompactProfile0001011000101100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size > 𝔠 and countable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000101100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has countable tightness, is sequentially compact, is completely
normal, is not hereditarily separable, and is connected? -/
def CompactProfile0001011000101100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size > 𝔠 and countable tightness
(sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0001011000101100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is separable, has countable tightness, is sequentially compact, is completely
normal, is not hereditarily separable, and is zero-dimensional? -/
def CompactProfile0001011000101100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected hereditarily separable completely normal compacta with size > 𝔠 and countable
tightness (sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001011000101100011000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is sequentially compact, is completely normal, is hereditarily separable, is not
zero-dimensional, and is not connected? -/
def CompactProfile0001011000101100011000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected hereditarily separable completely normal compacta with size > 𝔠 and countable
tightness (sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001011000101100011000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is sequentially compact, is completely normal, is hereditarily separable, and is
connected? -/
def CompactProfile0001011000101100011000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional hereditarily separable completely normal compacta with size > 𝔠 and countable
tightness (sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0001011000101100011010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality greater than
$\mathfrak{c}$, is sequentially compact, is completely normal, is hereditarily separable, and is
zero-dimensional? -/
def CompactProfile0001011000101100011010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011000000000000010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has uncountable tightness, has no
nontrivial convergent sequence, is completely normal, is not zero-dimensional, and is not
connected? -/
def CompactProfile0011000000000000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011000000000000010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has uncountable tightness, has no
nontrivial convergent sequence, is completely normal, and is connected? -/
def CompactProfile0011000000000000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011000000000000010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has uncountable tightness, has no
nontrivial convergent sequence, is completely normal, and is zero-dimensional? -/
def CompactProfile0011000000000000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc completely normal compacta with size ≤ 𝔠 and uncountable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011000000000100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has uncountable tightness, is not
sequentially compact, has a nontrivial convergent sequence, is completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011000000000100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal compacta with size ≤ 𝔠 and uncountable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011000000000100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has uncountable tightness, is not
sequentially compact, has a nontrivial convergent sequence, is completely normal, and is
connected? -/
def CompactProfile0011000000000100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal compacta with size ≤ 𝔠 and uncountable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000000000100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has uncountable tightness, is not
sequentially compact, has a nontrivial convergent sequence, is completely normal, and is
zero-dimensional? -/
def CompactProfile0011000000000100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence (countable
tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0011000000100000000000000000; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality at most $\mathfrak{c}$, does not
satisfy the countable chain condition, has countable tightness, has no nontrivial convergent
sequence, is not completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0011000000100000000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence (countable
tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0011000000100000000000000001; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality at most $\mathfrak{c}$, does not
satisfy the countable chain condition, has countable tightness, has no nontrivial convergent
sequence, is not completely normal, and is connected? -/
def CompactProfile0011000000100000000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011000000100000000010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has countable tightness, has no
nontrivial convergent sequence, is not completely normal, and is zero-dimensional? -/
def CompactProfile0011000000100000000010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000000100000010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has countable tightness, has no
nontrivial convergent sequence, is completely normal, is not zero-dimensional, and is not
connected? -/
def CompactProfile0011000000100000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000000100000010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has countable tightness, has no
nontrivial convergent sequence, is completely normal, and is connected? -/
def CompactProfile0011000000100000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000000100000010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has countable tightness, has no
nontrivial convergent sequence, is completely normal, and is zero-dimensional? -/
def CompactProfile0011000000100000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc completely normal compacta with size ≤ 𝔠 and countable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011000000100100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has countable tightness, is not
sequentially compact, has a nontrivial convergent sequence, is completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011000000100100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal compacta with size ≤ 𝔠 and countable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011000000100100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has countable tightness, is not
sequentially compact, has a nontrivial convergent sequence, is completely normal, and is
connected? -/
def CompactProfile0011000000100100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal compacta with size ≤ 𝔠 and countable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011000000100100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, has countable tightness, is not
sequentially compact, has a nontrivial convergent sequence, is completely normal, and is
zero-dimensional? -/
def CompactProfile0011000000100100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected non-ccc completely normal Corson compacta with size ≤ 𝔠 and a nonparacompact
subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000011111100010000000010; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, is not first countable, is not
hereditarily paracompact, is completely normal, is not zero-dimensional, is not Eberlein compact,
is Corson compact, and is not connected? -/
def CompactProfile0011000011111100010000000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal Corson compacta with size ≤ 𝔠 and a nonparacompact
subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000011111100010000000011; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, is not first countable, is not
hereditarily paracompact, is completely normal, is not Eberlein compact, is Corson compact, and is
connected? -/
def CompactProfile0011000011111100010000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      PreconnectedSpace X

/-- Disconnected non-ccc completely normal Eberlein compacta with size ≤ 𝔠 and a nonparacompact
subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000011111100010000000110; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not first countable, is not hereditarily paracompact, is completely normal, is
not zero-dimensional, is Eberlein compact, and is not connected? -/
def CompactProfile0011000011111100010000000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(FirstCountableTopology X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      TopologyByExample.EberleinCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal Eberlein compacta with size ≤ 𝔠 and a nonparacompact
subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000011111100010000000111; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not first countable, is not hereditarily paracompact, is completely normal, is
Eberlein compact, and is connected? -/
def CompactProfile0011000011111100010000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(FirstCountableTopology X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.EberleinCompactSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal Corson compacta with size ≤ 𝔠 and a nonparacompact
subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000011111100010010000010; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, does not satisfy the countable chain condition, is not first countable, is not
hereditarily paracompact, is completely normal, is zero-dimensional, is not Eberlein compact, and
is Corson compact? -/
def CompactProfile0011000011111100010010000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X

/-- Zero-dimensional non-ccc completely normal Eberlein compacta with size ≤ 𝔠 and a
nonparacompact subspace (not first-countable, not scattered) [Topology by Example 2, Compact
Hausdorff Spaces, Open Problems and Their Mathematical Lineage, profile
0011000011111100010010000110; Type C (Consistency)]. Is it consistent with ZFC that there is a
compact Hausdorff space that has cardinality at most $\mathfrak{c}$, is not first countable, is
not hereditarily paracompact, is completely normal, is not scattered, is zero-dimensional, and is
Eberlein compact? -/
def CompactProfile0011000011111100010010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(FirstCountableTopology X) ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.ScatteredSpace X) ∧
      ZeroDimensionalSpace X ∧
      TopologyByExample.EberleinCompactSpace X

/-- Zero-dimensional non-ccc completely normal Eberlein compacta with size ≤ 𝔠 and a
nonparacompact subspace (scattered) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011000011111100010110000110; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not hereditarily paracompact, is completely normal, is
scattered, and is Eberlein compact? -/
def CompactProfile0011000011111100010110000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.ScatteredSpace X ∧
      TopologyByExample.EberleinCompactSpace X

/-- Disconnected non-ccc completely normal Corson compacta with size ≤ 𝔠 and a nonparacompact
subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000111111100010000000010; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that does not satisfy the countable
chain condition, is first countable, is not hereditarily paracompact, is completely normal, is not
zero-dimensional, is not Eberlein compact, is Corson compact, and is not connected? -/
def CompactProfile0011000111111100010000000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal Corson compacta with size ≤ 𝔠 and a nonparacompact
subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000111111100010000000011; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that does not satisfy the countable
chain condition, is first countable, is not hereditarily paracompact, is completely normal, is not
Eberlein compact, is Corson compact, and is connected? -/
def CompactProfile0011000111111100010000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      PreconnectedSpace X

/-- Disconnected non-ccc completely normal Eberlein compacta with size ≤ 𝔠 and a nonparacompact
subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000111111100010000000110; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that is first countable, is not
hereditarily paracompact, is completely normal, is not zero-dimensional, is Eberlein compact, and
is not connected? -/
def CompactProfile0011000111111100010000000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      TopologyByExample.EberleinCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected non-ccc completely normal Eberlein compacta with size ≤ 𝔠 and a nonparacompact
subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000111111100010000000111; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that is first countable, is not
hereditarily paracompact, is completely normal, is Eberlein compact, and is connected? -/
def CompactProfile0011000111111100010000000111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.EberleinCompactSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional non-ccc completely normal Corson compacta with size ≤ 𝔠 and a nonparacompact
subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011000111111100010010000010; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that does not satisfy the countable
chain condition, is first countable, is not hereditarily paracompact, is completely normal, is
zero-dimensional, is not Eberlein compact, and is Corson compact? -/
def CompactProfile0011000111111100010010000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.CorsonCompactSpace X

/-- Zero-dimensional non-ccc completely normal Eberlein compacta with size ≤ 𝔠 and a
nonparacompact subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011000111111100010010000110; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that is first
countable, is not hereditarily paracompact, is completely normal, is zero-dimensional, and is
Eberlein compact? -/
def CompactProfile0011000111111100010010000110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X ∧
      TopologyByExample.EberleinCompactSpace X

/-- Disconnected nonseparable ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011001000000000000000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, has no nontrivial convergent sequence, is not completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011001000000000000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011001000000000000000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, has no nontrivial convergent sequence, is not completely normal, and is connected? -/
def CompactProfile0011001000000000000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000000000010000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
uncountable tightness, has no nontrivial convergent sequence, is completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011001000000000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000000000010000000001; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
uncountable tightness, has no nontrivial convergent sequence, is completely normal, and is
connected? -/
def CompactProfile0011001000000000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000000000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
uncountable tightness, has no nontrivial convergent sequence, is completely normal, and is
zero-dimensional? -/
def CompactProfile0011001000000000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size ≤ 𝔠 and uncountable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000000100010000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
uncountable tightness, is not sequentially compact, has a nontrivial convergent sequence, is
completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0011001000000100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size ≤ 𝔠 and uncountable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011001000000100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, is not sequentially compact, has a nontrivial convergent sequence, is completely
normal, and is connected? -/
def CompactProfile0011001000000100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size ≤ 𝔠 and uncountable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000000100010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
uncountable tightness, is not sequentially compact, has a nontrivial convergent sequence, is
completely normal, and is zero-dimensional? -/
def CompactProfile0011001000000100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size ≤ 𝔠 and uncountable
tightness (sequentially compact, not radial) [Topology by Example 2, Compact Hausdorff Spaces,
Open Problems and Their Mathematical Lineage, profile 0011001000001100010000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
uncountable tightness, is not radial, is sequentially compact, is completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011001000001100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size ≤ 𝔠 and uncountable tightness
(sequentially compact, not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011001000001100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has uncountable
tightness, is not radial, is sequentially compact, is completely normal, and is connected? -/
def CompactProfile0011001000001100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size ≤ 𝔠 and uncountable
tightness (sequentially compact, not radial) [Topology by Example 2, Compact Hausdorff Spaces,
Open Problems and Their Mathematical Lineage, profile 0011001000001100010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
uncountable tightness, is not radial, is sequentially compact, is completely normal, and is
zero-dimensional? -/
def CompactProfile0011001000001100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Connected nonseparable ccc completely normal compacta with size ≤ 𝔠 and uncountable tightness
(radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0011001000011100010000000001; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that is not separable, satisfies the countable chain
condition, has uncountable tightness, is radial, is completely normal, and is connected? -/
def CompactProfile0011001000011100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      TopologyByExample.RadialSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Disconnected nonseparable ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011001000100000000000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, has no nontrivial convergent sequence, is not completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011001000100000000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011001000100000000000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, has no nontrivial convergent sequence, is not completely normal, and is connected? -/
def CompactProfile0011001000100000000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011001000100000000010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, has no nontrivial convergent sequence, is not completely normal, and is
zero-dimensional? -/
def CompactProfile0011001000100000000010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000100000010000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
countable tightness, has no nontrivial convergent sequence, is completely normal, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011001000100000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000100000010000000001; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
countable tightness, has no nontrivial convergent sequence, is completely normal, and is
connected? -/
def CompactProfile0011001000100000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000100000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
countable tightness, has no nontrivial convergent sequence, is completely normal, and is
zero-dimensional? -/
def CompactProfile0011001000100000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal compacta with size ≤ 𝔠 and countable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011001000100100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, is not sequentially compact, has a nontrivial convergent sequence, is completely
normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0011001000100100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal compacta with size ≤ 𝔠 and countable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011001000100100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not separable, satisfies the countable chain condition, has countable
tightness, is not sequentially compact, has a nontrivial convergent sequence, is completely
normal, and is connected? -/
def CompactProfile0011001000100100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal compacta with size ≤ 𝔠 and countable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001000100100010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not separable, satisfies the countable chain condition, has
countable tightness, is not sequentially compact, has a nontrivial convergent sequence, is
completely normal, and is zero-dimensional? -/
def CompactProfile0011001000100100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected nonseparable ccc completely normal Corson compacta with size ≤ 𝔠 and a
nonparacompact subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces,
Open Problems and Their Mathematical Lineage, profile 0011001011111100010000000010; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that satisfies
the countable chain condition, is not first countable, is completely normal, is not
zero-dimensional, is Corson compact, and is not connected? -/
def CompactProfile0011001011111100010000000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(FirstCountableTopology X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal Corson compacta with size ≤ 𝔠 and a
nonparacompact subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces,
Open Problems and Their Mathematical Lineage, profile 0011001011111100010000000011; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that satisfies
the countable chain condition, is not first countable, is completely normal, is Corson compact,
and is connected? -/
def CompactProfile0011001011111100010000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(FirstCountableTopology X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.CorsonCompactSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal Corson compacta with size ≤ 𝔠 and a
nonparacompact subspace (not first-countable) [Topology by Example 2, Compact Hausdorff Spaces,
Open Problems and Their Mathematical Lineage, profile 0011001011111100010010000010; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that satisfies
the countable chain condition, is not first countable, is completely normal, is zero-dimensional,
and is Corson compact? -/
def CompactProfile0011001011111100010010000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(FirstCountableTopology X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X ∧
      TopologyByExample.CorsonCompactSpace X

/-- Disconnected nonseparable ccc completely normal Corson compacta with size ≤ 𝔠 and a
nonparacompact subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001111111100010000000010; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that satisfies
the countable chain condition, is first countable, is not hereditarily paracompact, is completely
normal, is not zero-dimensional, is Corson compact, and is not connected? -/
def CompactProfile0011001111111100010000000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      TopologyByExample.CorsonCompactSpace X ∧
      ¬(PreconnectedSpace X)

/-- Connected nonseparable ccc completely normal Corson compacta with size ≤ 𝔠 and a
nonparacompact subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001111111100010000000011; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that satisfies
the countable chain condition, is first countable, is not hereditarily paracompact, is completely
normal, is Corson compact, and is connected? -/
def CompactProfile0011001111111100010000000011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.CorsonCompactSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional nonseparable ccc completely normal Corson compacta with size ≤ 𝔠 and a
nonparacompact subspace (first-countable) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011001111111100010010000010; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that satisfies
the countable chain condition, is first countable, is not hereditarily paracompact, is completely
normal, is zero-dimensional, and is Corson compact? -/
def CompactProfile0011001111111100010010000010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X ∧
      TopologyByExample.CorsonCompactSpace X

/-- Disconnected separable compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000000000000000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, has no nontrivial convergent sequence, is
not completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0011011000000000000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable compacta with size ≤ 𝔠 and no nontrivial convergent sequence (uncountable
tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0011011000000000000000000001; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality at most $\mathfrak{c}$, is separable,
has uncountable tightness, has no nontrivial convergent sequence, is not completely normal, and is
connected? -/
def CompactProfile0011011000000000000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X

/-- Disconnected separable completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011011000000000010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, has no nontrivial convergent sequence, is
completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0011011000000000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011011000000000010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, has no nontrivial convergent sequence, is
completely normal, and is connected? -/
def CompactProfile0011011000000000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (uncountable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011011000000000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is separable, has uncountable tightness, has no nontrivial
convergent sequence, is completely normal, and is zero-dimensional? -/
def CompactProfile0011011000000000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size ≤ 𝔠 and uncountable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000000100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, is not zero-dimensional, and is not
connected? -/
def CompactProfile0011011000000100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size ≤ 𝔠 and uncountable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000000100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, and is connected? -/
def CompactProfile0011011000000100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size ≤ 𝔠 and uncountable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011011000000100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, and is zero-dimensional? -/
def CompactProfile0011011000000100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size ≤ 𝔠 and uncountable tightness
(sequentially compact, not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011011000001100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, is not radial, is sequentially compact,
is completely normal, is not zero-dimensional, and is not connected? -/
def CompactProfile0011011000001100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size ≤ 𝔠 and uncountable tightness
(sequentially compact, not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011011000001100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has uncountable tightness, is not radial, is sequentially compact,
is completely normal, and is connected? -/
def CompactProfile0011011000001100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size ≤ 𝔠 and uncountable tightness
(sequentially compact, not scattered, not radial) [Topology by Example 2, Compact Hausdorff
Spaces, Open Problems and Their Mathematical Lineage, profile 0011011000001100010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is separable, has uncountable tightness, is not radial, is
sequentially compact, is completely normal, is not scattered, and is zero-dimensional? -/
def CompactProfile0011011000001100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      SeqCompactSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.ScatteredSpace X) ∧
      ZeroDimensionalSpace X

/-- Zero-dimensional separable completely normal compacta with size ≤ 𝔠 and uncountable tightness
(scattered, not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000001100010110000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that is separable, has uncountable
tightness, is not radial, is completely normal, and is scattered? -/
def CompactProfile0011011000001100010110000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.ScatteredSpace X

/-- Connected separable completely normal compacta with size ≤ 𝔠 and uncountable tightness
(radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0011011000011100010000000001; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that is separable, has uncountable tightness, is radial,
is completely normal, and is connected? -/
def CompactProfile0011011000011100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.CountablyTightSpace X) ∧
      TopologyByExample.RadialSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X

/-- Disconnected separable compacta with size ≤ 𝔠 and no nontrivial convergent sequence (countable
tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0011011000100000000000000000; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality at most $\mathfrak{c}$, is separable,
has countable tightness, has no nontrivial convergent sequence, is not completely normal, is not
hereditarily separable, is not zero-dimensional, and is not connected? -/
def CompactProfile0011011000100000000000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable compacta with size ≤ 𝔠 and no nontrivial convergent sequence (countable
tightness, not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000100000000000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has countable tightness, has no nontrivial convergent sequence, is
not completely normal, is not hereditarily separable, and is connected? -/
def CompactProfile0011011000100000000000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional separable compacta with size ≤ 𝔠 and no nontrivial convergent sequence (not
radial, countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011011000100000000010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has countable tightness, has no nontrivial convergent sequence, is
not completely normal, is not hereditarily separable, and is zero-dimensional? -/
def CompactProfile0011011000100000000010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected hereditarily separable compacta with size ≤ 𝔠 and no nontrivial convergent
sequence [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their Mathematical
Lineage, profile 0011011000100000001000000000; Type C (Consistency)]. Is it consistent with ZFC
that there is a compact Hausdorff space that has cardinality at most $\mathfrak{c}$, has no
nontrivial convergent sequence, is not completely normal, is hereditarily separable, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011011000100000001000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected hereditarily separable compacta with size ≤ 𝔠 and no nontrivial convergent sequence
(not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000100000001000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, has no nontrivial convergent sequence, is not completely normal, is hereditarily
separable, and is connected? -/
def CompactProfile0011011000100000001000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional hereditarily separable compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000100000001010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, has no nontrivial convergent sequence, is not completely normal, is hereditarily
separable, and is zero-dimensional? -/
def CompactProfile0011011000100000001010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      ¬(CompletelyNormalSpace X) ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (countable tightness) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011011000100000010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has countable tightness, has no nontrivial convergent sequence, is
completely normal, is not hereditarily separable, is not zero-dimensional, and is not connected?
-/
def CompactProfile0011011000100000010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size ≤ 𝔠 and no nontrivial convergent
sequence (countable tightness, not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011011000100000010000000001; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is separable, has countable tightness, has no nontrivial
convergent sequence, is completely normal, is not hereditarily separable, and is connected? -/
def CompactProfile0011011000100000010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (countable tightness, not radial) [Topology by Example 2, Compact Hausdorff
Spaces, Open Problems and Their Mathematical Lineage, profile 0011011000100000010010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is separable, has countable tightness, has no nontrivial
convergent sequence, is completely normal, is not hereditarily separable, and is zero-dimensional?
-/
def CompactProfile0011011000100000010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected hereditarily separable completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000100000011000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, has no nontrivial convergent sequence, is completely normal, is hereditarily
separable, is not zero-dimensional, and is not connected? -/
def CompactProfile0011011000100000011000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected hereditarily separable completely normal compacta with size ≤ 𝔠 and no nontrivial
convergent sequence (not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems
and Their Mathematical Lineage, profile 0011011000100000011000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is not sequentially compact, has no nontrivial convergent sequence, is completely
normal, is hereditarily separable, and is connected? -/
def CompactProfile0011011000100000011000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(SeqCompactSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional hereditarily separable completely normal compacta with size ≤ 𝔠 and no
nontrivial convergent sequence (not radial) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011011000100000011010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not sequentially compact, has no nontrivial convergent
sequence, is completely normal, is hereditarily separable, and is zero-dimensional? -/
def CompactProfile0011011000100000011010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(SeqCompactSpace X) ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ZeroDimensionalSpace X

/-- Disconnected separable completely normal compacta with size ≤ 𝔠 and countable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000100100010000000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has countable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, is not hereditarily separable, is not
zero-dimensional, and is not connected? -/
def CompactProfile0011011000100100010000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected separable completely normal compacta with size ≤ 𝔠 and countable tightness (not
sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and Their
Mathematical Lineage, profile 0011011000100100010000000001; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has countable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, is not hereditarily separable, and is
connected? -/
def CompactProfile0011011000100100010000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      PreconnectedSpace X

/-- Zero-dimensional separable completely normal compacta with size ≤ 𝔠 and countable tightness
(not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open Problems and
Their Mathematical Lineage, profile 0011011000100100010010000000; Type C (Consistency)]. Is it
consistent with ZFC that there is a compact Hausdorff space that has cardinality at most
$\mathfrak{c}$, is separable, has countable tightness, is not sequentially compact, has a
nontrivial convergent sequence, is completely normal, is not hereditarily separable, and is
zero-dimensional? -/
def CompactProfile0011011000100100010010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      ZeroDimensionalSpace X

/-- Disconnected hereditarily separable completely normal compacta with size ≤ 𝔠 and countable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011011000100100011000000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not sequentially compact, has a nontrivial convergent
sequence, is completely normal, is hereditarily separable, is not zero-dimensional, and is not
connected? -/
def CompactProfile0011011000100100011000000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ¬(ZeroDimensionalSpace X) ∧
      ¬(PreconnectedSpace X)

/-- Connected hereditarily separable completely normal compacta with size ≤ 𝔠 and countable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011011000100100011000000001; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not sequentially compact, has a nontrivial convergent
sequence, is completely normal, is hereditarily separable, and is connected? -/
def CompactProfile0011011000100100011000000001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      PreconnectedSpace X

/-- Zero-dimensional hereditarily separable completely normal compacta with size ≤ 𝔠 and countable
tightness (not sequentially compact) [Topology by Example 2, Compact Hausdorff Spaces, Open
Problems and Their Mathematical Lineage, profile 0011011000100100011010000000; Type C
(Consistency)]. Is it consistent with ZFC that there is a compact Hausdorff space that has
cardinality at most $\mathfrak{c}$, is not sequentially compact, has a nontrivial convergent
sequence, is completely normal, is hereditarily separable, and is zero-dimensional? -/
def CompactProfile0011011000100100011010000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧
      ¬(SeqCompactSpace X) ∧
      TopologyByExample.HasNontrivialConvergentSequence X ∧
      CompletelyNormalSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ZeroDimensionalSpace X

/-- Zero-dimensional separable completely normal compacta with size ≤ 𝔠 and countable tightness
(sequentially compact, not radial, not hereditarily separable, scattered) [Topology by Example 2,
Compact Hausdorff Spaces, Open Problems and Their Mathematical Lineage, profile
0011011000101100010110000000; Type C (Consistency)]. Is it consistent with ZFC that there is a
compact Hausdorff space that is separable, has countable tightness, is not radial, is completely
normal, is not hereditarily separable, and is scattered? -/
def CompactProfile0011011000101100010110000000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountablyTightSpace X ∧
      ¬(TopologyByExample.RadialSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      TopologyByExample.ScatteredSpace X

end TopologyByExample.OpenProblems.CompactProfiles
