/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Submatrix
public import TopologyByExample.Theorems.Transversal.Embedding
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Thinning against one piece of a cover

If no convergent set takes infinitely many points from infinitely many
rows, use the partial dichotomy inside one subspace to eliminate partial
transversals supported there. Rows with finite trace simply discard it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

/-- A single thinning eliminates every convergent partial transversal
living in a given subspace with the partial dichotomy. -/
theorem PartialAt.eliminate {K : Set X} {hx : x ∈ K}
    (h : PartialAt (⟨x, hx⟩ : K)) (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (hn : ∀ A, Converges x A → {i | (s i ∩ A).Infinite}.Finite) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ A ⊆ K, Converges x A → {i | (t i ∩ A).Nonempty}.Finite := by
  classical
  let J := {i | (s i ∩ K).Infinite}
  rcases J.finite_or_infinite with hf | hi
  · let t i := if i ∈ J then s i else s i \ K
    refine ⟨t, fun i ↦ ?_, fun i ↦ ?_, fun A ha _ ↦ hf.subset ?_⟩
    · unfold t
      split
      · exact Subset.rfl
      · exact sdiff_subset
    · by_cases hj : i ∈ J
      · simpa only [t, ite_eq_left hj] using (hs i).2.1
      rw [show t i = s i \ K from ite_eq_right hj]
      exact ((hs i).2.1.sdiff (not_infinite.mp hj)).mono
        fun z (hz : z ∈ s i \ (s i ∩ K)) ↦ ⟨hz.1, fun h ↦ hz.2 ⟨hz.1, h⟩⟩
    rintro i ⟨z, hz, hm⟩
    by_contra hj
    rw [show t i = s i \ K from ite_eq_right hj] at hz
    exact hz.2 (ha hm)
  have : Infinite J := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ J) := nonempty_equiv_of_countable
  let f : ℕ → ℕ := fun i ↦ e i
  have hin : Injective f := Subtype.val_injective.comp e.injective
  let r i := s (f i) ∩ K
  have hsub (i) : r i ⊆ s (f i) := inter_subset_left
  have hr : Rows x r := fun i ↦ ⟨(hs _).1.mono (hsub i), (e i).property,
    (hs _).2.2.subset (hsub i)⟩
  have hdis : Pairwise (Disjoint on r) :=
    fun i j hij ↦ (hd (hin.ne hij)).mono (hsub i) (hsub j)
  have bad : ¬ ∃ A, Converges x A ∧ Captures r A .three := by
    rintro ⟨A, ha, hc⟩
    apply hc
    refine ((hn _ ha).preimage hin.injOn).subset fun i him ↦ ?_
    exact Set.Infinite.mono (inter_subset_inter (hsub i) Subset.rfl) him
  have ho := mt (h.on_matrix hr hdis IsEmbedding.subtypeVal rfl
    (fun _ z hz ↦ ⟨⟨z, hz.2⟩, rfl⟩)) bad
  push Not at ho
  obtain ⟨u, hu, hiu, he⟩ := ho
  let t i := extend f u (fun j ↦ s j \ K) i
  have eq (i) : t (f i) = u i := hin.extend_apply _ _ i
  have outside (i) (hm : i ∉ range f) : t i = s i \ K :=
    extend_apply' _ _ i hm
  have hh (i) : t i ⊆ s i ∧ (t i).Infinite := by
    by_cases hm : i ∈ range f
    · obtain ⟨j, rfl⟩ := hm
      rw [eq]
      exact ⟨(hu j).trans (hsub j), hiu j⟩
    rw [outside i hm]
    have hj : i ∉ J := fun hij ↦ hm
      ⟨e.symm ⟨i, hij⟩, congrArg Subtype.val (e.apply_symm_apply ⟨i, hij⟩)⟩
    exact ⟨sdiff_subset, ((hs i).2.1.sdiff (not_infinite.mp hj)).mono
      fun z (hz : z ∈ s i \ (s i ∩ K)) ↦ ⟨hz.1, fun h ↦ hz.2 ⟨hz.1, h⟩⟩⟩
  refine ⟨t, fun i ↦ (hh i).1, fun i ↦ (hh i).2, fun A ha hl ↦ ?_⟩
  have hfin : {j | (u j ∩ A).Nonempty}.Finite := not_infinite.mp (he A hl)
  apply (hfin.image f).subset
  rintro i ⟨z, hz, hm⟩
  have hinf : i ∈ range f := by
    by_contra hout
    rw [outside i hout] at hz
    exact hz.2 (ha hm)
  obtain ⟨j, rfl⟩ := hinf
  rw [eq] at hz
  exact ⟨j, ⟨z, hz, hm⟩, rfl⟩

end TopologyByExample.Alpha
