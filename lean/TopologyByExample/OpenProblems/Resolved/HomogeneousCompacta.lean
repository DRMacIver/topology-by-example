/-
Copyright (c) 2026 Vadim. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vadim
-/
module

public import TopologyByExample.Theorems.HomogeneousCompactExtension
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Homogeneous compacta: five open problem resolutions

A nonempty zero-dimensional compact Hausdorff space is a direct factor
of a homogeneous zero-dimensional compact Hausdorff space. Apply this
to the Stone–Čech remainder; project onto the remainder to refute
TBE-OP-0274. For an arbitrary nonempty compact Hausdorff space use the
ultrafilter compactification of its discrete underlying set, followed by
the extension of the identity map.

This file was written by ChatGPT (OpenAI's GPT-6.3 Astra and GPT-6.2 models)
working under the direction of Vadim.
-/

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.HomogeneousExtension TopologyByExample.OpenProblems
public noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.HomogeneousCompacta

private theorem ultrafilter_zeroDim (X : Type) : ZeroDimensionalSpace (Ultrafilter X) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ ultrafilterBasis_is_basis
  rintro U ⟨A, rfl⟩
  exact ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩

private theorem remainder_zeroDim : ZeroDimensionalSpace BetaNatRemainder := by
  let _ : ZeroDimensionalSpace (Ultrafilter ℕ) := ultrafilter_zeroDim ℕ
  exact sub_zeroDim {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u}

private theorem remainder_compact : CompactSpace BetaNatRemainder := by
  have hcl : IsClosed {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} := by
    have hEq : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
        ⋂ n : ℕ, {u : Ultrafilter ℕ | {n}ᶜ ∈ u} := by
      ext u
      simp only [mem_ofPred_eq, mem_iInter, SetTheory.IsFreeUltrafilter,
        le_cofinite_iff_compl_singleton_mem, Ultrafilter.mem_coe]
    rw [hEq]
    exact isClosed_iInter fun n => ultrafilter_isClosed_basic _
  exact isCompact_iff_compactSpace.mp hcl.isCompact

private theorem remainder_nonempty : Nonempty BetaNatRemainder :=
  ⟨⟨Ultrafilter.of cofinite, Ultrafilter.of_le cofinite⟩⟩

private theorem homogeneous_cover (X : Type) [TopologicalSpace X] [Nonempty X]
    [CompactSpace X] [T2Space X] :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧
      IsHomogeneousSpace Y ∧ ∃ f : Y → X, Continuous f ∧ Surjective f := by
  let : ZeroDimensionalSpace (Ultrafilter X) := ultrafilter_zeroDim X
  obtain ⟨Y, tY, hn, hc, ht, _, hh⟩ := exists_homogeneous_product (Ultrafilter X)
  let : TopologicalSpace Y := tY
  let : Nonempty Y := hn
  let : CompactSpace Y := hc
  let : T2Space Y := ht
  let f : Ultrafilter X × Y → X := Ultrafilter.extend (id : X → X) ∘ Prod.fst
  refine ⟨Ultrafilter X × Y, inferInstance, inferInstance, inferInstance, hh, f,
    (continuous_ultrafilter_extend id).comp continuous_fst, ?_⟩
  intro x
  exact ⟨(pure x, Classical.choice hn), ultrafilter_extend_pure id x⟩

/-- TBE-OP-0072: every nonempty compact Hausdorff space is a homogeneous compact image. -/
theorem op0072_proved : CompactaAndHomogeneity.ArhangelskiiEveryCompactumImageOfHomogeneous := by
  intro X _ hc ht hn
  exact homogeneous_cover X

/-- TBE-OP-0283: the Stone–Čech remainder has a compact homogeneous cofactor. -/
theorem op0283_proved : QagtPartQ1.ArhangelskiiBetaNatRemainderHomogeneousProduct := by
  let _ : Nonempty BetaNatRemainder := remainder_nonempty
  let _ : CompactSpace BetaNatRemainder := remainder_compact
  let _ : ZeroDimensionalSpace BetaNatRemainder := remainder_zeroDim
  obtain ⟨Y, tY, hn, hc, ht, _, hh⟩ := exists_homogeneous_product BetaNatRemainder
  exact ⟨Y, tY, hn, hc, ht, hh⟩

/-- TBE-OP-0274: some homogeneous compactum maps onto the Stone–Čech remainder. -/
theorem op0274_disproved :
    ¬ BetaNatAndUltrafilters.CompactMappingOntoBetaNatRemainderNonHomogeneous := by
  let _ : CompactSpace BetaNatRemainder := remainder_compact
  obtain ⟨Y, tY, hn, hc, ht, hh⟩ := op0283_proved
  let : TopologicalSpace Y := tY
  let : Nonempty Y := hn
  let : CompactSpace Y := hc
  let : T2Space Y := ht
  intro h
  exact h (BetaNatRemainder × Y) inferInstance inferInstance inferInstance
    ⟨Prod.fst, continuous_fst, Prod.fst_surjective⟩ hh

/-- TBE-OP-0195: some homogeneous compactum maps onto the Stone–Čech compactification. -/
theorem op0195_disproved :
    ¬ PearlTopologyProceedings1.PearlC03CompactMappingOntoBetaNatNonHomogeneous := by
  let _ : ZeroDimensionalSpace (Ultrafilter ℕ) := ultrafilter_zeroDim ℕ
  obtain ⟨Y, tY, hn, hc, ht, _, hh⟩ := exists_homogeneous_product (Ultrafilter ℕ)
  let : TopologicalSpace Y := tY
  let : Nonempty Y := hn
  let : CompactSpace Y := hc
  let : T2Space Y := ht
  intro h
  exact h (Ultrafilter ℕ × Y) inferInstance inferInstance
    ⟨Prod.fst, continuous_fst, Prod.fst_surjective⟩ hh

/-- TBE-OP-0400: Kunen's factor question has an affirmative answer. -/
theorem op0400_proved : Opit1GeneralContinuaAlgCp.KunenEveryZdCompactumFactorOfHomogeneous := by
  intro X _ hn hc ht hz
  obtain ⟨Y, tY, hnY, hcY, htY, _, hh⟩ := exists_homogeneous_product X
  exact ⟨Y, tY, hnY, hcY, htY, hh⟩

end TopologyByExample.OpenProblems.Resolved.HomogeneousCompacta
