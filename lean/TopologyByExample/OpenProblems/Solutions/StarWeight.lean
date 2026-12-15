/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.CWStar
import Mathlib.SetTheory.Cardinal.Regular

/-!
# The weight of a CW star

The centre has character strictly greater than the number of spokes.
Given one candidate neighbourhood per spoke, cut each spoke short
enough to exclude a point from the corresponding neighbourhood.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open TopologicalSpace Function
open Set hiding center
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.StarWeight

open FrontierMined CWStar

private theorem card_le (ι : Type) : #ι ≤ #(CWStar ι) := by
  apply mk_le_of_injective (f := tip)
  intro i j h
  simpa only [tip_eq, pt.injEq, and_true] using h

private theorem card : #(CWStar ℝ) = 𝔠 := by
  apply le_antisymm _ (mk_real.symm.le.trans (card_le ℝ))
  let f : CWStar ℝ → ℝ × ℝ
    | center => (0,0)
    | pt i r => (i,r.val)
  have hf : Injective f := by
    rintro (_ | ⟨i,r⟩) (_ | ⟨j,s⟩) h
    · rfl
    · exact (s.property.1.ne (congrArg Prod.snd h)).elim
    · exact (r.property.1.ne' (congrArg Prod.snd h)).elim
    · exact congrArg₂ pt (congrArg Prod.fst h) (Subtype.ext (congrArg Prod.snd h))
  simpa only [mk_prod,mk_real,lift_id,continuum_mul_self] using mk_le_of_injective hf

private theorem weight : ¬WeightAtMostContinuum (CWStar ℝ) := by
  intro h
  obtain ⟨B,hb,hcard⟩ := h.out
  obtain ⟨V,hV,-⟩ := hb.exists_subset_of_mem_open (mem_univ center) isOpen_univ
  have : Nonempty B := ⟨⟨V,hV⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def B ℝ).mp (hcard.trans_eq mk_real.symm)
  let U := Function.invFun e
  have aux (i : ℝ) : ∃ r : Ioc (0 : ℝ) 1, center ∈ (U i).val → pt i r ∈ (U i).val := by
    by_cases hi : center ∈ (U i).val
    · obtain ⟨d,hd,hs⟩ := exists_starNbhd_subset (hb.isOpen (U i).property) hi
      have hpos := lt_min (hd i) zero_lt_one
      refine ⟨⟨min (d i) 1 / 2,half_pos hpos,
        (half_lt_self hpos).le.trans (min_le_right _ _)⟩,fun _ ↦ hs ?_⟩
      exact (half_lt_self hpos).trans_le (min_le_left _ _)
    exact ⟨⟨1,zero_lt_one,le_rfl⟩,fun h' ↦ (hi h').elim⟩
  choose r hr using aux
  obtain ⟨A,ha,hc,hs⟩ := hb.exists_subset_of_mem_open (a := center)
    (show center ∈ starNbhd (fun i ↦ (r i).val) from trivial)
    (isOpen_starNbhd (fun i ↦ (r i).property.1))
  let i := e ⟨A,ha⟩
  have he : U i = ⟨A,ha⟩ := Function.leftInverse_invFun e.injective _
  have hp := hr i
  rw [he] at hp
  exact (lt_irrefl (r i).val) (hs (hp hc))

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : ¬ #(CWStar J) ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  exact (h.trans_le (card_le J)).not_ge

private instance (ι : Type) : ContractibleSpace (CWStar ι) := CWStar.contractibleSpace

/-- TBE-OP-8534. Large CW-complex with the fixed point property. -/
public theorem op8534 : Curated100Frontier8534 :=
  ⟨CWStar J,inferInstance,cwComplexSpace,fixedPointProperty,large⟩

/-- TBE-OP-9231. The star on continuum many spokes has larger weight. -/
public theorem op9231 : Curated100Frontier9231 :=
  ⟨CWStar ℝ,inferInstance,card,cwComplexSpace,weight⟩

/-- TBE-OP-9532. Large contractible CW-complex. -/
public theorem op9532 : Curated100Frontier9532 :=
  ⟨CWStar J,inferInstance,inferInstance,cwComplexSpace,large⟩

/-- TBE-OP-9578. Large simply connected CW-complex. -/
public theorem op9578 : Curated100Frontier9578 :=
  ⟨CWStar J,inferInstance,cwComplexSpace,inferInstance,large⟩

/-- TBE-OP-10014. Contractible CW-complex of weight greater than the continuum. -/
public theorem op10014 : Curated100Frontier10014 :=
  ⟨CWStar ℝ,inferInstance,inferInstance,cwComplexSpace,weight⟩

/-- TBE-OP-10018. CW-complex of large weight with the fixed point property. -/
public theorem op10018 : Curated100Frontier10018 :=
  ⟨CWStar ℝ,inferInstance,cwComplexSpace,fixedPointProperty,weight⟩

/-- TBE-OP-10086. Simply connected CW-complex of weight greater than the continuum. -/
public theorem op10086 : Curated100Frontier10086 :=
  ⟨CWStar ℝ,inferInstance,cwComplexSpace,inferInstance,weight⟩

end TopologyByExample.OpenProblems.Solutions.StarWeight
