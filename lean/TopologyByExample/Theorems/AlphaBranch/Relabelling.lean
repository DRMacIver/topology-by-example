/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.BranchProfile
public import TopologyByExample.Theorems.AlphaBranch.Delays
import all TopologyByExample.Theorems.AlphaProperties

/-!
# α₁ as persistent α₂ under Borel relabelling

Any Borel image of the labels of an α₁ branch compactum also gives
an α₁ compactum, by Borel Hurewicz selection. Conversely, even α₂
after injective Borel relabellings with continuous inverse suffices
for α₁ before relabelling. Use delays to encode a given Borel map
to Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open ScaleSets

/-- Replace each label by its delayed code. -/
def delayed (f : T → ℕ → ℕ) (x : T) := delay (x.val, f x)

/-- Recovery of the original labels is always continuous, regardless
of how the delays were chosen. -/
theorem inverse_delayed (f : T → ℕ → ℕ) :
    ∃ r : range (delayed f) → T, Continuous r ∧ LeftInverse r (rangeFactorization (delayed f)) := by
  have hS (y : range (delayed f)) : y.val ∈ infiniteSupport := by
    obtain ⟨y, x, rfl⟩ := y
    exact delay_mem _
  let p (y : range (delayed f)) : Bits := recover ⟨y, hS y⟩
  have he (x : T) : p (rangeFactorization (delayed f) x) = x.val :=
    recover_delay (x.val, f x)
  have hm (y : range (delayed f)) : p y ∈ T := by
    obtain ⟨y, x, rfl⟩ := y
    exact (he x).symm ▸ x.property
  have hp : Continuous p :=
    continuous_recover.comp (continuous_subtypeVal.subtype_mk hS)
  exact ⟨fun y ↦ ⟨p y, hm y⟩, hp.subtype_mk hm, fun x ↦ Subtype.ext (he x)⟩

/-- The α₂ test on a delayed family bounds the original delays. -/
theorem bounded_of_two_delayed {f : T → ℕ → ℕ}
    (h : Space .two (branches (range (delayed f))).compactum) :
    IsEventuallyBounded (range f) :=
  bounded_of_two_delay (x := Subtype.val) h

/-- Continuous delays give a topological embedding. -/
theorem embedding_delayed {f : T → ℕ → ℕ} (hf : Continuous f) : IsEmbedding (delayed f) := by
  obtain ⟨r, hr, he⟩ := inverse_delayed f
  have hc : Continuous (delayed f) := continuous_delay.comp (continuous_subtypeVal.prodMk hf)
  have hi := he.isEmbedding hr hc.rangeFactorization
  exact IsEmbedding.subtypeVal.comp hi

/-- The first α-property of a branch compactum passes to compacta
formed from arbitrary Borel images of the labels. -/
theorem one_image (h : Space .one (branches T).compactum) {g : T → Bits}
    (hg : Measurable[borel T, borel Bits] g) :
    Space .one (branches (range g)).compactum := by
  refine one_iff_borel.mpr fun f hf ↦ ?_
  rw [← BorelSpace.measurable_eq (α := T), ← BorelSpace.measurable_eq (α := Bits)] at hg
  rw [← BorelSpace.measurable_eq (α := range g)] at hf
  have hm : Measurable[borel T, borel _] (f ∘ rangeFactorization g) := by
    rw [← BorelSpace.measurable_eq (α := T)]
    exact hf.comp hg.rangeFactorization
  have hb := one_iff_borel.mp h _ hm
  rwa [range_comp, rangeFactorization_surjective.range_eq, image_univ] at hb

/-- It suffices to test α₂ after Borel relabellings admitting continuous
recovery of the original labels. -/
theorem one_iff_relabelling :
    Space .one (branches T).compactum ↔
      ∀ g : T → Bits, Measurable[borel T, borel Bits] g →
      (∃ r : range g → T, Continuous r ∧ LeftInverse r (rangeFactorization g)) →
      Space .two (branches (range g)).compactum := by
  refine ⟨fun h _ hg _ ↦ one_two (one_image h hg), fun h ↦ one_iff_borel.mpr fun f hf ↦ ?_⟩
  have hm : Measurable[borel T, borel Bits] (delayed f) := by
    rw [← BorelSpace.measurable_eq (α := T), ← BorelSpace.measurable_eq (α := ℕ → ℕ)] at hf
    rw [← BorelSpace.measurable_eq (α := T), ← BorelSpace.measurable_eq (α := Bits)]
    exact continuous_delay.measurable.comp (measurable_subtypeVal.prodMk hf)
  exact bounded_of_two_delayed (h (delayed f) hm (inverse_delayed f))

end TopologyByExample.Alpha.Branch
