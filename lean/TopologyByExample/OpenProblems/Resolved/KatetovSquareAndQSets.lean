/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
import TopologyByExample.Theorems.CountableProduct
import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Hereditarily normal squares and two implications about Q-sets

An infinite compact space contains a countable nondiscrete subspace. Apply the
countably tight form of Katětov's obstruction to obtain perfect normality from
complete normality of the square. Under MA(ℵ₁) this yields separability.

In Model 7a a real Q-set of size ℵ₁ gives the conclusion in two related implications.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.KatetovSquareAndQSets

/-- A compact Hausdorff space with hereditarily normal square is perfectly normal. -/
public theorem perfect_of_square {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace (X × X)] : PerfectlyNormalSpace X := by
  cases finite_or_infinite X with
  | inl hf =>
    have : DiscreteTopology X := discreteTopology_iff_forall_isClosed.mpr (·.toFinite.isClosed)
    infer_instance
  | inr hi =>
    let f := Infinite.natEmbedding X
    obtain ⟨x, hx⟩ := (infinite_range_of_injective f.injective).exists_accPt_principal
    let Y := insert x (range f)
    have : Countable Y := ((countable_range f).insert x).to_subtype
    have : HereditarilySeparableSpace Y := CompactHausdorff.countable_hereditarilySeparable
    have : CountablyTightSpace Y := CompactHausdorff.hereditarilySeparable_countablyTight
    have hn : ¬ DiscreteTopology Y := by
      intro _
      let p : Y := ⟨x, mem_insert _ _⟩
      obtain ⟨U, ho, hu⟩ := isOpen_induced_iff.mp (isOpen_discrete ({p} : Set Y))
      have hp : p ∈ Subtype.val ⁻¹' U := hu.symm ▸ mem_singleton p
      obtain ⟨y, ⟨hy, hyr⟩, hne⟩ := accPt_iff_nhds.mp hx U (ho.mem_nhds hp)
      let q : Y := ⟨y, mem_insert_of_mem _ hyr⟩
      have hq : q ∈ Subtype.val ⁻¹' U := hy
      rw [hu] at hq
      exact hne (congrArg Subtype.val (mem_singleton_iff.mp hq))
    by_contra h
    have he : IsEmbedding (Prod.map (id : X → X) (Subtype.val : Y → X)) :=
      IsEmbedding.id.prodMap IsEmbedding.subtypeVal
    exact not_completelyNormal_prod_countablyTight h hn he.isInducing.completelyNormalSpace

/-- MA(ℵ₁) gives separability in TBE-OP-0578. -/
public theorem op0578 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    CompactaAndHomogeneity.KatetovHereditarilyNormalSquareSeparable := by
  intro X t hc ht hs
  have : PerfectlyNormalSpace X := perfect_of_square
  exact separableSpace_of_compact_perfectlyNormal_of_maAlephOne h

open SuslinLine SetTheory

private theorem realQSet (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = ℵ₁) ∧ continuum.{0} = aleph 2) :
    ∃ Q : Set ℝ, ¬ Q.Countable ∧ IsQSet Q := by
  obtain ⟨Q, hQ, hcard⟩ := Solutions.NiemytzkiQSet.exists_qSet h
  have hnc : ¬ Countable Q := by
    intro _
    exact aleph0_lt_aleph_one.not_ge (hcard ▸ (mk_le_aleph0 (α := Q)))
  refine ⟨Q, fun hc ↦ hnc hc.to_subtype, hnc, inferInstance, inferInstance, ?_⟩
  intro A
  obtain ⟨F, hF, he⟩ := hQ (Subtype.val '' Aᶜ) (Subtype.coe_image_subset Q _)
  have eq : Aᶜ = ⋃ n, (Subtype.val : Q → ℝ) ⁻¹' F n := by
    ext x
    have hx := Set.ext_iff.mp he x.val
    simpa [x.property] using hx
  rw [← compl_compl A, eq, compl_iUnion]
  exact IsGδ.iInter_of_isOpen fun n ↦ ((hF n).preimage continuous_subtypeVal).isOpen_compl


/-- Model 7a provides the Q-set in TBE-OP-1254 outright. -/
public theorem op1254 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = ℵ₁) ∧ continuum.{0} = aleph 2) :
    EncyclopediaAndHandbook.CccNormalNonMetrizableMooreImpliesQSet :=
  fun _ ↦ realQSet h

/-- Model 7a provides the first alternative in TBE-OP-2186 outright. -/
public theorem op2186 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = ℵ₁) ∧ continuum.{0} = aleph 2) :
    CompactaAndHomogeneity.KatetovPremetricNonmetrizableImpliesQsetOrLuzin := by
  obtain ⟨Q, -, hQ⟩ := realQSet h
  exact fun _ ↦ Or.inl ⟨Q, inferInstance, hQ⟩

end TopologyByExample.OpenProblems.Resolved.KatetovSquareAndQSets
