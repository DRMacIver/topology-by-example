/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpectrumCoverage
public import TopologyByExample.Cardinals.SpectrumRelative
public import TopologyByExample.Forcing.Examples.LargePowerSingularExact
public import TopologyByExample.Forcing.Examples.LargePowerSingularPeakGap
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Exact simultaneous spectra, conditional on cardinal arithmetic and a splitting family

A single joint hypothesis realizes every profile consistent with the countable
power bound. The bound itself makes this an exact list. In the other direction
a high countable power at ℵ_ω gives another 28 or all 32 further profiles.
The statements about high powers are implications. The model input needed
for their relative consistency is separate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

/-- A joint model of both hypotheses in the exact count of 2822. -/
def exactSpectrum : ConsistentWithZFC (SpectrumHyp ∧ CountablePowerBound.{0}) :=
  Singular.exactSpectrumConsistentWithZFC

/-- An initial model with CH, the local GCH at ℵ₁ and at least ℵ_(ω+n+1)
sequences of elements of ℵ_ω yields the joint hypothesis with a gap of
n successors. In particular n = 2 suffices for the full classification. -/
def spectrumGap (n : ℕ)
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ PowerOneLeTwoIn M.carrier ∧
      Singular.CountablePowerIn M.carrier (n + 1)) :
    ConsistentWithZFC (SpectrumHyp ∧ Order.succ^[n] (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀) :=
  (Singular.singularFamilyPeakGapConsistentWithZFC n h).congr (by
    unfold SpectrumHyp
    simp only [and_assoc])

private theorem enlarged (h : SpectrumHyp) (l : List Rank8) (hn : l.Nodup)
    (hs : l ⊆ schObstructions) (hr : ∀ r ∈ l, Realised r) :
    2822 + l.length ≤ realisedRows.ncard := by
  rw [← spectrum_length, ← List.length_append]
  apply length_le_realisedRows_ncard
  · refine List.nodup_append.mpr ⟨spectrum_nodup, hn, ?_⟩
    rintro x hx _ hy rfl
    have ha := List.all_eq_true.mp spectrum_test x hx
    have hb := (List.mem_filter.mp (hs hy)).2
    simp only [hb, Bool.not_true, Bool.false_eq_true] at ha
  intro r hv
  exact (List.mem_append.mp hv).elim (spectrum_realised h) (hr r)

/-- With one intermediate cardinal at least 2850 profiles are simultaneous. -/
theorem one_step_lower (h : SpectrumHyp)
    (hg : Order.succ (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀) : 2850 ≤ realisedRows.ncard := by
  have hn := (List.nodup_append.mp
    (schObstructions_partition.nodup_iff.mp schObstructions_nodup)).1
  have he := enlarged h _ hn singleSuccObstructions_subset
    (fun _ ↦ singleSuccObstructions_realised h.2.2.2.some (continuum_interval_of_seven h.1) hg)
  rw [singleSuccObstructions_length] at he
  exact he

/-- With two intermediate cardinals all 2854 profiles are simultaneous. -/
theorem full_classification (h : SpectrumHyp)
    (hg : Order.succ (Order.succ (aleph.{0} ω)) < (aleph.{0} ω) ^ ℵ₀) :
    realisedRows.ncard = 2854 ∧ ∀ r : Rank8, Realised r ↔ r ∈ zfcCandidates := by
  have hr : ∀ r ∈ schObstructions, Realised r :=
    fun _ ↦ schObstructions_realised h.2.2.2.some (continuum_interval_of_seven h.1) hg
  have he := enlarged h _ schObstructions_nodup (fun _ ha ↦ ha) hr
  rw [schObstructions_length] at he
  refine ⟨le_antisymm realisedRows_ncard_le_zfc he, fun r ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨X, t, hi, ht, rfl⟩
    exact denseRank8_mem_zfcCandidates X
  intro ha
  by_cases hb : r.violatesSch = true
  · exact hr r (List.mem_filter.mpr ⟨ha, hb⟩)
  exact spectrum_complete h (List.mem_filter.mpr ⟨ha, by simp [hb]⟩)

assert_standard_axioms exactSpectrum
assert_standard_axioms spectrumGap
assert_standard_axioms one_step_lower
assert_standard_axioms full_classification

end TopologyByExample.Cardinals.Coverage
