/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.EfimovSplitting.FreeTower
public import TopologyByExample.Forcing.LargeMASplitting.Model

/-!
# Šapirovskiĭ's trilemma and `𝔰 = ℵ₂ < 𝔠`

The hypothesis `𝔰 = ℵ₂ < 𝔠` refutes the trilemma for compact Hausdorff spaces, and it holds in the
model of Martin's axiom at `ℵ₁` with `ℵ_ω ≤ 𝔠` of
`TopologyByExample.Forcing.LargeMASplitting.Model`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.EfimovSplitting

open Cardinal CardinalCharacteristics Forcing SetTheory
open OpenProblems.PearlTopologyProceedings1 (PearlC52CompactContainsBetaNatOrPiCharOrConvSeq)

/-- If `𝔰 = ℵ₂ < 𝔠`, Šapirovskiĭ's trilemma fails. -/
theorem not_trilemma_of_splittingNumber_eq_aleph_two
    (h : splittingNumber = ℵ_ 2 ∧ (ℵ_ 2 : Cardinal.{0}) < 𝔠) :
    ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq :=
  not_trilemma_of_le_aleph 2 (by exact_mod_cast h.1.le) (by exact_mod_cast h.2)

/-- The hypothesis of `martinAxiomSplittingAleph2ConsistentWithZFC` refutes Šapirovskiĭ's trilemma,
so Martin's axiom at `ℵ₁` does not prove it. -/
theorem not_trilemma_of_martinsAxiom_and_splittingNumber
    (h : MartinsAxiomKappa (ℵ_ 1) ∧ splittingNumber = ℵ_ 2 ∧
      (ℵ_ Ordinal.omega0 : Cardinal.{0}) ≤ 𝔠) :
    ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq :=
  not_trilemma_of_splittingNumber_eq_aleph_two
    ⟨h.2.1, (aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 2)).trans_le h.2.2⟩

end TopologyByExample.EfimovSplitting
