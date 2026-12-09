/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GammaSets.IntegerSubgroup
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# TBE-OP-3028: under CH there is a `γ`-subgroup of `ℤ^ℕ` of cardinality `𝔠`

TBE-OP-3028 (Tsaban, *Selection principles and special sets of reals*, Problem 10.7) asks whether
CH implies that some additive subgroup of `ℤ^ℕ` of cardinality `𝔠` is a `γ`-space (`S₁(Ω, Γ)`).
Orenshtein and Tsaban answered yes (Section 5, from Theorem 3.6 and Theorem 5.2; `𝔭 = 𝔟` suffices),
and Update 17 of the arXiv version of Tsaban's survey records this.

The construction is in `TopologyByExample.SelectionPrinciples.exists_omegaGamma_addSubgroup_of_ch`:
under CH, `T ∪ [ℕ]^{<ω}` for a sparse tower `T` of length `ω₁` is an `Ω_Γ` subset of the Cantor
space (the case of Orenshtein–Tsaban's Theorem 3.6 needed here), its copy in `ℤ^ℕ` generates an
`Ω_Γ` subgroup (after their Theorem 5.2), and `Ω_Γ` coincides with `S₁(Ω, Γ)` in `T₁` spaces.

Problem 10.7 also asks, more strongly, for a subgroup with the Borel property `S₁(B_Ω, B_Γ)`;
the catalogued statement is the `S₁(Ω, Γ)` part, which is what is proved here.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Sections 3 and 5.
* B. Tsaban, *Selection principles and special sets of reals*, in Open Problems in Topology II
  (2007); arXiv math/0609601v5, Problem 10.7 and Update 17.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3028

/-- **TBE-OP-3028** (Orenshtein–Tsaban): CH implies that there is an additive subgroup of `ℤ^ℕ`
of cardinality `𝔠` which is a `γ`-space. -/
theorem proved : SelectionAndReals.CHImpliesGammaSubgroupOfIntPowNatOfCardC := by
  intro hCH
  obtain ⟨G, hcard, hG⟩ := exists_omegaGamma_addSubgroup_of_ch hCH
  exact ⟨G, ⟨G.zero_mem, fun _ ha _ hb => G.add_mem ha hb, fun _ ha => G.neg_mem ha⟩, hcard,
    omegaGamma_iff_isGammaSpace.1 hG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3028
