/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Third
public import TopologyByExample.Theorems.AlphaTimingTests.Subunions
import all TopologyByExample.Theorems.AlphaBlocks

/-!
# Why all analytic and coanalytic timing ideals can miss α₂

A reduction of a maximal ideal to J makes that maximal ideal a
continuous preimage of J. Analytic or coanalytic codes for J
would give it the Baire property, which is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal MeasureTheory

namespace TopologyByExample.Alpha.Timing.Ultra

open SetTheory Triple Choice

variable {q : Ultrafilter ℕ} {J : Set (Set ℕ)} {X : Type*} [TopologicalSpace X] {x : X}

/-- The dual ideal of a free ultrafilter lacks the Baire property. -/
theorem dual_not_baire (hq : IsFreeUltrafilter q) :
    ¬ BaireMeasurableSet (codes (dual q)) := by
  intro hb
  have hc : CoversBlocks (dual q) := by
    intro a ha hd
    obtain ⟨E, he, hm⟩ := subunions_infinite q a (fun n ↦ (law hq).finite (ha n).1) hd
    exact ⟨_, hm, he.mono fun i hi _ hj ↦ mem_iUnion₂.mpr ⟨i, hi, hj⟩⟩
  exact (coversBlocks_iff fun _ _ hs h ↦ (law hq).lower hs h).mp hc
    (isMeagre_of_ideal (law hq) hb)

/-- No maximal ideal on the naturals reduces to an ideal whose codes
are analytic or coanalytic. -/
theorem not_below_analytic (hq : IsFreeUltrafilter q) (hj : Law J)
    (ha : AnalyticSet (codes J) ∨ AnalyticSet (codes J)ᶜ) :
    ¬ Below (dual q) J := by
  rintro ⟨f, hf⟩
  let g (z : ℕ → Bool) := z ∘ f
  have hg : Continuous g := continuous_pi fun i ↦ continuous_apply (f i)
  have he : codes (dual q) = g ⁻¹' codes J := by
    rw [reduction_eq hj hf]
    rfl
  apply dual_not_baire hq
  rw [he]
  rcases ha with ha | ha
  · exact baireMeasurableSet_preimage_analytic hg ha
  exact (baireMeasurableSet_preimage_analytic hg ha).of_compl

/-- All analytic and coanalytic timing ideals are passed together
by the third-gap model for any free ultrafilter. -/
theorem third_analytic (hq : IsFreeUltrafilter q)
    (ho : Optimal x (dual q) (dual q) (dual q)) (hj : Law J)
    (ha : AnalyticSet (codes J) ∨ AnalyticSet (codes J)ᶜ) :
    Static x (· ∉ J) ∧ InfiniteHits x (· ∉ J) := by
  have he := third_iff hq ho hj
  have hn := not_below_analytic hq hj ha
  exact ⟨he.1.mpr hn, he.2.mpr hn⟩

end TopologyByExample.Alpha.Timing.Ultra
