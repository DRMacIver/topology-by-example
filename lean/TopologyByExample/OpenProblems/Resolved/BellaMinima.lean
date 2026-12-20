/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Character and weight of compact sequential spaces failing the Fréchet–Urysohn property

Choose a point where a closure fails to be sequential. Map the space to a product of lines
using one function per member of a neighbourhood basis at that point. The compact image
is sequential and has weight bounded by the character of the domain. Convergence of images
to the image of the chosen point implies convergence of the corresponding points in the
domain, preserving the failure of the Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Filter Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BellaMinima

open Cardinals QagtPartQ3

variable {X : Type} [TopologicalSpace X]

private theorem character_eq (hn : ¬ FrechetUrysohnSpace X) :
    character X = topCharacter X := by
  change max ℵ₀ (topCharacter X) = _
  apply max_eq_right
  by_contra! h
  have : FirstCountableTopology X := character_eq_aleph0_iff.1 (max_eq_left h.le)
  exact hn inferInstance

private theorem character_le (hn : ¬ FrechetUrysohnSpace X) :
    topCharacter X ≤ topWeight X := by
  have h : ℵ₀ ≤ topWeight X := by
    by_contra! ht
    have : SecondCountableTopology X := weight_eq_aleph0_iff.1 (max_eq_left ht.le)
    exact hn inferInstance
  rw [← character_eq hn]
  exact (character_le_weight X).trans (max_le h le_rfl)

/-- A compact Hausdorff sequential space failing the Fréchet–Urysohn property has a
compact Hausdorff sequential witness with weight at most the original character. -/
theorem exists_weight_le_character [CompactSpace X] [T2Space X] [SequentialSpace X]
    (hn : ¬ FrechetUrysohnSpace X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧
      SequentialSpace Y ∧ ¬ FrechetUrysohnSpace Y ∧ topWeight Y ≤ topCharacter X := by
  have he : ∃ A : Set X, ∃ x ∈ closure A, x ∉ seqClosure A := by
    by_contra! h
    exact hn ⟨fun A x hx => h A x hx⟩
  obtain ⟨A, x, hx, hseq⟩ := he
  obtain ⟨B, hB, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter x
  choose f hf₀ hf₁ _ using fun U : B =>
    exists_continuous_zero_one_of_isClosed isClosed_singleton
      (hB U U.property).1.isClosed_compl
      (disjoint_singleton_left.2 (not_not.2 (hB U U.property).2))
  let g : X → B → ℝ := fun y U => f U y
  have hg : Continuous g := continuous_pi fun U => (f U).continuous
  let Y := range g
  let q : X → Y := rangeFactorization g
  have hq : Continuous q := hg.rangeFactorization
  have hc : CompactSpace Y := isCompact_iff_compactSpace.1 (isCompact_range hg)
  have hs : SequentialSpace Y :=
    (hq.isClosedMap.isQuotientMap hq rangeFactorization_surjective).sequentialSpace
  refine ⟨Y, inferInstance, hc, inferInstance, hs, ?_, ?_⟩
  · intro hfu
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.1 (mem_closure_image hq.continuousAt hx)
    choose v hv hvu using hu
    apply hseq
    refine ⟨v, hv, ?_⟩
    have hlim : Tendsto (g ∘ v) atTop (𝓝 (g x)) := by
      have hlim' : Tendsto (q ∘ v) atTop (𝓝 (q x)) := by
        simpa only [Function.comp_def, hvu] using hut
      exact tendsto_subtype_rng.1 hlim'
    refine tendsto_def.2 fun s h => ?_
    obtain ⟨V, hVs, hVo, hxV⟩ := mem_nhds_iff.1 h
    obtain ⟨U, hUB, hUV⟩ := hbase V hVo hxV
    let i : B := ⟨U, hUB⟩
    have hl : Tendsto (fun n => f i (v n)) atTop (𝓝 (f i x)) := tendsto_pi_nhds.1 hlim i
    have hz : f i x = 0 := hf₀ i (mem_singleton _)
    rw [hz] at hl
    filter_upwards [hl.eventually (gt_mem_nhds zero_lt_one)] with n hn
    apply hVs
    apply hUV
    by_contra hno
    exact (ne_of_lt hn) (hf₁ i hno)
  · rw [← character_eq hn]
    have hB' : #B ≤ character X := hcard.trans_le (localCharacter_le_character x)
    have hw : weight ℝ ≤ character X :=
      (weight_eq_aleph0_iff.2 inferInstance).trans_le (aleph0_le_character X)
    exact (le_max_right ℵ₀ (topWeight Y)).trans
      ((weight_subtype_le Y).trans (Standard.weight_power_le hB' hw))

private theorem same_inf {S T : Set Cardinal.{0}}
    (hs : ∀ κ ∈ S, ∃ μ ∈ T, μ ≤ κ) (ht : ∀ μ ∈ T, ∃ κ ∈ S, κ ≤ μ) :
    sInf S = sInf T := by
  rcases S.eq_empty_or_nonempty with h | h
  · have h' : T = ∅ := eq_empty_of_forall_notMem fun μ hμ => by
      obtain ⟨κ, hκ, -⟩ := ht μ hμ
      rw [h] at hκ
      exact hκ
    rw [h, h']
  obtain ⟨μ, hμ, hle⟩ := hs _ (csInf_mem h)
  obtain ⟨κ, hκ, hle'⟩ := ht _ (csInf_mem (show T.Nonempty from ⟨μ, hμ⟩))
  exact le_antisymm ((csInf_le' hκ).trans hle') ((csInf_le' hμ).trans hle)

/-- TBE-OP-0525 is equivalent to TBE-OP-0258. -/
theorem bellaLeastWeight_iff_leastChar :
    BellaLeastWeightCompactSequentialNonFrechetEqA ↔
      BellaLeastCharCompactSequentialNonFrechetEqA := by
  unfold BellaLeastWeightCompactSequentialNonFrechetEqA
    BellaLeastCharCompactSequentialNonFrechetEqA
  apply Iff.of_eq
  congr 1
  apply same_inf
  · rintro _ ⟨Y, t, hc, ht, hs, hn, rfl⟩
    exact ⟨topCharacter Y, ⟨Y, t, hc, ht, hs, hn, rfl⟩, character_le hn⟩
  · rintro _ ⟨Y, _, _, _, _, hn, rfl⟩
    obtain ⟨Z, t, hc, ht, hs, hnf, hle⟩ := exists_weight_le_character hn
    exact ⟨topWeight Z, ⟨Z, t, hc, ht, hs, hnf, rfl⟩, hle⟩

end TopologyByExample.OpenProblems.Resolved.BellaMinima
