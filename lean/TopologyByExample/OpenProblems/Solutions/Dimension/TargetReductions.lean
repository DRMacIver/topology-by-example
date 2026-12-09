/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.RetractObstruction
public import TopologyByExample.OpenProblems.Solutions.Dimension.LindelofProd
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# Reductions of four catalogue problems to a Sipacheva-type pair of groups

Sipacheva (arXiv:2303.08878) constructs a Lindelöf nonarchimedean Hausdorff group `G₁` and a
subgroup `H` of a σ-compact, second-countable, nonarchimedean Hausdorff group `K` such that
`G₁ × H` retracts onto a space `Z` that is not strongly zero-dimensional. This file shows that any
such data settles the following catalogue problems:

* TBE-OP-2815 (negatively): `G₁` is `ℝ`-factorizable and `H` is a subgroup of a σ-compact group,
  but `G₁ × H` is not `ℝ`-factorizable (`not_productRFactorizableAndSubgroupSigmaCompact`);
* TBE-OP-0901 (negatively) and TBE-OP-0676 (positively): `G₁` and `H` are Lindelöf with cozero
  covering dimension `0`, but `G₁ × H` has positive cozero covering dimension
  (`not_moscowLindelofGroupProductDimFormula`, `moscowTopologicalGroupProductDimExceedsSum`);
* TBE-OP-0243 (negatively): `G₁ × K` has cozero covering dimension `0` (it is Lindelöf), but its
  subgroup `G₁ × H` does not (`not_dikranjanShakhmatovSubgroupDimMonotonicity`).

For TBE-OP-0243 the ambient group differs from Sipacheva's (arXiv:2507.14889, Theorem 3), who
embeds free Boolean groups into products of second-countable groups, uses Morita's product
theorem, and shows that her subgroup is closed. Here the ambient group is `G₁ × K`, which is
Lindelöf, so of cozero dimension `0` by `cozeroCoveringDimLe_zero_of_lindelofSpace`; the subgroup
`G₁ × H` is not shown to be closed (the catalogue statement asks about arbitrary subgroups).

The concrete pair is assembled in `SipachevaPair` and `Wage.sipachevaSpaces_wage`; these
reductions only need the hypotheses listed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable (G₁ K Z : Type) [Group G₁] [TopologicalSpace G₁] [NonarchimedeanGroup G₁] [T2Space G₁]
  [LindelofSpace G₁] [Group K] [TopologicalSpace K] [NonarchimedeanGroup K] [T2Space K]
  [SigmaCompactSpace K] [SecondCountableTopology K] (H : Subgroup K) [TopologicalSpace Z]

omit [SecondCountableTopology K] in
/-- TBE-OP-2815 fails for a Sipacheva-type pair. -/
theorem not_productRFactorizableAndSubgroupSigmaCompact (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable := by
  intro h
  have := nonarchimedeanGroup_subgroup H
  exact not_isRFactorizableGroup_of_retract hZ hs hr hrs
    (h G₁ K H inferInstance inferInstance FreeBoolean.isRFactorizableGroup_of_lindelofSpace
      inferInstance inferInstance inferInstance)

omit [SigmaCompactSpace K] in
/-- TBE-OP-0901 fails for a Sipacheva-type pair. -/
theorem not_moscowLindelofGroupProductDimFormula (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ TopologicalGroups.MoscowLindelofGroupProductDimFormula := by
  intro h
  have := nonarchimedeanGroup_subgroup H
  have := h G₁ H inferInstance inferInstance inferInstance inferInstance inferInstance
    inferInstance 0 0 cozeroCoveringDimLe_zero_of_lindelofSpace
    cozeroCoveringDimLe_zero_of_lindelofSpace
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (cozeroCoveringDimLe_zero_iff.1 this)

omit [SigmaCompactSpace K] in
/-- TBE-OP-0676 holds for a Sipacheva-type pair. -/
theorem moscowTopologicalGroupProductDimExceedsSum (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum := by
  have := nonarchimedeanGroup_subgroup H
  refine ⟨G₁, H, inferInstance, inferInstance, inferInstance, inferInstance, 0, 0,
    inferInstance, inferInstance, inferInstance, inferInstance,
    cozeroCoveringDimLe_zero_of_lindelofSpace, cozeroCoveringDimLe_zero_of_lindelofSpace,
    fun h => ?_⟩
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (cozeroCoveringDimLe_zero_iff.1 h)

omit [SecondCountableTopology K] in
/-- TBE-OP-0243 fails for a Sipacheva-type pair. -/
theorem not_dikranjanShakhmatovSubgroupDimMonotonicity (hZ : ¬ StronglyZeroDimensional Z)
    (s : Z → G₁ × H) (r : G₁ × H → Z) (hs : Continuous s) (hr : Continuous r)
    (hrs : ∀ z, r (s z) = z) :
    ¬ TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity := by
  intro h
  have : LindelofSpace (G₁ × K) := lindelofSpace_prod_of_sigmaCompactSpace
  let S : Subgroup (G₁ × K) := (⊤ : Subgroup G₁).prod H
  have hS := h (G₁ × K) inferInstance inferInstance S 0 cozeroCoveringDimLe_zero_of_lindelofSpace
  rw [cozeroCoveringDimLe_zero_iff] at hS
  -- `S` is homeomorphic to `G₁ × H`
  let e : ↥(S : Set (G₁ × K)) → G₁ × H := fun p =>
    (p.val.fst, ⟨p.val.snd, (Subgroup.mem_prod.1 p.property).2⟩)
  let e' : G₁ × H → ↥(S : Set (G₁ × K)) := fun q =>
    ⟨(q.fst, q.snd.val), Subgroup.mem_prod.2 ⟨Subgroup.mem_top _, q.snd.property⟩⟩
  have he : Continuous e := by fun_prop
  have he' : Continuous e' := by fun_prop
  exact not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (StronglyZeroDimensional.of_retract hS he' he fun q => rfl)

end TopologyByExample.Dimension.SipachevaReduction
