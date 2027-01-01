/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Visible
public import TopologyByExample.Theorems.AlphaStrips.Scale
public import TopologyByExample.Spaces.WideDiscreteBounds

/-!
# A family of tests sparse on every set with finite sections

Give each set of groups a cutoff function taken from a dominating
scale. The part above the cutoff is the only part used by its new
test. On any set with finite sections fewer than the bounding number
of these tests make an infinite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

/-- For labels in the specified groups, take the vertical tails
starting at their prescribed cutoffs. -/
def high (f : Set ℕ → ℕ → ℕ) (R : Set ℕ) : Set D :=
  {a | group a.1 ∈ R ∧ f R a.1 ≤ a.2}

/-- Only a small number of tests ever need to be considered together
on a given set with finite sections. -/
def Sparse (f : Set ℕ → ℕ → ℕ) : Prop :=
  ∀ A : Set D, (∀ i, (row i ∩ A).Finite) →
    #{R | (A ∩ high f R).Infinite} < boundingNumber

/-- The only use of the cardinal hypothesis for the additional tests. -/
theorem sparse_exists (h : boundingNumber = 𝔠) : ∃ f, Sparse f := by
  have hd : boundingNumber = dominatingNumber :=
    boundingNumber_le_dominatingNumber.antisymm (dominatingNumber_le_continuum.trans_eq h.symm)
  obtain ⟨d, hd⟩ := Strips.Build.dominating hd
  obtain ⟨e⟩ : #(Set ℕ) ≤ #BoundingIndex :=
    (mk_set_nat.trans (h.symm.trans cardinal_boundingIndex.symm)).le
  refine ⟨d ∘ e, fun A ha ↦ ?_⟩
  choose g hg using fun i ↦ ((ha i).image Prod.snd).bddAbove
  obtain ⟨i, hi⟩ := hd (fun n ↦ g n + 1)
  have he : {R | (A ∩ high (d ∘ e) R).Infinite} ⊆ e ⁻¹' Iio i := by
    intro R hr
    change e R < i
    refine lt_of_not_ge fun h ↦ ?_
    obtain ⟨N, hn⟩ := eventually_atTop.mp (hi _ h)
    apply hr
    apply ((finite_Iio N).biUnion fun n _ ↦ ha n).subset
    rintro a ⟨hm, -, ht⟩
    have he : a.1 < N := lt_of_not_ge fun h ↦
      Nat.not_succ_le_self _ ((hn _ h).trans (ht.trans (hg _ ⟨a, ⟨rfl, hm⟩, rfl⟩)))
    exact mem_iUnion₂.mpr ⟨a.1, he, rfl, hm⟩
  exact ((mk_le_mk_of_subset he).trans (mk_preimage_of_injective _ _ e.injective)).trans_lt
    (cardinal_initial_boundingIndex i)

end TopologyByExample.Alpha.RowSpectrum
