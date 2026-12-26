/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.DoubleArrowSpread
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.ScatteredDyadic

/-!
# Pulling back the square of the double arrow space

A nonscattered compact Hausdorff space maps onto the square of the interval.
Pull the square of the double arrow space back along this map. To ensure
separability, keep just the closure of a lift of a countable dense set in
the double arrow square. This compactum still surjects onto the square and
therefore has uncountable spread.

The other projection has finite fibres, so we can start with a compactum
without injective convergent sequences and retain this property. This
construction follows the pullback argument in `StudyCertificates/SmallEfimov`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open Cardinal hiding univ

namespace TopologyByExample

open CompactHausdorff

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem image_countableSpread [CountableSpread X] {f : X → Y} (hf : Continuous f)
    (hs : Surjective f) : CountableSpread Y := by
  constructor
  intro D hd
  choose g hg using hs
  choose U ho he using fun i : D ↦ isDiscrete_iff_forall_mem_exists_isOpen.mp hd i i.prop
  refine countable_coe_iff.mp (CountableSpread.countable_index (fun i : D ↦ g i)
    (fun i ↦ f ⁻¹' U i) (fun i ↦ (ho i).preimage hf) fun i j ↦ ?_)
  have h : j.val ∈ U i ↔ j.val ∈ U i ∩ D := (and_iff_left j.prop).symm
  rw [mem_preimage, hg, h, he, mem_singleton_iff]
  exact Subtype.ext_iff.symm.trans eq_comm

private theorem no_sequence_of_finite_fibres [T1Space X] {f : Y → X} (hf : Continuous f)
    (hfin : ∀ x, (f ⁻¹' {x}).Finite) (hn : ¬ HasNontrivialConvergentSequence X) :
    ¬ HasNontrivialConvergentSequence Y := by
  have := not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hn
  rintro ⟨⟨s, y, hi, hy⟩⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (f ∘ s) (f y) ((hf.tendsto y).comp hy))
  have h : {n | N ≤ n} ⊆ s ⁻¹' (f ⁻¹' {f y}) := fun n h ↦ hN n h
  exact (Ici_infinite N) (((hfin _).preimage hi.injOn).subset h)

private theorem doubleArrow_small : #DoubleArrow ≤ 𝔠 :=
  (show #DoubleArrow ≤ #(unitInterval ×ₗ Bool) from mk_subtype_le _).trans
    ((mk_congr ofLex).trans_le (cardinalityAtMostContinuum_prod
      ((mk_subtype_le _).trans mk_real.le) (mk_le_aleph0.trans aleph0_le_continuum)))

/-- From a small, countably tight zero-dimensional compactum without
convergent sequences, obtain one that is separable with uncountable spread. -/
public theorem exists_small_separable_uncountable_spread [CompactSpace X]
    [T2Space X] [CountablyTightSpace X] [ZeroDimensionalSpace X]
    (hc : #X ≤ 𝔠) (ht : ¬ SeqCompactSpace X) (hn : ¬ HasNontrivialConvergentSequence X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧ #Y ≤ 𝔠 ∧
      CountablyTightSpace Y ∧ ZeroDimensionalSpace Y ∧ ¬ HasNontrivialConvergentSequence Y ∧
      SeparableSpace Y ∧ ¬ CountableSpread Y := by
  have hsc : ¬ ScatteredSpace X := fun _ ↦ ht compact_t2_scattered_seqCompact
  obtain ⟨f, hf, hs⟩ := exists_surjective_hilbertCube_of_not_scattered hsc
  let D := DoubleArrow × DoubleArrow
  let q : D → unitInterval × unitInterval := Prod.map DoubleArrow.proj DoubleArrow.proj
  have hq : Continuous q :=
    DoubleArrow.continuous_proj.prodMap DoubleArrow.continuous_proj
  have hfin (p : unitInterval × unitInterval) : (q ⁻¹' {p}).Finite := by
    refine ((DoubleArrow.finite_proj_preimage_singleton p.1).prod
      (DoubleArrow.finite_proj_preimage_singleton p.2)).subset ?_
    exact fun d h ↦ Prod.ext_iff.mp (show q d = p from h)
  let F : X → unitInterval × unitInterval := fun x ↦ (f x 0, f x 1)
  have hF : Continuous F := ((continuous_apply _).comp hf).prodMk ((continuous_apply _).comp hf)
  have hFs : Surjective F := by
    rintro ⟨a, b⟩
    obtain ⟨x, hx⟩ := hs (fun n ↦ if n = 0 then a else b)
    exact ⟨x, by simp [F, hx]⟩
  obtain ⟨d, hd⟩ := exists_dense_seq D
  choose x hx using fun n ↦ hFs (q (d n))
  let A := range fun n ↦ (x n, d n)
  let Z := ↥(closure A)
  have hk : CompactSpace Z := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let g : Z → D := fun z ↦ z.val.2
  have hg : Continuous g := continuous_subtypeVal.snd
  have hgs : Surjective g := by
    apply range_eq_univ.mp
    refine eq_univ_of_univ_subset ?_
    rw [← hd.closure_eq]
    apply closure_minimal _ (isCompact_range hg).isClosed
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨(x n, d n), subset_closure (mem_range_self n)⟩, rfl⟩
  have he : closure A ⊆ {p : X × D | F p.1 = q p.2} := by
    apply closure_minimal _ (isClosed_eq (hF.comp continuous_fst) (hq.comp continuous_snd))
    rintro _ ⟨n, rfl⟩
    exact hx n
  have : CountablyTightSpace D := sequential_countablyTight
  have : CountablyTightSpace (X × D) := product_countablyTight_of_compact_t2
  have : Countable A := (show A.Countable from countable_range _).to_subtype
  refine ⟨Z, inferInstance, hk, inferInstance, (mk_subtype_le _).trans
      (cardinalityAtMostContinuum_prod hc
        (cardinalityAtMostContinuum_prod doubleArrow_small doubleArrow_small)),
    countablyTight_of_isEmbedding IsEmbedding.subtypeVal, inferInstance,
    no_sequence_of_finite_fibres (show Continuous (fun z : Z ↦ z.val.1) from
      continuous_subtypeVal.fst) ?_ hn,
    ((denseRange_inclusion_iff subset_closure).mpr subset_rfl).separableSpace
      (continuous_inclusion subset_closure),
    fun _ ↦ DoubleArrow.not_countableSpread_square (image_countableSpread hg hgs)⟩
  intro a
  refine (((finite_singleton a).prod (hfin (F a))).preimage Subtype.val_injective.injOn).subset ?_
  intro z hz
  have ha : z.val.1 = a := hz
  exact ⟨ha, (show F z.val.1 = q z.val.2 from he z.property).symm.trans (congrArg F ha)⟩

end TopologyByExample
