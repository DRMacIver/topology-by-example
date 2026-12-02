/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorSet
public import Mathlib.Data.Set.Card

/-!
# Compact finite-support cores of Cantor space

The binary sequences with at most n true coordinates form a closed compact
set. All finite-support sequences form a countable set. Truncating a binary
sequence produces a point in one of these compact cores, with the original
finite prefix unchanged. These are the compact cores used in the actual
finite-power scale construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

/-- The natural coordinates at which a binary sequence is true. -/
def support (x : ℕ → Bool) : Set ℕ := {n | x n = true}

/-- All finite-support binary sequences. -/
def finiteSupport : Set (ℕ → Bool) := {x | (support x).Finite}

/-- The finite-support binary sequences form a countable set. -/
theorem countable_finiteSupport : finiteSupport.Countable := by
  classical
  let code (x : finiteSupport) := x.property.toFinset
  have hi : Function.Injective code := by
    intro x y h
    apply Subtype.ext
    funext n
    have he : (x.val n = true) ↔ (y.val n = true) := by
      change n ∈ support x.val ↔ n ∈ support y.val
      rw [← Finite.mem_toFinset, ← Finite.mem_toFinset]
      exact Finset.ext_iff.mp h n
    cases hx : x.val n <;> cases hy : y.val n <;> simp_all
  exact hi.countable

/-- A binary sequence has at most n true coordinates if all finite subsets of its support do. -/
def supportBound (n : ℕ) : Set (ℕ → Bool) :=
  {x | ∀ F : Finset ℕ, (↑F : Set ℕ) ⊆ support x → F.card ≤ n}

/-- A uniform finite bound on the support forces the support to be finite. -/
theorem supportBound_subset_finiteSupport (n : ℕ) : supportBound n ⊆ finiteSupport := by
  intro x hx
  by_contra h
  obtain ⟨F, hF, hc⟩ := (show (support x).Infinite from h).exists_subset_card_eq (n + 1)
  have hle := hx F hF
  rw [hc] at hle
  exact Nat.not_succ_le_self _ hle

/-- The compact cores increase with their support bound. -/
theorem supportBound_mono : Monotone supportBound := by
  intro n m h x hx F hF
  exact (hx F hF).trans h

/-- Every finite-support sequence belongs to some compact core. -/
theorem finiteSupport_eq_iUnion_supportBound : finiteSupport = ⋃ n, supportBound n := by
  classical
  apply Subset.antisymm
  · intro x hx
    refine mem_iUnion.mpr ⟨hx.toFinset.card, ?_⟩
    intro F hF
    exact Finset.card_le_card fun k hk ↦ hx.mem_toFinset.mpr (hF hk)
  · exact iUnion_subset supportBound_subset_finiteSupport

/-- A finite bound on the number of true coordinates is a closed condition. -/
theorem isClosed_supportBound (n : ℕ) : IsClosed (supportBound n) := by
  classical
  have he : supportBound n = ⋂ F : Finset ℕ, ⋂ (_ : n < F.card),
      (⋂ k ∈ F, {x : ℕ → Bool | x k = true})ᶜ := by
    ext x
    simp only [supportBound, mem_ofPred_eq, mem_iInter, mem_compl_iff]
    constructor
    · intro h F hlt htrue
      exact (not_lt_of_ge (h F htrue)) hlt
    · intro h F htrue
      exact le_of_not_gt fun hlt ↦ h F hlt htrue
  rw [he]
  apply isClosed_iInter
  intro F
  apply isClosed_iInter
  intro _
  apply IsOpen.isClosed_compl
  exact isOpen_biInter_finset fun k _ ↦
    (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun x : ℕ → Bool ↦ x k) from continuous_apply k)

/-- Each finite-support core is compact in Cantor space. -/
theorem isCompact_supportBound (n : ℕ) : IsCompact (supportBound n) :=
  (isClosed_supportBound n).isCompact

/-- A binary sequence truncated to a finite initial segment. -/
def truncate (x : ℕ → Bool) (m : ℕ) : ℕ → Bool := fun k ↦ if k < m then x k else false

/-- Truncation retains the prescribed finite prefix. -/
theorem truncate_apply_of_lt (x : ℕ → Bool) {k m : ℕ} (h : k < m) : truncate x m k = x k :=
  ite_eq_left h

/-- The support of a truncation is the finite set of true coordinates before the cutoff. -/
theorem support_truncate (x : ℕ → Bool) (m : ℕ) :
    support (truncate x m) = ↑((Finset.range m).filter fun k ↦ x k = true) := by
  ext k
  simp only [support, truncate, mem_ofPred_eq, Finset.mem_coe, Finset.mem_filter,
    Finset.mem_range]
  split_ifs <;> simp_all

/-- Every truncation has finite support. -/
theorem truncate_mem_finiteSupport (x : ℕ → Bool) (m : ℕ) : truncate x m ∈ finiteSupport := by
  change (support (truncate x m)).Finite
  rw [support_truncate]
  exact Finset.finite_toSet _

/-- Counting the true coordinates before a cutoff places the truncation in the compact core. -/
theorem truncate_mem_supportBound {x : ℕ → Bool} {m n : ℕ}
    (h : ((Finset.range m).filter fun k ↦ x k = true).card ≤ n) :
    truncate x m ∈ supportBound n := by
  intro F hF
  rw [support_truncate] at hF
  exact (Finset.card_le_card hF).trans h

end TopologyByExample.ScaleSets
