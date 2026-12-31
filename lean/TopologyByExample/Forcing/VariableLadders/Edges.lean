/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Poset
public import TopologyByExample.Forcing.Poset.Superset
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Ladders with a different threshold at each edge

A ladder at `e` gives a sequence of edges from `e` to smaller ordinals.
Edge `i` has a threshold at its lower end. For each colouring of the tips we
want a function into the natural numbers which exceeds the thresholds at
almost all edges crossing the cut on each ladder. We will also arrange that
no function works on all the edges at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

/-- A set of heights, a ladder on each height, and edge thresholds. -/
structure Edges where
  /-- Heights of the ladders. -/
  E : ZFSet.{u}
  /-- Graph of the lower endpoints indexed by height and position. -/
  L : ZFSet.{u}
  /-- Graph of the thresholds with the same indices. -/
  F : ZFSet.{u}

namespace Edges

variable (D : Edges.{u})

/-- The lower tip of edge number i at height e. -/
def tip (e i : ZFSet.{u}) : ZFSet.{u} := apply D.L (ZFSet.pair e i)

/-- The threshold of edge number i at height e. -/
def cut (e i : ZFSet.{u}) : ZFSet.{u} := apply D.F (ZFSet.pair e i)

/-- A system of increasing cofinal ladders with natural number thresholds. -/
structure Valid (V : Set ZFSet.{u}) [TransitiveModel V] : Prop extends System V D.E D.L where
  /-- Thresholds are available in the model. -/
  cuts : D.F ∈ V
  /-- Endpoints form a function on the given domain. -/
  endpoints : ZFSet.IsFunc (ZFSet.prod D.E ZFSet.omega) (aleph1In V) D.L
  /-- Thresholds form a function on the given domain. -/
  thresholds : ZFSet.IsFunc (ZFSet.prod D.E ZFSet.omega) ZFSet.omega D.F
  /-- The order of the lower tips along each ladder. -/
  increasing : ∀ e ∈ D.E, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ∈ j → D.tip e i ∈ D.tip e j

/-- A function which separates the tips on the two sides of a cut. -/
def Separates (A g : ZFSet.{u}) : Prop :=
  ∀ e ∈ D.E, ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i →
    D.cut e i ∈ apply g (D.tip e i) ∨ (e ∈ A ↔ D.tip e i ∈ A)

/-- A function which separates every tip from all the others. -/
def SeparatesAll (g : ZFSet.{u}) : Prop :=
  ∀ e ∈ D.E, ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i →
    D.cut e i ∈ apply g (D.tip e i)

variable {D} {V : Set ZFSet.{u}} [TransitiveModel V] {e i : ZFSet.{u}}

theorem Valid.tip_pair (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) :
    LadderPoset.tri e i (D.tip e i) ∈ D.L :=
  pair_apply_mem_of_isFunc h.endpoints (ZFSet.pair_mem_prod.mpr ⟨he, hi⟩)

theorem Valid.tip_lt (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) :
    D.tip e i ∈ e := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨y, hy, hm⟩ := h.total _ he n
  rwa [tip, apply_eq_of_mem (isFunction_of_isFunc h.endpoints) hm]

theorem Valid.cut_nat (h : D.Valid V) (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) :
    D.cut e i ∈ ZFSet.omega :=
  apply_mem_codomain h.thresholds (ZFSet.pair_mem_prod.mpr ⟨he, hi⟩)

theorem Valid.cofinal (h : D.Valid V) (he : e ∈ D.E) {b : ZFSet.{u}} (hb : b ∈ e) :
    ∀ᶠ n in atTop, b ∈ D.tip e (zfNat n) :=
  (h.tendsto _ he _ hb).mono fun n hn ↦ hn _ (h.tip_pair he (zfNat_mem_omega n))

end Edges

/-- Every cut, but no simultaneous separation, for a single ladder system. -/
def WitnessIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ D : Edges.{u}, D.Valid V ∧
    (∀ A ∈ V, A ⊆ aleph1In V →
      ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) ZFSet.omega g ∧ D.Separates A g) ∧
    ¬ ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) ZFSet.omega g ∧ D.SeparatesAll g

end TopologyByExample.Forcing.VariableLadders
