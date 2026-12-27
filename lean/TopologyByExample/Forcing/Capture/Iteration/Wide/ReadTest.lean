/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.ProjectedRows
public import TopologyByExample.Forcing.Capture.Frame.Traces.Action
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Capture.Frame.Formula.Operations

/-!
# Testing a proposed row against earlier rows

A local test may use the actual sequence of earlier values in the
current extension. To apply ground recursion we interpret the earlier
relations inside the test. This operation preserves uniformity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel CaptureTraces CaptureIteration CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {D T B A Z f g y : ZFSet.{u}} {G : Set ZFSet.{u}} {wide : Bool}

/-- The function obtained by interpreting a table in the given filter.
The condition on supports projects the filter at each entry. -/
def Interprets (V : Set ZFSet.{u}) (A D T B f : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, ZFSet.IsFunc D U f ∧ ∀ i ∈ D, ∀ x ∈ V, x ∈ apply f i ↔
    x ∈ T ∧ ∃ p ∈ A, (∀ t ∈ p, dom t ⊆ i) ∧ ZFSet.pair p x ∈ apply B i

theorem Interprets.unique (hf : Interprets V A D T B f) (hg : Interprets V A D T B g) :
    f = g := by
  obtain ⟨_, hu, hf, h⟩ := hf
  obtain ⟨_, hv, hg, h'⟩ := hg
  refine eq_of_apply_eq hf hg fun i hi ↦ ?_
  exact (eq_iff_forall_mem (trans hu (apply_mem_codomain hf hi))
    (trans hv (apply_mem_codomain hg hi))).mpr fun x hx ↦ (h i hi x hx).trans (h' i hi x hx).symm

/-- The projected readings have exactly this first-order description. -/
theorem interprets {hd : D ∈ M.carrier} (hg : IsGeneric (prep hd wide) G)
    (ht : T ∈ M.carrier) (hf : ZFSet.IsFunc D (powersetIn (M.extend _ hg).carrier T) f)
    (hr : ∀ i, ∀ hi : i ∈ D, apply f i =
      (prep (trans hd hi) wide).readRelation (prep_project (trans hd hi) G wide) T (apply B i)) :
    Interprets (M.extend _ hg).carrier (genericSet (prep hd wide) G) D T B f := by
  refine ⟨_, powersetIn_mem (subset_genericExtension _ hg.one_mem ht), hf, ?_⟩
  intro i hi x _
  rw [hr _ hi, ← readAt_eq hg (trans hd hi)]
  exact ZFSet.mem_sep

/-- Convert a test with an actual earlier sequence to one with a table of relations. -/
def readTest (α : Requirement.{u}) : Requirement.{u} where
  test V _ y z B A := ∃ i ∈ V, ∃ T ∈ V, ∃ Z ∈ V, z = ZFSet.pair i (ZFSet.pair T Z) ∧
    ∃ f ∈ V, Interprets V A i T B f ∧ α.test V y Z f A
  uniform := by
    unfold Interprets
    uform [Term.domain, Term.value]
    exact α.uniform.reindex fun | 0 => 4 | 1 => 1 | 2 => 0 | _ => 7

/-- One can use any presentation of the earlier sequence. -/
theorem readTest_iff (α : Requirement.{u}) (hd : D ∈ V) (ht : T ∈ V) (hz : Z ∈ V)
    (hf : f ∈ V) (h : Interprets V A D T B f) :
    (readTest α).test V y (ZFSet.pair D (ZFSet.pair T Z)) B A ↔ α.test V y Z f A := by
  refine ⟨?_, fun h' ↦ ⟨_, hd, _, ht, _, hz, rfl, _, hf, h, h'⟩⟩
  rintro ⟨_, -, _, -, _, -, he, g, -, hg, h'⟩
  obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  exact h.unique hg ▸ h'

end TopologyByExample.Forcing.CapturePatterns
