/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Targets.Entry

/-!
# The variable-order promise predicate

The finite root, common level and pruning clauses use only bounded
quantification once the finite sets of nodes and the first uncountable
ordinal are given.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel TreePoset CaptureFormula CaptureIteration
open CaptureCanonical (definable)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n o p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Refinement of tuples is uniform. -/
theorem uniform_above : Uniform.{u} fun _ _ ρ ↦ Above (ρ 0) (ρ 1) :=
  .bounded (pureDelta0_above 0 1)

/-- The promise predicate with the underlying sets as parameters. -/
def PromiseTest (V : Set ZFSet.{u}) [TransitiveModel V] (B L A Z : ZFSet.{u}) :=
  Entry V B L Z ∧
    (∃ s ∈ fins V, Within A s ∧ ∀ p ∈ B, ∀ α ∈ aleph1In V, ∀ t ∈ fins V,
      Gives Z p α t → Above t s) ∧
    (∀ p ∈ B, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t → Level t α) ∧
    ∀ p ∈ B, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t →
      ∀ β ∈ aleph1In V, α ⊆ β →
      ∃ q ∈ B, ZFSet.pair q p ∈ L ∧ ∃ u ∈ fins V, Gives Z q β u ∧ Above u t

/-- The promise predicate is uniform in the pattern order and the targets. -/
theorem uniform_promise : Uniform.{u} fun V _ ρ ↦
    PromiseTest V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold PromiseTest Gives CaptureEvents.At
  refine (uniform_entry.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).and ?_
  uform [finiteTerm, uniform_within, uniform_above, uniform_level]

/-- The test recognizes precisely the promises. -/
theorem promiseTest_iff (hz : Z ∈ V) : PromiseTest V P.P P.le A Z ↔ Promise P A Z :=
  ⟨fun ⟨he, hr, hl, hp⟩ ↦ ⟨(entry_iff hz).mp he, hr, hl, hp⟩,
    fun h ↦ ⟨(entry_iff hz).mpr h.toCode, h.roots, h.level, h.prune⟩⟩

end TopologyByExample.Forcing.CaptureMarks
