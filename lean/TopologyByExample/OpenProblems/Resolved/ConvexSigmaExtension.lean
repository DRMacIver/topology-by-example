/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.ContinuumCubeProducts
import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# An eventually constant extension of a Σ-product

Functions equal to their minimum at all but countably many points form a convex image of the
product of an interval with the Σ-product. Their space contains the closed ordinal
interval and is sequentially compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace Topology Filter Set
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Resolved.ConvexSigmaExtension

private def carrier : Set (OmegaOne → ℝ) :=
  {f | ∃ c : unitInterval, (∀ i, f i ∈ Icc (c : ℝ) 1) ∧ {i | f i ≠ c}.Countable}

private theorem convex : Convex ℝ carrier := by
  rintro f ⟨c, hc, he⟩ g ⟨d, hd, hf⟩ a b ha hb hab
  let e : unitInterval := ⟨a * c + b * d,
    add_nonneg (mul_nonneg ha c.property.1) (mul_nonneg hb d.property.1),
    by nlinarith [c.property.2, d.property.2]⟩
  refine ⟨e, fun i ↦ ?_, (he.union hf).mono ?_⟩
  · change a * (c : ℝ) + b * (d : ℝ) ≤ a * f i + b * g i ∧ a * f i + b * g i ≤ 1
    exact ⟨add_le_add (mul_le_mul_of_nonneg_left (hc i).1 ha)
      (mul_le_mul_of_nonneg_left (hd i).1 hb), by nlinarith [(hc i).2, (hd i).2]⟩
  intro i hi
  simp only [mem_union, mem_ofPred_eq, ne_eq] at *
  by_contra h
  obtain ⟨h₁, h₂⟩ := not_or.mp h
  exact hi (by simp [not_not.mp h₁, not_not.mp h₂, e])

private theorem zero_mem : (0 : OmegaOne → ℝ) ∈ carrier := by
  refine ⟨0, fun i ↦ by simp, ?_⟩
  simp

private theorem sequential : SeqCompactSpace carrier := by
  have : SeqCompactSpace SigmaUnitInterval := SigmaUnitInterval.seqCompactSpace
  let f : unitInterval × SigmaUnitInterval → carrier := fun p ↦
    ⟨fun i ↦ max (p.1 : ℝ) (p.2.val i : ℝ), p.1,
      fun i ↦ ⟨le_max_left _ _, max_le p.1.property.2 (p.2.val i).property.2⟩,
      p.2.property.mono (by intro i hi h; exact hi (by simp [h, p.1.property.1]))⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    exact continuous_fst.subtypeVal.max
      (((continuous_apply i).comp continuous_snd.subtypeVal).subtypeVal)
  have hs : Function.Surjective f := by
    rintro ⟨g, c, hg, he⟩
    let x : SigmaUnitInterval :=
      ⟨fun i ↦ if g i = c then 0 else ⟨g i, c.property.1.trans (hg i).1, (hg i).2⟩,
        he.mono (by intro i hi h; exact hi (by simp [h]))⟩
    refine ⟨(c, x), Subtype.ext (funext fun i ↦ ?_)⟩
    by_cases h : g i = c
    · simp [f, x, h, max_eq_left c.property.1]
    · simp [f, x, h, max_eq_right (hg i).1]
  rw [seqCompactSpace_iff, ← hs.range_eq]
  exact IsSeqCompact.range hf.seqContinuous

private theorem ordinal :
    ∃ f : WithTop OmegaOne → carrier, IsClosedEmbedding f := by
  classical
  let f (x : WithTop OmegaOne) (i : OmegaOne) : ℝ := if ↑i < x then 1 else 0
  have hm (x) : f x ∈ carrier := by
    induction x with
    | top => exact ⟨1, fun i ↦ by simp [f], by simp [f]⟩
    | coe a =>
      refine ⟨0, fun i ↦ by simp [f]; split <;> simp,
        (OmegaOne.countable_Iio a).mono fun i hi ↦ ?_⟩
      by_contra h
      exact hi (by simp [f, show ¬i < a from h])
  have hc : Continuous f := by
    apply continuous_pi
    intro i
    have h : IsClopen (Iic (↑i : WithTop OmegaOne)) := ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩
    exact h.compl.continuous_indicator (continuous_const (y := (1 : ℝ))) |>.congr
      (fun x ↦ by simp [indicator, f])
  have hlt {x y : WithTop OmegaOne} (h : x < y) : f x ≠ f y := by
    obtain ⟨i, rfl⟩ := WithTop.ne_top_iff_exists.mp h.ne_top
    intro he
    simpa [f, h] using congrFun he i
  have : CompactSpace (WithTop OmegaOne) := OmegaOnePlusOne.homeomorphWithTop.compactSpace
  refine ⟨fun x ↦ ⟨f x, hm x⟩, (hc.subtype_mk hm).isClosedEmbedding ?_⟩
  intro x y h
  have he : f x = f y := congrArg Subtype.val h
  exact le_antisymm (le_of_not_gt fun h ↦ hlt h he.symm) (le_of_not_gt fun h ↦ hlt h he)

