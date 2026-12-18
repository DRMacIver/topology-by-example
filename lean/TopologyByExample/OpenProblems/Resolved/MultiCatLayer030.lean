/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Topology.Algebra.Group.Defs
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Algebra.Nonarchimedean.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer029
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer034

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer030`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Dimension/SipachevaProduct.lean
section _Consolidated_001

/-!
# A Lindelöf group times a precompact group that is not `ℝ`-factorizable

For spaces `C₁` and `S₂` with the properties of `SipachevaSpaces`, O. Sipacheva's groups
`G₁ = LinFreeBoolean C₁` (Lindelöf and Hausdorff) and `H = supportSubgroup S₂` (a subgroup of the
Cantor group, hence precompact and Hausdorff) have a product that is not `ℝ`-factorizable
(`not_isRFactorizableGroup_prod`). Wage's spaces provide such `C₁` and `S₂`
(`Wage.sipachevaSpaces_wage`), so `exists_lindelof_precompact_not_isRFactorizableGroup` gives a
Lindelöf Hausdorff group and a precompact Hausdorff group with a non-`ℝ`-factorizable product.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025), main theorem and Lemma 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable {C₁ : Type} [TopologicalSpace C₁] {S₂ : Set (ℕ → Bool)}

/-- Sipacheva's group `G₁` is Hausdorff and Lindelöf, and `G₁ × H` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod (h : SipachevaSpaces C₁ S₂) :
    T2Space (LinFreeBoolean C₁) ∧ LindelofSpace (LinFreeBoolean C₁) ∧
      ¬ IsRFactorizableGroup (LinFreeBoolean C₁ × supportSubgroup S₂) := by
  obtain ⟨_, hL, s, r, hs, hr, hrs⟩ := exists_retraction h
  have := nonarchimedeanGroup_subgroup (supportSubgroup S₂)
  exact ⟨inferInstance, hL, not_isRFactorizableGroup_of_retract h.not_stronglyZeroDimensional
    hs hr hrs⟩

/-- **A Lindelöf group and a precompact group with a non-`ℝ`-factorizable product.** -/
theorem exists_lindelof_precompact_not_isRFactorizableGroup :
    ∃ (G H : Type) (_ : Group G) (_ : Group H) (_ : TopologicalSpace G)
      (_ : TopologicalSpace H), IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧
      IsPrecompactGroup H ∧ T2Space H ∧ ¬ IsRFactorizableGroup (G × H) := by
  obtain ⟨h1, h2, h3⟩ := not_isRFactorizableGroup_prod Wage.sipachevaSpaces_wage
  exact ⟨_, _, _, _, _, _, inferInstance, h1, h2,
    isPrecompactGroup_supportSubgroup Wage.wageS₂, inferInstance, h3⟩

end TopologyByExample.Dimension.SipachevaReduction

end

end _Consolidated_001

-- Source: TbeOp0201.lean
section _Consolidated_002

/-!
# Hrušák's `⁺`-Ramsey MAD family problem (TBE-OP-0201)

There is, in ZFC, a maximal almost disjoint family on `ℕ` whose ideal is `⁺`-Ramsey: every tree
on `ℕ` all of whose successor sets are positive has a branch with positive range. This is the
theorem of O. Guzmán-González (*There is a `+`-Ramsey MAD family*, Israel J. Math. 229 (2019)).

The proof splits into two cases. If `𝔞 < 𝔡`, a MAD family of size `𝔞` is `⁺`-Ramsey
(`exists_mad_plusRamsey_of_lt`). If `𝔡 ≤ 𝔞`, a family is built by a recursion of length `𝔠` using
Shelah's codes (`exists_mad_plusRamsey_of_le`). The development is in the directory
`Solutions/TbeOp0201/`.

The argument follows Guzmán-González's strategy with some changes. The cases are split at `𝔡`
rather than at the splitting number `𝔰`, so the codes are indexed by the ordinals below `𝔡` and an
`ω`-splitting family of size `𝔡`, obtained from a dominating family, takes the place of the
splitting families of size `𝔰` used in the paper. The case `𝔞 < 𝔡` is proved directly rather than
through Miller-indestructibility, and the open game on Miller trees is replaced by ordinal ranks of
a least fixed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- **Guzmán-González.** Hrušák's problem has a positive answer in ZFC: there is a `⁺`-Ramsey
MAD family. -/
theorem proved : Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily := by
  obtain ⟨𝒜, hmad, hR⟩ := exists_mad_plusRamsey
  exact hrusak0201_of hmad hR

end TopologyByExample.OpenProblems.Solutions.TbeOp0201

end

end _Consolidated_002

-- Source: TbeOp0243.lean
section _Consolidated_003

/-!
# Covering dimension is not monotone on subgroups

Dikranjan and Shakhmatov (*Open Problems in Topology II*, 2007, ch. 41, Problem 5) ask whether
`dim H ≤ dim G` for every subgroup `H` of a Hausdorff topological group `G`, where `dim` is the
cozero (Katětov) covering dimension. O. Sipacheva answered it negatively (arXiv:2303.04593;
arXiv:2507.14889, Theorem 3). We disprove
`TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity` with `n = 0`, using her groups:
`G₁ = B^lin(C₁)` is Lindelöf and `K` is a σ-compact, second-countable topology on the free Boolean
group of the Cantor set, so `G₁ × K` is Lindelöf and has cozero covering dimension `0`; its
subgroup `G₁ × H`, where `H ≤ K` is generated by a subspace `S₂` of the Cantor set, retracts onto
`C₁ × S₂`, which is not strongly zero-dimensional.

The ambient group differs from Sipacheva's, who embeds free Boolean groups into products of
second-countable groups, uses Morita's product theorem, and shows that her subgroup is closed.
The subgroup `G₁ × H` used here is not shown to be closed; the catalogue statement, like the
question, concerns arbitrary subgroups.

## Relation to the published proof

The groups are Sipacheva's, but the Lean proof departs from her route in several places.

* The spaces. Sipacheva takes `C₁` and `S₂` from M. G. Charalambous, *Dimension Theory* (2019),
  Theorem 27.5 and Example 27.8; that book was not consulted. Here they are the spaces of
  M. Wage's Example 1 (1978), with T. Przymusiński's `n`-cardinality condition added so that all
  finite powers of `C₁` are Lindelöf (`Dimension/WageExample.lean`). Wage does not give the proof
  that `C₁ × S₂` is not strongly zero-dimensional; the argument formalized here follows a
  reconstruction produced by an OpenAI Codex literature run, checked by hand and then formalized,
  and is not a transcription of a published proof.
* The obstruction. Sipacheva concludes through z-embedded subspaces (Hernández–Sanchis–Tkachenko
  2000; Charalambous, Theorem 11.22) and Morita's product theorem (1973), which were not
  consulted. Here it is proved directly that an `ℝ`-factorizable group whose identity has a
  neighbourhood base of open subgroups is strongly zero-dimensional
  (`Dimension.stronglyZeroDimensional_of_isRFactorizableGroup`), and strong zero-dimensionality
  passes to retracts.
* The retraction of `G₁` onto `C₁` is that of Gartside, Reznichenko and Sipacheva (1997,
  Theorem 7, version 2), written for binary trees with a direct proof of continuity
  (`Dimension/TreeRetract.lean`).

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025).
* O. Sipacheva, *There are no product and subgroup theorems for the covering dimension of
  topological groups*, arXiv:2507.14889 (2025), which combines arXiv:2207.04961 and
  arXiv:2303.04593.
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672,
  Example 1.
* T. C. Przymusiński, *Topological properties of product spaces and the notion of
  `n`-cardinality*, Topology Proc. 2 (1977), 233–241.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.TopologicalGroups

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0243

/-- A subgroup of a Hausdorff topological group of cozero covering dimension `0` can have positive
cozero covering dimension. -/
theorem disproved : ¬ DikranjanShakhmatovSubgroupDimMonotonicity :=
  Dimension.SipachevaReduction.not_dikranjanShakhmatovSubgroupDimMonotonicity_of_spaces
    Dimension.Wage.sipachevaSpaces_wage

end TopologyByExample.OpenProblems.Solutions.TbeOp0243

end

end _Consolidated_003

-- Source: TbeOp0548.lean
section _Consolidated_004

/-!
# Existence of a `⁺`-Ramsey MAD family in ZFC (TBE-OP-0548)

This is the same question as TBE-OP-0201, stated for trees that need not be closed under initial
segments. It follows from the same theorem of O. Guzmán-González (Israel J. Math. 229 (2019)):
a tree given by its levels is first pruned to the part closed under initial segments, which keeps
every successor set positive. The development is in the directory `Solutions/TbeOp0201/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0548

