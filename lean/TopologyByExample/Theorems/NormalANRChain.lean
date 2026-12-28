/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalANRMichael
public import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle009
import Mathlib.Topology.UrysohnsLemma

/-!
# The countable chain condition for absolute neighbourhood retracts

Every absolute neighbourhood retract for normal spaces inherits the
countable chain condition from a compact cube. A left inverse need
only be continuous at the points of the embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-- It suffices for a left inverse to be continuous along the image
to transfer the countable chain condition. -/
theorem ccc_of_leftInverse_continuousAt {Y K : Type*} [TopologicalSpace Y]
    [TopologicalSpace K] {f : K → Y} {e : Y → K} (hf : LeftInverse f e)
    (hc : ∀ y, ContinuousAt f (e y))
    (hK : ∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hS hd
  let U (s : Set Y) := interior (f ⁻¹' s)
  have hs (s) (h : IsOpen s) : e ⁻¹' U s = s := by
    ext y
    constructor
    · intro hy
      have he : f (e y) ∈ s := show e y ∈ f ⁻¹' s from
        interior_subset (show e y ∈ U s from hy)
      rwa [hf y] at he
    · intro hy
      exact mem_interior_iff_mem_nhds.mpr
        ((hc y).preimage_mem_nhds (h.mem_nhds ((hf y).symm ▸ hy)))
  refine MapsTo.countable_of_injOn (mapsTo_image U S) ?_ (hK _ ?_ ?_)
  · intro s h t k he
    rw [← hs s (hS s h).1, ← hs t (hS t k).1, he]
  · rintro _ ⟨s, h, rfl⟩
    obtain ⟨y, hy⟩ := (hS s h).2
    exact ⟨isOpen_interior, e y, show y ∈ e ⁻¹' U s by rwa [hs _ (hS s h).1]⟩
  · rintro _ ⟨s, h, rfl⟩ _ ⟨t, k, rfl⟩ hn
    exact ((hd h k fun he ↦ hn (he ▸ rfl)).preimage f).mono interior_subset interior_subset

namespace IsNormalANR

open StoneCechConstruction

variable {Y : Type*} [TopologicalSpace Y]

/-- The evaluation map into a cube has a left inverse continuous at
every point of the evaluation image. -/
theorem evaluation_leftInverse (hY : IsNormalANR Y) :
    ∃ f : Cube Y → Y, LeftInverse f (evaluation Y) ∧ ∀ y, ContinuousAt f (evaluation Y y) := by
  have := hY.1
  have := hY.2.1
  have : T4Space Y := ⟨⟩
  have he : IsEmbedding (evaluation Y) :=
    IsEmbedding.subtypeVal.comp (isDenseEmbedding_unit Y).isEmbedding
  apply hY.leftInverse_continuousAt he
  intro A B hA hB hd
  obtain ⟨g, h₀, h₁, hg⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
  let k : C(Y, I) := ⟨_, g.continuous.codRestrict hg⟩
  let u (z : Cube Y) : ℝ := z k
  have hu : Continuous u := continuous_subtypeVal.comp (continuous_apply _)
  refine ⟨u ⁻¹' Iio (1 / 2), u ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hu, isOpen_Ioi.preimage hu,
    ?_, ?_, disjoint_left.mpr fun _ h k ↦ lt_asymm h k⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact (show u (evaluation Y y) = 0 from h₀ hy).trans_lt (by norm_num)
  rintro _ ⟨y, hy, rfl⟩
  exact (show 1 / 2 < (1 : ℝ) by norm_num).trans_eq (show 1 = u (evaluation Y y) from (h₁ hy).symm)

/-- An absolute neighbourhood retract for normal spaces satisfies
the countable chain condition. -/
theorem ccc (hY : IsNormalANR Y) :
    ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  obtain ⟨f, hf, hc⟩ := hY.evaluation_leftInverse
  exact ccc_of_leftInverse_continuousAt hf hc ccc_pi_of_separable

/-- Metrizable absolute neighbourhood retracts for normal spaces
are second countable. -/
theorem secondCountable [MetrizableSpace Y] (hY : IsNormalANR Y) :
    SecondCountableTopology Y := by
  have : SigmaLocallyFiniteBase Y := sigmaLocallyFiniteBase_of_metrizableSpace
  exact secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc hY.ccc

end IsNormalANR

end TopologyByExample
