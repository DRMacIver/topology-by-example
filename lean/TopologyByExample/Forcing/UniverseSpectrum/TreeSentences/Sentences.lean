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
# Four sentences about closed subsets of Cantor space

Use the closed codes in `Universe.Properties` and the nowhere dense
codes in `Examples.CichonInternal`. The two category sentences work
in every universe level. The Q-set and partition sentences use the
same body test without imposing nowhere density on the codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseProfile

universe u

open Reflection.Expresses

/-- At most ℵ₁ nowhere dense closed sets cover the internal Cantor space. -/
theorem meagreCovering_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N],
      Satisfies N φ ↔ MeagreCoveringEqAleph1In N := by
  refine cantor_sentence (E := fun N C a => ∃ F ∈ N, HasInjectionIn N F a ∧
    (∀ T ∈ F, IsNowhereDenseTree T) ∧ ∀ x ∈ C, ∃ T ∈ F, InTreeBody x T) ?_
  exact ((of_pure (PureFormula.hasInjectionIn 0 2)).and
    ((forall_mem 0 (nowhereDenseTree 0)).and
      (forall_mem 1 (exists_mem 1 (inTreeBody 1 0))))).exists_set

/-- A set of at most ℵ₁ Cantor reals escapes every internal countable
family of nowhere dense closed sets. -/
theorem meagreUniformity_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N],
      Satisfies N φ ↔ MeagreUniformityEqAleph1In N := by
  refine cantor_sentence (E := fun N C a => ∃ X ∈ N, HasInjectionIn N X a ∧ X ⊆ C ∧
    ∀ F ∈ N, IsCountableIn N F → (∀ T ∈ F, IsNowhereDenseTree T) →
      ∃ x ∈ X, ∀ T ∈ F, ¬ InTreeBody x T) ?_
  exact ((of_pure (PureFormula.hasInjectionIn 0 2)).and
    ((of_delta (PureDelta0.subset 0 1)).and
      ((countable 0).imp ((forall_mem 0 (nowhereDenseTree 0)).imp
        (exists_mem 1 (forall_mem 1 (inTreeBody 1 0).not)))).forall_set)).exists_set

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