open TbeOp0201

/-- **Guzmán-González.** There is, in ZFC, a MAD family such that every tree whose successor sets
are positive has a branch with positive range. -/
theorem proved : RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc := by
  obtain ⟨𝒜, hmad, hR⟩ := exists_mad_plusRamsey
  exact hrusak0548_of hmad hR

end TopologyByExample.OpenProblems.Solutions.TbeOp0548

end

end _Consolidated_004

-- Source: TbeOp0676.lean
section _Consolidated_005

/-!
# Hausdorff groups whose product has dimension exceeding the sum

Question 1.11 of Kozlov, Reznichenko and Sipacheva (*Open Problems in Topology II*, 2007, ch. 66)
asks, in a question going back to Shakhmatov, whether there are Hausdorff topological groups `G`
and `H` with `dim (G × H) > dim G + dim H`, for the cozero (Katětov) covering dimension.
O. Sipacheva answered it positively (arXiv:2207.04961; arXiv:2507.14889, Theorem 1). We prove
`Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum` with `m = n = 0`: her Lindelöf group
`G₁ = B^lin(C₁)` and the second-countable group `H` generated by a subspace `S₂` of the Cantor set
have cozero covering dimension `0`, while `G₁ × H` retracts onto `C₁ × S₂`, which is not strongly
zero-dimensional, so `G₁ × H` does not have cozero covering dimension `0`.

