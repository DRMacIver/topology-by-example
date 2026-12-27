/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedMatching
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Bases of free ultrafilters

The least size of a base for a free ultrafilter is uncountable. We use
the same matching argument as for finite blocks of an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.PolarizedCovers

/-- A base for a free ultrafilter on the natural numbers. -/
structure FreeBase (p : Ultrafilter ℕ) (B : Set (Set ℕ)) : Prop where
  /-- All cofinite sets belong to the ultrafilter. -/
  free : (p : Filter ℕ) ≤ cofinite
  /-- Every member of the base is large. -/
  large : ∀ b ∈ B, b ∈ p
  /-- Every large set contains some member of the base. -/
  refine : ∀ a ∈ p, ∃ b ∈ B, b ⊆ a

/-- The least size of a base for a free ultrafilter on the natural numbers. -/
noncomputable def ultrafilterNumber : Cardinal.{0} :=
  sInf {κ | ∃ (p : Ultrafilter ℕ) (B : Set (Set ℕ)), FreeBase p B ∧ #B = κ}

variable {p : Ultrafilter ℕ} {B : Set (Set ℕ)}

/-- Meeting every base member implies membership in the ultrafilter. -/
theorem FreeBase.mem (h : FreeBase p B) {I : Set ℕ} (hi : ∀ b ∈ B, ∃ n ∈ I, n ∈ b) :
    I ∈ p := by
  by_contra he
  obtain ⟨b, hb, hsub⟩ := h.refine _ (Ultrafilter.compl_mem_iff_notMem.mpr he)
  obtain ⟨n, hn, hn'⟩ := hi b hb
  exact hsub hn' hn

/-- Bases of free ultrafilters are uncountable. -/
theorem FreeBase.uncountable (h : FreeBase p B) : ¬ B.Countable := by
  intro hc
  obtain ⟨b, hb, -⟩ := h.refine univ univ_mem
  obtain ⟨f, he⟩ := hc.exists_eq_range ⟨b, hb⟩
  have hi (n) : (f n).Infinite := by
    intro hf
    have hm : (f n)ᶜ ∈ p := h.free hf.compl_mem_cofinite
    exact Ultrafilter.compl_notMem_iff.mpr (h.large _ (he.symm.subset (mem_range_self n))) hm
  choose T ht hs using fun n ↦ (hi n).exists_subset_card_eq (2 * n + 2)
  obtain ⟨I, hI⟩ := matching T (fun n ↦ (hs n).ge)
  have aux (J : Set ℕ) (hj : ∀ i, ∃ n ∈ J, n ∈ T i) : J ∈ p := by
    apply h.mem
    intro b' hb'
    obtain ⟨i, rfl⟩ := he.subset hb'
    obtain ⟨n, hn, hn'⟩ := hj i
    exact ⟨n, hn, ht i hn'⟩
  exact Ultrafilter.compl_notMem_iff.mpr (aux I fun i ↦ (hI i).1) (aux Iᶜ fun i ↦ (hI i).2)

/-- Each free base bounds the ultrafilter number from above. -/
theorem FreeBase.bound (h : FreeBase p B) : ultrafilterNumber ≤ #B :=
  csInf_le' ⟨p, B, h, rfl⟩

/-- The least possible size is attained. -/
theorem exists_base :
    ∃ (p : Ultrafilter ℕ) (B : Set (Set ℕ)), FreeBase p B ∧ #B = ultrafilterNumber := by
  change ultrafilterNumber ∈
    {κ | ∃ (p : Ultrafilter ℕ) (B : Set (Set ℕ)), FreeBase p B ∧ #B = κ}
  let p := Ultrafilter.of (cofinite : Filter ℕ)
  exact csInf_mem ⟨_, p, p.sets,
    ⟨Ultrafilter.of_le _, fun _ h ↦ h, fun a h ↦ ⟨a, h, Subset.rfl⟩⟩, rfl⟩

/-- The ultrafilter number exceeds ℵ₀. -/
theorem aleph0_lt_ultrafilterNumber : ℵ₀ < ultrafilterNumber := by
  obtain ⟨p, B, h, he⟩ := exists_base
  exact he ▸ lt_of_not_ge (fun he' ↦ h.uncountable (le_aleph0_iff_set_countable.mp he'))

end TopologyByExample.PolarizedCovers
