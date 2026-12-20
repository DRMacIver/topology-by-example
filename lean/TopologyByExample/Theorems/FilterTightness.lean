/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable tightness from filters on countable domains

Closedness detected by any collection of proper filters on a fixed countable set
implies countable tightness. This includes closedness detected by limits along
a specified free ultrafilter on the natural numbers.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Closedness is detected by limits along filters in the specified family. -/
def ClosedByFilters {I : Type*} (F : Set (Filter I)) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, (∀ p ∈ F, ∀ f : I → X, ∀ x, (∀ i, f i ∈ S) → Tendsto f p (𝓝 x) → x ∈ S) →
    IsClosed S

/-- Any nontrivial filters on a countable domain suffice for the countable tightness bound. -/
theorem ClosedByFilters.countablyTight {I X : Type*} [Countable I] [TopologicalSpace X]
    {F : Set (Filter I)} (h : ClosedByFilters F X) (hp : ∀ p ∈ F, NeBot p) :
    CountablyTightSpace X := by
  constructor
  intro S x hx
  let C := {y | ∃ T ⊆ S, T.Countable ∧ y ∈ closure T}
  have hS : S ⊆ C := fun y hy ↦
    ⟨{y}, singleton_subset_iff.mpr hy, countable_singleton _, subset_closure rfl⟩
  suffices IsClosed C from closure_minimal hS this hx
  apply h C
  intro p hmem f y hf hy
  have := hp p hmem
  change ∀ n, ∃ T ⊆ S, T.Countable ∧ f n ∈ closure T at hf
  choose T hsub hcount hcl using hf
  refine ⟨⋃ n, T n, iUnion_subset hsub, countable_iUnion hcount, ?_⟩
  exact isClosed_closure.mem_of_tendsto hy (Eventually.of_forall fun n ↦
    closure_mono (subset_iUnion T n) (hcl n))

/-- For a single filter, closedness under its limits suffices. -/
theorem countablyTight_of_filter {I X : Type*} [Countable I] [TopologicalSpace X]
    (p : Filter I) [NeBot p]
    (h : ∀ S : Set X, (∀ f : I → X, ∀ x, (∀ i, f i ∈ S) → Tendsto f p (𝓝 x) → x ∈ S) →
      IsClosed S) : CountablyTightSpace X := by
  refine ClosedByFilters.countablyTight (F := {p}) (fun S hs ↦ h S (hs p rfl)) ?_
  rintro q (rfl : q = p)
  infer_instance

/-- On a sequential space every filter refining the tail filter detects closedness. -/
theorem isClosed_of_filter_limits {X : Type*} [TopologicalSpace X] [SequentialSpace X]
    {p : Filter ℕ} (hp : p ≤ atTop) (S : Set X)
    (h : ∀ f : ℕ → X, ∀ x, (∀ n, f n ∈ S) → Tendsto f p (𝓝 x) → x ∈ S) :
    IsClosed S := by
  apply IsSeqClosed.isClosed
  exact fun f x hf hx ↦ h f x hf (hx.mono_left hp)

end TopologyByExample
