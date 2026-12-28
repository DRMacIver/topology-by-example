/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond

/-!
# Marked trees of injections

Choose one injection of each countable ordinal into the natural numbers. Ordered by
extension these injections form a tree. At a limit height the record positions of the
partial inverse give a ladder. The covering principle asks that for each set of
heights there be a club on which the late marks admit nearby ancestors in that set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.MarkedTree

open Set Order

/-- The countable ordinals. -/
abbrev Height := OrdinalCombinatorics.OmegaOne

/-- A family of injections. Values beyond the domain of each label play no role. -/
structure Labels where
  /-- The value at `i < e` of the injection associated to `e`. -/
  val : Height → Height → ℕ
  /-- Each label is injective on its domain. -/
  inj : ∀ e, InjOn (val e) (Iio e)

namespace Labels

variable (T : Labels)

/-- The label at height `a` is an initial segment of the one at height `e`. -/
def Prefix (a e : Height) : Prop := a ≤ e ∧ ∀ i < a, T.val a i = T.val e i

/-- The value `n` occurs at `i`, with all smaller values in the range occurring earlier. -/
def Mark (e i : Height) (n : ℕ) : Prop :=
  i < e ∧ T.val e i = n ∧ ∀ j < e, T.val e j < n → j < i

/-- For the limit heights in `A` on the club `D`, all sufficiently late marks have an
ancestor from `A` strictly between the mark and the next point of `D`. -/
def Covers (A D : Set Height) : Prop :=
  ∀ e ∈ A, IsSuccLimit e → e ∈ D → ∃ k : ℕ, ∀ n ≥ k,
    ∀ i < e, T.Mark e i n → ∃ a ∈ A, IsSuccLimit a ∧ a < e ∧ T.Prefix a e ∧ i < a ∧
      ∀ d ∈ D, i < d → a < d

end Labels

end TopologyByExample.MarkedTree

namespace TopologyByExample

/-- A marked tree with the covering property for all sets of countable ordinals. -/
def MarkedTreePrinciple : Prop :=
  ∃ T : MarkedTree.Labels, ∀ A, ∃ D, IsClub D ∧ T.Covers A D

end TopologyByExample
