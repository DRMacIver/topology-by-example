/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Replies
public import TopologyByExample.Theorems.AlphaCompatibility.Sums
public import TopologyByExample.Theorems.AlphaReplacement.Universal

/-!
# Compact factors for families of sets of replies

For a nonempty family take the compactified sum of the spaces for
its members. Each such factor lies in the fourth gap and fails
Fréchet–Urysohn selection. The countability threshold for sequentiality
and strong fan tightness of its products is independent of the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Companion CompactSum

/-- All factors in the simultaneous realization have these properties. -/
structure Fourth (X : Type) [TopologicalSpace X] : Prop extends Replacement.Bounds X where
  /-- Every factor has α₄. -/
  four : Space .four X
  /-- Each lies strictly below α₃. -/
  not_three : ¬Space .three X
  /-- All fail Fréchet–Urysohn selection. -/
  not_frechet : ¬FrechetUrysohnSpace X

variable {I : Type} {K : I → Type} [∀ i, TopologicalSpace (K i)]

/-- A failure of α₃ requires an infinite space. -/
theorem Fourth.infinite {X : Type} [TopologicalSpace X] (h : Fourth X) : Infinite X := by
  constructor
  intro hf
  apply h.not_three
  constructor
  intro x s hs
  exact ((hs 0).2.1 (Set.toFinite _)).elim

/-- The four accompanying properties of products have fixed answers. -/
theorem Fourth.products (h : ∀ i, Fourth (K i)) : ProductFacts I (∀ i, K i) := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have hi i := (h i).infinite
  have hs i := (h i).properties.2.2
  exact productFacts (fun i ↦ (h i).not_frechet)

/-- The nonempty sum of at most two to the continuum many compact
witnesses gives a fourth-gap compactum with at most one extra layer. -/
theorem sum [Nonempty I] (hi : #I ≤ 2 ^ 𝔠) (h : ∀ i, CompactWitness (K i)) :
    Fourth (SumSpace K) := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have hu := (Cardinal.cantor 𝔠).le
  let i := Classical.arbitrary I
  refine ⟨⟨inferInstance, inferInstance, size_le (aleph0_le_continuum.trans hu) hi
    (fun j ↦ (h j).size.le.trans hu), height (n := 3) fun j ↦ (h j).third⟩,
    CompactSum.space_iff.mpr (fun j ↦ (h j).four),
    fun he ↦ (h i).not_three (CompactSum.space_iff.mp he i), fun hf ↦ ?_⟩
  exact (h i).not_frechet (embedding (K := K) i).isInducing.frechetUrysohnSpace

/-- Even the family of all possible sets of replies is small enough. -/
theorem choice_size : #Choice ≤ 2 ^ 𝔠 := by
  apply (mk_subtype_le _).trans_eq
  rw [mk_set, Reply, mk_set_nat]

/-- The factor associated with a family of nonempty sets. -/
abbrev Factor (K : I → Type) (F : Set I) := SumSpace (fun a : F ↦ K a.val)

/-- Every nonempty family gives a closed retract of the common compactum. -/
theorem factor {M : Choice → Type} [∀ i, TopologicalSpace (M i)]
    (h : ∀ i, CompactWitness (M i)) {F : Set Choice} (hf : F.Nonempty) :
    Fourth (Factor M F) ∧ ∃ (e : Factor M F → SumSpace M) (r : SumSpace M → Factor M F),
      IsClosedEmbedding e ∧ Continuous r ∧ LeftInverse r e := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have : Nonempty F := hf.to_subtype
  exact ⟨sum ((mk_set_le F).trans choice_size) (fun a ↦ h a), retract M F⟩

end TopologyByExample.Alpha.Compatibility