## Relation to the published proof

The groups are Sipacheva's, but the Lean proof departs from her route in several places.

* The spaces. Sipacheva takes `C₁` and `S₂` from M. G. Charalambous, *Dimension Theory* (2019),
  Theorem 27.5 and Example 27.8; that book was not consulted. Here they are the spaces of
  M. Wage's Example 1 (1978), with T. Przymusiński's `n`-cardinality condition added so that all
  finite powers of `C₁` are Lindelöf (`Dimension/WageExample.lean`). Wage does not give the proof
  that `C₁ × S₂` is not strongly zero-dimensional; the argument formalized here follows a
  reconstruction produced by an OpenAI Codex literature run, checked by hand and then formalized,
  and is not a transcription of a published proof.
* The obstruction. Sipacheva concludes through z-embedded subspaces (Hernández–Sanchis–Tkachenko
  2000; Charalambous, Theorem 11.22) and Morita's product theorem (1973), which were not
  consulted. Here it is proved directly that an `ℝ`-factorizable group whose identity has a
  neighbourhood base of open subgroups is strongly zero-dimensional
  (`Dimension.stronglyZeroDimensional_of_isRFactorizableGroup`), and strong zero-dimensionality
  passes to retracts.
* The retraction of `G₁` onto `C₁` is that of Gartside, Reznichenko and Sipacheva (1997,
  Theorem 7, version 2), written for binary trees with a direct proof of continuity
  (`Dimension/TreeRetract.lean`).

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025).
* O. Sipacheva, *There are no product and subgroup theorems for the covering dimension of
  topological groups*, arXiv:2507.14889 (2025), which combines arXiv:2207.04961 and
  arXiv:2303.04593.
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672,
  Example 1.
