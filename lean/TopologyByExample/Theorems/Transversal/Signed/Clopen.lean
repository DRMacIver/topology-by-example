/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Basic
import TopologyByExample.Theorems.Transversal.Sums
import TopologyByExample.Spaces.TransversalCubeExtensions

/-!
# Clopen subspaces of counterexamples to the transversal dichotomies

Adjoining a fixed Cantor cube leaves the original space clopen and
forces both dichotomies to fail. A property inherited by clopen
subspaces can therefore be tested on these counterexamples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

universe u

/-- A property inherited by subspaces with clopen image. -/
@[expose] def ClopenHereditary (P : ∀ (X : Type u) [TopologicalSpace X], Prop) : Prop :=
  ∀ {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X},
    IsEmbedding f → IsClopen (range f) → P X → P Y

variable {P : ∀ (X : Type u) [TopologicalSpace X], Prop}

/-- For a homeomorphism invariant it suffices to test the left injection of each sum. -/
theorem clopenHereditary_iff_sum
    (hP : ∀ {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → P X → P Y) :
    ClopenHereditary P ↔
      ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y], P (X ⊕ Y) → P X := by
  refine ⟨fun h _ _ _ _ ↦ h IsEmbedding.inl isClopen_range_inl, ?_⟩
  intro h X Y _ _ f hf hc hx
  classical
  let e : (range f ⊕ ((range f)ᶜ : Set X)) ≃ₜ X :=
    (Equiv.Set.sumCompl (range f)).toHomeomorphOfContinuousOpen
      (continuous_subtypeVal.sumElim continuous_subtypeVal)
      (hc.isOpen.isOpenMap_subtypeVal.sumElim hc.compl.isOpen.isOpenMap_subtypeVal)
  exact hP hf.toHomeomorph.symm (h _ _ (hP e.symm hx))

namespace Alpha

/-- Every space is clopen in a space failing both dichotomies and so inherits every
clopen-hereditary property common to all such counterexamples. -/
theorem clopen_transversal_extension (Y : Type u) [TopologicalSpace Y] :
    (∃ (X : Type u) (_ : TopologicalSpace X) (f : Y → X),
      IsEmbedding f ∧ IsClopen (range f) ∧
      ¬FullTransversalDichotomy X ∧ ¬PartialTransversalDichotomy X) ∧
    ∀ (Q : ∀ (X : Type u) [TopologicalSpace X], Prop), ClopenHereditary Q →
      (∀ (X : Type u) [TopologicalSpace X],
        ¬FullTransversalDichotomy X → ¬PartialTransversalDichotomy X → Q X) → Q Y := by
  have hf : ¬FullTransversalDichotomy (Y ⊕ CantorCubeContinuum.Space) :=
    fun h ↦ CantorCubeContinuum.not_transversal.1 (full_sum_iff.mp h).2
  have hp : ¬PartialTransversalDichotomy (Y ⊕ CantorCubeContinuum.Space) :=
    fun h ↦ CantorCubeContinuum.not_transversal.2 (partial_sum_iff.mp h).2
  exact ⟨⟨_, inferInstance, Sum.inl, .inl, isClopen_range_inl, hf, hp⟩,
    fun _ hsub h ↦ hsub IsEmbedding.inl isClopen_range_inl (h _ hf hp)⟩

end Alpha

open Alpha

/-- A clopen-hereditary property shared by the counterexamples to the full
transversal dichotomy holds on all spaces. -/
theorem ClopenHereditary.of_full_failure (hP : ClopenHereditary P)
    (h : ∀ (X : Type u) [TopologicalSpace X], ¬FullTransversalDichotomy X → P X)
    (Y : Type u) [TopologicalSpace Y] : P Y :=
  (clopen_transversal_extension Y).2 P hP fun X _ hf _ ↦ h X hf

/-- A clopen-hereditary property shared by the counterexamples to the partial
transversal dichotomy holds on all spaces. -/
theorem ClopenHereditary.of_partial_failure (hP : ClopenHereditary P)
    (h : ∀ (X : Type u) [TopologicalSpace X], ¬PartialTransversalDichotomy X → P X)
    (Y : Type u) [TopologicalSpace Y] : P Y :=
  (clopen_transversal_extension Y).2 P hP fun X _ _ hp ↦ h X hp

end TopologyByExample
