/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Ideals
public import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The principle for directed ideals on `ω₁`

`IdealPrincipleIn V` says that in the transitive model `V` each ideal of countable subsets of `ω₁`
which contains the finite sets, is directed modulo finite sets for countable subfamilies and has an
infinite member inside each uncountable set, admits an uncountable set all of whose countable
subsets belong to the ideal. It is one half of a dichotomy of Abraham and Todorčević, restricted to
ideals on `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel

/-- Each directed ideal on `ω₁` with an infinite member inside each uncountable set admits an
uncountable set all of whose countable subsets are members. -/
@[expose] def IdealPrincipleIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ I, IsDirectedIdeal V (aleph1In V) I →
    (∀ S ∈ V, S ⊆ aleph1In V → IsCofinalAleph1In V S → ∃ x ∈ I, x ⊆ S ∧ {a | a ∈ x}.Infinite) →
      ∃ X ∈ V, X ⊆ aleph1In V ∧ IsCofinalAleph1In V X ∧
        ∀ x ∈ V, x ⊆ X → IsCountableIn V x → x ∈ I

end TopologyByExample.Forcing.RandomTrees