* T. C. Przymusiński, *Topological properties of product spaces and the notion of
  `n`-cardinality*, Topology Proc. 2 (1977), 233–241.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0676

/-- There are Hausdorff topological groups whose product has cozero covering dimension exceeding
the sum of the dimensions of the factors. -/
theorem proved : MoscowTopologicalGroupProductDimExceedsSum :=
  Dimension.SipachevaReduction.moscowTopologicalGroupProductDimExceedsSum_of_spaces
    Dimension.Wage.sipachevaSpaces_wage

end TopologyByExample.OpenProblems.Solutions.TbeOp0676

end

end _Consolidated_005

-- Source: TbeOp0901.lean
section _Consolidated_006

/-!
# No product formula for the covering dimension of Lindelöf groups

Question 1.11 of Kozlov, Reznichenko and Sipacheva (*Open Problems in Topology II*, 2007, ch. 66)
asks whether `dim (G × H) ≤ dim G + dim H` for Lindelöf topological groups `G` and `H`, where
`dim` is the cozero (Katětov) covering dimension. O. Sipacheva answered it negatively
(arXiv:2207.04961; arXiv:2507.14889, Theorem 1). We disprove
`TopologicalGroups.MoscowLindelofGroupProductDimFormula` with `m = n = 0`: her group
`G₁ = B^lin(C₁)` is Lindelöf, the subgroup `H` generated by a subspace `S₂` of the Cantor set in a
second-countable group is Lindelöf, both have cozero covering dimension `0`, and `G₁ × H` retracts
onto `C₁ × S₂`, which is not strongly zero-dimensional, so `G₁ × H` does not have cozero covering
dimension `0`.

## Relation to the published proof

The groups are Sipacheva's, but the Lean proof departs from her route in several places.

* The spaces. Sipacheva takes `C₁` and `S₂` from M. G. Charalambous, *Dimension Theory* (2019),
  Theorem 27.5 and Example 27.8; that book was not consulted. Here they are the spaces of
  M. Wage's Example 1 (1978), with T. Przymusiński's `n`-cardinality condition added so that all
  finite powers of `C₁` are Lindelöf (`Dimension/WageExample.lean`). Wage does not give the proof
  that `C₁ × S₂` is not strongly zero-dimensional; the argument formalized here follows a
  reconstruction produced by an OpenAI Codex literature run, checked by hand and then formalized,
  and is not a transcription of a published proof.
* The obstruction. Sipacheva concludes through z-embedded subspaces (Hernández–Sanchis–Tkachenko
  2000; Charalambous, Theorem 11.22) and Morita's product theorem (1973), which were not
  consulted. Here it is proved directly that an `ℝ`-factorizable group whose identity has a
  neighbourhood base of open subgroups is strongly zero-dimensional
  (`Dimension.stronglyZeroDimensional_of_isRFactorizableGroup`), and strong zero-dimensionality
  passes to retracts.
* The retraction of `G₁` onto `C₁` is that of Gartside, Reznichenko and Sipacheva (1997,
  Theorem 7, version 2), written for binary trees with a direct proof of continuity
  (`Dimension/TreeRetract.lean`).

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025).
* O. Sipacheva, *There are no product and subgroup theorems for the covering dimension of
  topological groups*, arXiv:2507.14889 (2025), which combines arXiv:2207.04961 and
  arXiv:2303.04593.
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672,
  Example 1.
* T. C. Przymusiński, *Topological properties of product spaces and the notion of
  `n`-cardinality*, Topology Proc. 2 (1977), 233–241.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.TopologicalGroups

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0901

