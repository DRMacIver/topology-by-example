/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.Dimension.SipachevaTargets
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageSipacheva

/-!
# TBE-OP-1502: preimages of subgroups under maps onto metrizable groups need not be Lindelöf

We disprove `At5110PreimageSubgroupMetrizableQuotientLindelofGroup` (Open Problem 5.1.10 of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, 2008): there are a
Lindelöf Hausdorff topological group `G`, a continuous surjective homomorphism `f` of `G` onto a
metrizable topological group `K`, and a subgroup `M` of `K` such that `f⁻¹(M)` is not Lindelöf.

**The example.** Let `G₁ = LinFreeBoolean wageC₁` and `K = CantorFreeBoolean`, the pair of groups
of the library's version of Sipacheva's construction, and `M = supportSubgroup wageS₂ ≤ K`. Put
`G = G₁ × K` and `f = Prod.snd`.

* `G` is Lindelöf, as the product of a Lindelöf space and a `σ`-compact one; it is a Hausdorff
  topological group.
* `K` is a second-countable Hausdorff topological group, hence metrizable.
* `f⁻¹(M)` maps continuously onto `G₁ × M`. If it were Lindelöf, then so would be the
  nonarchimedean group `G₁ × M`, which would then be strongly zero-dimensional (a Lindelöf group
  is `ℝ`-factorizable, and an `ℝ`-factorizable nonarchimedean group is strongly
  zero-dimensional). But `G₁ × M` retracts onto `wageC₁ × wageS₂`, which is not strongly
  zero-dimensional.

## Status of this result

No published source recording this answer to Problem 5.1.10 was found; M. Tkachenko's 2019
report on solutions to the book's open problems, read directly, does not list Problem 5.1.10.
The deduction above is our own, assembled from known ingredients: O. Sipacheva's pair of groups
and retraction (arXiv:2303.08878, a preprint), M. Wage's spaces (1978) in place of the spaces
Sipacheva takes from Charalambous's book, Tkachenko's theorem that Lindelöf groups are
`ℝ`-factorizable, and the strong zero-dimensionality of `ℝ`-factorizable nonarchimedean groups.
The proof in the library that the product of Wage's spaces is not strongly zero-dimensional
follows a reconstruction, not a published proof (see `Dimension/WageExample.lean`). The result is
not claimed to be new: it may well be known or folklore. It has not been checked by a human. The
book itself was not consulted; the wording of Problem 5.1.10 is taken from the project's
catalogue of open problems.

## References

* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Open Problem 5.1.10.
* M. Tkachenko, *Report on solutions to open problems from the book "Topological Groups and
  Related Structures"*, Questions Answers Gen. Topology 37 (2019), 47–64.
* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878.
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Function
open TopologyByExample.FreeBoolean TopologyByExample.Dimension

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1502

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.Dimension.Wage TopologyByExample.Dimension.SipachevaReduction

/-- **TBE-OP-1502** fails: in `LinFreeBoolean wageC₁ × CantorFreeBoolean`, the preimage of
`supportSubgroup wageS₂` under the second projection is not Lindelöf. -/
theorem disproved : ¬ At5110PreimageSubgroupMetrizableQuotientLindelofGroup := by
  intro h
  obtain ⟨_, hL, s, r, hs, hr, hrs⟩ := exists_retraction sipachevaSpaces_wage
  have : LindelofSpace (LinFreeBoolean wageC₁ × CantorFreeBoolean) :=
    lindelofSpace_prod_of_sigmaCompactSpace
  have : MetrizableSpace CantorFreeBoolean := metrizableSpace_of_t3_secondCountable _
  let f : LinFreeBoolean wageC₁ × CantorFreeBoolean →* CantorFreeBoolean := MonoidHom.snd _ _
  have hP := h _ _ f (supportSubgroup wageS₂) inferInstance inferInstance inferInstance
    inferInstance inferInstance continuous_snd Prod.snd_surjective
  -- transfer Lindelöfness to `G₁ × M`
  let e : ↥((f : _ → CantorFreeBoolean) ⁻¹' (supportSubgroup wageS₂ : Set CantorFreeBoolean)) →
      LinFreeBoolean wageC₁ × supportSubgroup wageS₂ := fun p => (p.val.1, ⟨p.val.2, p.property⟩)
  have he : Continuous e := by fun_prop
  have hes : Surjective e := fun q => ⟨⟨(q.1, q.2.val), q.2.property⟩, rfl⟩
  have : NonarchimedeanGroup (supportSubgroup wageS₂) := nonarchimedeanGroup_subgroup _
  have : LindelofSpace (LinFreeBoolean wageC₁ × supportSubgroup wageS₂) :=
    by
    have := (isLindelof_univ (X := _)).image he
    rw [image_univ, hes.range_eq] at this
    exact ⟨this⟩
  exact not_stronglyZeroDimensional_wage
    (StronglyZeroDimensional.of_retract stronglyZeroDimensional_of_lindelofSpace hs hr hrs)

end TopologyByExample.OpenProblems.Solutions.TbeOp1502
