/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeightExamples
public import TopologyByExample.Theorems.CantorCubeSequences
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# No intermediate probe weights below the splitting number

A probe of weight below the splitting number with infinite image gives an
injective convergent sequence in the target. The thinning argument only uses
the traces of basic open sets on a sequence, so the lifting of the splitting
number works in every universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology Filter

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}

/-- A probe of weight below the splitting number with infinite image gives
an injective convergent sequence, even without separation in the target. -/
theorem HasProbeAtMost.hasNontrivialConvergentSequence (h : HasProbeAtMost X κ)
    (hκ : κ < lift.{u} splittingNumber) : HasNontrivialConvergentSequence X := by
  obtain ⟨K, _, _, _, hw, f, hi⟩ := h
  have := hi.to_subtype
  let a := Infinite.natEmbedding (range f)
  choose g hg using fun n ↦ (a n).property
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight K
  let traces := (fun U : Set K ↦ g ⁻¹' U) '' B
  have htr : #traces < splittingNumber := by
    apply lift_lt.{0, u}.mp
    exact mk_image_le_lift.trans_lt ((lift_uzero _).trans_lt ((hc.trans hw).trans_lt hκ))
  obtain ⟨φ, hφ, hs⟩ := exists_subsequence_of_lt_splittingNumber Subtype.val htr
  obtain ⟨p, -, hp⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt (g ∘ φ)
    (Eventually.of_forall fun _ ↦ mem_univ _)
  have ht : Tendsto (g ∘ φ) atTop (𝓝 p) := by
    refine tendsto_def.mpr fun V hv ↦ ?_
    obtain ⟨U, hu, hpU, hUV⟩ := hb.mem_nhds_iff.mp hv
    rcases hs ⟨_, U, hu, rfl⟩ with h | h
    · exact h.mono fun _ hn ↦ hUV hn
    · exact (hp.frequently ((hb.isOpen hu).mem_nhds hpU) h).elim
  have hj : Function.Injective (f ∘ g) := by
    rw [show f ∘ g = Subtype.val ∘ a from funext hg]
    exact Subtype.val_injective.comp a.injective
  exact ⟨f ∘ g ∘ φ, f p, hj.comp hφ.injective, (f.continuous.tendsto _).comp ht⟩

/-- All infinite bounds below the splitting number detect exactly the same
targets as countable weight. -/
theorem hasProbeAtMost_iff_of_lt_splittingNumber (hκ : ℵ₀ ≤ κ)
    (hs : κ < lift.{u} splittingNumber) :
    HasProbeAtMost X κ ↔ HasNontrivialConvergentSequence X :=
  ⟨fun h ↦ h.hasNontrivialConvergentSequence hs,
    fun h ↦ (hasProbeAtMost_aleph0_iff.mpr h).mono hκ⟩

/-- The splitting number bounds every uncountable minimum from below. -/
theorem splittingNumber_le_leastWeight (h : HasProbe X) (hu : ℵ₀ < leastWeight h) :
    lift.{u} splittingNumber ≤ leastWeight h := by
  by_contra! hs
  exact hu.ne' ((leastWeight_eq_aleph0_iff h).mpr
    (HasProbeAtMost.hasNontrivialConvergentSequence (isLeast_leastWeight h).1 hs))

/-- If the splitting number is the continuum, every minimum is at an endpoint. -/
theorem leastWeight_dichotomy_of_splittingNumber_eq_continuum (h : HasProbe X)
    (hs : splittingNumber = 𝔠) : leastWeight h = ℵ₀ ∨ leastWeight h = 𝔠 := by
  by_cases hn : HasNontrivialConvergentSequence X
  · exact .inl ((leastWeight_eq_aleph0_iff h).mpr hn)
  · have hl := splittingNumber_le_leastWeight h (aleph0_lt_leastWeight h hn)
    rw [hs, lift_continuum] at hl
    exact .inr (le_antisymm (leastWeight_le_continuum h) hl)

end TopologyByExample.CondensedTopology.Weight
