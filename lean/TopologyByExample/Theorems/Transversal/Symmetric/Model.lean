/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Symmetric.Axes
public import TopologyByExample.Theorems.Transversal.Symmetric.Support
public import TopologyByExample.Theorems.Transversal.Symmetric.Profile

/-!
# A simultaneous test for the five α-properties and the two dichotomies

Every joint profile, local or global, occurs as the global profile of
one noncompact symmetrizable T₁ Fréchet–Urysohn space. The examples
also satisfy all the other conditions of `SymmetricWitness`. In particular
all implications involving these seven properties can be tested there,
including ones with several premises or negative hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.Transversal

/-- A line over a countable set realizes all seven local conditions as
global properties, without any separation or cardinality assumption. -/
theorem symmetric_point {X : Type*} [TopologicalSpace X] (x : X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), SymmetricWitness Y ∧
      (∀ k, Space k Y ↔ Selects k x) ∧ (FullTransversalDichotomy Y ↔ FullAt x) ∧
      (PartialTransversalDichotomy Y ↔ PartialAt x) := by
  obtain ⟨t, a, B, hi, hc, hs, hf, hp⟩ := countable_point x
  let : TopologicalSpace ℕ := t
  exact ⟨LimitLine a, _, LimitLine.witness hi hc,
    fun k ↦ LimitLine.selects_iff.trans (hs k), LimitLine.full_iff.trans hf,
    LimitLine.partial_iff.trans hp⟩

/-- A single symmetrizable example preserves the complete global profile
of any space, even when different failures occur at different points. -/
theorem symmetric_model (X : Type*) [TopologicalSpace X] :
    ∃ (Y : Type) (_ : TopologicalSpace Y), SymmetricWitness Y ∧
      (∀ k, Space k Y ↔ Space k X) ∧
      (FullTransversalDichotomy Y ↔ FullTransversalDichotomy X) ∧
      (PartialTransversalDichotomy Y ↔ PartialTransversalDichotomy X) := by
  obtain ⟨Z, _, z, hz, hf, hp⟩ := global_point X
  obtain ⟨Y, t, hy, hs, hF, hP⟩ := symmetric_point z
  exact ⟨Y, t, hy, fun k ↦ (hs k).trans (hz k), hF.trans hf, hP.trans hp⟩

/-- Any assertion about these seven truth values that holds on every
symmetrizable test space holds on every space in any universe. -/
theorem of_symmetric_test {P : (Kind → Prop) → Prop → Prop → Prop}
    (h : ∀ (Y : Type) [TopologicalSpace Y], SymmetricWitness Y →
      P (fun k ↦ Space k Y) (FullTransversalDichotomy Y) (PartialTransversalDichotomy Y))
    (X : Type*) [TopologicalSpace X] :
    P (fun k ↦ Space k X) (FullTransversalDichotomy X) (PartialTransversalDichotomy X) := by
  obtain ⟨Y, _, hy, hs, hf, hp⟩ := symmetric_model X
  have he : (fun k ↦ Space k Y) = (fun k ↦ Space k X) :=
    funext fun k ↦ propext (hs k)
  rw [← he, ← propext hf, ← propext hp]
  exact h Y hy

/-- Every criterion on these seven properties can be tested on the
common class of symmetrizable examples. -/
theorem symmetric_test_iff (P : (Kind → Prop) → Prop → Prop → Prop) :
    (∀ (X : Type) [TopologicalSpace X],
      P (fun k ↦ Space k X) (FullTransversalDichotomy X) (PartialTransversalDichotomy X)) ↔
    ∀ (Y : Type) [TopologicalSpace Y], SymmetricWitness Y →
      P (fun k ↦ Space k Y) (FullTransversalDichotomy Y) (PartialTransversalDichotomy Y) :=
  ⟨fun h Y _ _ ↦ h Y, fun h ↦ of_symmetric_test h⟩

end TopologyByExample.Alpha.Transversal
