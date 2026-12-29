/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Project
public import TopologyByExample.Forcing.Cardinals.CountableSubsets

/-!
# Guessing sets of terminal paths

We use a list whose entries consist of paths already terminal at the index
of the entry. Besides all countable sets, we need initial parts of sets that
follow a particular branch arbitrarily far.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

/-- The list of sets for which subsequent splittings must preserve adherence. -/
structure Guesses (V : Set ZFSet.{u}) [TransitiveModel V] (g : ZFSet.{u}) : Prop where
  mem : g ∈ V
  fn : ZFSet.IsFunc (aleph1In V) (cntSubsetsIn V (ends V)) g
  frozen : ∀ a ∈ aleph1In V, ∀ x ∈ apply g a, dom x ⊆ a
  lists : ∀ D ∈ V, D ⊆ ends V → IsCountableIn V D → ∃ a ∈ aleph1In V, apply g a = D
  follows : ∀ D ∈ V, D ⊆ ends V → ∀ p ∈ branches V,
    (∀ b ∈ aleph1In V, ∃ x ∈ D, restrict x b = restrict p b) →
    ∃ a ∈ aleph1In V, IsLimitOrdinal a ∧ apply g a ⊆ D ∧
      ∀ b ∈ a, ∃ x ∈ apply g a, restrict x b = restrict p b

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H g a b x y s D : ZFSet.{u}}

theorem Guesses.entry (h : Guesses V g) (ha : a ∈ aleph1In V) :
    apply g a ∈ V ∧ apply g a ⊆ ends V ∧ IsCountableIn V (apply g a) :=
  (mem_cntSubsetsIn ends_mem).mp (apply_mem_codomain h.fn ha)

/-- Adherence in the topology of the projection through the earlier coordinates. -/
def Near (V : Set ZFSet.{u}) [TransitiveModel V] (H a D x : ZFSet.{u}) : Prop :=
  ∀ B ∈ base V H a, x ∈ B → ∃ y ∈ D, y ∈ B

/-- At each split every previously guessed set approaching the node hits each
isolated value in every earlier neighbourhood of the node. -/
def Distributes (V : Set ZFSet.{u}) [TransitiveModel V] (g H a : ZFSet.{u}) : Prop :=
  ∀ b ∈ a, ∀ s ∈ nodes V b, ∀ c ∈ insert b b, Near V H b (apply g c) s →
    ∀ B ∈ base V H b, s ∈ B → ∀ i ∈ ZFSet.omega,
      ∃ y ∈ apply g c, y ∈ B ∧ read H b s y = i

/-- Every countable set has a projection whose closure determines the full closure. -/
def Saturated (V : Set ZFSet.{u}) [TransitiveModel V] (H : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ ends V → IsCountableIn V D →
    ∃ a ∈ aleph1In V, ∀ x ∈ paths V, Near V H a D x → (space V H).Adh D x

end TopologyByExample.Forcing.Tracked
