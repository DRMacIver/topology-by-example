/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sorted.Orders
import Mathlib.Tactic.MkIffOfInductiveProp
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Witnesses for sorted orders

A single set of triples of countable ordinals records the club, the regressive sorts
and the bounds. At index zero it records bounds. Elsewhere diagonal triples mark club
membership, and triples with last coordinate below the first record sorts.

Use a relation on triples to test a finite chain. The only quantifier over the model
is universal, so a witness remains valid on passing to smaller models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Sorted

/-- A triple in the coding relation. -/
def Entry (Y v p ξ : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair v p) ξ ∈ Y

/-- Club membership. -/
def Marked (Y z u : ZFSet.{u}) : Prop := u ≠ z ∧ Entry Y u u u

/-- A sort of `p` at level `v`. -/
def SortAt (Y v p ξ : ZFSet.{u}) : Prop := ξ ∈ v ∧ Entry Y v p ξ

/-- At level `v` the condition `p` has sort `ξ`, and both the level and a bound of
the condition are below the test point `u`. -/
def Earlier (Y z ξ u v p : ZFSet.{u}) : Prop :=
  SortAt Y v p ξ ∧ v ∈ u ∧ ∃ β ∈ u, Entry Y z p β

/-- Every choice of one entry for each index of `A` gives a chain below `u`. -/
def TestsChain (O R Y z A ξ u m : ZFSet.{u}) : Prop :=
  (∀ i ∈ m, ∃ v ∈ O, ∃ p ∈ O, Entry A i v p ∧ Earlier Y z ξ u v p) ∧
  ∀ j ∈ m, ∀ i ∈ j, ∀ v ∈ O, ∀ p ∈ O, ∀ t ∈ O, ∀ r ∈ O,
    Entry A i v p → Entry A j t r → v ∈ t ∧ (∃ β ∈ t, Entry Y z p β) ∧ Meet O R p r

/-- A witness to the sorting of the relation `R` on `O`, with `w = ω` and `z = ∅`. -/
@[mk_iff]
structure SortCode (N : Set ZFSet.{u}) (w O R Y z : ZFSet.{u}) : Prop where
  unbounded : ∀ x ∈ O, ∃ u ∈ O, Marked Y z u ∧ x ∈ u
  closed : ∀ u ∈ O, u ≠ z →
    (∀ v ∈ u, ∃ t ∈ O, Marked Y z t ∧ v ∈ t ∧ t ∈ u) → Marked Y z u
  sorts : ∀ u ∈ O, Marked Y z u → ∀ p ∈ O, ∃ ξ ∈ u, SortAt Y u p ξ
  bounds : ∀ p ∈ O, ∃ β ∈ O, Entry Y z p β
  links : ∀ ξ ∈ O, ∃ m ∈ w, ∀ u ∈ O, Marked Y z u → ∀ q ∈ O, SortAt Y u q ξ →
    ∀ A ∈ N, TestsChain O R Y z A ξ u m → ∃ i ∈ m, ∃ v ∈ O, ∃ p ∈ O,
      Entry A i v p ∧ Meet O R p q

theorem SortCode.anti {N N' : Set ZFSet.{u}} {w O R Y z : ZFSet.{u}}
    (h : SortCode N' w O R Y z) (hs : N ⊆ N') : SortCode N w O R Y z :=
  ⟨h.unbounded, h.closed, h.sorts, h.bounds, fun ξ hξ ↦
    let ⟨m, hm, hl⟩ := h.links ξ hξ
    ⟨m, hm, fun u hu hc q hq he A hA ↦ hl u hu hc q hq he A (hs hA)⟩⟩

theorem pureDelta0_testsChain (o r y z a i v m : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    TestsChain (ρ o) (ρ r) (ρ y) (ρ z) (ρ a) (ρ i) (ρ v) (ρ m)) := by
  unfold TestsChain Earlier SortAt Entry Meet
  pure_delta0 [PureDelta0.tripleMem]

theorem pureFormula_sortCode (w o r y z : ℕ) : PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦
    SortCode N (ρ w) (ρ o) (ρ r) (ρ y) (ρ z)) := by
  simp only [sortCode_iff, Marked, SortAt, Entry, Meet, ne_eq]
  pure_formula [pureDelta0_testsChain, PureDelta0.tripleMem]

end TopologyByExample.Forcing.Sorted
