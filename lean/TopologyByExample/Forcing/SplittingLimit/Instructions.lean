/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Tests

/-!
# Countable choices in a splitting construction

A countable directed graph has states numbered by the natural numbers and starts at zero.
Each state contributes a part of a binary table. A path through the graph determines the
union of its contributions. The instructions require paths with specified outcomes
whenever suitable paths can be found for a single countable stage of the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- Indices for a list of binary tables at a given height. -/
def triples (a : ZFSet.{u}) := ZFSet.prod a (ZFSet.prod a a)

/-- Pairs of an edge relation and a table of contributions. -/
def codes (V : Set ZFSet.{u}) [TransitiveModel V] (a : ZFSet.{u}) :=
  ZFSet.prod (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega))
    (powersetIn V (ZFSet.prod ZFSet.omega (triples a)))

/-- Infinite paths starting at zero. -/
def paths (V : Set ZFSet.{u}) [TransitiveModel V] (C : ZFSet.{u}) :=
  ZFSet.sep (fun r ↦ apply r ∅ = ∅ ∧ ∀ n ∈ ZFSet.omega,
    ZFSet.pair (apply r n) (apply r (insert n n)) ∈ fst C)
    (funsIn V ZFSet.omega ZFSet.omega)

/-- The table obtained along a path. -/
def output (a C r : ZFSet.{u}) :=
  ZFSet.sep (fun u ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair (apply r n) u ∈ snd C) (triples a)

/-- An output whose first page gives distinct points missing the forbidden set. -/
def Avoids (H a R Z : ZFSet.{u}) : Prop :=
  (∀ n ∈ ZFSet.omega, row a R ∅ n ∈ apply H a ∧ row a R ∅ n ∉ Z) ∧
  ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, row a R ∅ n = row a R ∅ m → n = m

/-- The fibres of the first page accumulate on every lift of one point. -/
def Accumulates (V : Set ZFSet.{u}) [TransitiveModel V] (H a R : ZFSet.{u}) : Prop :=
  ∃ b ∈ aleph1In V, a ⊆ b ∧ ∃ s ∈ apply H b, ∀ c ∈ aleph1In V, b ⊆ c →
    ∀ U ∈ basic V c, Touches H b c s U → ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ∈ n ∧ row a R ∅ n ∈ apply H a ∧ Covers H a c (row a R ∅ n) U

/-- The sets along a subsequence eventually meet every neighbourhood over a point. -/
def Recurrent (V : Set ZFSet.{u}) [TransitiveModel V] (H f : ZFSet.{u}) : Prop :=
  ∃ b ∈ aleph1In V, (∀ n ∈ ZFSet.omega, fst (apply f n) ⊆ b) ∧ ∃ s ∈ apply H b,
    ∃ g ∈ funsIn V ZFSet.omega ZFSet.omega,
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ∈ j → apply g i ∈ apply g j) ∧
      ∀ c ∈ aleph1In V, b ⊆ c → ∀ U ∈ basic V c, Touches H b c s U →
        ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
          ∃ d ∈ lift H c (apply f (apply g n)), Hits d U

/-- The restrictions on the projections and compact exclusions used in the preliminary tests. -/
def Exclusions (V : Set ZFSet.{u}) [TransitiveModel V] (H a Z W : ZFSet.{u}) : Prop :=
  Z ∈ V ∧ Z ⊆ apply H a ∧ IsCountableIn V Z ∧ W ∈ V ∧ IsCountableIn V W ∧
    ∀ Q ∈ W, Closed V a Q ∧ IsCountableIn V Q

/-- Requirements on the completed system. -/
structure Instructions (V : Set ZFSet.{u}) [TransitiveModel V] (T H J : ZFSet.{u}) : Prop where
  /-- Tests supplied in advance. -/
  fixed : ∀ a ∈ aleph1In V, ZFSet.omega ⊆ a → Answer V H J a (apply T a)
  /-- A path attaining all tests if one can meet preliminary tests. -/
  select : ∀ a ∈ aleph1In V, ZFSet.omega ⊆ a → ∀ C ∈ codes V a,
    ∃ b ∈ aleph1In V, a ⊆ b ∧ ∃ Z W, Exclusions V H a Z W ∧
      ((∃ r ∈ paths V C, Ready V H J a b (output a C r) Z W) →
        ∃ r ∈ paths V C, Answer V H J a (output a C r))
  /-- Accumulation for outcomes avoiding arbitrary countable exclusions. -/
  avoid : ∀ a ∈ aleph1In V, ZFSet.omega ⊆ a → ∀ C ∈ codes V a,
    ∃ Z ∈ V, IsCountableIn V Z ∧
      ((∃ r ∈ paths V C, Avoids H a (output a C r) Z) →
        ∃ r ∈ paths V C, Accumulates V H a (output a C r))
  /-- Lower limits of sequences of designated perfect sets. -/
  recur : ∀ f ∈ funsIn V ZFSet.omega J, Recurrent V H f

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a C r u : ZFSet.{u}}

theorem triples_mem (ha : a ∈ V) : triples a ∈ V := prod_mem ha (prod_mem ha ha)

theorem codes_mem (ha : a ∈ V) : codes V a ∈ V :=
  prod_mem (powersetIn_mem (prod_mem omega_mem omega_mem))
    (powersetIn_mem (prod_mem omega_mem (triples_mem ha)))

theorem paths_mem (hC : C ∈ V) : paths V C ∈ V := by
  have ht := fst_mem hC
  have h0 := empty_mem V
  have hw := omega_mem (M := V)
  exact sep_mem_of_definable (by zfdef) (funsIn_mem hw hw)

theorem output_mem (ha : a ∈ V) (hC : C ∈ V) (hr : r ∈ V) : output a C r ∈ V := by
  have ht := snd_mem hC
  have hw := omega_mem (M := V)
  exact sep_mem_of_definable (by zfdef) (triples_mem ha)

theorem mem_paths : r ∈ paths V C ↔ r ∈ funsIn V ZFSet.omega ZFSet.omega ∧
    apply r ∅ = ∅ ∧ ∀ n ∈ ZFSet.omega, ZFSet.pair (apply r n) (apply r (insert n n)) ∈ fst C :=
  ZFSet.mem_sep

theorem mem_output : u ∈ output a C r ↔
    u ∈ triples a ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair (apply r n) u ∈ snd C := ZFSet.mem_sep

end TopologyByExample.Forcing.SplittingLimit
