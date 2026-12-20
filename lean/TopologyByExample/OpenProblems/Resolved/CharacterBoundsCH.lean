/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart02

/-!
# Small character and cardinal arithmetic

A separable compact subspace of infinite size supplies a non-isolated point of
character at most the continuum. The same bound on the remainder of the integers
rules out a gap in its character spectrum under CH. In the full Stone space, the
uniform ultrafilter lower bound makes this estimate sharp for every free ultrafilter.
We also record the alternative arithmetic hypothesis of equal powers at ℵ₀ and ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CharacterBoundsCH

open Solutions.AgySetTheoryWave12A

private theorem character_bound {X : Type} [TopologicalSpace X] (x : X)
    (h : WeightAtMostContinuum X) : topCharacterAt X x ≤ 𝔠 := by
  obtain ⟨B, hB, hcard⟩ := h.out
  let C := {U ∈ B | x ∈ U}
  refine le_trans (b := #C) (csInf_le' ⟨C, ?_, ?_, rfl⟩)
    ((mk_le_mk_of_subset (show C ⊆ B from fun _ hU ↦ hU.1)).trans hcard)
  · exact fun _ hU ↦ ⟨hB.isOpen hU.1, hU.2⟩
  · intro U hU hx
    obtain ⟨V, hV, hxV, hVU⟩ := hB.exists_subset_of_mem_open hx hU
    exact ⟨V, ⟨hV, hxV⟩, hVU⟩

/-- The closure of a countably infinite set gives the positive half of TBE-OP-0592. -/
public theorem op0592 (h : continuum.{0} = ℵ₁) :
    PearlTopologyProceedings1.PearlC20InfiniteCompactHasSubspacePointCharLeW1 := by
  intro X t hi hc ht
  let f := Infinite.natEmbedding X
  let Y := closure (range f)
  let g : ℕ → Y := fun n ↦ ⟨f n, subset_closure (mem_range_self n)⟩
  have : Infinite Y := Infinite.of_injective g fun _ _ he ↦
    f.injective (congrArg Subtype.val he)
  have : CompactSpace Y := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SeparableSpace Y := by
    refine SeparableSpace.of_denseRange g fun y ↦ ?_
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    exact y.property
  have hn : ∃ y : Y, ¬ IsOpen ({y} : Set Y) := by
    by_contra! hall
    have : DiscreteTopology Y := discreteTopology_iff_isOpen_singleton.mpr hall
    exact Infinite.not_finite (finite_of_compact_of_discrete (X := Y))
  obtain ⟨y, hy⟩ := hn
  exact ⟨Y, y, (character_bound y CompactHausdorff.separable_regular_weightAtMostContinuum).trans
    h.le, hy⟩

/-- The ℵ₃ point in TBE-OP-0990 cannot occur under CH. -/
public theorem not_op0990 (h : continuum.{0} = ℵ₁) :
    ¬ SpmAndArxivSurveys.HartVanMillCharacterSpectrumGapAleph1Aleph3OmittingAleph2 := by
  rintro ⟨_, ⟨q, hq⟩, _⟩
  have hb : WeightAtMostContinuum BetaNatRemainder :=
    ⟨Solutions.AgySetTheoryWave12D1.betaNatRemainder_basis_card⟩
  have he := (character_bound q hb).trans h.le
  rw [hq] at he
  exact (aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 3)).not_ge he

/-- Under CH any free ultrafilter witnesses TBE-OP-2149. -/
public theorem op2149 (h : continuum.{0} = ℵ₁) :
    EncyclopediaAndHandbook.ZfcPointOmegaStarEveryImageCharacterC := by
  obtain ⟨p, -⟩ := exists_free_ultrafilter_mem (A := univ) infinite_univ
  refine ⟨p, fun f ↦ ?_⟩
  let q := p.val.map f
  apply or_iff_not_imp_left.mpr
  intro hq
  have hf : SetTheory.IsFreeUltrafilter q := not_not.mp hq
  refine le_antisymm ?_ ?_
  · simpa using topCharacterAt_ultrafilter_le q
  · have hu : ∀ A : Set ℕ, A ∈ q → #A = #ℕ := by
      intro A hA
      have : Infinite A := (infinite_of_mem_free (p := ⟨q, hf⟩) hA).to_subtype
      exact (mk_eq_aleph0 A).trans mk_nat.symm
    rw [h]
    simpa using succ_le_topCharacterAt_of_uniform q hu

/-- The equal-powers model verifies the conclusion of TBE-OP-0370 outright. -/
public theorem op0370 (h : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) :
    PearlTopologyProceedings2.OxfordMoore5ProductiveCccImpliesTwoPowAlephZeroEqTwoPowAlephOne :=
  fun _ ↦ two_power_aleph0.trans h.symm

end TopologyByExample.OpenProblems.Resolved.CharacterBoundsCH
