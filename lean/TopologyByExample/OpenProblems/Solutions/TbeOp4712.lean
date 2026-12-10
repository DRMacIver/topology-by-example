/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools

/-!
# TBE-OP-4712: weakly infinite-dimensional spaces are `𝒦`-weakly infinite-dimensional

We prove `QagtPartQ1.FedorchukWidSubsetKWid`, recorded from V. V. Fedorchuk, *Questions on
dimensions modulo simplicial complexes. II. Infinite-dimensional spaces*, Questions Answers Gen.
Topology 28 (2010) 27–53, Question 2.1 (the source was read): is every weakly
infinite-dimensional space `𝒦`-weakly infinite-dimensional?

In the source `𝒦` is a class of finite simplicial complexes, and `X` is `𝒦`-wid when every
infinite sequence of complexes from `𝒦` is inessential in `X` (Definitions 2.6 and 2.7 there).
The catalogue statement fixes one complex `K` for all stages. We prove the general form
`inessential_of_isWeaklyInfiniteDimensional`: in a weakly infinite-dimensional normal space every
infinite sequence of finite simplicial complexes is inessential. This answers the question for
every class of complexes, and `proved` is its case of a constant sequence.

Fix a vertex `vₙ` of the `n`-th complex; every non-face contains a vertex other than `vₙ`. At
stage `n`, swell the closed family `F n` to an open family `O n` with the same empty non-face
intersections (`TbeOp1242.exists_open_swelling`). Weak infinite-dimensionality applied to the
pairs `Aₙ = ⋃ i, F n i` and `Bₙ = (⋃ i, O n i)ᶜ` gives disjoint open `Gₙ ⊇ Aₙ`, `Hₙ ⊇ Bₙ` with
`⋃ n, (Gₙ ∪ Hₙ) = X`. Put `U n i = Gₙ ∩ O n i` for `i ≠ vₙ` and `U n vₙ = (Gₙ ∩ O n vₙ) ∪ Hₙ`:
the vertex `vₙ` absorbs `Hₙ`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. It is short and elementary; no published source
recording it was found, it is not claimed as new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4712

open TopologyByExample.OpenProblems.QagtPartQ1

