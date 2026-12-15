/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Bounding cardinality via the Kolmogorov quotient

The quotient has no greater weight. A countable dispersion set leaves
at most one point in each fibre. If there is no nontrivial convergent
sequence, all fibres are finite.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.WeightFibres

open FrontierMined CompactHausdorff

variable {X : Type} [TopologicalSpace X]

private abbrev q : X → SeparationQuotient X := SeparationQuotient.mk

private theorem bound [hw : WeightAtMostContinuum X]
    (hf : ∀ y, (q ⁻¹' ({y} : Set (SeparationQuotient X))).Countable) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B,hb,hs⟩ := hw.out
  have : WeightAtMostContinuum (SeparationQuotient X) :=
    ⟨Set.image q '' B,SeparationQuotient.isOpenQuotientMap_mk.isTopologicalBasis hb,
      mk_image_le.trans hs⟩
  have hn := aleph0_le_continuum.trans (cantor 𝔠).le
  have hl := weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
    (X := SeparationQuotient X)
  exact (mk_le_mk_mul_of_mk_preimage_le q
    (fun y ↦ le_aleph0_iff_set_countable.mpr (hf y))).trans
      ((mul_le_mul' hl hn).trans_eq (mul_eq_self hn))

private theorem dispersion [WeightAtMostContinuum X] [h : HasCountableDispersionSet X] :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨S,hs,hd⟩ := h.exists_set
  apply bound
  intro y
  let F := q ⁻¹' ({y} : Set (SeparationQuotient X))
  have ht : (F \ S).Subsingleton := by
    apply hd _ (sdiff_subset_compl _ _)
    intro U V hu _ _ hU hV
    obtain ⟨a,ha,hua⟩ := hU
    obtain ⟨b,hb,hvb⟩ := hV
    have hq : Inseparable a b := SeparationQuotient.mk_eq_mk.mp
      ((show q a = y from ha.1).trans (show q b = y from hb.1).symm)
    exact ⟨b,hb,(hq.mem_open_iff hu).mp hua,hvb⟩
  exact (ht.countable.union hs).mono fun x hx ↦
    or_iff_not_imp_right.mpr fun h' ↦ ⟨hx,h'⟩

private theorem sequential [WeightAtMostContinuum X]
    (h : ¬HasNontrivialConvergentSequence X) : #X ≤ 2 ^ 𝔠 := by
  apply bound
  intro y
  apply Set.Finite.countable
  by_contra hi
  let F := q ⁻¹' ({y} : Set (SeparationQuotient X))
  have : Infinite F := Set.infinite_coe_iff.mpr hi
  let e := Infinite.natEmbedding F
  apply h
  refine ⟨fun n ↦ (e n).val,(e 0).val,Subtype.val_injective.comp e.injective,?_⟩
  intro U hU
  change ∀ᶠ n in atTop, (e n).val ∈ U
  apply Eventually.of_forall
  intro n
  have he : Inseparable (e n).val (e 0).val := SeparationQuotient.mk_eq_mk.mp
    ((show q (e n).val = y from (e n).property).trans
      (show q (e 0).val = y from (e 0).property).symm)
  exact mem_of_mem_nhds (he.specializes hU)

/-- TBE-OP-9712. A countable dispersion set bounds multiplicities of a countable base. -/
public theorem op9712 : ¬Curated100Frontier9712 := by
  rintro ⟨Y,t,hd,hb,hn⟩
  have := secondCountable_weightAtMostContinuum (X := Y)
  exact hn dispersion

/-- TBE-OP-10928. An anticompact space admits no injective convergent sequence. -/
public theorem op10928 : ¬Curated100Frontier10928 := by
  rintro ⟨Y,t,ha,hw,hn⟩
  apply hn
  apply sequential
  rintro ⟨f,x,hf,ht⟩
  exact (infinite_range_of_injective hf)
    ((ha.finite_of_isCompact _ ht.isCompact_insert_range).subset (subset_insert _ _))

/-- TBE-OP-11028. A countable dispersion set forces countable fibres. -/
public theorem op11028 : ¬Curated100Frontier11028 := by
  rintro ⟨Y,t,hd,hw,hn⟩
  exact hn dispersion

/-- TBE-OP-11030. An infinite fibre would supply an injective convergent sequence. -/
public theorem op11030 : ¬Curated100Frontier11030 := by
  rintro ⟨Y,t,hw,hn,hs⟩
  exact hn (sequential hs)

end TopologyByExample.OpenProblems.Solutions.WeightFibres