private theorem not_local : ¬ WeaklyLocallyCompactSpace carrier := by
  classical
  intro h
  obtain ⟨K, hk, hn⟩ := h.exists_compact_mem_nhds ⟨0, zero_mem⟩
  rw [nhds_subtype_eq_comap, nhds_pi, Filter.mem_comap] at hn
  obtain ⟨S, hs, hsk⟩ := hn
  obtain ⟨F, t, ht, hf⟩ := Filter.mem_pi'.mp hs
  let a : OmegaOne := Classical.arbitrary _
  let A := insert a (F : Set OmegaOne)
  let u (i : OmegaOne) : ℝ := if i ∈ A then 0 else 1
  have hu : u ∈ closure (Subtype.val '' K) := by
    apply mem_closure_iff_nhds.mpr
    intro V hv
    rw [nhds_pi, Filter.mem_pi'] at hv
    obtain ⟨G, v, hg, hgv⟩ := hv
    let w (i : OmegaOne) : ℝ := if i ∈ G then u i else 0
    have hw : w ∈ carrier := by
      refine ⟨0, fun i ↦ ?_, G.finite_toSet.countable.mono ?_⟩
      · simp [w, u]
        split_ifs <;> simp
      intro i hi
      by_contra h
      exact hi (by simp [w, show i ∉ G from h])
    refine ⟨w, hgv (fun i hi ↦ ?_), ⟨⟨w, hw⟩, hsk (hf (fun i hi ↦ ?_)), rfl⟩⟩
    · change w i ∈ v i
      rw [show w i = u i by simp [w, show i ∈ G from hi]]
      exact mem_of_mem_nhds (hg i)
    change w i ∈ t i
    rw [show w i = 0 by simp [w, u, A, show i ∈ F from hi]]
    exact mem_of_mem_nhds (ht i)
  rw [(hk.image continuous_subtypeVal).isClosed.closure_eq] at hu
  obtain ⟨⟨f, c, hc, he⟩, _, hfu⟩ := hu
  change f = u at hfu
  subst f
  have hc0 : (c : ℝ) = 0 :=
    le_antisymm (by simpa [u, A] using (hc a).1) c.property.1
  have ha : A.Countable := F.finite_toSet.countable.insert _
  apply not_countable_univ (α := OmegaOne)
  apply (ha.union he).mono
  intro i _
  by_cases h : i ∈ A
  · exact Or.inl h
  exact Or.inr (by simp [u, hc0, h])

local instance : LocallyPathConnectedSpace carrier := convex.locallyPathConnectedSpace
local instance : SeqCompactSpace carrier := sequential

/-- The product with the long ray contains a closed nonnormal ordinal plank. -/
public theorem op11687 : FrontierMined.GeneralObstructionRowMUA11687 := by
  obtain ⟨f, hf⟩ := ordinal
  have : LocallyPathConnectedSpace LongRay :=
    locallyPathConnectedSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  refine ⟨LongRay × carrier, inferInstance, inferInstance, fun h ↦ ?_, inferInstance,
    fun h ↦ ?_, inferInstance⟩
  · exact OmegaOne.not_normalSpace_prod_withTop
      (ContinuumCubeProducts.isClosedEmbedding_ofOmegaOne.prodMap hf).normalSpace
  have : Nonempty carrier := ⟨⟨0, zero_mem⟩⟩
  have : SeparableSpace LongRay :=
    DenseRange.separableSpace (f := (Prod.fst : LongRay × carrier → LongRay))
      Prod.fst_surjective.denseRange
      continuous_fst
  exact LongRay.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The extension itself has no compact neighbourhood at zero. -/
public theorem op11719 : FrontierMined.GeneralObstructionRowMUA11719 := by
  obtain ⟨f, hf⟩ := ordinal
  have : PathConnectedSpace carrier :=
    isPathConnected_iff_pathConnectedSpace.mp (convex.isPathConnected ⟨0, zero_mem⟩)
  refine ⟨carrier, inferInstance, inferInstance, inferInstance, inferInstance,
    fun h ↦ ?_, inferInstance, not_local⟩
  exact OmegaOnePlusOne.not_firstCountableTopology
    (hf.isEmbedding.comp OmegaOnePlusOne.homeomorphWithTop.isEmbedding).firstCountableTopology

end TopologyByExample.OpenProblems.Resolved.ConvexSigmaExtension
