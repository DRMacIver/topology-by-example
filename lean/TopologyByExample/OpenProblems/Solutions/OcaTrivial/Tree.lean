/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.TreeHalf
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.CatStab

/-!
# Under `OCA#`, all but countably many branches of a perfect tree-like family lie in `Jsigma`

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` and a perfect tree-like almost disjoint family `𝒥`,
`OCA#` implies that the branches `𝒥.branch f` lying outside `Jsigma Φ` come from only countably
many sequences `f` (`tree_branch_mem_Jsigma`).

Proof: `OCA#` applied to the colourings `K0` on the space `XJ` (`TreeBasic`) gives a cover by
`K0`-free pieces with countable dense subsets; every `f` that is not the branch coordinate of one
of the countably many dense points has its branch in `Jsigma Φ` (`TreeHalf`), using the
stabilization result of Step D(f) (`mem_Jsigma_of_baireMeasurable`).

This is Lemma 3.4 of I. Farah, *Biba's trick, with applications*, arXiv:2412.09716 (preprint)
(Veličković's argument), for the ideal of finite sets, as used in B. De Bondt, I. Farah,
A. Vignati, *Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- **Step G** (Biba's Lemma 3.4 for the ideal of finite sets). Under `OCA#`, for a lifted
endomorphism `Φ` and a perfect tree-like family `𝒥`, only countably many branches of `𝒥` lie
outside `Jsigma Φ`. -/
theorem tree_branch_mem_Jsigma {Φ : Set ℕ → Set ℕ} (hO : OCASharp) (hΦ : LiftedHom Φ)
    (𝒥 : PerfectTL) : {f : ℕ → Bool | 𝒥.branch f ∉ Jsigma Φ}.Countable := by
  obtain ⟨cd⟩ := Tree.nonempty_coverData hO hΦ 𝒥
  refine (countable_iUnion fun n => (cd.D_countable n).image Tree.pF).mono fun f hf => ?_
  by_contra hnot
  refine hf (Tree.branch_mem_Jsigma_aux cd hΦ
    (fun Θ hΘ hcov => mem_Jsigma_of_baireMeasurable hΦ Θ hΘ hcov) fun n d hd hdf => hnot ?_)
  exact mem_iUnion.2 ⟨n, d, hd, hdf⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
