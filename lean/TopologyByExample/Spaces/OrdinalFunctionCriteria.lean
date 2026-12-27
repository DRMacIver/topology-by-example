/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionProfiles
public import TopologyByExample.Spaces.OrdinalFunctionSize

/-!
# Cardinal functions and separation thresholds

A closed discrete family with large closures simultaneously obstructs
three properties. This gives the same threshold for all three on
ordinal function groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Cardinals

theorem closed_family_obstruction {A X : Type} [TopologicalSpace X] [Uncountable A]
    (F : ClosureFamily A X) :
    ¬ NormalSpace X ∧ ¬ CountablyParacompactSpace X ∧ ¬ RealcompactSpace X :=
  ⟨F.not_normal, F.not_countablyParacompact, F.not_realcompact⟩

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [Zero G] [MetrizableSpace G]

theorem initial_family (y : G) (hy : y ≠ 0) :
    Function.Injective (initial (α := α) y) ∧
      ∀ S : Set (Index α), IsClosed (initial y '' S) :=
  ⟨initial_injective hy, initial_closed hy⟩

theorem first_closure (h : 0 < α) (y : G) (hy : y ≠ 0) :
    Uncountable (first α) ∧
      ∀ U : Set (Space α G), IsOpen U → ¬ {i : first α | initial y i.val ∈ U}.Countable →
        {i : first α | initial y i.val ∉ closure U}.Countable :=
  ⟨first_uncountable h, (test α hy).large⟩

variable [SeparableSpace G] [Nontrivial G]

theorem invariants :
    weight (Space α G) = aleph α ∧ character (Space α G) = aleph α ∧
    piCharacter (Space α G) = aleph α ∧ density (Space α G) = aleph α ∧
    extent (Space α G) = aleph α ∧ lindelofDegree (Space α G) = aleph α :=
  ⟨weight_eq _ _, character_eq _ _, piCharacter_eq _ _, density_eq _ _, extent_eq _ _,
    lindelofDegree_eq _ _⟩

theorem countability :
    (MetrizableSpace (Space α G) ↔ α = 0) ∧
    (SecondCountableTopology (Space α G) ↔ α = 0) ∧
    (SeparableSpace (Space α G) ↔ α = 0) ∧
    (CountablePiCharacter (Space α G) ↔ α = 0) ∧
    (NormalSpace (Space α G) ↔ α = 0) ∧
    (CountablyParacompactSpace (Space α G) ↔ α = 0) ∧
    (RealcompactSpace (Space α G) ↔ α = 0) :=
  ⟨metrizable_iff _ _, second_countable_iff _ _, separable_iff _ _, pi_countable_iff _ _,
    normal_iff _ _, countablyParacompact_iff _ _, realcompact_iff _ _⟩

end TopologyByExample.OrdinalFunction
