/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.Theorems.CompactPieceSelection
import all TopologyByExample.Theorems.SparseTwin046

/-!
# Compact selections on a locally injectively path connected space

Add a focal point to the cocountable real line, then replace every point
by an indiscrete fibre of size continuum. A compact set meets only finitely
many fibres, while a neighbourhood of any original fibre contains all but
countably many fibres. The large fibres allow paths to be made injective.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.FibreSelection

open ClosedExtension CoverGames

private abbrev C := CocountableTopology ℝ
private abbrev Y := WithTopology ℝ ⊤
private abbrev Z := ClosedExtension C × Y

private theorem strategic : Wins .compact .one .history Z := by
  let o : C := Classical.choice CocountableTopology.nonempty
  have : Nonempty C := ⟨o⟩
  let P := ({point, ClosedExtension.some o} : Set (ClosedExtension C)) ×ˢ (univ : Set Y)
  let K (x : C) := ({ClosedExtension.some x} : Set (ClosedExtension C)) ×ˢ (univ : Set Y)
  apply strategicK_of_compactPieces
    (show IsCompact P from (isCompact_singleton.insert _).prod isCompact_univ)
    K (fun _ ↦ isCompact_singleton.prod isCompact_univ)
  · intro A ha
    have hf := CocountableTopology.isCompact_iff_finite.mp
      (isClosedEmbedding_some.isCompact_preimage (ha.image continuous_fst))
    refine ⟨hf.toFinset, ?_⟩
    rintro ⟨x, y⟩ hy
    cases x with
    | point => exact Or.inl ⟨Or.inl rfl, trivial⟩
    | coe i =>
      exact Or.inr (mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr ⟨_, hy, rfl⟩, rfl, trivial⟩)
  intro V ho hs
  obtain ⟨U, hu, rfl⟩ := isOpen_prod_iff_of_indiscreteTopology.mp ho
  have hU : (ClosedExtension.some ⁻¹' U : Set C).Nonempty := ⟨o,
    (hs (show (ClosedExtension.some o, Classical.arbitrary Y) ∈ P from ⟨Or.inr rfl, trivial⟩)).1⟩
  apply (CocountableTopology.isOpen_iff.mp (hu.preimage continuous_some) hU).mono
  exact fun i hi h ↦ hi fun _ ha ↦ ⟨ha.1.symm ▸ h, trivial⟩

/-- TBE-OP-11396. The closed copy of the cocountable line rules out hemicompactness. -/
theorem fibreSelection : FrontierMined.RankedTriple0610 := by
  refine ⟨Z, inferInstance, fun _ ↦ ?_,
    locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small ?_, strategic⟩
  · have : SigmaCompactSpace Z := CompactTests.hemi_sigma
    have : SigmaCompactSpace C :=
      sigmaCompactSpace_iff.mp (sigmaCompactSpace_prod_iff.mp this).1
    exact not_sigma_cocountable (A := ℝ) sigmaRelative_of_sigmaCompact
  rw [CardinalityLessThanContinuum, Cardinal.mk_congr (WithTopology.equiv ℝ ⊤),
    Cardinal.mk_real]
  exact lt_irrefl _

end TopologyByExample.OpenProblems.Resolved.FibreSelection
