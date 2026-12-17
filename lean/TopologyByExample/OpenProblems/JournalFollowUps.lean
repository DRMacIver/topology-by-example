/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Follow-up Open Problems from the *Topology by Example* Journal

This module records formalizable follow-up open problems raised by articles in the
*Topology by Example* journal (`journal/`), where a resolved problem naturally leaves open a
sharper variant (such as the countable-tightness, countable-spread, countable-group, normal,
Tychonoff, or Urysohn case).

Every open problem is stated purely definitionally as a Lean 4 `Prop` with explicit standing
assumptions, no unfinished proofs, and no custom axioms.

This file was written by Gemini 4 Neon (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.JournalFollowUps

/-- Shakhmatov's countable-tightness square problem for countably compact groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L8, p. 40; follow-up to
`TBE-OP-0677` / `TBE-J-00046`; Type A (ZFC)]. If `G` is a countably compact Hausdorff
topological group of countable tightness, must `G × G` also have countable tightness? -/
def CountablyCompactCountablyTightGroupSquare : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    topTightness G ≤ Cardinal.aleph0 → topTightness (G × G) ≤ Cardinal.aleph0

/-- First-countable Tychonoff space not embeddable in any sequential Hausdorff topological group
[qagt-v41n1-p29-hrusak, Question 20(c), p. 41; follow-up to `TBE-OP-0891` / `TBE-J-00042`;
Type A (ZFC)]. Does there exist in ZFC a first-countable Tychonoff space that does not embed
into any sequential Hausdorff topological group? -/
def FirstCountableTychonoffNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧ T35Space X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- First-countable normal `T₁` space not embeddable in any sequential Hausdorff topological group
[qagt-v41n1-p29-hrusak, Question 20(c), p. 41; follow-up to `TBE-OP-0891` / `TBE-J-00042`;
Type A (ZFC)]. Does there exist in ZFC a first-countable normal `T₁` space that does not embed
into any sequential Hausdorff topological group? -/
def FirstCountableNormalNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧ NormalSpace X ∧ T1Space X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- Countable hereditary Lindelöf degree of `C_p(X) × C_p(X)` in ZFC
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.13, p. 545; follow-up to `TBE-OP-0441` /
`TBE-J-00024`; Type A (ZFC)]. If `X` is a nonempty Tychonoff space and `C_p(X)` is hereditarily
Lindelöf (`hL(C_p(X)) ≤ ℵ₀`), must `C_p(X) × C_p(X)` also be hereditarily Lindelöf? -/
def CpSquareCountableHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X →
    topHereditaryLindelof (CpSpace X) ≤ Cardinal.aleph0 →
    topHereditaryLindelof (CpSpace X × CpSpace X) ≤ Cardinal.aleph0

/-- Countable spread of `C_p(X) × C_p(X)` in ZFC
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.14, p. 545; follow-up to `TBE-OP-0442` /
`TBE-J-00024`; Type A (ZFC)]. If `X` is a nonempty Tychonoff space and `C_p(X)` has countable
spread (`s(C_p(X)) ≤ ℵ₀`), must `C_p(X) × C_p(X)` also have countable spread? -/
def CpSquareCountableSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X →
    topSpread (CpSpace X) ≤ Cardinal.aleph0 →
    topSpread (CpSpace X × CpSpace X) ≤ Cardinal.aleph0

/-- Density of a countable discrete MAP group in its Chu quasi-dual
[pearl-2007-open-problems-ii, Ch. 42, Question 3, p. 413; follow-up to `TBE-OP-0464` /
`TBE-J-00045`; Type A (ZFC)]. For every countable discrete maximally almost periodic group `G`,
is the evaluation image of `G` dense in its Chu quasi-dual `G^{xx}`? -/
def CountableDiscreteMAPEvaluationDenseInChuQuasiDual : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    DiscreteTopology G → Countable G → IsMAPGroup G →
    Dense {p : ChuQuasiDual G | ∃ g : G, ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g}

/-- Countable connected Urysohn space whose nondegenerate connected subsets form a filter
[pearl-2003-topology-proceedings-problems, New Classic Problems (Watson), Problem 10, p. 104;
follow-up to `TBE-OP-0622` / `TBE-J-00054`; Type A (ZFC)]. Does there exist in ZFC a countably
infinite connected Urysohn (`T₂.₅`) space in which the family of nondegenerate connected subsets
is closed under finite intersections and supersets? -/
def CvidCountableConnectedUrysohnFilter : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ Countable X ∧ T25Space X ∧ ConnectedSpace X ∧
    (∀ A B : Set X, IsConnected A → A.Nontrivial → IsConnected B → B.Nontrivial →
      IsConnected (A ∩ B) ∧ (A ∩ B).Nontrivial) ∧
    ∀ A B : Set X, IsConnected A → A.Nontrivial → A ⊆ B → IsConnected B

/-- Infinite normal `T₁` connected irresolvable space in ZFC
[pearl-2007-open-problems-ii, Ch. 7, Question 1, p. 52; follow-up to `TBE-OP-0075` /
`TBE-J-00032`; Type A (ZFC)]. Does there exist in ZFC an infinite normal `T₁` connected
irresolvable topological space? -/
def NormalConnectedIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ NormalSpace X ∧ T1Space X ∧ ConnectedSpace X ∧ ¬ IsResolvableSpace X

end TopologyByExample.OpenProblems.JournalFollowUps
