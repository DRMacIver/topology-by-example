/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleEventual

/-!
# The Michael modification along a bounding scale

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets

/-- A scale of length 𝔟 consisting of increasing enumerations. -/
structure Scale where
  /-- The sequence of enumerations. -/
  seq : BoundingIndex → ℕ → ℕ
  /-- Each term is an increasing enumeration. -/
  mono : ∀ a, StrictMono (seq a)
  /-- Later terms eventually exceed earlier terms. -/
  grows : ∀ a b, a < b → ∀ᶠ n in atTop, seq a n < seq b n
  /-- The sequence escapes every eventual bound. -/
  escapes : IsUnbounded (range seq)

namespace Scale

/-- A choice of scale in ZFC. -/
def exampleScale : Scale := by
  have hn : Nonempty Scale := by
    obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
    exact ⟨f, hf, hi, hu⟩
  exact Classical.choice hn

variable (s : Scale)

/-- The family isolated by this scale. -/
def family : Family where
  members := range s.seq
  increasing := by rintro _ ⟨a, rfl⟩; exact s.mono a

/-- The Michael scale space. -/
abbrev Space := s.family.space

/-- The scale is uncountable, even as a set of functions. -/
theorem large : ¬s.family.members.Countable :=
  fun h ↦ s.escapes (isEventuallyBounded_of_countable h)

/-- Adjoining the finite subsets leaves the scale's cardinality unchanged. -/
theorem cardinal : #s.Space = boundingNumber := by
  have he : s.family.codes = range (fun a ↦ rangeCode (s.seq a)) :=
    (range_comp' rangeCode s.seq).symm
  change #↥(finiteSupport ∪ s.family.codes) = _
  rw [he]
  exact cardinal_withFiniteSupport s.seq s.mono s.grows

/-- The isolated points already have cardinality 𝔟. -/
theorem cardinal_codes : #s.family.codes = boundingNumber := by
  change #(rangeCode '' range s.seq) = _
  rw [← range_comp']
  exact (mk_range_eq _ (injective_scale_codes s.seq s.mono
    (injective_of_strict_eventual_increase s.seq s.grows))).trans cardinal_boundingIndex

/-- The concentration property is effective for open covers precisely at 𝔟 = ℵ₁. -/
theorem lindelof : LindelofSpace s.Space ↔ boundingNumber = ℵ₁ := by
  refine ⟨Family.bounding_eq s.large, fun hb ↦ s.family.lindelof_iff_bounds.mpr ?_⟩
  intro g
  obtain ⟨a, ha⟩ : ∃ a, ¬s.seq a ≤ᶠ[atTop] g := by
    by_contra! h
    exact s.escapes ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  have ht := lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex a).trans_eq hb)
  have : Countable (Iio a) := mk_le_aleph0_iff.mp ht
  refine (countable_range (fun b : Iio a ↦ s.seq b)).mono ?_
  rintro _ ⟨⟨b, rfl⟩, hb'⟩
  have hba : b < a := by
    by_contra! hab
    apply ha
    rcases hab.eq_or_lt with he | hlt
    · exact he.symm ▸ Eventually.of_forall hb'
    · filter_upwards [s.grows a b hlt] with n hn
      exact hn.le.trans (hb' n)
  exact ⟨⟨b, hba⟩, rfl⟩

end Scale

end TopologyByExample.MichaelScale
