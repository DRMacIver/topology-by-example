/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceBasic
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite

/-!
# Trace extensions with points for nonconvergent ultrafilters

An almost disjoint family of sets of integers carries a corresponding
family of ultrafilters on the original space. Attach a further point
when the ultrafilter escapes every old point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter Topology

/-- An integer trace extension with an almost disjoint family controlling all
infinite sets of integers. -/
structure Data (X : Type) [TopologicalSpace X] where
  /-- The open base and integer traces. -/
  core : MooreTraces.Data X
  /-- The set of labels for the almost disjoint family. -/
  Index : Type
  /-- The almost disjoint sets, with finite sets allowed as placeholders. -/
  support : Index → Set ℕ
  /-- The corresponding ultrafilters. -/
  point : Index → Ultrafilter X
  /-- The sets are pairwise almost disjoint. -/
  almost : ∀ i j, i ≠ j → ∀ᶠ n in atTop, n ∈ support i → n ∉ support j
  /-- A trace agrees on each set with the corresponding ultrafilter modulo finite sets. -/
  decides : ∀ i (j : core.base), ∀ᶠ n in atTop, n ∈ support i →
    (n ∈ core.trace j ↔ j.val ∈ point i)
  /-- Every infinite set of integers meets one of the chosen sets infinitely. -/
  meets : ∀ S : Set ℕ, S.Infinite → ∃ i, (support i ∩ S).Infinite

namespace Data

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- The indices that require an extra limit point. -/
def Escapes (i : M.Index) : Prop :=
  (M.support i).Infinite ∧ ¬∃ x : X, (M.point i : Filter X) ≤ 𝓝 x

/-- The three kinds of points in the extension. -/
inductive Space (M : Data X)
  | old : X → Space M
  | added : ℕ → Space M
  | limit : Subtype M.Escapes → Space M

open Space

/-- A basic neighbourhood of an old point. -/
def patch (i : M.core.base) (k : ℕ) : Set M.Space :=
  {p | match p with
    | old x => x ∈ i.val
    | added n => n ∈ M.core.trace i ∧ k ≤ n
    | limit j => i.val ∈ M.point j.val}

/-- A basic neighbourhood of a point added for an escaping ultrafilter. -/
def tail (j : Subtype M.Escapes) (k : ℕ) : Set M.Space :=
  {p | match p with
    | old _ => False
    | added n => n ∈ M.support j.val ∧ k ≤ n
    | limit l => l = j}

end Data

end TopologyByExample.EscapingTraces
