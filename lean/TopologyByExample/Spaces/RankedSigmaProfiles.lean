/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaIdeal
public import TopologyByExample.Spaces.RankedPWitnesses

/-!
# Simultaneous tests with ranks truncated at one cutoff

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type}

/-- The profile keeps the exact ranks up to a specified ordinal. -/
def clipped (θ : Height) (t : ℕ → Label A) (i : ℕ) : Iic θ :=
  ⟨min (rank (t i)) θ, mem_Iic.mpr (min_le_right _ _)⟩

theorem profiles_le (θ : Height) : #(ℕ → Iic θ) ≤ 𝔠 := by
  have he : Iic θ = Iio θ ∪ {θ} := by
    ext a
    simp only [mem_Iic, mem_union, mem_Iio, mem_singleton_iff, le_iff_lt_or_eq]
  have h : #(Iic θ) ≤ 𝔠 := he.symm ▸
    union_le (height_segment θ) (countable_le (countable_singleton _))
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

/-- Retain an internal tuple for each combined profile and pattern. -/
theorem profiled_witnesses (T : Set (ℕ → Label A)) (θ : Height) (K : Set (Label A))
    (hk : K.Countable) :
    ∃ C : Set (Label A), #C ≤ 𝔠 ∧
      ∀ t ∈ T, (∀ i, t i ∉ K) → ∃ u ∈ T, range u ⊆ C ∧
        (∀ i, u i ∉ K) ∧ clipped θ u = clipped θ t ∧
          ∀ i, Agree (supp (u i)) (supp (t i)) K := by
  choose C hc hw using fun p : ℕ → Iic θ ↦ witnesses {t ∈ T | clipped θ t = p} K hk
  refine ⟨⋃ p, C p, family_le (profiles_le θ) hc, fun t ht h ↦ ?_⟩
  obtain ⟨u, ⟨hu, he⟩, hsub, hm, ha⟩ := hw (clipped θ t) t ⟨ht, rfl⟩ h
  exact ⟨u, hu, hsub.trans (subset_iUnion _ _), hm, he, ha⟩

/-- Approximation including avoidance of all coordinates used as tests. -/
def Approximable (T : Set (ℕ → Label A)) (θ : Height) (C : Set (Label A))
    (b : ℕ → Label A) : Prop :=
  ∀ K : Set (Label A), K.Countable → ∃ u ∈ T, range u ⊆ C ∧ (∀ i, u i ∉ K) ∧
    clipped θ u = clipped θ b ∧ ∀ i, Agree (supp (u i)) (supp (b i)) K

end TopologyByExample.RankedSigma
