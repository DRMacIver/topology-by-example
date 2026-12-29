/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSetWords
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.PointwiseCountableType
import Mathlib.Analysis.Real.Cardinality

/-!
# Compact subsets of the space of finite set words

A nonempty compact subspace has a closed point. Every neighbourhood of that
point contains one of its children. Countably many such children use only
countably many reals in their last letters, so a single new letter gives an
open neighbourhood of the compact set missing all those children.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteSetWords

private theorem exists_ray_avoiding (x : Space) (A : ℕ → Finset ℝ) :
    ∃ B, ∀ n, child x (A n) ∉ Ioi (child x B) := by
  have hs := countable_iUnion fun n ↦ (A n).finite_toSet.countable
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp (fun e ↦
    not_countable_univ (α := ℝ) (e ▸ hs))
  refine ⟨{r}, fun n hn ↦ hr (mem_iUnion.mpr ⟨n, ?_⟩)⟩
  exact (child_lt_child_iff.mp hn).le (Finset.mem_singleton_self r)

/-- No nonempty compact set in the word space has countable outer character. -/
theorem not_compactCountableCharacter : ¬HasCompactSetOfCountableCharacter Space := by
  rintro ⟨K, hne, hk, hgen⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : Nonempty K := hne.to_subtype
  obtain ⟨x, -, hx⟩ := isClosed_univ.exists_closed_singleton (univ_nonempty (α := K))
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hx.isOpen_compl
  have hxv : x.val ∉ V := by
    intro h
    have ht : x ∈ Subtype.val ⁻¹' V := h
    rw [he] at ht
    exact ht rfl
  obtain ⟨U, hu⟩ := (𝓝ˢ K).exists_antitone_basis
  choose A ha using fun n ↦ exists_child_mem (mem_nhdsSet_iff_forall.mp (hu.mem n) _ x.property)
  obtain ⟨B, hb⟩ := exists_ray_avoiding x.val A
  have hsub : K ⊆ Ioi (child x.val B) ∪ V := by
    intro y hy
    by_cases h : y = x.val
    · exact Or.inl (h.symm ▸ child_lt x.val B)
    right
    change (⟨y, hy⟩ : K) ∈ Subtype.val ⁻¹' V
    rw [he]
    exact fun e ↦ h (congrArg Subtype.val e)
  obtain ⟨n, hn⟩ := hu.mem_iff.mp (((isOpen_ray _).union hv).mem_nhdsSet.mpr hsub)
  rcases hn (ha n) with hr | hw
  · exact hb n hr
  exact hxv ((specializes_iff.mpr (child_lt x.val (A n)).le).mem_open hv hw)

/-- The word space fails pointwise countable type. -/
theorem not_pointwiseCountableType : ¬PointwiseCountableType Space := by
  intro h
  obtain ⟨K, hx, hk, hc⟩ := h ⟨[]⟩
  exact not_compactCountableCharacter ⟨K, ⟨_, hx⟩, hk, hc⟩

end TopologyByExample.FiniteSetWords
