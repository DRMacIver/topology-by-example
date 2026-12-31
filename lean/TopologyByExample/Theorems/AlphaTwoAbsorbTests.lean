/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoAbsorbRules
import TopologyByExample.Theorems.TinyBundle071
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable families of compact sets meeting convergent sequences

A compact set absorbing sequences at the identity in an α₄ group
can be obtained from a countable family of compact sets, one of which
meets the sequence frequently. It suffices to have such a family
separately for every closed separable subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Absorber

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- In an α₄ space, if each sequence converging to x meets some test set
frequently, a finite union of test sets eventually contains every such sequence. -/
theorem finite_tests {X : Type u} [TopologicalSpace X] [Space .four X] (x : X)
    (K : ℕ → Set X)
    (hit : ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) → ∃ i, ∃ᶠ n in atTop, s n ∈ K i) :
    ∃ m : ℕ, ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) →
      ∀ᶠ n in atTop, s n ∈ ⋃ i ≤ m, K i := by
  by_contra h
  have bad (m : ℕ) : ∃ s : ℕ → X, Tendsto s atTop (𝓝 x) ∧
      ∀ n, s n ∉ ⋃ i ≤ m, K i := by
    obtain ⟨s, hn⟩ := not_forall.mp (fun hm ↦ h ⟨m, hm⟩)
    obtain ⟨hs, hb⟩ := not_imp.mp hn
    obtain ⟨f, hf, he⟩ := extraction_of_frequently_atTop (not_eventually.mp hb)
    exact ⟨s ∘ f, hs.comp hf.tendsto_atTop, fun n ↦ he n⟩
  choose s hs he using bad
  obtain ⟨i, j, hi, ht⟩ := sequence_diagonal hs
  obtain ⟨a, ha⟩ := hit _ ht
  have he' : ∀ᶠ n in atTop, a ≤ i n := hi.tendsto_atTop.eventually (eventually_ge_atTop a)
  obtain ⟨n, hn, hle⟩ := (ha.and_eventually he').exists
  exact he (i n) (j n) (mem_iUnion.mpr ⟨a, mem_iUnion.mpr ⟨hle, hn⟩⟩)

variable [T2Space G] [Space .four G]

/-- It suffices to meet each null sequence frequently in one compact set
from a countable family. -/
theorem one_of_tests (K : ℕ → Set G) (hc : ∀ i, IsCompact (K i))
    (hit : ∀ s : ℕ → G, Tendsto s atTop (𝓝 1) → ∃ i, ∃ᶠ n in atTop, s n ∈ K i) :
    Space .one G := by
  obtain ⟨m, hm⟩ := finite_tests 1 K hit
  exact one_of_absorption ((finite_Iic m).isCompact_biUnion fun i _ ↦ hc i) hm

/-- The compact tests may depend on a closed separable subgroup. -/
theorem one_of_local_tests (test : ∀ H : Subgroup G, IsClosed (H : Set G) → SeparableSpace H →
    ∃ K : ℕ → Set H, (∀ i, IsCompact (K i)) ∧
      ∀ s : ℕ → H, Tendsto s atTop (𝓝 1) → ∃ i, ∃ᶠ n in atTop, s n ∈ K i) :
    Space .one G := by
  apply closed_separable_iff.mpr
  intro C _ _
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense C
  let H := Subgroup.closure (Subtype.val '' D)
  let L := H.topologicalClosure
  have : Countable (H : Set G) :=
    (SatD.countable_closure_subgroup (hd.image Subtype.val)).to_subtype
  have hsep : SeparableSpace L :=
    ((denseRange_inclusion_iff (subset_closure (s := (H : Set G)))).mpr Subset.rfl).separableSpace'
  have hCL : C ⊆ (L : Set G) := by
    have hs : Subtype.val '' D ⊆ (H : Set G) := Subgroup.subset_closure
    exact fun x hx ↦ closure_mono hs (closure_subtype.mp (hdense ⟨x, hx⟩))
  have : Space .four L := of_embedding IsEmbedding.subtypeVal
  obtain ⟨K, hk, hh⟩ := test L H.isClosed_topologicalClosure hsep
  have : Space .one L := one_of_tests K hk hh
  exact of_embedding (IsEmbedding.inclusion hCL)

end TopologyByExample.Alpha.Absorber
