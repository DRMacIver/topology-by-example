/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Core
import TopologyByExample.Theorems.MengerNotHurewicz
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Finding an early scale code in a compact set of labels

Suppose each label in a closed set has some coordinate of infinite
support among a fixed set of free coordinates. Compactness bounds the
prefix length needed to see more than a given number of ones in at
least one such coordinate. Unboundedness of the scale then gives a
single initial segment of indices sufficient to extend an assignment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths.Tuples

open CardinalCharacteristics ScaleSets

variable {I : Type} {f : BoundingIndex → ℕ → ℕ}

variable [Finite I] {K : Set (I → Path)} {J : Set I}

/-- Uniformly in the label, a short prefix in some coordinate of `J`
has more than `n` ones. -/
private theorem prefix_bound (hc : IsClosed K)
    (hk : ∀ z ∈ K, ∃ j ∈ J, z j ∉ ScaleSets.finiteSupport) :
    ∃ g : ℕ → ℕ, ∀ n, ∀ z ∈ K, (∀ j ∈ J, truncate (z j) (g n) ∈ supportBound n) → False := by
  let S (n : ℕ) := {z : I → Path | ∀ j ∈ J, z j ∈ supportBound n}
  have hs (n) : IsCompact (S n) := by
    apply IsClosed.isCompact
    simp only [S, ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      (isClosed_supportBound n).preimage (continuous_apply j)
  have hsub (n) : S n ⊆ Kᶜ := by
    intro z hz hzk
    obtain ⟨j, hj, h⟩ := hk z hzk
    exact h (supportBound_subset_finiteSupport n (hz j hj))
  choose g hg using fun n ↦ ScaleSets.IsCompact.exists_uniform_prefix
    (hs n) hc.isOpen_compl (hsub n)
  refine ⟨g, fun n z hz ht ↦ ?_⟩
  exact hg n (fun j ↦ truncate (z j) (g n)) ht
    (fun _ _ hk ↦ (truncate_apply_of_lt _ hk).symm) hz

/-- Some index below a common bound is coded at an available coordinate
of every valid label in `K`. -/
theorem early_index (hf : Scale f) (hc : IsClosed K)
    (hk : ∀ z ∈ K, ∃ j ∈ J, z j ∉ ScaleSets.finiteSupport) :
    ∃ t, ∀ z ∈ K, Valid f z → ∃ j ∈ J, ∃ i < t, z j = code f i := by
  obtain ⟨g, hg⟩ := prefix_bound hc hk
  by_contra! hn
  apply hf.unbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨z, hz, hv, h⟩ := hn t
  have he (j : J) : ∀ᶠ n in atTop, g n < f t n →
      truncate (z j) (g n) ∈ supportBound n := by
    rcases hv j with hfin | ⟨i, hi⟩
    · exact (finiteSupport_sparse_eventually hfin g).mono fun _ hs _ ↦
        truncate_mem_supportBound hs
    have hti : t ≤ i := le_of_not_gt fun hi' ↦ h j j.property i hi' hi.symm
    have ev : ∀ᶠ n in atTop, f t n ≤ f i n := by
      rcases hti.eq_or_lt with rfl | hti
      · exact Eventually.of_forall fun _ ↦ le_rfl
      exact (hf.increasing t i hti).mono fun _ hn ↦ hn.le
    rw [← hi]
    exact ev.mono fun _ hle hgt ↦ truncate_mem_supportBound
      (rangeCode_sparse_prefix (hf.strict i) (hgt.trans_le hle))
  filter_upwards [eventually_all.mpr he] with n h
  exact le_of_not_gt fun hgt ↦ hg n z hz fun j hj ↦ h ⟨j, hj⟩ hgt

end TopologyByExample.Alpha.Transversal.Paths.Tuples
