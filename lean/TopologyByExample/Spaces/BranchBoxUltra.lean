/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxComplete
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Ultrametrizability with countably many tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {A : Set Branch}

/-- The sequence of equivalence classes in a countable base records
exactly the uniform topology. -/
theorem ultra (h : A.Countable) : UltrametrizableSpace (Space A) := by
  have := h.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × Finset A)
  let : TopologicalSpace (Set (Space A)) := ⊥
  have : DiscreteTopology (Set (Space A)) := ⟨rfl⟩
  have := ultrametrizable_nat_power (X := Set (Space A))
  let f (x : Space A) (k : ℕ) := {y | Space.agree (e k).1 (e k).2 x y}
  have hc : Continuous f := by
    refine continuous_pi fun k ↦ continuous_iff_continuousAt.mpr fun x ↦
      ContinuousAt.congr (f := fun _ ↦ f x k) continuousAt_const ?_
    filter_upwards [(Space.clopen x (e k).1 (e k).2.finite_toSet).isOpen.mem_nhds
      (Space.agree.refl _ _ _)] with y hy
    exact Set.ext fun z ↦ ⟨fun h ↦ Space.agree.trans (Space.agree.symm hy) h,
      fun h ↦ Space.agree.trans hy h⟩
  refine UltrametrizableSpace.of_embedding (f := f)
    (IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦ le_antisymm
      (tendsto_iff_comap.mp (hc.continuousAt (x := x))) ?_))
  intro U hu
  obtain ⟨N, F, hf, hs⟩ := Space.basis.mp hu
  obtain ⟨k, hk⟩ := he (N, hf.toFinset)
  have hn := (continuous_apply k (A := fun _ : ℕ ↦ Set (Space A))).continuousAt
    (x := f x)
  refine mem_comap.mpr ⟨_, hn.preimage_mem_nhds ((isOpen_discrete _).mem_nhds
    (mem_singleton (f x k))), ?_⟩
  intro y hy
  have ht : y ∈ f x k := (show f y k = f x k from hy) ▸
    (show y ∈ f y k from Space.agree.refl _ _ _)
  exact hs y (by simpa [f, hk] using ht)

end TopologyByExample.BranchBox
