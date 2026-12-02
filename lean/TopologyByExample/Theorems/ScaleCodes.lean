/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorSupport
public import TopologyByExample.Theorems.BoundingScale

/-!
# Coding increasing functions as infinite subsets

A strictly increasing natural function is recovered from the characteristic
function of its range. If its n-th value exceeds a cutoff, at most n true
coordinates occur before that cutoff. These facts connect the actual bounding
scale to the compact finite-support cores of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

/-- The characteristic sequence of the range of a natural-valued function. -/
def rangeCode (f : ℕ → ℕ) (k : ℕ) : Bool := by
  classical
  exact decide (k ∈ range f)

/-- The support of the range code is exactly the original function range. -/
theorem support_rangeCode (f : ℕ → ℕ) : support (rangeCode f) = range f := by
  ext k
  simp only [support, rangeCode, mem_ofPred_eq, decide_eq_true_eq]

/-- Strictly increasing enumerations with the same range are equal. -/
theorem eq_of_strictMono_of_range_eq {f g : ℕ → ℕ} (hf : StrictMono f) (hg : StrictMono g)
    (he : range f = range g) : f = g := by
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    apply le_antisymm
    · obtain ⟨j, hj⟩ := he.symm ▸ mem_range_self n
      by_cases hnj : n ≤ j
      · exact (hf.monotone hnj).trans_eq hj
      · have hjn := lt_of_not_ge hnj
        exact False.elim ((hg hjn).ne ((ih j hjn).symm.trans hj))
    · obtain ⟨j, hj⟩ := he ▸ mem_range_self n
      by_cases hnj : n ≤ j
      · exact (hg.monotone hnj).trans_eq hj
      · have hjn := lt_of_not_ge hnj
        exact False.elim ((hf hjn).ne ((ih j hjn).trans hj))

/-- Range codes distinguish strictly increasing functions. -/
theorem rangeCode_injective_on_strictMono {f g : ℕ → ℕ} (hf : StrictMono f) (hg : StrictMono g)
    (h : rangeCode f = rangeCode g) : f = g := by
  apply eq_of_strictMono_of_range_eq hf hg
  rw [← support_rangeCode, ← support_rangeCode, h]

/-- An increasing function gives an infinite-support binary sequence. -/
theorem rangeCode_notMem_finiteSupport {f : ℕ → ℕ} (hf : StrictMono f) :
    rangeCode f ∉ finiteSupport := by
  change ¬(support (rangeCode f)).Finite
  rw [support_rangeCode]
  exact infinite_range_of_injective hf.injective

/-- A large n-th enumeration value forces a sparse prefix in its range code. -/
theorem rangeCode_sparse_prefix {f : ℕ → ℕ} (hf : StrictMono f) {n m : ℕ} (hm : m < f n) :
    ((Finset.range m).filter fun k ↦ rangeCode f k = true).card ≤ n := by
  classical
  have hs : (Finset.range m).filter (fun k ↦ rangeCode f k = true) ⊆
      (Finset.range n).image f := by
    intro k hk
    obtain ⟨hkm, hcode⟩ := Finset.mem_filter.mp hk
    have hkr : k ∈ range f := by simpa only [rangeCode, decide_eq_true_eq] using hcode
    obtain ⟨j, rfl⟩ := hkr
    have hjn : j < n := by
      by_contra! hnj
      exact (not_lt_of_ge (hf.monotone hnj)) ((Finset.mem_range.mp hkm).trans hm)
    exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hjn, rfl⟩
  exact (Finset.card_le_card hs).trans ((Finset.card_image_le).trans_eq (Finset.card_range n))

/-- Adjoin every finite-support point to a coded family of increasing functions. -/
def withFiniteSupport {J : Type*} (f : J → ℕ → ℕ) : Set (ℕ → Bool) :=
  finiteSupport ∪ range (fun a ↦ rangeCode (f a))

/-- Every finite-support point belongs to the scale space. -/
theorem finiteSupport_subset_withFiniteSupport {J : Type*} (f : J → ℕ → ℕ) :
    finiteSupport ⊆ withFiniteSupport f := subset_union_left

end TopologyByExample.ScaleSets