/-- In a weakly infinite-dimensional normal space, every infinite sequence `(Kₙ)` of finite
simplicial complexes is inessential (Fedorchuk's Definition 2.6 in part II): for closed families
`F n` whose nerves lie in `Kₙ` there are open enlargements `U n` whose nerves lie in `Kₙ`, with
`⋃ n, ⋃ i, U n i` the whole space. -/
theorem inessential_of_isWeaklyInfiniteDimensional {m : ℕ → ℕ}
    {K : ∀ n, Set (Finset (Fin (m n)))} (hK : ∀ n, IsSimplicialComplex (m n) (K n))
    {X : Type} [TopologicalSpace X] [NormalSpace X] (hW : IsWeaklyInfiniteDimensional X)
    (F : ∀ n, Fin (m n) → Set X)
    (hF : ∀ n, (∀ i, IsClosed (F n i)) ∧ ∀ s : Finset (Fin (m n)), s ∉ K n →
      (⋂ i ∈ s, F n i) = ∅) :
    ∃ U : ∀ n, Fin (m n) → Set X,
      (∀ n, (∀ i, IsOpen (U n i) ∧ F n i ⊆ U n i) ∧
        ∀ s : Finset (Fin (m n)), s ∉ K n → (⋂ i ∈ s, U n i) = ∅) ∧
      ⋃ n, ⋃ i, U n i = univ := by
  classical
  let v : ∀ n, Fin (m n) := fun n ↦ ⟨0, (hK n).1⟩
  have hv : ∀ n, ∀ s : Finset (Fin (m n)), s ∉ K n → ∃ i ∈ s, i ≠ v n := by
    intro n s hs
    by_contra h
    simp only [not_exists, not_and, not_not] at h
    exact hs ((hK n).2.2 _ ((hK n).2.1 (v n)) s fun i hi ↦ Finset.mem_singleton.2 (h i hi))
  have swell : ∀ n, ∃ O : Fin (m n) → Set X, (∀ i, IsOpen (O i) ∧ F n i ⊆ O i) ∧
      ∀ s : Finset (Fin (m n)), s ∉ K n → (⋂ i ∈ s, O i) = ∅ := by
    intro n
    obtain ⟨O, hOo, hFO, -, hOn⟩ := TbeOp1242.exists_open_swelling (F n) (fun _ ↦ univ)
      (hF n).1 (fun _ ↦ isOpen_univ) (fun _ ↦ subset_univ _)
    refine ⟨O, fun i ↦ ⟨hOo i, hFO i⟩, fun s hs ↦ ?_⟩
    exact eq_empty_of_subset (iInter₂_mono fun i _ ↦ subset_closure) (hOn s ((hF n).2 s hs))
  choose O hO hOK using swell
  unfold IsWeaklyInfiniteDimensional at hW
  obtain ⟨G, H, hGH, hcov⟩ := hW (fun n ↦ ⋃ i, F n i) (fun n ↦ (⋃ i, O n i)ᶜ) fun n ↦
    ⟨isClosed_iUnion_of_finite fun i ↦ (hF n).1 i,
      (isOpen_iUnion fun i ↦ (hO n i).1).isClosed_compl,
      disjoint_compl_right_iff_subset.2 (iUnion_mono fun i ↦ (hO n i).2)⟩
  have hFG : ∀ n i, F n i ⊆ G n := fun n i ↦
    (subset_iUnion (F n) i).trans (hGH n).2.2.2.1
  refine ⟨fun n i ↦ if i = v n then (G n ∩ O n i) ∪ H n else G n ∩ O n i,
    fun n ↦ ⟨fun i ↦ ⟨?_, ?_⟩, fun s hs ↦ ?_⟩, ?_⟩
  · have hGO : IsOpen (G n ∩ O n i) := (hGH n).1.inter (hO n i).1
    dsimp only
    split_ifs
    exacts [hGO.union (hGH n).2.1, hGO]
  · have hsub : F n i ⊆ G n ∩ O n i := subset_inter (hFG n i) (hO n i).2
    dsimp only
    split_ifs
    exacts [hsub.trans subset_union_left, hsub]
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hxs : ∀ i ∈ s, x ∈ if i = v n then (G n ∩ O n i) ∪ H n else G n ∩ O n i :=
      fun i hi ↦ mem_iInter₂.1 hx i hi
    by_cases hxH : x ∈ H n
    · obtain ⟨j, hj, hjv⟩ := hv n s hs
      have hxj := hxs j hj
      simp only [hjv, ↓reduceIte] at hxj
      exact (hGH n).2.2.1.le_bot ⟨hxj.1, hxH⟩
    · have hxO : x ∈ ⋂ i ∈ s, O n i := by
        refine mem_iInter₂.2 fun i hi ↦ ?_
        have hxi := hxs i hi
        split_ifs at hxi
        · exact (hxi.resolve_right hxH).2
        · exact hxi.2
      rw [hOK n s hs] at hxO
      exact hxO
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∉ ⋂ n, (G n ∪ H n)ᶜ := by rw [hcov]; exact notMem_empty x
    simp only [mem_iInter, mem_compl_iff, not_forall, not_not] at hx
    obtain ⟨n, hxn⟩ := hx
    refine mem_iUnion.2 ⟨n, ?_⟩
    rcases hxn with hxG | hxH
    · have hxB : x ∉ (⋃ i, O n i)ᶜ := fun hB ↦
        (hGH n).2.2.1.le_bot ⟨hxG, (hGH n).2.2.2.2 hB⟩
      rw [notMem_compl_iff] at hxB
      obtain ⟨i, hi⟩ := mem_iUnion.1 hxB
      refine mem_iUnion.2 ⟨i, ?_⟩
      dsimp only
      split_ifs
      exacts [Or.inl ⟨hxG, hi⟩, ⟨hxG, hi⟩]
    · exact mem_iUnion.2 ⟨v n, by simp [hxH]⟩

/-- **TBE-OP-4712.** Every weakly infinite-dimensional normal `T₁` space is `K`-weakly
infinite-dimensional for every finite simplicial complex `K`. -/
theorem proved : FedorchukWidSubsetKWid := by
  intro m K X _ hK hN hT hW
  exact ⟨hN, hT, fun F hF ↦
    inessential_of_isWeaklyInfiniteDimensional (m := fun _ ↦ m) (K := fun _ ↦ K)
      (fun _ ↦ hK) hW F hF⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4712
