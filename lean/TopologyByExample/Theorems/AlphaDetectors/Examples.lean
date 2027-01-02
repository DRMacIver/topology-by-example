/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Failures
public import TopologyByExample.Theorems.AlphaBranch.Sizes
public import TopologyByExample.Spaces.PsiBranchMap
import Mathlib.Topology.Instances.CantorSet

/-!
# A single interval or double arrow fibre losing the second property

Use continuous labels on the puncture of a branch compactum in
the third gap. The resulting first countable compacta distinguish
countable from metrizable and metrizable from separable tests in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha.Resolution

open PsiPartitions

private def join (x : Bits × Bits) (n : ℕ) :=
  if n.unpair.1 = 0 then x.1 n.unpair.2 else x.2 n.unpair.2

private theorem continuous_join : Continuous join := by
  refine continuous_pi fun n ↦ ?_
  unfold join
  split
  · exact (continuous_apply _).comp continuous_fst
  exact (continuous_apply _).comp continuous_snd

private theorem injective_join : Injective join := by
  intro a b h
  refine Prod.ext (funext fun i ↦ ?_) (funext fun i ↦ ?_)
  · simpa only [join, Nat.unpair_pair, ite_true] using congrFun h (Nat.pair 0 i)
  simpa only [join, Nat.unpair_pair, Nat.one_ne_zero, ite_false] using congrFun h (Nat.pair 1 i)

/-- Use the standard labelling of the puncture of any branch compactum. -/
theorem interval_labels (T : Set Bits) :
    ∃ r : (branches T).Space → unitInterval, Continuous r ∧ Injective r := by
  obtain ⟨f, hf, hi⟩ := branches.continuous_injection T
  let e := cantorSetHomeomorphNatToBool.symm
  let j : Bits → unitInterval := fun x ↦ ⟨(e x).val, cantorSet_subset_unitInterval (e x).property⟩
  have hc : Continuous j := (continuous_subtypeVal.comp e.continuous).subtype_mk _
  have hj : Injective j := fun _ _ h ↦
    e.injective (Subtype.ext (congrArg (fun a : unitInterval ↦ a.val) h))
  exact ⟨j ∘ join ∘ f, hc.comp (continuous_join.comp hf), hj.comp (injective_join.comp hi)⟩

theorem interval_failure :
    ∃ (X : Type) (_ : TopologicalSpace X) (e : unitInterval → X),
      CompactSpace X ∧ T2Space X ∧ FirstCountableTopology X ∧ IsEmbedding e ∧
      ∀ t, ¬Selects .two (Collapse.mk (range e) (e t)) := by
  obtain ⟨T, _, _, _, _, ht⟩ := Branch.pseudonormal_third
  obtain ⟨r, hr, hi⟩ := interval_labels T
  have := (branches T).t2Space
  exact Pullback.interval hr hi ht

theorem double_arrow_failure :
    ∃ (X : Type) (_ : TopologicalSpace X) (e : DoubleArrow → X),
      CompactSpace X ∧ T2Space X ∧ FirstCountableTopology X ∧ SmallMetric X ∧
      IsEmbedding e ∧ ∀ t, ¬Selects .two (Collapse.mk (range e) (e t)) := by
  obtain ⟨T, _, _, _, _, ht⟩ := Branch.pseudonormal_third
  obtain ⟨r, hr, hi⟩ := interval_labels T
  have := (branches T).t2Space
  exact Pullback.split hr hi ht

end TopologyByExample.Alpha.Resolution
