/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BorelConditions
public import Mathlib.Order.WellFounded

/-!
# Coanalyticity of well-foundedness

For a Borel family of relations on a countable set, a violation of
well-foundedness is witnessed by an infinite descending sequence.
When the indices are natural numbers the witnesses form Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

open MeasureTheory TopologicalSpace

namespace TopologyByExample.DescriptiveSetTheory

variable {Z : Type*} [TopologicalSpace Z]

theorem borel_relation {R : Z → ℕ → ℕ → Prop}
    (h : ∀ i j, MeasurableSet[borel Z] {z | R z i j})
    {f g : Z → ℕ} (hf : Continuous f) (hg : Continuous g) :
    MeasurableSet[borel Z] {z | R z (f z) (g z)} := by
  have he : {z | R z (f z) (g z)} =
      ⋂ i, ⋂ j, {z | f z = i → g z = j → R z i j} := by
    ext
    simp
  rw [he]
  exact MeasurableSet.iInter fun i ↦ MeasurableSet.iInter fun j ↦
    (borel_closed (isClosed_eq hf continuous_const)).imp
      ((borel_closed (isClosed_eq hg continuous_const)).imp (h i j))

theorem coanalytic_wellFounded [PolishSpace Z] {R : Z → ℕ → ℕ → Prop}
    (h : ∀ i j, MeasurableSet[borel Z] {z | R z i j}) :
    AnalyticSet {z | WellFounded (R z)}ᶜ := by
  have he : {z | WellFounded (R z)} =
      {z | ∀ f : ℕ → ℕ, ¬ ∀ n, R z (f (n + 1)) (f n)} := by
    ext z
    rw [mem_ofPred_eq, wellFounded_iff_isEmpty_descending_chain]
    exact ⟨fun he f hf ↦ he.false ⟨f, hf⟩, fun he ↦ ⟨fun w ↦ he w.val w.property⟩⟩
  rw [he]
  apply coanalytic_forall
  refine MeasurableSet.compl (s := {p : Z × (ℕ → ℕ) |
    ∀ n, R p.1 (p.2 (n + 1)) (p.2 n)}) ?_
  refine borel_forall fun n ↦ ?_
  exact borel_relation (R := fun p : Z × (ℕ → ℕ) ↦ R p.1)
    (fun i j ↦ borel_preimage (h i j) continuous_fst)
    ((continuous_apply (n + 1)).comp continuous_snd)
    ((continuous_apply n).comp continuous_snd)

end TopologyByExample.DescriptiveSetTheory
