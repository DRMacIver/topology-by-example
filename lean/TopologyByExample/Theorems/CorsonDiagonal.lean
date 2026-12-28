/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiagonalCover
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Metrizability of Corson compact spaces with a small diagonal

Choose a maximal family of pairs with disjoint sets of differences
in a Σ-product. Its coordinates suffice to separate points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function TopologicalSpace

namespace TopologyByExample.SmallDiagonal

variable {X I : Type*} [TopologicalSpace X] [CompactSpace X]

/-- A separating family with countably many differences per pair reduces
to a countable separating family. -/
theorem countable_projection (h : SmallDiagonal X) {Y : Type*} [TopologicalSpace Y]
    [T2Space Y] {f : X → I → Y} (hf : Continuous f) (hi : Injective f)
    (hc : ∀ x y, {i | f x i ≠ f y i}.Countable) :
    ∃ D : Set I, D.Countable ∧ Injective (fun x : X ↦ fun i : D ↦ f x i) := by
  let B (p : X × X) := {i | f p.1 i ≠ f p.2 i}
  let A := (diagonal X)ᶜ
  obtain ⟨S, hs, hm⟩ := zorn_subset {S : Set (X × X) | S ⊆ A ∧ S.PairwiseDisjoint B} (by
    intro C hC ht
    refine ⟨⋃₀ C, ⟨sUnion_subset fun _ hu ↦ (hC hu).1,
      (pairwise_sUnion ht.directedOn).mpr fun _ hu ↦ (hC hu).2⟩,
      fun _ hu ↦ subset_sUnion_of_mem hu⟩)
  have hS : S.Countable := h.countable_disjoint_differences hf hi (fun _ hp ↦ hs.1 hp) hs.2
  let D := ⋃ p ∈ S, B p
  refine ⟨D, hS.biUnion fun p _ ↦ hc p.1 p.2, fun x y he ↦ ?_⟩
  by_contra hn
  have hd (p : X × X) (hp : p ∈ S) : Disjoint (B p) (B (x, y)) := by
    refine disjoint_left.mpr fun i hip hin ↦ ?_
    exact hin (congrFun he ⟨i, mem_iUnion₂.mpr ⟨p, hp, hip⟩⟩)
  have hg : insert (x, y) S ⊆ A ∧ (insert (x, y) S).PairwiseDisjoint B :=
    ⟨insert_subset hn hs.1, hs.2.insert fun p hp _ ↦ (hd p hp).symm⟩
  have hx := hm hg (subset_insert (x, y) S) (mem_insert _ _)
  apply hn
  apply hi
  funext i
  by_contra hn'
  exact disjoint_left.mp (hd _ hx) (show i ∈ B (x, y) from hn') hn'

omit [CompactSpace X] in
/-- Every Corson compact space with a small diagonal is metrizable. -/
theorem metrizable_of_corson [hK : CorsonCompactSpace X] (h : SmallDiagonal X) :
    MetrizableSpace X := by
  obtain ⟨hk, ht, Γ, e, he, hs⟩ := hK.out
  have hc (x y : X) : {i | e x i ≠ e y i}.Countable := by
    apply ((hs x).union (hs y)).mono
    intro i hn
    by_cases hx : e x i = 0
    · exact Or.inr fun hy ↦ hn (hx.trans hy.symm)
    exact Or.inl hx
  obtain ⟨D, hd, hi⟩ := h.countable_projection he.continuous he.injective hc
  have : Countable D := hd.to_subtype
  have hf : Continuous (fun x : X ↦ fun i : D ↦ e x i) :=
    continuous_pi fun i ↦ (continuous_apply i.val).comp he.continuous
  have : SecondCountableTopology X := (hf.isClosedEmbedding hi).isEmbedding.secondCountableTopology
  exact metrizableSpace_of_t3_secondCountable X

end TopologyByExample.SmallDiagonal
