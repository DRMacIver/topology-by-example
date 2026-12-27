/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.UniverseSpectrum.TreeSentences.Closure
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Sentences for Q-sets and for partitions into closed sets

The existence of an uncountable Q-set, and the existence of a partition of Cantor space into `ℵ₁`
closed sets, are given by closed sentences in every transitive model. Closed sets are the bodies of
trees of finite binary sequences.

* `existsQSet_sentence`, `closedPartition_sentence`: the two sentences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseProfile

universe u

open Reflection.Expresses

/-- An uncountable Q-set exists, with every internal subset represented
by the trace of a countable union of closed sets. -/
theorem existsQSet_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N],
      Satisfies N φ ↔ ExistsQSetIn N := by
  refine cantor_sentence (E := fun N C _ => ∃ X ∈ N, ¬ IsCountableIn N X ∧ X ⊆ C ∧
    ∀ A ∈ N, A ⊆ X → ∃ F ∈ N, IsCountableIn N F ∧
      ∀ x ∈ X, x ∈ A ↔ ∃ T ∈ F, InTreeBody x T) ?_
  exact ((countable 0).not.and ((of_delta (PureDelta0.subset 0 1)).and
    ((of_delta (PureDelta0.subset 0 1)).imp
      ((countable 0).and (forall_mem 2 ((of_delta (PureDelta0.mem 0 2)).iff
        (exists_mem 1 (inTreeBody 1 0))))).exists_set).forall_set)).exists_set

/-- Exactly ℵ₁ nonempty disjoint closed sets partition the internal Cantor space. -/
theorem closedPartition_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N],
      Satisfies N φ ↔ ClosedPartitionIn N := by
  refine cantor_sentence (E := fun N C a => ∃ K ∈ N, HasInjectionIn N K a ∧
    ¬ IsCountableIn N K ∧ (∀ T ∈ K, ∃ x ∈ C, InTreeBody x T) ∧
      ∀ x ∈ C, ∃! T, T ∈ K ∧ InTreeBody x T) ?_
  exact ((of_pure (PureFormula.hasInjectionIn 0 2)).and ((countable 0).not.and
    ((forall_mem 0 (exists_mem 2 (inTreeBody 0 1))).and
      (forall_mem 1 (uniqueTree 1 0))))).exists_set

end TopologyByExample.Forcing.UniverseProfile
