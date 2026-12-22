/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
public import TopologyByExample.Theorems.AntiSequential
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Additional properties of `UniformUltrafilterDoubledCantor`

Because the base copy `range base` of the Cantor space `{0, 1} ^ ℕ` is an open subspace of
`UniformUltrafilterDoubledCantor` homeomorphic to the compact metrizable Cantor space,
`UniformUltrafilterDoubledCantor` is of second category (non-meagre) and not sequentially
discrete.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UniformUltrafilterDoubledCantor

private theorem isOpen_base_image_aux {W : Set (ℕ → Bool)} (hW : IsOpen W) :
    IsOpen (base '' W) := by
  rw [isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨p, c, _, h⟩; cases h
  · simpa [preimage_image_eq _ base_injective] using hW
  · rintro c ⟨d, _, h⟩; cases h

private theorem isOpenEmbedding_base : IsOpenEmbedding (base : (ℕ → Bool) →
    UniformUltrafilterDoubledCantor) := by
  refine .of_continuous_injective_isOpenMap ?_ base_injective fun _ hU ↦ isOpen_base_image_aux hU
  exact continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).2.1

/-- `UniformUltrafilterDoubledCantor` is of second category (not meagre), because it contains
a nonempty open copy of the Baire Cantor space. -/
theorem secondCategory : ¬ IsMeagre (Set.univ : Set UniformUltrafilterDoubledCantor) := by
  intro hmeagre
  obtain ⟨S, hSnd, hScnt, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hmeagre
  have hpre : IsMeagre (Set.univ : Set (ℕ → Bool)) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun A ↦ base ⁻¹' A) '' S, ?_, hScnt.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      have hnd : interior (closure A) = ∅ := hSnd A hAS
      rw [IsNowhereDense, eq_empty_iff_forall_notMem]
      intro c hc
      have hU : IsOpen (base '' interior (closure (base ⁻¹' A))) :=
        isOpen_base_image_aux isOpen_interior
      have hsub : base '' interior (closure (base ⁻¹' A)) ⊆ closure A := by
        rintro _ ⟨d, hd, rfl⟩
        have hcl : d ∈ closure (base ⁻¹' A) := interior_subset hd
        exact closure_mono (image_preimage_subset base A)
          (image_closure_subset_closure_image isOpenEmbedding_base.continuous ⟨d, hcl, rfl⟩)
      have hmem : base c ∈ interior (closure A) :=
        interior_maximal hsub hU ⟨c, hc, rfl⟩
      rw [hnd] at hmem
      exact hmem
    · intro c _
      obtain ⟨A, hAS, hcA⟩ := mem_sUnion.mp (hScov (mem_univ (base c)))
      exact mem_sUnion.mpr ⟨base ⁻¹' A, ⟨A, hAS, rfl⟩, hcA⟩
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hpre

/-- `UniformUltrafilterDoubledCantor` is not sequentially discrete, because its open copy of
the Cantor space contains a non-eventually-constant convergent sequence. -/
theorem not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace UniformUltrafilterDoubledCantor := by
  intro hsd
  let f : ℕ → (ℕ → Bool) := fun n k ↦ decide (k = n)
  have hf : Tendsto f atTop (𝓝 fun _ ↦ false) := by
    rw [tendsto_pi_nhds]
    intro k
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [f, ne_of_lt hn]
  have ht : Tendsto (base ∘ f) atTop (𝓝 (base fun _ ↦ false)) :=
    (isOpenEmbedding_base.continuous.tendsto _).comp hf
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsd.eventually_eq_of_tendsto _ _ ht)
  have h0 : f N = fun _ ↦ false := base_injective (hN N le_rfl)
  have h1 : f N N = false := congrFun h0 N
  simp [f] at h1

end TopologyByExample.UniformUltrafilterDoubledCantor