/-- The cozero covering dimension of a product of two Lindelöf Hausdorff groups can exceed the sum
of the dimensions of the factors. -/
theorem disproved : ¬ MoscowLindelofGroupProductDimFormula :=
  Dimension.SipachevaReduction.not_moscowLindelofGroupProductDimFormula_of_spaces
    Dimension.Wage.sipachevaSpaces_wage

end TopologyByExample.OpenProblems.Solutions.TbeOp0901

end

end _Consolidated_006

-- Source: TbeOp1502.lean
section _Consolidated_007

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

end

end _Consolidated_007

-- Source: TbeOp2815.lean
section _Consolidated_008

/-!
# An `ℝ`-factorizable group times a subgroup of a σ-compact group

Arhangel'skii and Tkachenko (*Topological Groups and Related Structures*, 2008, Open Problem
8.5.5) ask whether the product of an `ℝ`-factorizable group with a σ-compact group, or with a
subgroup of a σ-compact group, is always `ℝ`-factorizable. O. Sipacheva answered the subgroup
case negatively (arXiv:2303.08878). We disprove
`ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable` with her
groups: `G₁ = B^lin(C₁)`, the free Boolean group with the linear topology over a space `C₁` all of
whose finite powers are Lindelöf (so `G₁` is Lindelöf, hence `ℝ`-factorizable), and the subgroup
`H` generated by a subspace `S₂` of the Cantor set in a σ-compact, second-countable topology on
the free Boolean group of the Cantor set. The space `C₁ × S₂` is a retract of `G₁ × H` and is not
strongly zero-dimensional, so `G₁ × H` is not `ℝ`-factorizable.

## Relation to the published proof

The groups are Sipacheva's, but the Lean proof departs from her route in several places.

* The spaces. Sipacheva takes `C₁` and `S₂` from M. G. Charalambous, *Dimension Theory* (2019),
  Theorem 27.5 and Example 27.8; that book was not consulted. Here they are the spaces of
  M. Wage's Example 1 (1978), with T. Przymusiński's `n`-cardinality condition added so that all
  finite powers of `C₁` are Lindelöf (`Dimension/WageExample.lean`). Wage does not give the proof
  that `C₁ × S₂` is not strongly zero-dimensional; the argument formalized here follows a
  reconstruction produced by an OpenAI Codex literature run, checked by hand and then formalized,
  and is not a transcription of a published proof.
* The obstruction. Sipacheva concludes through z-embedded subspaces (Hernández–Sanchis–Tkachenko
  2000; Charalambous, Theorem 11.22) and Morita's product theorem (1973), which were not
  consulted. Here it is proved directly that an `ℝ`-factorizable group whose identity has a
  neighbourhood base of open subgroups is strongly zero-dimensional
  (`Dimension.stronglyZeroDimensional_of_isRFactorizableGroup`), and strong zero-dimensionality
  passes to retracts.
* The retraction of `G₁` onto `C₁` is that of Gartside, Reznichenko and Sipacheva (1997,
  Theorem 7, version 2), written for binary trees with a direct proof of continuity
  (`Dimension/TreeRetract.lean`).

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025).
* O. Sipacheva, *There are no product and subgroup theorems for the covering dimension of
  topological groups*, arXiv:2507.14889 (2025), which combines arXiv:2207.04961 and
  arXiv:2303.04593.
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672,
  Example 1.
* T. C. Przymusiński, *Topological properties of product spaces and the notion of
  `n`-cardinality*, Topology Proc. 2 (1977), 233–241.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2815

/-- The product of an `ℝ`-factorizable Hausdorff group with a subgroup of a σ-compact Hausdorff
group need not be `ℝ`-factorizable. -/
theorem disproved : ¬ ProductRFactorizableAndSubgroupSigmaCompactRFactorizable :=
  Dimension.SipachevaReduction.not_productRFactorizableAndSubgroupSigmaCompact_of_spaces
    Dimension.Wage.sipachevaSpaces_wage

end TopologyByExample.OpenProblems.Solutions.TbeOp2815

end

end _Consolidated_008
