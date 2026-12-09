/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.FinalCore
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.StepI
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Stone
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Selector
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Sharp
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Tree
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.UnionH

/-!
# `OCA_T` implies that every autohomeomorphism of `ℕ*` is trivial

This file assembles the argument. Given an autohomeomorphism `h` of `ℕ* = βℕ \ ℕ`, the map
`phiOf h` lifts the induced automorphism of `P(ℕ)/Fin` (`liftedAut_phiOf`). From `OCA_T` we get
`OCA#` (`ocaSharp_of_ocat`). With it, the tree lemma (`tree_branch_mem_Jsigma`), the partition
lemma (`mem_Jcont_of_Jsigma_partition`), and the inclusion `Jcont ⊆ Jca` (`Jcont_subset_Jca`)
show that the ideal `Jca` is not meagre and meets every perfect tree-like family
(`StepI.Jcont_meets_perfect`, `StepI.not_isMeagre_Jcont`). Together with the selector
dichotomy (`selector_dichotomy`), these give a single completely additive lifting
(`FinalCore.exists_addMap_lift_of`), and so `h` is trivial (`isTrivial_of_addMap`).

The theorem is due to B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between
reduced products*, arXiv:2307.06731 (cited from the arXiv preprint; Theorem 1, proved as
Theorem 4.1, for automorphisms of `P(ℕ)/Fin`, which correspond to autohomeomorphisms of `ℕ*` by
Stone duality). Their argument, which derives `OCA#` from `OCA_T` (Theorem 3.3), has the following
parts:

* the selector dichotomy (Proposition 3.7);
* `Jcont` meeting perfect families (Proposition 4.3);
* coherence (Lemmas 4.4 and 4.6);
* the recursion of Appendix A.

We follow all of these. They also use the tree lemma of Veličković, in the form of Farah,
arXiv:2412.09716, Lemma 3.4, which we follow too. Where they rely on results we could not
consult or did not formalize, we use arguments of our own:

* continuous liftings are completely additive (`Jcont_subset_Jca`);
* Lemma A.3 in a continuous form via a Kuratowski–Ulam argument, in place of the Novikov and
  Jankov–von Neumann uniformization theorems;
* a lexicographic-minimum selector in place of a Baire-measurable uniformization;
* a compactness argument in place of their uniformization in the last step, which uses that
  the homomorphism lifts an automorphism.

Two further differences: the ideal `Jsigma` is defined with countably many continuous functions
instead of countably many Borel functions, and only the case of automorphisms is formalized
(their Theorem 4.7, a decomposition theorem for arbitrary endomorphisms of `P(ℕ)/Fin`, is not).
The sources cited for the steps we replaced (Veličković's papers of 1986 and 1993, Farah's AMS
Memoir) were not consulted. The result itself is theirs and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN TopologyByExample.OpenProblems

/-- **De Bondt–Farah–Vignati.** Under `OCA_T`, every autohomeomorphism of `ℕ*` is trivial. -/
theorem trivial_of_ocat (hO : OCAT) (h : BetaNatRemainder ≃ₜ BetaNatRemainder) :
    IsTrivialBetaNatAutohomeo h := by
  have hS : OCASharp := ocaSharp_of_ocat hO
  have hA := liftedAut_phiOf h
  have hH := hA.toLiftedHom
  have hT : StepI.TreeProp (phiOf h) := fun 𝒥 => tree_branch_mem_Jsigma hS hH 𝒥
  have hP : StepI.PartitionProp (phiOf h) := fun A hd hX =>
    mem_Jcont_of_Jsigma_partition hH A hd hX
  obtain ⟨g, hg, hl⟩ := FinalCore.exists_addMap_lift_of hA
    (fun H hH' hm D hD => exists_infinite_subset_mem H hH' hm hD)
    (fun 𝒥 => (StepI.Jcont_meets_perfect hH hT hP 𝒥).imp fun _ hf => Jcont_subset_Jca hH hf)
    (fun hm => StepI.not_isMeagre_Jcont hH hT hP (hm.mono (Jcont_subset_Jca hH)))
    (selector_dichotomy hS _)
  exact isTrivial_of_addMap h g hg hl

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
