/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ProjectiveCriteria
public import TopologyByExample.Theorems.ProjectiveThresholds
public import TopologyByExample.Operators.FunctionallyCountableLeaves
import TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Theorems.TinyBundle026

/-!
# Projective properties of duplicates and extensions by private sequences

The outer layer of the duplicate and the first point on each private
sequence provide sections through closed isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Cardinal

namespace TopologyByExample

open Projectively

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E]

/-- The outer points provide a marked section. -/
def AlexandroffDuplicate.sections (X : Type*) [TopologicalSpace X] :
    IsolatedRetraction (AlexandroffDuplicate X) X where
  proj := AlexandroffDuplicate.fst
  base := AlexandroffDuplicate.inner
  mark := AlexandroffDuplicate.outer
  continuous_proj := AlexandroffDuplicate.continuous_fst
  continuous_base := AlexandroffDuplicate.continuous_inner
  left_base := AlexandroffDuplicate.fst_inner
  left_mark := AlexandroffDuplicate.fst_outer
  clopen := AlexandroffDuplicate.isClopen_singleton_outer
  isolated := by
    intro x hx
    induction x using AlexandroffDuplicate.induction with
    | inner y => exact (hx (mem_range_self y)).elim
    | outer y => exact (AlexandroffDuplicate.isClopen_singleton_outer y).isOpen

/-- The initial point of each private sequence gives the marked section. -/
def FiniteLeafExtension.sections (X : Type*) [TopologicalSpace X] :
    IsolatedRetraction (FiniteLeafExtension X) X where
  proj := FiniteLeafExtension.proj
  base := FiniteLeafExtension.base
  mark := fun x ↦ FiniteLeafExtension.leaf (x, 0)
  continuous_proj := FiniteLeafExtension.continuous_proj
  continuous_base := FiniteLeafExtension.embedding.continuous
  left_base := fun _ ↦ rfl
  left_mark := fun _ ↦ rfl
  clopen := fun _ ↦ FiniteLeafExtension.clopen_leaf _
  isolated := by
    intro x hx
    cases x with
    | base y => exact (hx (mem_range_self y)).elim
    | leaf p => exact (FiniteLeafExtension.clopen_leaf p).isOpen

namespace Projectively.IsolatedRetraction

/-- The projection and countable extent give the exact σ-compact criterion. -/
theorem sigmaCompact_iff (r : IsolatedRetraction E X) :
    ProjectivelySigmaCompact E ↔ ProjectivelySigmaCompact X ∧
      ∀ S : Set E, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) :=
  ⟨fun h ↦ ⟨r.reflect h, r.extent sigmaCompact_stable h
      (fun hD ↦ ProjectivelySigmaCompact.countable_of_discrete hD)⟩,
    fun h ↦ r.lift sigmaCompact_stable h.1 h.2⟩

/-- Projective Menger selection rules out closed discrete sets of size continuum. -/
theorem no_closed_discrete_continuum (r : IsolatedRetraction E X)
    (h : ProjectivelyMenger E) :
    ¬∃ D : Set E, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, hs⟩
  have := isDiscrete_iff_discreteTopology.mp hd
  exact (ProjectivelyMenger.small_discrete (r.closed_discrete menger_stable h hc hd)).not_ge hs

end Projectively.IsolatedRetraction

end TopologyByExample
