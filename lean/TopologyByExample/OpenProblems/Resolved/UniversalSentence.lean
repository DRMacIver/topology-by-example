/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.OpenColouring.CliqueMap
public import TopologyByExample.Forcing.CoherentTree.Truth
public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence about the branches of a tree of size ℵ₁

The sentence says that some tree on ω₁ with levels indexed by ω₁ has at least 2^ℵ₁ branches, more
than ℵ₂ of them, and that the set of branches is a union of ω₂ sets of smaller cardinality. The
relativization to a transitive model of ZFC is written out as a statement about the sets of the
model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open Forcing Forcing.TransitiveModel Forcing.FormulaMeta

/-- The set `b` lists, for each `a` in `A`, the nodes of a branch, one on each level in `w`. A node
determines its level and the branch below it, and distinct elements of `A` give distinct
branches. -/
def Tree (w A b : ZFSet.{u}) : Prop :=
  (∀ a ∈ A, ∀ β ∈ w, ∃ n ∈ w, ZFSet.pair (ZFSet.pair a β) n ∈ b ∧
    ∀ m ∈ w, ZFSet.pair (ZFSet.pair a β) m ∈ b → m = n) ∧
  (∀ a ∈ A, ∀ a' ∈ A, ∀ β ∈ w, ∀ β' ∈ w, ∀ n ∈ w, ZFSet.pair (ZFSet.pair a β) n ∈ b →
    ZFSet.pair (ZFSet.pair a' β') n ∈ b → β = β' ∧
      ∀ γ ∈ β, ∀ m ∈ w, ZFSet.pair (ZFSet.pair a γ) m ∈ b → ZFSet.pair (ZFSet.pair a' γ) m ∈ b) ∧
  ∀ a ∈ A, ∀ a' ∈ A, (∀ β ∈ w, ∀ n ∈ w, ZFSet.pair (ZFSet.pair a β) n ∈ b →
    ZFSet.pair (ZFSet.pair a' β) n ∈ b) → a = a'

/-- The statement about the sets `A`, `b` and `E` expressed by the sentence, with `w` and `v` in
the roles of ω₁ and ω₂. -/
def CoverAt (M : Set ZFSet.{u}) (w v A b E : ZFSet.{u}) : Prop :=
  Tree w A b ∧ (∃ P ∈ M, (∀ x ∈ M, x ∈ P ↔ x ⊆ w) ∧ HasInjectionIn M P A) ∧
    ¬ HasInjectionIn M A v ∧ (∀ a ∈ A, ∃ i ∈ v, ZFSet.pair i a ∈ E) ∧
    ∀ i ∈ v, ∀ S ∈ M, (∀ a ∈ S, ZFSet.pair i a ∈ E) → ¬ HasInjectionIn M A S

/-- The relativization of the tree statement to a transitive model. -/
def CoverIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M, ∃ b ∈ M, ∃ E ∈ M, CoverAt M (aleph1In M) (aleph2In M) A b E

/-- One closed sentence expresses the tree statement in every transitive model. -/
theorem exists_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ M : Set ZFSet.{u}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ CoverIn M) :=
  HasSentence.of_uniform (by
    unfold CoverIn CoverAt Tree
    uform_auto)

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
