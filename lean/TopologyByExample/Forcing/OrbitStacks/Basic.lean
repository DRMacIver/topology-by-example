/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Basic
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Model.Elements

/-!
# Towers on the nodes of a tree

The tower is increasing modulo finite sets along each branch. Differences on disjoint
intervals are almost disjoint even when taken on different branches. The same conclusion
holds for intervals starting at different nodes on a single level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitStacks

open TransitiveModel OrbitTree

/-- The requirements concern just the endpoint nodes. The arguments `b` and `b'` need not
belong to the ground model. -/
structure Stacks (V : Set ZFSet.{u}) [TransitiveModel V] (N B : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc N (powersetIn V ZFSet.omega) B
  inf : ∀ {b ξ}, ξ ∈ aleph1In V → node b ξ ∈ N → IsInfiniteSubOmega (apply B (node b ξ))
  inc : ∀ {b a c}, a ∈ c → c ∈ aleph1In V → node b a ∈ N → node b c ∈ N →
    AlmostSubset (apply B (node b a)) (apply B (node b c)) ∧
    ¬ AlmostSubset (apply B (node b c)) (apply B (node b a))
  apart : ∀ {b b' a c a' c'}, a ∈ c → c ∈ aleph1In V → a' ∈ c' → c' ∈ aleph1In V →
    node b a ∈ N → node b c ∈ N → node b' a' ∈ N → node b' c' ∈ N →
    (c ⊆ a' ∨ c' ⊆ a ∨ (a = a' ∧ node b a ≠ node b' a')) →
    AlmostSubset ((apply B (node b c) \ apply B (node b a)) ∩
      (apply B (node b' c') \ apply B (node b' a'))) ∅

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N B b b' a c a' c' : ZFSet.{u}}

theorem Stacks.apart_fin (s : Stacks V N B) (hac : a ∈ c) (hc : c ∈ aleph1In V)
    (hac' : a' ∈ c') (hc' : c' ∈ aleph1In V) (ha : node b a ∈ N) (ht : node b c ∈ N)
    (ha' : node b' a' ∈ N) (ht' : node b' c' ∈ N)
    (h : c ⊆ a' ∨ c' ⊆ a ∨ (a = a' ∧ node b a ≠ node b' a')) :
    {m | m ∈ (apply B (node b c) \ apply B (node b a)) ∩
      (apply B (node b' c') \ apply B (node b' a'))}.Finite := by
  obtain ⟨k, hk, hh⟩ := s.apart hac hc hac' hc' ha ht ha' ht' h
  refine (finite_of_mem_omega (ZFSet.omega_succ hk)).subset fun m hm ↦ ?_
  have hω := (s.inf hc ht).1 (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hm).1).1
  rcases (isOrdinal_omega.mem hω).mem_trichotomous (isOrdinal_omega.mem hk) with hl | rfl | hl
  · exact ZFSet.mem_insert_of_mem _ hl
  · exact ZFSet.mem_insert _ _
  exact (ZFSet.notMem_empty _ (hh _ hm hl)).elim

end TopologyByExample.Forcing.OrbitStacks
