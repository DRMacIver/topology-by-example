/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.Order.SuccPred.Int
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle17
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MillerCurveTraces
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle09
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle07`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.MillerLocalCurves
section _Consolidated_001

/-!
# Local graph curves separate the actual Miller continuum

The explicit inside and outside of a graph curve both meet a retained vertical
fibre. Thus these constructed curves separate the actual carrier, not only the
ambient plane. Countable avoidance and the dense graph traces are retained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerPlane

open MillerGraphs

/-- A graph curve lying across one retained fibre separates the actual continuum. -/
theorem separatingSet_graphCurve_carrier (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (x : cantorSet) (hx : (x : ℝ) ∈ Ioo a b)
    (hf : -1 < f x) (hg : g x < 1) :
    MillerTheory.SeparatingSet
      ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' graphCurve f g hfg a b) := by
  let e := verticalHomeomorph f g hfg
  let U := e '' (Ioo a b ×ˢ Ioo (0 : ℝ) 1)
  let V := e '' (Icc a b ×ˢ Icc (0 : ℝ) 1)ᶜ
  have hU : IsOpen U := e.isOpenMap _ (isOpen_Ioo.prod isOpen_Ioo)
  have hV : IsOpen V := e.isOpenMap _ (isClosed_Icc.prod isClosed_Icc).isOpen_compl
  have hdis : Disjoint U V := by
    apply Disjoint.image _ e.injective.injOn (subset_univ _) (subset_univ _)
    apply disjoint_left.mpr
    intro p hp hpn
    exact hpn ⟨⟨hp.1.1.le, hp.1.2.le⟩, ⟨hp.2.1.le, hp.2.2.le⟩⟩
  have hcover : U ∪ V = (graphCurve f g hfg a b)ᶜ := by
    rw [← image_union]
    have hset : (Ioo a b ×ˢ Ioo (0 : ℝ) 1) ∪ (Icc a b ×ˢ Icc (0 : ℝ) 1)ᶜ =
        (rectangleFrame a b)ᶜ := by
      ext p
      simp only [rectangleFrame, mem_union, mem_compl_iff, mem_sdiff]
      tauto
    rw [hset]
    exact e.toEquiv.image_compl _
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
    hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal,
    hdis.preimage Subtype.val, ?_, ?_, ?_⟩
  · let y : VerticalHeight := ⟨(f x + g x) / 2, by
      have h := hfg x
      constructor <;> linarith⟩
    refine ⟨verticalPoint x y, ?_⟩
    change ((x : ℝ), (f x + g x) / 2) ∈ U
    refine ⟨((x : ℝ), 1 / 2), ⟨hx, by norm_num⟩, ?_⟩
    apply Prod.ext
    · rfl
    · change f x + (g x - f x) * (1 / 2) = (f x + g x) / 2
      ring
  · refine ⟨verticalPoint x ⟨-1, by norm_num⟩, ?_⟩
    change ((x : ℝ), (-1 : ℝ)) ∈ V
    refine ⟨e.symm ((x : ℝ), -1), ?_, e.apply_symm_apply _⟩
    intro hp
    have hnonneg := hp.2.1
    change 0 ≤ (-1 - f x) / (g x - f x) at hnonneg
    have hneg : (-1 - f x) / (g x - f x) < 0 :=
      div_neg_of_neg_of_pos (by linarith) (sub_pos.mpr (hfg x))
    exact (not_le_of_gt hneg) hnonneg
  · rw [← preimage_union, hcover, preimage_compl]

/-- Countably avoiding graph curves in a Cantor window also separate the actual carrier. -/
theorem exists_avoiding_local_curve {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    (hCC : C ⊆ cantorSet) [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H) {a b c d : ℝ}
    (hab : a < b) (hcd : c < d) (hCab : C ⊆ Ioo a b)
    (haH : a ∉ Prod.fst '' H) (hbH : b ∉ Prod.fst '' H)
    (hc : -1 ≤ c) (hd : d ≤ 1)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), ∃ hfg : ∀ x, F x < G x,
      let J := graphCurve F G hfg a b
      IsCompact J ∧ MillerTheory.SeparatingSet J ∧
        MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J) ∧
        Disjoint J H ∧ J ⊆ Icc a b ×ˢ Ioo c d ∧
        (∀ x ∈ C, ∀ y, (x, y) ∈ J ↔ y = F x ∨ y = G x) ∧
        Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} := by
  obtain ⟨F, G, hfg, hJc, hJs, hJH, hJsub, hJf, hF, hG⟩ :=
    exists_avoiding_graph_curve hC hCne T hTc H hH hdis hab hcd hCab haH hbH hT
  refine ⟨F, G, hfg, hJc, hJs, ?_, hJH, hJsub, hJf, hF, hG⟩
  obtain ⟨x, hx⟩ := hCne
  have hxI := hCab hx
  have hf := (hJsub (lower_mem_graphCurve F G hfg ⟨hxI.1.le, hxI.2.le⟩)).2.1
  have hg := (hJsub (upper_mem_graphCurve F G hfg ⟨hxI.1.le, hxI.2.le⟩)).2.2
  exact separatingSet_graphCurve_carrier F G hfg ⟨x, hCC hx⟩ hxI
    (lt_of_le_of_lt hc hf) (lt_of_lt_of_le hg hd)

end TopologyByExample.MillerPlane

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PathParameter
section _Consolidated_002

/-!
# Real parameters for paths with interval fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PathLoopErasure
variable {L : Type*} [LinearOrder L] [TopologicalSpace L] [OrderTopology L]
  [CompactSpace L]

/-- The maximum of a real-valued function up to a specified point. -/
noncomputable def runningMax (f : L → ℝ) (t : L) : ℝ := sSup (f '' Iic t)

/-- A continuous running maximum is attained. -/
theorem runningMax_attained {f : L → ℝ} (hf : Continuous f) (t : L) :
    ∃ u ≤ t, runningMax f t = f u :=
  isClosed_Iic.isCompact.exists_sSup_image_eq ⟨t, le_rfl⟩ hf.continuousOn

/-- The running maximum dominates each previous value. -/
theorem le_runningMax {f : L → ℝ} (hf : Continuous f) {s t : L} (hst : s ≤ t) :
    f s ≤ runningMax f t :=
  le_csSup (isClosed_Iic.isCompact.image hf).bddAbove ⟨s, hst, rfl⟩

/-- Running maxima are nondecreasing. -/
theorem monotone_runningMax {f : L → ℝ} (hf : Continuous f) : Monotone (runningMax f) := by
  intro s t hst
  obtain ⟨u, hus, hu⟩ := runningMax_attained hf s
  rw [hu]
  exact le_runningMax hf (le_trans hus hst)

/-- Running maxima of continuous functions on compact ordered spaces are continuous. -/
theorem continuous_runningMax {f : L → ℝ} (hf : Continuous f) :
    Continuous (runningMax f) := by
  have he (t : L) : f '' Iic t = (fun u ↦ f (min u t)) '' univ := by
    ext x
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u, mem_univ u, by dsimp; rw [min_eq_left hu]⟩
    · rintro ⟨u, _, rfl⟩
      exact ⟨min u t, min_le_right _ _, rfl⟩
  change Continuous (fun t ↦ sSup (f '' Iic t))
  simp_rw [he]
  exact isCompact_univ.continuous_sSup (hf.comp (continuous_snd.min continuous_fst))

/-- A constant interval of a function remains constant under taking running maxima. -/
theorem runningMax_eq_of_constant {f : L → ℝ} (hf : Continuous f) {s t : L}
    (hst : s ≤ t) (hconst : ∀ u, s ≤ u → u ≤ t → f u = f s) :
    runningMax f s = runningMax f t := by
  apply le_antisymm (monotone_runningMax hf hst)
  obtain ⟨u, hut, hu⟩ := runningMax_attained hf t
  rw [hu]
  rcases le_total u s with hus | hsu
  · exact le_runningMax hf hus
  · rw [hconst u hsu hut]
    exact le_runningMax hf le_rfl

/-- A dense family of interval-valued functions separates distinct path fibres by running maxima. -/
theorem dense_family_runningMax_separates {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] {q : L → Y} (hq : Continuous q)
    (hinterval : ∀ s r t, s ≤ r → r ≤ t → q s = q t → q r = q s)
    {D : ℕ → C(Y, unitInterval)} (hD : DenseRange D)
    {s t : L} (hst : s ≤ t) (hne : q s ≠ q t) :
    ∃ n, runningMax (fun u ↦ (D n (q u) : ℝ)) s <
      runningMax (fun u ↦ (D n (q u) : ℝ)) t := by
  have hmiss : q t ∉ q '' Iic s := by
    rintro ⟨u, hus, hut⟩
    exact hne ((hinterval u s t hus hst hut).trans hut)
  obtain ⟨f, hf0, hf1, hfb⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_Iic.isCompact.image hq).isClosed isClosed_singleton
    (disjoint_singleton_right.mpr hmiss)
  let F : C(Y, unitInterval) :=
    ⟨fun y ↦ ⟨f y, hfb y⟩, f.continuous.subtype_mk hfb⟩
  obtain ⟨n, hn⟩ := hD.exists_dist_lt F (show (0 : ℝ) < 1 / 4 by norm_num)
  rw [dist_comm] at hn
  have happrox (y : Y) : |(D n y : ℝ) - f y| < 1 / 4 := by
    have h := lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := D n) (g := F) y) hn
    simpa only [Subtype.dist_eq, Real.dist_eq, F, ContinuousMap.coe_mk] using h
  have hcont : Continuous (fun u ↦ (D n (q u) : ℝ)) :=
    continuous_subtypeVal.comp ((D n).continuous.comp hq)
  obtain ⟨u, hus, hu⟩ := runningMax_attained hcont s
  have hu0 : f (q u) = 0 := hf0 ⟨u, hus, rfl⟩
  have ht1 : f (q t) = 1 := hf1 (mem_singleton _)
  have hsmall : (D n (q u) : ℝ) < 1 / 4 := by
    have h := (abs_lt.mp (happrox (q u))).2
    linarith
  have hlarge : 3 / 4 < (D n (q t) : ℝ) := by
    have h := (abs_lt.mp (happrox (q t))).1
    linarith
  refine ⟨n, ?_⟩
  rw [hu]
  exact lt_of_lt_of_le (by linarith) (le_runningMax hcont le_rfl)

/-- A compact second-countable Hausdorff path image admits countably many continuous,
nondecreasing interval-valued functions which distinguish exactly its fibres. -/
theorem exists_monotone_separating_family {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [SecondCountableTopology Y]
    {q : L → Y} (hq : Continuous q)
    (hinterval : ∀ s r t, s ≤ r → r ≤ t → q s = q t → q r = q s) :
    ∃ R : ℕ → L → ℝ,
      (∀ n, Continuous (R n) ∧ Monotone (R n) ∧ ∀ t, R n t ∈ Icc (0 : ℝ) 1) ∧
      ∀ s t, q s = q t ↔ ∀ n, R n s = R n t := by
  let D := TopologicalSpace.denseSeq C(Y, unitInterval)
  have hD : DenseRange D := TopologicalSpace.denseRange_denseSeq _
  let R : ℕ → L → ℝ := fun n ↦ runningMax (fun u ↦ (D n (q u) : ℝ))
  have hc (n) : Continuous (fun u ↦ (D n (q u) : ℝ)) :=
    continuous_subtypeVal.comp ((D n).continuous.comp hq)
  refine ⟨R, ?_, ?_⟩
  · intro n
    refine ⟨continuous_runningMax (hc n), monotone_runningMax (hc n), ?_⟩
    intro t
    obtain ⟨u, _, hu⟩ := runningMax_attained (hc n) t
    change runningMax _ t ∈ Icc (0 : ℝ) 1
    rw [hu]
    exact (D n (q u)).property
  · intro s t
    constructor
    · intro he n
      rcases le_total s t with hst | hts
      · exact runningMax_eq_of_constant (hc n) hst
          (fun u hsu hut ↦ congrArg (fun y ↦ (D n y : ℝ)) (hinterval s u t hsu hut he))
      · exact (runningMax_eq_of_constant (hc n) hts
          (fun u htu hus ↦ congrArg (fun y ↦ (D n y : ℝ))
            (hinterval t u s htu hus he.symm))).symm
    · intro he
      by_contra hne
      rcases le_total s t with hst | hts
      · obtain ⟨n, hn⟩ := dense_family_runningMax_separates hq hinterval hD hst hne
        exact (ne_of_lt hn) (he n)
      · obtain ⟨n, hn⟩ := dense_family_runningMax_separates hq hinterval hD hts (fun h ↦ hne h.symm)
        exact (ne_of_lt hn) (he n).symm

omit [OrderTopology L] [CompactSpace L] in
/-- A countable family of bounded nondecreasing functions combines into one continuous
nondecreasing function with exactly the same common fibres. -/
theorem combine_monotone_family {R : ℕ → L → ℝ}
    (hR : ∀ n, Continuous (R n) ∧ Monotone (R n) ∧ ∀ t, R n t ∈ Icc (0 : ℝ) 1) :
    ∃ h : L → ℝ, Continuous h ∧ Monotone h ∧
      ∀ s t, h s = h t ↔ ∀ n, R n s = R n t := by
  let w : ℕ → ℝ := fun n ↦ (1 / 2) ^ n
  have hw (n) : 0 < w n := pow_pos (by norm_num) n
  have hws : Summable w := summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hb (n) (t : L) : ‖w n * R n t‖ ≤ w n := by
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hw n).le ((hR n).2.2 t).1)]
    exact mul_le_of_le_one_right (hw n).le ((hR n).2.2 t).2
  have hs (t : L) : Summable (fun n ↦ w n * R n t) :=
    hws.of_norm_bounded (fun n ↦ hb n t)
  let h : L → ℝ := fun t ↦ ∑' n, w n * R n t
  have hle {s t : L} (hst : s ≤ t) (n) : w n * R n s ≤ w n * R n t :=
    mul_le_mul_of_nonneg_left ((hR n).2.1 hst) (hw n).le
  have hm : Monotone h := fun s t hst ↦ (hs s).tsum_le_tsum (hle hst) (hs t)
  have hstrict {s t : L} (hst : s ≤ t) {n : ℕ} (hn : R n s ≠ R n t) : h s < h t :=
    Summable.tsum_lt_tsum (hle hst)
      (mul_lt_mul_of_pos_left (lt_of_le_of_ne ((hR n).2.1 hst) hn) (hw n)) (hs s) (hs t)
  refine ⟨h, continuous_tsum (fun n ↦ continuous_const.mul (hR n).1) hws hb, hm, ?_⟩
  intro s t
  constructor
  · intro he n
    by_contra hn
    rcases le_total s t with hst | hts
    · exact (ne_of_lt (hstrict hst hn)) he
    · exact (ne_of_lt (hstrict hts (fun hh ↦ hn hh.symm))) he.symm
  · intro he
    exact tsum_congr (fun n ↦ congrArg (fun z ↦ w n * z) (he n))

/-- An interval-fibre path in a Hausdorff space has a continuous nondecreasing real
parameter with exactly the same fibres. -/
theorem path_monotone_parameter {X : Type*} [TopologicalSpace X] [T2Space X]
    {x y : X} (p : Path x y)
    (hinterval : ∀ s r t : unitInterval, s ≤ r → r ≤ t → p s = p t → p r = p s) :
    ∃ h : unitInterval → ℝ, Continuous h ∧ Monotone h ∧
      ∀ s t, h s = h t ↔ p s = p t := by
  let : CompactSpace (range p) := Path.compactSpace_range p
  let : SecondCountableTopology (range p) := Path.secondCountableTopology_range p
  let q := rangeFactorization p
  have hq : Continuous q := p.continuous.subtype_mk (fun t ↦ mem_range_self t)
  have hi : ∀ s r t : unitInterval, s ≤ r → r ≤ t → q s = q t → q r = q s := by
    intro s r t hsr hrt he
    exact Subtype.ext (hinterval s r t hsr hrt (congrArg Subtype.val he))
  obtain ⟨R, hR, hRf⟩ := exists_monotone_separating_family hq hi
  obtain ⟨h, hc, hm, hh⟩ := combine_monotone_family hR
  refine ⟨h, hc, hm, fun s t ↦ ?_⟩
  exact (hh s t).trans ((hRf s t).symm.trans Subtype.ext_iff)

end TopologyByExample.PathLoopErasure

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PathToArc
section _Consolidated_003

/-!
# Extracting an arc from a Hausdorff path

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.PathLoopErasure
variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X}

/-- A path with interval fibres and distinct endpoints admits an injective reparametrisation. -/
theorem injective_path_of_interval_fibres (p : Path x y) (hxy : x ≠ y)
    (hinterval : ∀ s r t : unitInterval, s ≤ r → r ≤ t → p s = p t → p r = p s) :
    ∃ r : Path x y, Function.Injective r ∧ range r ⊆ range p := by
  classical
  obtain ⟨h, hc, hm, he⟩ := path_monotone_parameter p hinterval
  choose inv hinv using (fun z : range h ↦ z.property)
  let k : range h → X := fun z ↦ p (inv z)
  have hkval (t : unitInterval) : k ⟨h t, mem_range_self t⟩ = p t :=
    (he _ _).mp (hinv _)
  have hk : Continuous k := by
    have hquot := IsQuotientMap.of_surjective_continuous
      (Set.rangeFactorization_surjective (f := h))
      (hc.subtype_mk (fun t ↦ mem_range_self t))
    apply hquot.continuous_iff.mpr
    convert p.continuous using 1
    exact funext hkval
  have hki : Function.Injective k := by
    intro a b hab
    apply Subtype.ext
    exact (hinv a).symm.trans (((he _ _).mpr hab).trans (hinv b))
  have h01 : h 0 < h 1 := lt_of_le_of_ne (hm (show (0 : unitInterval) ≤ 1 from bot_le)) (by
    intro hh
    exact hxy (p.source.symm.trans (((he 0 1).mp hh).trans p.target)))
  let seg := Path.segment (h 0) (h 1)
  have hmem (t : unitInterval) : seg t ∈ range h := by
    apply (isPreconnected_range hc).ordConnected.out (mem_range_self 0) (mem_range_self 1)
    rw [← segment_eq_Icc h01.le, ← Path.range_segment]
    exact mem_range_self t
  let r : Path x y :=
    { toFun := fun t ↦ k ⟨seg t, hmem t⟩
      continuous_toFun := hk.comp (seg.continuous.subtype_mk hmem)
      source' := by
        simpa only [seg.source] using (hkval 0).trans p.source
      target' := by
        simpa only [seg.target] using (hkval 1).trans p.target }
  refine ⟨r, ?_, ?_⟩
  · intro s t hst
    have hs : seg s = seg t := congrArg Subtype.val (hki hst)
    exact Path.segment_injective_of_ne (ne_of_lt h01) hs
  · rintro _ ⟨t, rfl⟩
    exact ⟨inv ⟨seg t, hmem t⟩, rfl⟩

/-- Every Hausdorff path between distinct points contains an injective path with those endpoints. -/
theorem path_contains_injective (p : Path x y) (hxy : x ≠ y) :
    ∃ r : Path x y, Function.Injective r ∧ range r ⊆ range p := by
  obtain ⟨q, hqp, hq⟩ := path_with_interval_fibres p
  obtain ⟨r, hr, hrq⟩ := injective_path_of_interval_fibres q hxy hq
  exact ⟨r, hr, hrq.trans hqp⟩

end TopologyByExample.PathLoopErasure

namespace TopologyByExample

/-- A Hausdorff path-preconnected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_t2_pathPreconnected {X : Type*} [TopologicalSpace X]
    [T2Space X] [PathPreconnectedSpace X] : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  obtain ⟨r, hr, _⟩ := PathLoopErasure.path_contains_injective p hxy
  exact ⟨r, hr⟩

/-- A locally path-connected Hausdorff space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected {X : Type*}
    [TopologicalSpace X]
    [T2Space X] [LocallyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let V := pathComponentIn U x
  have hV : IsPathConnected V := isPathConnected_pathComponentIn hx
  let : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hV
  exact ⟨V, hU.pathComponentIn x, mem_pathComponentIn_self hx,
    pathComponentIn_subset, injectivelyPathConnectedSpace_of_t2_pathPreconnected⟩

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ArcObstructions
section _Consolidated_004

/-!
# Arc connectedness from regularity or ultraconnectedness and local arc connectedness

This file proves two ZFC obstructions to the failure of arc connectedness:

* `TopologyByExample.injectivelyPathConnectedSpace_of_regular_pathPreconnected_locally`:
  a regular, path-connected, locally arc-connected space is arc connected.
* `TopologyByExample.injectivelyPathConnectedSpace_of_ultraconnected_locally`:
  an ultraconnected, locally arc-connected space is arc connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A regular, path-connected, locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_regular_pathPreconnected_locally
    [RegularSpace X] [PathPreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hmk : SeparationQuotient.mk x = SeparationQuotient.mk y
  · obtain ⟨V, hV, hxV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ trivial
    have hinsep : Inseparable x y := SeparationQuotient.mk_eq_mk.mp hmk
    have hyV : y ∈ V := (hinsep.mem_open_iff hV).mp hxV
    obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨x, hxV⟩ ⟨y, hyV⟩
      (fun h ↦ hxy (congrArg Subtype.val h))
    exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩
  · have : PathPreconnectedSpace (SeparationQuotient X) := by
      refine ⟨fun a b ↦ ?_⟩
      obtain ⟨xa, rfl⟩ := SeparationQuotient.surjective_mk a
      obtain ⟨xb, rfl⟩ := SeparationQuotient.surjective_mk b
      obtain ⟨p⟩ := PathPreconnectedSpace.joined xa xb
      exact ⟨p.map SeparationQuotient.continuous_mk⟩
    have : T2Space (SeparationQuotient X) := inferInstance
    have : InjectivelyPathConnectedSpace (SeparationQuotient X) :=
      injectivelyPathConnectedSpace_of_t2_pathPreconnected
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path
      (SeparationQuotient.mk x) (SeparationQuotient.mk y) hmk
    let lift : unitInterval → X := fun t ↦
      if t = 0 then x
      else if t = 1 then y
      else Classical.choose (SeparationQuotient.surjective_mk (q t))
    have hcomp : SeparationQuotient.mk ∘ lift = q := by
      funext t
      change SeparationQuotient.mk (lift t) = q t
      dsimp [lift]
      split_ifs with ht0 ht1
      · subst ht0; exact q.source.symm
      · subst ht1; exact q.target.symm
      · exact Classical.choose_spec (SeparationQuotient.surjective_mk (q t))
    have hcont : Continuous lift :=
      SeparationQuotient.isInducing_mk.continuous_iff.mpr (by simpa only [hcomp] using q.continuous)
    have hinj : Function.Injective lift := by
      intro s t hst
      apply hq
      have := congrArg SeparationQuotient.mk hst
      simpa only [Function.comp_apply] using
        (congrFun hcomp s).symm.trans (this.trans (congrFun hcomp t))
    refine ⟨⟨⟨lift, hcont⟩, ?_, ?_⟩, hinj⟩
    · simp [lift]
    · simp [lift]

/-- An ultraconnected, locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_ultraconnected_locally
    [UltraconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  obtain ⟨V, hV, hzV, -, hArc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
  have hxV : x ∈ V := by
    have h := mem_closure_iff.mp hzx V hV hzV
    obtain ⟨w, hwV, hwx⟩ := h
    rwa [mem_singleton_iff.mp hwx] at hwV
  have hyV : y ∈ V := by
    have h := mem_closure_iff.mp hzy V hV hzV
    obtain ⟨w, hwV, hwy⟩ := h
    rwa [mem_singleton_iff.mp hwy] at hwV
  obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨x, hxV⟩ ⟨y, hyV⟩
    (fun h ↦ hxy (congrArg Subtype.val h))
  exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompleteArcSpace
section _Consolidated_005

/-!
# The complete arc space over a topological space

Given any topological space `X`, `CompleteArcSpace X` adjoins an open unit interval `(0, 1)`
between every ordered pair of distinct points of `X`. A subset `W` is open if its trace on `X` is
open, its trace on every open edge is open, every vertex in `W` has a collar inside `W` on every
incident edge, and every vertex in `W` has an open neighbourhood in `X` all of whose internal edges
lie in `W`.

## Main results

* `TopologyByExample.CompleteArcSpace.isClosedEmbedding_vertex`: `X` embeds as a closed subspace
  of `CompleteArcSpace X`.
* `TopologyByExample.CompleteArcSpace.isOpenEmbedding_edgePt`: each open edge embeds openly.
* `TopologyByExample.CompleteArcSpace.t2Space`: `CompleteArcSpace X` preserves Hausdorffness.
* `TopologyByExample.CompleteArcSpace.normalSpace`: `CompleteArcSpace X` preserves normality.
* `TopologyByExample.CompleteArcSpace.completelyNormalSpace`: `CompleteArcSpace X` preserves
  complete normality.
* `TopologyByExample.CompleteArcSpace.pathPreconnectedSpace`,
  `TopologyByExample.CompleteArcSpace.pathConnectedSpace`,
  `TopologyByExample.CompleteArcSpace.connectedSpace`,
  `TopologyByExample.CompleteArcSpace.locallyPathConnectedSpace`,
  `TopologyByExample.CompleteArcSpace.injectivelyPathConnectedSpace`,
  `TopologyByExample.CompleteArcSpace.locallyInjectivelyPathConnectedSpace`: connectedness and local
  connectedness properties of `CompleteArcSpace X`.
* `TopologyByExample.CompleteArcSpace.not_countablyMetacompactSpace_of_not`,
  `TopologyByExample.CompleteArcSpace.not_completelyNormalSpace_of_not`,
  `TopologyByExample.CompleteArcSpace.not_perfectlyNormalSpace_of_not`: closed-hereditary
  failures pass from `X` to `CompleteArcSpace X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CompleteArcSpace

/-- Ordered pairs of distinct points of `X`, indexing the open arcs of `CompleteArcSpace X`. -/
abbrev Edge (X : Type*) : Type _ := { p : X × X // p.1 ≠ p.2 }

/-- The open unit interval `(0, 1)`. -/
abbrev OpenI : Type := Set.Ioo (0 : ℝ) 1

end CompleteArcSpace

/-- The complete arc space over `X`, joining every ordered pair of distinct points of `X` by an
open unit interval. -/
def CompleteArcSpace (X : Type*) : Type _ :=
  X ⊕ (CompleteArcSpace.Edge X × CompleteArcSpace.OpenI)

namespace CompleteArcSpace

variable {X : Type*}

/-- Inclusion of the vertex set `X` into `CompleteArcSpace X`. -/
def vertex (x : X) : CompleteArcSpace X := Sum.inl x

/-- Inclusion of an open edge interior `OpenI` along `e : Edge X`. -/
def edgePt (e : Edge X) (t : OpenI) : CompleteArcSpace X := Sum.inr (e, t)

theorem vertex_injective : Function.Injective (vertex : X → CompleteArcSpace X) :=
  Sum.inl_injective

theorem edgePt_injective (e : Edge X) : Function.Injective (edgePt e) :=
  fun _ _ h ↦ Prod.mk.inj (Sum.inr.inj h) |>.2

theorem vertex_ne_edgePt (x : X) (e : Edge X) (t : OpenI) : vertex x ≠ edgePt e t :=
  Sum.inl_ne_inr

theorem edgePt_eq_iff {e₁ e₂ : Edge X} {t₁ t₂ : OpenI} :
    edgePt e₁ t₁ = edgePt e₂ t₂ ↔ e₁ = e₂ ∧ t₁ = t₂ :=
  ⟨fun h ↦ Prod.mk.inj (Sum.inr.inj h), fun ⟨h1, h2⟩ ↦ by subst h1; subst h2; rfl⟩

instance nonempty [Nonempty X] : Nonempty (CompleteArcSpace X) :=
  ⟨vertex (Classical.arbitrary X)⟩

instance nontrivial [Nontrivial X] : Nontrivial (CompleteArcSpace X) :=
  vertex_injective.nontrivial

/-! ### Topology on `CompleteArcSpace X` -/

variable [TopologicalSpace X]

/-- The open-set predicate defining the topology on `CompleteArcSpace X`. -/
def IsOpenSet (W : Set (CompleteArcSpace X)) : Prop :=
  IsOpen (vertex ⁻¹' W) ∧
  (∀ e : Edge X, IsOpen (edgePt e ⁻¹' W)) ∧
  (∀ x, vertex x ∈ W → ∀ y (hxy : x ≠ y),
    (∃ ε : ℝ, 0 < ε ∧ ∀ t : OpenI, t.val < ε → edgePt ⟨(x, y), hxy⟩ t ∈ W) ∧
    (∃ ε : ℝ, 0 < ε ∧ ∀ t : OpenI, 1 - ε < t.val → edgePt ⟨(y, x), hxy.symm⟩ t ∈ W)) ∧
  (∀ x, vertex x ∈ W → ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ vertex ⁻¹' W ∧
    ∀ u ∈ U, ∀ v ∈ U, ∀ (huv : u ≠ v), ∀ t : OpenI, edgePt ⟨(u, v), huv⟩ t ∈ W)

instance instTopologicalSpace : TopologicalSpace (CompleteArcSpace X) where
  IsOpen := IsOpenSet
  isOpen_univ := by
    refine ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ ⟨⟨1, one_pos, fun _ _ ↦ trivial⟩,
      ⟨1, one_pos, fun _ _ ↦ trivial⟩⟩, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _,
      fun _ _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter W₁ W₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun e ↦ (h₁.2.1 e).inter (h₂.2.1 e), fun x hx y hxy ↦ ?_,
      fun x hx ↦ ?_⟩
    · obtain ⟨⟨ε₁, hε₁, h₁out⟩, ⟨δ₁, hδ₁, h₁in⟩⟩ := h₁.2.2.1 x hx.1 y hxy
      obtain ⟨⟨ε₂, hε₂, h₂out⟩, ⟨δ₂, hδ₂, h₂in⟩⟩ := h₂.2.2.1 x hx.2 y hxy
      refine ⟨⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun t ht ↦
        ⟨h₁out t (lt_of_lt_of_le ht (min_le_left _ _)),
         h₂out t (lt_of_lt_of_le ht (min_le_right _ _))⟩⟩,
        ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun t ht ↦
          ⟨h₁in t (by linarith [min_le_left δ₁ δ₂]),
           h₂in t (by linarith [min_le_right δ₁ δ₂])⟩⟩⟩
    · obtain ⟨U₁, hU₁, hx₁, hsub₁, hedge₁⟩ := h₁.2.2.2 x hx.1
      obtain ⟨U₂, hU₂, hx₂, hsub₂, hedge₂⟩ := h₂.2.2.2 x hx.2
      exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩,
        inter_subset_inter hsub₁ hsub₂,
        fun u hu v hv huv t ↦ ⟨hedge₁ u hu.1 v hv.1 huv t, hedge₂ u hu.2 v hv.2 huv t⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (hS W hW).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (hS W hW).2.1 e
    · obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
      obtain ⟨⟨ε₁, hε₁, hout⟩, ⟨ε₂, hε₂, hin⟩⟩ := (hS W hW).2.2.1 x hxW y hxy
      exact ⟨⟨ε₁, hε₁, fun t ht ↦ mem_sUnion.2 ⟨W, hW, hout t ht⟩⟩,
        ⟨ε₂, hε₂, fun t ht ↦ mem_sUnion.2 ⟨W, hW, hin t ht⟩⟩⟩
    · obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
      obtain ⟨U, hU, hxU, hsub, hedge⟩ := (hS W hW).2.2.2 x hxW
      exact ⟨U, hU, hxU, hsub.trans (preimage_mono (subset_sUnion_of_mem hW)),
        fun u hu v hv huv t ↦ mem_sUnion.2 ⟨W, hW, hedge u hu v hv huv t⟩⟩

theorem isOpen_iff {W : Set (CompleteArcSpace X)} : IsOpen W ↔ IsOpenSet W := Iff.rfl

theorem continuous_vertex : Continuous (vertex : X → CompleteArcSpace X) :=
  continuous_def.2 fun _ hW ↦ hW.1

theorem continuous_edgePt (e : Edge X) : Continuous (edgePt e) :=
  continuous_def.2 fun _ hW ↦ hW.2.1 e

/-- A set containing no vertices is open whenever its trace on every open edge is open. -/
theorem isOpen_of_disjoint_range_vertex {W : Set (CompleteArcSpace X)}
    (hdisj : ∀ x, vertex x ∉ W) (hedge : ∀ e : Edge X, IsOpen (edgePt e ⁻¹' W)) :
    IsOpen W := by
  refine ⟨?_, hedge, fun x hx ↦ (hdisj x hx).elim, fun x hx ↦ (hdisj x hx).elim⟩
  have hpre : vertex ⁻¹' W = ∅ := eq_empty_of_forall_notMem hdisj
  rw [hpre]
  exact isOpen_empty

/-- A general open neighbourhood of `vertex '' U`: it contains all internal edges inside the
sub-neighbourhoods `N x` (`x ∈ U`) and collars of width `ε u v` around endpoints in `U`. -/
def halfEdgeNbhd (U : Set X) (N : X → Set X) (ε : X → X → ℝ) : Set (CompleteArcSpace X) :=
  { z | match z with
    | Sum.inl x => x ∈ U
    | Sum.inr (e, t) =>
      (∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x) ∨
      (e.val.1 ∈ U ∧ t.val < ε e.val.1 e.val.2) ∨
      (e.val.2 ∈ U ∧ 1 - ε e.val.2 e.val.1 < t.val) }

omit [TopologicalSpace X] in
theorem preimage_vertex_halfEdgeNbhd (U : Set X) (N : X → Set X) (ε : X → X → ℝ) :
    vertex ⁻¹' halfEdgeNbhd U N ε = U := rfl

theorem isOpen_halfEdgeNbhd {U : Set X} {N : X → Set X} {ε : X → X → ℝ}
    (hU : IsOpen U) (hN_open : ∀ x ∈ U, IsOpen (N x)) (hN_mem : ∀ x ∈ U, x ∈ N x)
    (hN_sub : ∀ x ∈ U, N x ⊆ U) (hε : ∀ u ∈ U, ∀ v, u ≠ v → 0 < ε u v) :
    IsOpen (halfEdgeNbhd U N ε) := by
  refine ⟨hU, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · have hset : edgePt e ⁻¹' halfEdgeNbhd U N ε =
        { t : OpenI | ∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x } ∪
        ({ t : OpenI | e.val.1 ∈ U } ∩ { t : OpenI | t.val < ε e.val.1 e.val.2 }) ∪
        ({ t : OpenI | e.val.2 ∈ U } ∩ { t : OpenI | 1 - ε e.val.2 e.val.1 < t.val }) := by
      ext t
      change ((∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x) ∨
        (e.val.1 ∈ U ∧ t.val < ε e.val.1 e.val.2) ∨
        (e.val.2 ∈ U ∧ 1 - ε e.val.2 e.val.1 < t.val)) ↔
        (((∃ x ∈ U, e.val.1 ∈ N x ∧ e.val.2 ∈ N x) ∨
          (e.val.1 ∈ U ∧ t.val < ε e.val.1 e.val.2)) ∨
          (e.val.2 ∈ U ∧ 1 - ε e.val.2 e.val.1 < t.val))
      exact or_assoc.symm
    rw [hset]
    exact (isOpen_const.union
      (isOpen_const.inter (isOpen_lt continuous_subtypeVal continuous_const))).union
      (isOpen_const.inter (isOpen_lt continuous_const continuous_subtypeVal))
  · exact ⟨⟨ε x y, hε x hx y hxy, fun _ ht ↦ Or.inr (Or.inl ⟨hx, ht⟩)⟩,
      ⟨ε x y, hε x hx y hxy, fun _ ht ↦ Or.inr (Or.inr ⟨hx, ht⟩)⟩⟩
  · exact ⟨N x, hN_open x hx, hN_mem x hx, hN_sub x hx,
      fun _ hu _ hv _ _ ↦ Or.inl ⟨x, hx, hu, hv⟩⟩

/-- Canonical open lift of an open set `U ⊆ X` with collar radius `r`. -/
def openLiftWith (U : Set X) (r : ℝ) : Set (CompleteArcSpace X) :=
  halfEdgeNbhd U (fun _ ↦ U) (fun _ _ ↦ r)

theorem isOpen_openLiftWith {U : Set X} (hU : IsOpen U) {r : ℝ} (hr : 0 < r) :
    IsOpen (openLiftWith U r) :=
  isOpen_halfEdgeNbhd hU (fun _ _ ↦ hU) (fun _ hx ↦ hx) (fun _ _ ↦ subset_rfl)
    (fun _ _ _ _ ↦ hr)

omit [TopologicalSpace X] in
theorem preimage_vertex_openLiftWith (U : Set X) (r : ℝ) :
    vertex ⁻¹' openLiftWith U r = U := rfl

/-! ### Embeddings of vertices and open edges -/

/-- The vertex map `X → CompleteArcSpace X` is a closed embedding. -/
theorem isClosedEmbedding_vertex : IsClosedEmbedding (vertex : X → CompleteArcSpace X) := by
  refine ⟨⟨⟨?_⟩, vertex_injective⟩, ?_⟩
  · ext U
    rw [isOpen_induced_iff]
    refine ⟨fun hU ↦ ⟨openLiftWith U (1 / 2), isOpen_openLiftWith hU (by norm_num),
      preimage_vertex_openLiftWith U (1 / 2)⟩, ?_⟩
    rintro ⟨W, hW, rfl⟩
    exact hW.1
  · rw [← isOpen_compl_iff]
    refine isOpen_of_disjoint_range_vertex (fun x hx ↦ hx (mem_range_self x)) fun e ↦ ?_
    have hpre : edgePt e ⁻¹' (range vertex)ᶜ = univ := by
      ext t
      simp only [mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
      rintro ⟨x, hx⟩
      exact vertex_ne_edgePt x e t hx
    rw [hpre]
    exact isOpen_univ

/-- Each open edge `OpenI → CompleteArcSpace X` is an open embedding. -/
theorem isOpenEmbedding_edgePt (e : Edge X) : IsOpenEmbedding (edgePt e) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_edgePt e)
    (edgePt_injective e) fun P hP ↦ ?_
  refine isOpen_of_disjoint_range_vertex ?_ fun e' ↦ ?_
  · rintro x ⟨t, _, ht⟩
    exact vertex_ne_edgePt x e t ht.symm
  · by_cases he : e' = e
    · subst he
      rwa [preimage_image_eq _ (edgePt_injective e')]
    · have hpre : edgePt e' ⁻¹' (edgePt e '' P) = ∅ := by
        ext t
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨s, _, hs⟩
        exact he (edgePt_eq_iff.1 hs).1.symm
      rw [hpre]
      exact isOpen_empty

/-! ### Hausdorff separation -/

omit [TopologicalSpace X] in
theorem disjoint_openLiftWith {U V : Set X} (hUV : Disjoint U V) {r : ℝ} (hr : r ≤ 1 / 2) :
    Disjoint (openLiftWith U r) (openLiftWith V r) := by
  rw [disjoint_left]
  intro z hzU hzV
  rcases z with x | ⟨e, t⟩
  · exact disjoint_left.1 hUV hzU hzV
  · rcases hzU with ⟨_, _, huU, hvU⟩ | ⟨huU, htU⟩ | ⟨hvU, htU⟩
    · rcases hzV with ⟨_, _, huV, _⟩ | ⟨huV, _⟩ | ⟨hvV, _⟩
      · exact disjoint_left.1 hUV huU huV
      · exact disjoint_left.1 hUV huU huV
      · exact disjoint_left.1 hUV hvU hvV
    · rcases hzV with ⟨_, _, huV, _⟩ | ⟨huV, _⟩ | ⟨_, htV⟩
      · exact disjoint_left.1 hUV huU huV
      · exact disjoint_left.1 hUV huU huV
      · linarith
    · rcases hzV with ⟨_, _, _, hvV⟩ | ⟨_, htV⟩ | ⟨hvV, _⟩
      · exact disjoint_left.1 hUV hvU hvV
      · linarith
      · exact disjoint_left.1 hUV hvU hvV

private theorem t2Separation_vertex_edgePt [T2Space X] (x : X) (e : Edge X) (t : OpenI) :
    ∃ U V : Set (CompleteArcSpace X), IsOpen U ∧ IsOpen V ∧
      vertex x ∈ U ∧ edgePt e t ∈ V ∧ Disjoint U V := by
  have hx1 : ∃ U₁ : Set X, IsOpen U₁ ∧ x ∈ U₁ ∧ (e.val.1 ∈ U₁ → e.val.1 = x) := by
    by_cases h : e.val.1 = x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ h⟩
    · obtain ⟨U₁, V₁, hU₁, _, hxU₁, heV₁, hdisj⟩ := t2_separation (Ne.symm h)
      exact ⟨U₁, hU₁, hxU₁, fun heU₁ ↦ (disjoint_left.1 hdisj heU₁ heV₁).elim⟩
  have hx2 : ∃ U₂ : Set X, IsOpen U₂ ∧ x ∈ U₂ ∧ (e.val.2 ∈ U₂ → e.val.2 = x) := by
    by_cases h : e.val.2 = x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ h⟩
    · obtain ⟨U₂, V₂, hU₂, _, hxU₂, heV₂, hdisj⟩ := t2_separation (Ne.symm h)
      exact ⟨U₂, hU₂, hxU₂, fun heU₂ ↦ (disjoint_left.1 hdisj heU₂ heV₂).elim⟩
  obtain ⟨U₁, hU₁, hxU₁, h1⟩ := hx1
  obtain ⟨U₂, hU₂, hxU₂, h2⟩ := hx2
  let U : Set X := U₁ ∩ U₂
  have hU : IsOpen U := hU₁.inter hU₂
  have hxU : x ∈ U := ⟨hxU₁, hxU₂⟩
  have hnotBoth : ¬(e.val.1 ∈ U ∧ e.val.2 ∈ U) := by
    rintro ⟨he1, he2⟩
    exact e.property ((h1 he1.1).trans (h2 he2.2).symm)
  let r : ℝ := min t.val (1 - t.val) / 2
  have hr_pos : 0 < r := by
    have ht1 : 0 < t.val := t.property.1
    have ht2 : 0 < 1 - t.val := sub_pos.2 t.property.2
    exact half_pos (lt_min ht1 ht2)
  have hr_lt : r < t.val := by
    have hle : min t.val (1 - t.val) ≤ t.val := min_le_left _ _
    have ht1 : 0 < t.val := t.property.1
    change min t.val (1 - t.val) / 2 < t.val
    linarith
  have hlt_sub : t.val < 1 - r := by
    have hle : min t.val (1 - t.val) ≤ 1 - t.val := min_le_right _ _
    have ht2 : 0 < 1 - t.val := sub_pos.2 t.property.2
    change t.val < 1 - min t.val (1 - t.val) / 2
    linarith
  let P : Set OpenI := { s : OpenI | r < s.val ∧ s.val < 1 - r }
  have hP : IsOpen P :=
    (isOpen_lt continuous_const continuous_subtypeVal).inter
      (isOpen_lt continuous_subtypeVal continuous_const)
  refine ⟨openLiftWith U r, edgePt e '' P, isOpen_openLiftWith hU hr_pos,
    (isOpenEmbedding_edgePt e).isOpenMap P hP, hxU, ⟨t, ⟨hr_lt, hlt_sub⟩, rfl⟩, ?_⟩
  rw [disjoint_left]
  rintro _ hzU ⟨s, ⟨hrs, hsr⟩, rfl⟩
  rcases hzU with ⟨_, _, he1, he2⟩ | ⟨_, hlt⟩ | ⟨_, hgt⟩
  · exact hnotBoth ⟨he1, he2⟩
  · linarith
  · linarith

/-- `CompleteArcSpace X` is Hausdorff whenever `X` is Hausdorff. -/
instance t2Space [T2Space X] : T2Space (CompleteArcSpace X) where
  t2 z₁ z₂ hne := by
    rcases z₁ with x₁ | ⟨e₁, t₁⟩ <;> rcases z₂ with x₂ | ⟨e₂, t₂⟩
    · have hx : x₁ ≠ x₂ := fun h ↦ hne (congrArg vertex h)
      obtain ⟨U, V, hU, hV, hx₁, hx₂, hUV⟩ := t2_separation hx
      exact ⟨openLiftWith U (1 / 2), openLiftWith V (1 / 2),
        isOpen_openLiftWith hU (by norm_num), isOpen_openLiftWith hV (by norm_num),
        hx₁, hx₂, disjoint_openLiftWith hUV le_rfl⟩
    · exact t2Separation_vertex_edgePt x₁ e₂ t₂
    · obtain ⟨U, V, hU, hV, hx₂, ht₁, hUV⟩ := t2Separation_vertex_edgePt x₂ e₁ t₁
      exact ⟨V, U, hV, hU, ht₁, hx₂, hUV.symm⟩
    · by_cases he : e₁ = e₂
      · subst he
        have ht : t₁ ≠ t₂ := fun h ↦ hne (congrArg (edgePt e₁) h)
        obtain ⟨P, Q, hP, hQ, ht₁, ht₂, hPQ⟩ := t2_separation ht
        refine ⟨edgePt e₁ '' P, edgePt e₁ '' Q,
          (isOpenEmbedding_edgePt e₁).isOpenMap P hP,
          (isOpenEmbedding_edgePt e₁).isOpenMap Q hQ,
          ⟨t₁, ht₁, rfl⟩, ⟨t₂, ht₂, rfl⟩, ?_⟩
        exact disjoint_image_of_injective (edgePt_injective e₁) hPQ
      · refine ⟨edgePt e₁ '' univ, edgePt e₂ '' univ,
          (isOpenEmbedding_edgePt e₁).isOpenMap univ isOpen_univ,
          (isOpenEmbedding_edgePt e₂).isOpenMap univ isOpen_univ,
          ⟨t₁, trivial, rfl⟩, ⟨t₂, trivial, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨s₁, _, rfl⟩ ⟨s₂, _, hs⟩
        exact he (edgePt_eq_iff.1 hs).1.symm

/-! ### Normality and complete normality -/

private theorem exists_collar_avoiding_closed {F : Set (CompleteArcSpace X)} (hF : IsClosed F)
    {U : Set X} (hUF : ∀ x ∈ U, vertex x ∉ F) :
    ∃ ε : X → X → ℝ,
      (∀ u ∈ U, ∀ v, u ≠ v → 0 < ε u v ∧ ε u v ≤ 1 / 4) ∧
      (∀ u ∈ U, ∀ v, ∀ huv : u ≠ v, ∀ t : OpenI,
        t.val ≤ ε u v → edgePt ⟨(u, v), huv⟩ t ∉ F) ∧
      (∀ u ∈ U, ∀ v, ∀ huv : u ≠ v, ∀ t : OpenI,
        1 - ε u v ≤ t.val → edgePt ⟨(v, u), huv.symm⟩ t ∉ F) := by
  classical
  have hex : ∀ u v : X, ∃ r : ℝ,
      0 < r ∧ r ≤ 1 / 4 ∧
      (u ∈ U → ∀ huv : u ≠ v,
        (∀ t : OpenI, t.val ≤ r → edgePt ⟨(u, v), huv⟩ t ∉ F) ∧
        (∀ t : OpenI, 1 - r ≤ t.val → edgePt ⟨(v, u), huv.symm⟩ t ∉ F)) := by
    intro u v
    by_cases h : u ∈ U ∧ u ≠ v
    · obtain ⟨hu, huv⟩ := h
      obtain ⟨⟨δ₁, hδ₁, hout⟩, ⟨δ₂, hδ₂, hin⟩⟩ := hF.isOpen_compl.2.2.1 u (hUF u hu) v huv
      let r : ℝ := min (min δ₁ δ₂ / 2) (1 / 4)
      have hmin_pos : 0 < min δ₁ δ₂ := lt_min hδ₁ hδ₂
      have hr_pos : 0 < r := lt_min (half_pos hmin_pos) (by norm_num)
      have hr_le : r ≤ 1 / 4 := min_le_right _ _
      have hr_lt₁ : r < δ₁ := by
        have h1 : r ≤ min δ₁ δ₂ / 2 := min_le_left _ _
        have h2 : min δ₁ δ₂ ≤ δ₁ := min_le_left _ _
        linarith
      have hr_lt₂ : r < δ₂ := by
        have h1 : r ≤ min δ₁ δ₂ / 2 := min_le_left _ _
        have h2 : min δ₁ δ₂ ≤ δ₂ := min_le_right _ _
        linarith
      refine ⟨r, hr_pos, hr_le, fun _ huv' ↦ ⟨fun t ht ↦ ?_, fun t ht ↦ ?_⟩⟩
      · exact hout t (lt_of_le_of_lt ht hr_lt₁)
      · exact hin t (by linarith)
    · refine ⟨1 / 4, by norm_num, le_rfl, fun hu huv ↦ (h ⟨hu, huv⟩).elim⟩
  choose ε hε_pos hε_le hε_avoid using hex
  exact ⟨ε, fun u _ v _ ↦ ⟨hε_pos u v, hε_le u v⟩,
    fun u hu v huv t ht ↦ (hε_avoid u v hu huv).1 t ht,
    fun u hu v huv t ht ↦ (hε_avoid u v hu huv).2 t ht⟩

private theorem exists_internal_nbhd_avoiding_closed
    {F : Set (CompleteArcSpace X)} (hF : IsClosed F)
    {U : Set X} (hU : IsOpen U) (hUF : ∀ x ∈ U, vertex x ∉ F) :
    ∃ N : X → Set X,
      (∀ x ∈ U, IsOpen (N x)) ∧
      (∀ x ∈ U, x ∈ N x) ∧
      (∀ x ∈ U, N x ⊆ U) ∧
      (∀ x ∈ U, ∀ u ∈ N x, ∀ v ∈ N x, ∀ huv : u ≠ v, ∀ t : OpenI,
        edgePt ⟨(u, v), huv⟩ t ∉ F) := by
  classical
  have hex : ∀ x : X, ∃ N : Set X,
      x ∈ U → IsOpen N ∧ x ∈ N ∧ N ⊆ U ∧
        ∀ u ∈ N, ∀ v ∈ N, ∀ huv : u ≠ v, ∀ t : OpenI, edgePt ⟨(u, v), huv⟩ t ∉ F := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨V, hV, hxV, _, hedge⟩ := hF.isOpen_compl.2.2.2 x (hUF x hx)
      exact ⟨V ∩ U, fun _ ↦ ⟨hV.inter hU, ⟨hxV, hx⟩, inter_subset_right,
        fun u hu v hv huv t ↦ hedge u hu.1 v hv.1 huv t⟩⟩
    · exact ⟨∅, fun h ↦ (hx h).elim⟩
  choose N hN using hex
  exact ⟨N, fun x hx ↦ (hN x hx).1, fun x hx ↦ (hN x hx).2.1,
    fun x hx ↦ (hN x hx).2.2.1, fun x hx ↦ (hN x hx).2.2.2⟩

/-- Core separation lemma: separated subsets of `CompleteArcSpace X` whose vertex traces admit
disjoint open neighbourhoods in `X` admit disjoint open neighbourhoods in `CompleteArcSpace X`. -/
private theorem exists_disjoint_open_of_separated_and_vertex_sep
    {A B : Set (CompleteArcSpace X)} (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    {U₀ V₀ : Set X} (hU₀ : IsOpen U₀) (hV₀ : IsOpen V₀) (hUV₀ : Disjoint U₀ V₀)
    (hAU₀ : vertex ⁻¹' A ⊆ U₀) (hBV₀ : vertex ⁻¹' B ⊆ V₀) :
    ∃ G_A G_B : Set (CompleteArcSpace X), IsOpen G_A ∧ IsOpen G_B ∧
      A ⊆ G_A ∧ B ⊆ G_B ∧ Disjoint G_A G_B := by
  let U_A : Set X := U₀ \ (vertex ⁻¹' closure B)
  let U_B : Set X := V₀ \ (vertex ⁻¹' closure A)
  have hU_A : IsOpen U_A := hU₀.sdiff (isClosed_closure.preimage continuous_vertex)
  have hU_B : IsOpen U_B := hV₀.sdiff (isClosed_closure.preimage continuous_vertex)
  have hU_disj : Disjoint U_A U_B := hUV₀.mono sdiff_subset sdiff_subset
  have hA_sub : vertex ⁻¹' A ⊆ U_A := fun x hx ↦ ⟨hAU₀ hx, disjoint_left.1 hBA hx⟩
  have hB_sub : vertex ⁻¹' B ⊆ U_B := fun x hx ↦ ⟨hBV₀ hx, disjoint_right.1 hAB hx⟩
  have hUA_avoid : ∀ x ∈ U_A, vertex x ∉ closure B := fun _ hx ↦ hx.2
  have hUB_avoid : ∀ x ∈ U_B, vertex x ∉ closure A := fun _ hx ↦ hx.2
  obtain ⟨N, hN_open, hN_mem, hN_sub, hN_avoid⟩ :=
    exists_internal_nbhd_avoiding_closed isClosed_closure hU_A hUA_avoid
  obtain ⟨M, hM_open, hM_mem, hM_sub, hM_avoid⟩ :=
    exists_internal_nbhd_avoiding_closed isClosed_closure hU_B hUB_avoid
  obtain ⟨εA, hεA_bd, hεA_out, hεA_in⟩ :=
    exists_collar_avoiding_closed isClosed_closure hUA_avoid
  obtain ⟨εB, hεB_bd, hεB_out, hεB_in⟩ :=
    exists_collar_avoiding_closed isClosed_closure hUB_avoid
  let O_A : Set (CompleteArcSpace X) := halfEdgeNbhd U_A N εA
  let O_B : Set (CompleteArcSpace X) := halfEdgeNbhd U_B M εB
  have hOA_open : IsOpen O_A :=
    isOpen_halfEdgeNbhd hU_A hN_open hN_mem hN_sub fun u hu v huv ↦ (hεA_bd u hu v huv).1
  have hOB_open : IsOpen O_B :=
    isOpen_halfEdgeNbhd hU_B hM_open hM_mem hM_sub fun u hu v huv ↦ (hεB_bd u hu v huv).1
  have hO_disj : Disjoint O_A O_B := by
    rw [disjoint_left]
    intro z hzA hzB
    rcases z with x | ⟨e, t⟩
    · exact disjoint_left.1 hU_disj hzA hzB
    · rcases hzA with ⟨x, hx, huN, hvN⟩ | ⟨huA, htA⟩ | ⟨hvA, htA⟩
      · have huA : e.val.1 ∈ U_A := hN_sub x hx huN
        have hvA : e.val.2 ∈ U_A := hN_sub x hx hvN
        rcases hzB with ⟨y, hy, huM, _⟩ | ⟨huB, _⟩ | ⟨hvB, _⟩
        · exact disjoint_left.1 hU_disj huA (hM_sub y hy huM)
        · exact disjoint_left.1 hU_disj huA huB
        · exact disjoint_left.1 hU_disj hvA hvB
      · rcases hzB with ⟨y, hy, huM, _⟩ | ⟨huB, _⟩ | ⟨hvB, htB⟩
        · exact disjoint_left.1 hU_disj huA (hM_sub y hy huM)
        · exact disjoint_left.1 hU_disj huA huB
        · have h1 := (hεA_bd e.val.1 huA e.val.2 e.property).2
          have h2 := (hεB_bd e.val.2 hvB e.val.1 e.property.symm).2
          linarith
      · rcases hzB with ⟨y, hy, _, hvM⟩ | ⟨huB, htB⟩ | ⟨hvB, _⟩
        · exact disjoint_left.1 hU_disj hvA (hM_sub y hy hvM)
        · have h1 := (hεA_bd e.val.2 hvA e.val.1 e.property.symm).2
          have h2 := (hεB_bd e.val.1 huB e.val.2 e.property).2
          linarith
        · exact disjoint_left.1 hU_disj hvA hvB
  have hcl_OB_A : ∀ e : Edge X, Disjoint (closure (edgePt e ⁻¹' O_B)) (edgePt e ⁻¹' A) := by
    intro e
    by_cases hM_both : ∃ y ∈ U_B, e.val.1 ∈ M y ∧ e.val.2 ∈ M y
    · obtain ⟨y, hy, huM, hvM⟩ := hM_both
      rw [disjoint_right]
      intro t htA _
      exact hM_avoid y hy e.val.1 huM e.val.2 hvM e.property t (subset_closure htA)
    · let F : Set OpenI :=
        ({ t : OpenI | e.val.1 ∈ U_B } ∩ { t : OpenI | t.val ≤ εB e.val.1 e.val.2 }) ∪
        ({ t : OpenI | e.val.2 ∈ U_B } ∩ { t : OpenI | 1 - εB e.val.2 e.val.1 ≤ t.val })
      have hF_closed : IsClosed F :=
        (isClosed_const.inter (isClosed_le continuous_subtypeVal continuous_const)).union
          (isClosed_const.inter (isClosed_le continuous_const continuous_subtypeVal))
      have hsub_F : edgePt e ⁻¹' O_B ⊆ F := by
        intro t ht
        rcases ht with hboth | ⟨huB, hlt⟩ | ⟨hvB, hgt⟩
        · exact (hM_both hboth).elim
        · exact Or.inl ⟨huB, hlt.le⟩
        · exact Or.inr ⟨hvB, hgt.le⟩
      refine (disjoint_left.2 fun t htF htA ↦ ?_).mono_left (closure_minimal hsub_F hF_closed)
      rcases htF with ⟨huB, hle⟩ | ⟨hvB, hge⟩
      · exact hεB_out e.val.1 huB e.val.2 e.property t hle (subset_closure htA)
      · exact hεB_in e.val.2 hvB e.val.1 e.property.symm t hge (subset_closure htA)
  have hcl_OA_B : ∀ e : Edge X, Disjoint (closure (edgePt e ⁻¹' O_A)) (edgePt e ⁻¹' B) := by
    intro e
    by_cases hN_both : ∃ x ∈ U_A, e.val.1 ∈ N x ∧ e.val.2 ∈ N x
    · obtain ⟨x, hx, huN, hvN⟩ := hN_both
      rw [disjoint_right]
      intro t htB _
      exact hN_avoid x hx e.val.1 huN e.val.2 hvN e.property t (subset_closure htB)
    · let F : Set OpenI :=
        ({ t : OpenI | e.val.1 ∈ U_A } ∩ { t : OpenI | t.val ≤ εA e.val.1 e.val.2 }) ∪
        ({ t : OpenI | e.val.2 ∈ U_A } ∩ { t : OpenI | 1 - εA e.val.2 e.val.1 ≤ t.val })
      have hF_closed : IsClosed F :=
        (isClosed_const.inter (isClosed_le continuous_subtypeVal continuous_const)).union
          (isClosed_const.inter (isClosed_le continuous_const continuous_subtypeVal))
      have hsub_F : edgePt e ⁻¹' O_A ⊆ F := by
        intro t ht
        rcases ht with hboth | ⟨huA, hlt⟩ | ⟨hvA, hgt⟩
        · exact (hN_both hboth).elim
        · exact Or.inl ⟨huA, hlt.le⟩
        · exact Or.inr ⟨hvA, hgt.le⟩
      refine (disjoint_left.2 fun t htF htB ↦ ?_).mono_left (closure_minimal hsub_F hF_closed)
      rcases htF with ⟨huA, hle⟩ | ⟨hvA, hge⟩
      · exact hεA_out e.val.1 huA e.val.2 e.property t hle (subset_closure htB)
      · exact hεA_in e.val.2 hvA e.val.1 e.property.symm t hge (subset_closure htB)
  have hedge_sep : ∀ e : Edge X, ∃ P Q : Set OpenI, IsOpen P ∧ IsOpen Q ∧
      edgePt e ⁻¹' A ⊆ P ∧ edgePt e ⁻¹' B ⊆ Q ∧ Disjoint P Q := by
    intro e
    have h1 : Disjoint (closure (edgePt e ⁻¹' A)) (edgePt e ⁻¹' B) :=
      (hAB.preimage (edgePt e)).mono_left ((continuous_edgePt e).closure_preimage_subset A)
    have h2 : Disjoint (edgePt e ⁻¹' A) (closure (edgePt e ⁻¹' B)) :=
      (hBA.preimage (edgePt e)).mono_right ((continuous_edgePt e).closure_preimage_subset B)
    exact separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  choose P₀ Q₀ hP₀ hQ₀ hAP₀ hBQ₀ hPQ₀ using hedge_sep
  let P : Edge X → Set OpenI := fun e ↦ P₀ e \ closure (edgePt e ⁻¹' O_B)
  let Q : Edge X → Set OpenI := fun e ↦ Q₀ e \ closure (edgePt e ⁻¹' O_A)
  have hP_open : ∀ e, IsOpen (P e) := fun e ↦ (hP₀ e).sdiff isClosed_closure
  have hQ_open : ∀ e, IsOpen (Q e) := fun e ↦ (hQ₀ e).sdiff isClosed_closure
  let G_A : Set (CompleteArcSpace X) := O_A ∪ ⋃ e : Edge X, edgePt e '' P e
  let G_B : Set (CompleteArcSpace X) := O_B ∪ ⋃ e : Edge X, edgePt e '' Q e
  refine ⟨G_A, G_B,
    hOA_open.union (isOpen_iUnion fun e ↦ (isOpenEmbedding_edgePt e).isOpenMap _ (hP_open e)),
    hOB_open.union (isOpen_iUnion fun e ↦ (isOpenEmbedding_edgePt e).isOpenMap _ (hQ_open e)),
    ?_, ?_, ?_⟩
  · intro z hz
    rcases z with x | ⟨e, t⟩
    · exact Or.inl (hA_sub hz)
    · exact Or.inr (mem_iUnion.2 ⟨e, t, ⟨hAP₀ e hz, disjoint_right.1 (hcl_OB_A e) hz⟩, rfl⟩)
  · intro z hz
    rcases z with x | ⟨e, t⟩
    · exact Or.inl (hB_sub hz)
    · exact Or.inr (mem_iUnion.2 ⟨e, t, ⟨hBQ₀ e hz, disjoint_right.1 (hcl_OA_B e) hz⟩, rfl⟩)
  · rw [disjoint_left]
    intro z hzA hzB
    rcases hzA with hzOA | hzPA
    · rcases hzB with hzOB | hzQB
      · exact disjoint_left.1 hO_disj hzOA hzOB
      · obtain ⟨e, t, ⟨_, htnot⟩, rfl⟩ := mem_iUnion.1 hzQB
        exact htnot (subset_closure hzOA)
    · obtain ⟨e₁, t₁, ⟨htP, htnot⟩, rfl⟩ := mem_iUnion.1 hzPA
      rcases hzB with hzOB | hzQB
      · exact htnot (subset_closure hzOB)
      · obtain ⟨e₂, t₂, ⟨htQ, _⟩, heq⟩ := mem_iUnion.1 hzQB
        obtain ⟨rfl, rfl⟩ := edgePt_eq_iff.1 heq
        exact disjoint_left.1 (hPQ₀ e₂) htP htQ

/-- `CompleteArcSpace X` is normal whenever `X` is normal. -/
instance normalSpace [NormalSpace X] : NormalSpace (CompleteArcSpace X) where
  normal A B hA hB hAB := by
    have hA' : IsClosed (vertex ⁻¹' A) := hA.preimage continuous_vertex
    have hB' : IsClosed (vertex ⁻¹' B) := hB.preimage continuous_vertex
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      normal_separation hA' hB' (hAB.preimage vertex)
    exact exists_disjoint_open_of_separated_and_vertex_sep
      (by rwa [hA.closure_eq]) (by rwa [hB.closure_eq]) hU₀ hV₀ hUV₀ hAU₀ hBV₀

/-- `CompleteArcSpace X` is completely normal whenever `X` is completely normal. -/
instance completelyNormalSpace [CompletelyNormalSpace X] :
    CompletelyNormalSpace (CompleteArcSpace X) where
  completely_normal A B hAB hBA := by
    have h1 : Disjoint (closure (vertex ⁻¹' A)) (vertex ⁻¹' B) :=
      (hAB.preimage vertex).mono_left (continuous_vertex.closure_preimage_subset A)
    have h2 : Disjoint (vertex ⁻¹' A) (closure (vertex ⁻¹' B)) :=
      (hBA.preimage vertex).mono_right (continuous_vertex.closure_preimage_subset B)
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    exact separatedNhds_iff_disjoint.1
      (exists_disjoint_open_of_separated_and_vertex_sep hAB hBA hU₀ hV₀ hUV₀ hAU₀ hBV₀)

/-! ### Connectedness and local connectedness -/

/-- The underlying map of the canonical arc along an edge `e : Edge X`. -/
def edgeArcFun (e : Edge X) (t : unitInterval) : CompleteArcSpace X :=
  if h0 : t.val = 0 then vertex e.val.1
  else if h1 : t.val = 1 then vertex e.val.2
  else edgePt e ⟨t.val, lt_of_le_of_ne t.property.1 (Ne.symm h0),
    lt_of_le_of_ne t.property.2 h1⟩

omit [TopologicalSpace X] in
theorem edgeArcFun_zero (e : Edge X) : edgeArcFun e 0 = vertex e.val.1 := by
  simp [edgeArcFun]

omit [TopologicalSpace X] in
theorem edgeArcFun_one (e : Edge X) : edgeArcFun e 1 = vertex e.val.2 := by
  simp [edgeArcFun]

omit [TopologicalSpace X] in
theorem edgeArcFun_of_mem_Ioo (e : Edge X) (t : OpenI) :
    edgeArcFun e ⟨t.val, t.property.1.le, t.property.2.le⟩ = edgePt e t := by
  have h0 : t.val ≠ 0 := t.property.1.ne'
  have h1 : t.val ≠ 1 := t.property.2.ne
  simp [edgeArcFun, h0, h1]

theorem continuous_edgeArcFun (e : Edge X) : Continuous (edgeArcFun e) := by
  rw [continuous_def]
  intro W hW
  rw [isOpen_iff_mem_nhds]
  intro t ht
  by_cases h0 : t.val = 0
  · have hv : vertex e.val.1 ∈ W := by simpa [edgeArcFun, h0] using ht
    obtain ⟨⟨ε, hε, hout⟩, _⟩ := hW.2.2.1 e.val.1 hv e.val.2 e.property
    let S : Set unitInterval := { s : unitInterval | s.val < min ε 1 }
    have hS : IsOpen S := isOpen_lt continuous_subtypeVal continuous_const
    have htS : t ∈ S := by
      change t.val < min ε 1
      rw [h0]
      exact lt_min hε one_pos
    refine Filter.mem_of_superset (hS.mem_nhds htS) fun s hs ↦ ?_
    change edgeArcFun e s ∈ W
    by_cases hs0 : s.val = 0
    · simpa [edgeArcFun, hs0] using hv
    · have hs1 : s.val ≠ 1 := (lt_of_lt_of_le hs (min_le_right _ _)).ne
      have hs_lt : s.val < ε := lt_of_lt_of_le hs (min_le_left _ _)
      have hpos : 0 < s.val := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
      have hlt1 : s.val < 1 := lt_of_le_of_ne s.property.2 hs1
      simpa [edgeArcFun, hs0, hs1] using hout ⟨s.val, hpos, hlt1⟩ hs_lt
  · by_cases h1 : t.val = 1
    · have hv : vertex e.val.2 ∈ W := by simpa [edgeArcFun, h0, h1] using ht
      obtain ⟨_, ⟨ε, hε, hin⟩⟩ := hW.2.2.1 e.val.2 hv e.val.1 e.property.symm
      let S : Set unitInterval := { s : unitInterval | max 0 (1 - ε) < s.val }
      have hS : IsOpen S := isOpen_lt continuous_const continuous_subtypeVal
      have htS : t ∈ S := by
        change max 0 (1 - ε) < t.val
        rw [h1]
        exact max_lt one_pos (by linarith)
      refine Filter.mem_of_superset (hS.mem_nhds htS) fun s hs ↦ ?_
      change edgeArcFun e s ∈ W
      have hs_pos : 0 < s.val := lt_of_le_of_lt (le_max_left _ _) hs
      have hs0 : s.val ≠ 0 := hs_pos.ne'
      by_cases hs1 : s.val = 1
      · simpa [edgeArcFun, hs0, hs1] using hv
      · have hs_gt : 1 - ε < s.val := lt_of_le_of_lt (le_max_right _ _) hs
        have hlt1 : s.val < 1 := lt_of_le_of_ne s.property.2 hs1
        have heq : (⟨(e.val.1, e.val.2), e.property.symm.symm⟩ : Edge X) = e := rfl
        have hmem := hin ⟨s.val, hs_pos, hlt1⟩ hs_gt
        simpa [edgeArcFun, hs0, hs1, heq] using hmem
    · have hpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm h0)
      have hlt1 : t.val < 1 := lt_of_le_of_ne t.property.2 h1
      have hpt : edgePt e ⟨t.val, hpos, hlt1⟩ ∈ W := by simpa [edgeArcFun, h0, h1] using ht
      obtain ⟨U, hU, hpre⟩ := isOpen_induced_iff.1 (hW.2.1 e)
      have htU : t.val ∈ U := by
        have : (⟨t.val, hpos, hlt1⟩ : OpenI) ∈ Subtype.val ⁻¹' U := hpre.symm ▸ hpt
        exact this
      let S : Set unitInterval :=
        (Subtype.val ⁻¹' U) ∩ { s : unitInterval | 0 < s.val ∧ s.val < 1 }
      have hS : IsOpen S := (hU.preimage continuous_subtypeVal).inter
        ((isOpen_lt continuous_const continuous_subtypeVal).inter
          (isOpen_lt continuous_subtypeVal continuous_const))
      refine Filter.mem_of_superset (hS.mem_nhds ⟨htU, hpos, hlt1⟩) fun s ⟨hsU, hs0', hs1'⟩ ↦ ?_
      have hs0 : s.val ≠ 0 := hs0'.ne'
      have hs1 : s.val ≠ 1 := hs1'.ne
      have hmem : (⟨s.val, hs0', hs1'⟩ : OpenI) ∈ edgePt e ⁻¹' W := hpre ▸ hsU
      simpa [edgeArcFun, hs0, hs1] using hmem

/-- The canonical continuous path along an edge `e : Edge X`. -/
def edgeArc (e : Edge X) : Path (vertex e.val.1) (vertex e.val.2) where
  toFun := edgeArcFun e
  continuous_toFun := continuous_edgeArcFun e
  source' := edgeArcFun_zero e
  target' := edgeArcFun_one e

/-- Path from `vertex e.val.1` to `edgePt e t` staying on `{vertex e.val.1}` and `(0, t]` of `e`. -/
private theorem joinedIn_vertex_left_edgePt {C : Set (CompleteArcSpace X)} (e : Edge X) (t : OpenI)
    (h1 : vertex e.val.1 ∈ C) (hseg : ∀ s : OpenI, s.val ≤ t.val → edgePt e s ∈ C) :
    JoinedIn C (vertex e.val.1) (edgePt e t) := by
  let g : unitInterval → unitInterval := fun r ↦
    ⟨r.val * t.val, mul_nonneg r.property.1 t.property.1.le,
      (mul_le_of_le_one_left t.property.1.le r.property.2).trans t.property.2.le⟩
  have hg : Continuous g :=
    (continuous_subtypeVal.mul continuous_const).subtype_mk _
  let p : Path (vertex e.val.1) (edgePt e t) :=
    { toFun := fun r ↦ edgeArcFun e (g r)
      continuous_toFun := (continuous_edgeArcFun e).comp hg
      source' := by
        have h0 : g 0 = 0 := Subtype.ext (zero_mul t.val)
        rw [h0, edgeArcFun_zero]
      target' := by
        have h1' : g 1 = ⟨t.val, t.property.1.le, t.property.2.le⟩ := Subtype.ext (one_mul t.val)
        rw [h1', edgeArcFun_of_mem_Ioo] }
  refine ⟨p, fun r ↦ ?_⟩
  by_cases hr0 : r.val = 0
  · have h0 : g r = 0 := Subtype.ext (by simp [g, hr0])
    change edgeArcFun e (g r) ∈ C
    rw [h0, edgeArcFun_zero]
    exact h1
  · have hpos : 0 < (g r).val := mul_pos (lt_of_le_of_ne r.property.1 (Ne.symm hr0)) t.property.1
    have hle : (g r).val ≤ t.val := mul_le_of_le_one_left t.property.1.le r.property.2
    have hlt1 : (g r).val < 1 := lt_of_le_of_lt hle t.property.2
    change edgeArcFun e (g r) ∈ C
    have hgr : g r = ⟨(g r).val, hpos.le, hlt1.le⟩ := rfl
    rw [hgr, edgeArcFun_of_mem_Ioo e ⟨(g r).val, hpos, hlt1⟩]
    exact hseg ⟨(g r).val, hpos, hlt1⟩ hle

/-- Path from `vertex e.val.2` to `edgePt e t` staying on `{vertex e.val.2}` and `[t, 1)` of `e`. -/
private theorem joinedIn_vertex_right_edgePt {C : Set (CompleteArcSpace X)} (e : Edge X) (t : OpenI)
    (h2 : vertex e.val.2 ∈ C) (hseg : ∀ s : OpenI, t.val ≤ s.val → edgePt e s ∈ C) :
    JoinedIn C (vertex e.val.2) (edgePt e t) := by
  let g : unitInterval → unitInterval := fun r ↦
    ⟨1 - r.val * (1 - t.val), by
        have h1 : 0 ≤ 1 - t.val := sub_nonneg.2 t.property.2.le
        have h2' : r.val * (1 - t.val) ≤ 1 - t.val := mul_le_of_le_one_left h1 r.property.2
        linarith [t.property.1],
      by
        have h1 : 0 ≤ r.val * (1 - t.val) := mul_nonneg r.property.1 (sub_nonneg.2 t.property.2.le)
        linarith⟩
  have hg : Continuous g :=
    (continuous_const.sub (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  let p : Path (vertex e.val.2) (edgePt e t) :=
    { toFun := fun r ↦ edgeArcFun e (g r)
      continuous_toFun := (continuous_edgeArcFun e).comp hg
      source' := by
        have h0 : g 0 = 1 := Subtype.ext (by simp [g])
        rw [h0, edgeArcFun_one]
      target' := by
        have h1' : g 1 = ⟨t.val, t.property.1.le, t.property.2.le⟩ := Subtype.ext (by simp [g])
        rw [h1', edgeArcFun_of_mem_Ioo] }
  refine ⟨p, fun r ↦ ?_⟩
  by_cases hr0 : r.val = 0
  · have h0 : g r = 1 := Subtype.ext (by simp [g, hr0])
    change edgeArcFun e (g r) ∈ C
    rw [h0, edgeArcFun_one]
    exact h2
  · have hge : t.val ≤ (g r).val := by
      have h1 : 0 ≤ 1 - t.val := sub_nonneg.2 t.property.2.le
      have h2' : r.val * (1 - t.val) ≤ 1 - t.val := mul_le_of_le_one_left h1 r.property.2
      change t.val ≤ 1 - r.val * (1 - t.val)
      linarith
    have hpos : 0 < (g r).val := lt_of_lt_of_le t.property.1 hge
    have hlt1 : (g r).val < 1 := by
      have h1 : 0 < r.val := lt_of_le_of_ne r.property.1 (Ne.symm hr0)
      have h2' : 0 < 1 - t.val := sub_pos.2 t.property.2
      have h3 : 0 < r.val * (1 - t.val) := mul_pos h1 h2'
      change 1 - r.val * (1 - t.val) < 1
      linarith
    change edgeArcFun e (g r) ∈ C
    have hgr : g r = ⟨(g r).val, hpos.le, hlt1.le⟩ := rfl
    rw [hgr, edgeArcFun_of_mem_Ioo e ⟨(g r).val, hpos, hlt1⟩]
    exact hseg ⟨(g r).val, hpos, hlt1⟩ hge

/-- `CompleteArcSpace X` is path preconnected. -/
instance pathPreconnectedSpace : PathPreconnectedSpace (CompleteArcSpace X) where
  joined z₁ z₂ := by
    have hvv : ∀ x y : X, Joined (vertex x) (vertex y) := fun x y ↦ by
      by_cases h : x = y
      · subst h; exact Joined.refl _
      · exact ⟨edgeArc ⟨(x, y), h⟩⟩
    have hve : ∀ (e : Edge X) (t : OpenI), Joined (vertex e.val.1) (edgePt e t) := fun e t ↦
      (joinedIn_vertex_left_edgePt (C := univ) e t trivial fun _ _ ↦ trivial).joined
    rcases z₁ with x₁ | ⟨e₁, t₁⟩ <;> rcases z₂ with x₂ | ⟨e₂, t₂⟩
    · exact hvv x₁ x₂
    · exact (hvv x₁ e₂.val.1).trans (hve e₂ t₂)
    · exact (hve e₁ t₁).symm.trans (hvv e₁.val.1 x₂)
    · exact (hve e₁ t₁).symm.trans ((hvv e₁.val.1 e₂.val.1).trans (hve e₂ t₂))

/-- `CompleteArcSpace X` is preconnected. -/
instance preconnectedSpace : PreconnectedSpace (CompleteArcSpace X) := inferInstance

/-- `CompleteArcSpace X` is path connected whenever `X` is nonempty. -/
instance pathConnectedSpace [Nonempty X] : PathConnectedSpace (CompleteArcSpace X) :=
  PathPreconnectedSpace.pathConnectedSpace

/-- `CompleteArcSpace X` is connected whenever `X` is nonempty. -/
instance connectedSpace [Nonempty X] : ConnectedSpace (CompleteArcSpace X) := inferInstance

/-- `CompleteArcSpace X` is arc connected whenever `X` is Hausdorff. -/
instance injectivelyPathConnectedSpace [T2Space X] : InjectivelyPathConnectedSpace
    (CompleteArcSpace X) :=
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- `CompleteArcSpace X` is locally path connected. -/
instance locallyPathConnectedSpace : LocallyPathConnectedSpace (CompleteArcSpace X) := by
  classical
  constructor
  intro z
  rw [hasBasis_self]
  intro S hS
  obtain ⟨W, hWS, hW, hzW⟩ := mem_nhds_iff.1 hS
  rcases z with x | ⟨e, t⟩
  · obtain ⟨U, hU, hxU, hUW, hUedge⟩ := hW.2.2.2 x hzW
    have hex : ∀ u v : X, ∃ r : ℝ, 0 < r ∧
        (u ∈ U → ∀ huv : u ≠ v,
          (∀ s : OpenI, s.val < r → edgePt ⟨(u, v), huv⟩ s ∈ W) ∧
          (∀ s : OpenI, 1 - r < s.val → edgePt ⟨(v, u), huv.symm⟩ s ∈ W)) := by
      intro u v
      by_cases h : u ∈ U ∧ u ≠ v
      · obtain ⟨hu, huv⟩ := h
        obtain ⟨⟨ε₁, hε₁, hout⟩, ⟨ε₂, hε₂, hin⟩⟩ := hW.2.2.1 u (hUW hu) v huv
        let r : ℝ := min ε₁ ε₂
        refine ⟨r, lt_min hε₁ hε₂, fun _ _ ↦ ⟨fun s hs ↦ ?_, fun s hs ↦ ?_⟩⟩
        · exact hout s (lt_of_lt_of_le hs (min_le_left _ _))
        · exact hin s (by linarith [min_le_right ε₁ ε₂])
      · exact ⟨1 / 2, by norm_num, fun hu huv ↦ (h ⟨hu, huv⟩).elim⟩
    choose ε hε_pos hε_mem using hex
    let C : Set (CompleteArcSpace X) := halfEdgeNbhd U (fun _ ↦ U) ε
    have hC_open : IsOpen C :=
      isOpen_halfEdgeNbhd hU (fun _ _ ↦ hU) (fun _ hu ↦ hu) (fun _ _ ↦ subset_rfl)
        (fun u _ v _ ↦ hε_pos u v)
    have hC_sub : C ⊆ W := by
      intro w hw
      rcases w with u | ⟨e', s⟩
      · exact hUW hw
      · rcases hw with ⟨_, _, huU, hvU⟩ | ⟨huU, hlt⟩ | ⟨hvU, hgt⟩
        · exact hUedge e'.val.1 huU e'.val.2 hvU e'.property s
        · exact (hε_mem e'.val.1 e'.val.2 huU e'.property).1 s hlt
        · exact (hε_mem e'.val.2 e'.val.1 hvU e'.property.symm).2 s hgt
    have hjoin_vert : ∀ u ∈ U, JoinedIn C (vertex x) (vertex u) := fun u hu ↦ by
      by_cases hxu : x = u
      · subst hxu; exact JoinedIn.refl hxU
      · refine ⟨edgeArc ⟨(x, u), hxu⟩, fun r ↦ ?_⟩
        change edgeArcFun ⟨(x, u), hxu⟩ r ∈ C
        by_cases hr0 : r.val = 0
        · rw [show r = 0 from Subtype.ext hr0, edgeArcFun_zero]
          exact hxU
        · by_cases hr1 : r.val = 1
          · rw [show r = 1 from Subtype.ext hr1, edgeArcFun_one]
            exact hu
          · have hpos : 0 < r.val := lt_of_le_of_ne r.property.1 (Ne.symm hr0)
            have hlt1 : r.val < 1 := lt_of_le_of_ne r.property.2 hr1
            have hr : r = ⟨r.val, hpos.le, hlt1.le⟩ := rfl
            rw [hr, edgeArcFun_of_mem_Ioo ⟨(x, u), hxu⟩ ⟨r.val, hpos, hlt1⟩]
            exact Or.inl ⟨x, hxU, hxU, hu⟩
    have hC_pc : IsPathConnected C := by
      refine ⟨vertex x, hxU, fun w hw ↦ ?_⟩
      rcases w with u | ⟨e', s⟩
      · exact hjoin_vert u hw
      · rcases hw with ⟨_, _, huU, hvU⟩ | ⟨huU, hlt⟩ | ⟨hvU, hgt⟩
        · exact (hjoin_vert e'.val.1 huU).trans
            (joinedIn_vertex_left_edgePt e' s huU fun _ _ ↦ Or.inl ⟨e'.val.1, huU, huU, hvU⟩)
        · exact (hjoin_vert e'.val.1 huU).trans
            (joinedIn_vertex_left_edgePt e' s huU fun s' hs' ↦
              Or.inr (Or.inl ⟨huU, lt_of_le_of_lt hs' hlt⟩))
        · exact (hjoin_vert e'.val.2 hvU).trans
            (joinedIn_vertex_right_edgePt e' s hvU fun s' hs' ↦
              Or.inr (Or.inr ⟨hvU, lt_of_lt_of_le hgt hs'⟩))
    exact ⟨C, hC_open.mem_nhds hxU, hC_pc, hC_sub.trans hWS⟩
  · obtain ⟨U, hU, hpre⟩ := isOpen_induced_iff.1 (hW.2.1 e)
    have htU : t.val ∈ U := by
      have : t ∈ Subtype.val ⁻¹' U := hpre.symm ▸ hzW
      exact this
    obtain ⟨δ, hδ_pos, hδ_sub⟩ := Metric.isOpen_iff.1 (hU.inter isOpen_Ioo) t.val ⟨htU, t.property⟩
    let B : Set ℝ := Metric.ball t.val δ
    let P : Set OpenI := Subtype.val ⁻¹' B
    have hP_open : IsOpen P := Metric.isOpen_ball.preimage continuous_subtypeVal
    have hP_sub : P ⊆ edgePt e ⁻¹' W := fun s hs ↦ by
      have : s.val ∈ U := (hδ_sub hs).1
      exact hpre ▸ this
    have hB_pc : IsPathConnected B := (convex_ball t.val δ).isPathConnected
      ⟨t.val, Metric.mem_ball_self hδ_pos⟩
    have hP_pc : IsPathConnected P := by
      obtain ⟨b₀, hb₀, hjoin⟩ := hB_pc
      refine ⟨⟨b₀, (hδ_sub hb₀).2⟩, hb₀, fun s hs ↦ ?_⟩
      obtain ⟨p, hp⟩ := hjoin hs
      refine ⟨{ toFun := fun r ↦ ⟨p r, (hδ_sub (hp r)).2⟩
                continuous_toFun := p.continuous.subtype_mk _
                source' := Subtype.ext p.source
                target' := Subtype.ext p.target }, fun r ↦ hp r⟩
    refine ⟨edgePt e '' P,
      ((isOpenEmbedding_edgePt e).isOpenMap P hP_open).mem_nhds
        ⟨t, Metric.mem_ball_self hδ_pos, rfl⟩,
      hP_pc.image (continuous_edgePt e), ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact hWS (hP_sub hs)

/-- `CompleteArcSpace X` is locally connected. -/
instance locallyConnectedSpace : LocallyConnectedSpace (CompleteArcSpace X) := inferInstance

/-- `CompleteArcSpace X` is locally arc connected whenever `X` is Hausdorff. -/
instance locallyInjectivelyPathConnectedSpace [T2Space X] : LocallyInjectivelyPathConnectedSpace
    (CompleteArcSpace X) :=
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-! ### Closed-hereditary negative transfers -/

/-- If `X` is not countably metacompact, neither is `CompleteArcSpace X`. -/
theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace X) :
    ¬CountablyMetacompactSpace (CompleteArcSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.countablyMetacompactSpace

/-- If `X` is not completely normal, neither is `CompleteArcSpace X`. -/
theorem not_completelyNormalSpace_of_not (h : ¬CompletelyNormalSpace X) :
    ¬CompletelyNormalSpace (CompleteArcSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.isInducing.completelyNormalSpace

/-- If `X` is not perfectly normal, neither is `CompleteArcSpace X`. -/
theorem not_perfectlyNormalSpace_of_not (h : ¬PerfectlyNormalSpace X) :
    ¬PerfectlyNormalSpace (CompleteArcSpace X) := fun _ ↦
  h isClosedEmbedding_vertex.isInducing.perfectlyNormalSpace

end CompleteArcSpace

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DoubleJonesConnected
section _Consolidated_006

/-!
# Connectedness, countable metacompactness, and deletion in the double Jones construction

Nonempty alternating gluing loci join connected (or path-connected) levels into a connected
(or path-connected) chain, with the same argument applying to either tail including its ideal end.
When the levels are locally connected (or locally path connected), so are both the double Jones
space and its deleted variant obtained by removing the lower ideal end.

Countable metacompactness passes from the level space to both the full and deleted double Jones
spaces via a countable closed cover by the levels and ideal singletons. When the level space is
completely regular and Hausdorff, the deleted double Jones space is functionally Hausdorff, while
any coincidence of continuous `[0, 1]`-valued functions at the two ends of the full space prevents
the deleted space from being completely regular.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DoubleJones.Data

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-! ### Alternating gluing identities and tails -/

/-- An even pair of levels has identical representatives on the first gluing locus. -/
theorem chart_add_one_of_even {n : ℤ} (hn : n % 2 = 0) {y : Y} (hy : y ∈ d.H) :
    d.chart n y = d.chart (n + 1) y := by
  simp only [chart, slot, hy, ↓reduceIte]
  congr 1
  omega

/-- An odd pair of levels has identical representatives on the second gluing locus. -/
theorem chart_add_one_of_odd {n : ℤ} (hn : n % 2 ≠ 0) {y : Y} (hy : y ∈ d.K) :
    d.chart n y = d.chart (n + 1) y := by
  have hH : y ∉ d.H := fun h ↦ disjoint_left.mp d.disjoint h hy
  simp only [chart, slot, hH, hy, ↓reduceIte]
  congr 1
  omega

/-- Adjacent levels meet when both alternating gluing loci are nonempty. -/
theorem adjacent_ranges_inter (hH : d.H.Nonempty) (hK : d.K.Nonempty) (n : ℤ) :
    (range (d.chart n) ∩ range (d.chart (Order.succ n))).Nonempty := by
  by_cases hn : n % 2 = 0
  · obtain ⟨y, hy⟩ := hH
    exact ⟨d.chart n y, mem_range_self y, y, by
      simpa using (d.chart_add_one_of_even hn hy).symm⟩
  · obtain ⟨y, hy⟩ := hK
    exact ⟨d.chart n y, mem_range_self y, y, by
      simpa using (d.chart_add_one_of_odd hn hy).symm⟩

/-- The lower ideal singleton is always closed in the double Jones space. -/
theorem isClosed_singleton_neg : IsClosed ({Space.neg} : Set (Space d)) := by
  rw [← isOpen_compl_iff, d.isOpen_iff]
  refine ⟨fun n ↦ ?_, by simp, fun _ ↦ ⟨0, fun _ _ _ ↦ by simp [chart]⟩⟩
  have h : d.chart n ⁻¹' ({Space.neg}ᶜ : Set (Space d)) = univ := by
    ext y; simp [chart]
  rw [h]; exact isOpen_univ

/-- The upper ideal singleton is always closed in the double Jones space. -/
theorem isClosed_singleton_pos : IsClosed ({Space.pos} : Set (Space d)) := by
  rw [← isOpen_compl_iff, d.isOpen_iff]
  refine ⟨fun n ↦ ?_, fun _ ↦ ⟨0, fun _ _ _ ↦ by simp [chart]⟩, by simp⟩
  have h : d.chart n ⁻¹' ({Space.pos}ᶜ : Set (Space d)) = univ := by
    ext y; simp [chart]
  rw [h]; exact isOpen_univ

/-- The upper tail of the glued chain, together with its ideal end. -/
def upperTail (N : ℤ) : Set (Space d) :=
  insert .pos (⋃ n ∈ Ici N, range (d.chart n))

/-- The lower tail of the glued chain, together with its ideal end. -/
def lowerTail (N : ℤ) : Set (Space d) :=
  insert .neg (⋃ n ∈ Iic N, range (d.chart n))

/-- Every upper tail is a neighbourhood of the upper ideal end. -/
theorem upperTail_mem_nhds (N : ℤ) : d.upperTail N ∈ 𝓝 (Space.pos : Space d) := by
  let V : Set (Space d) :=
    insert .pos ((⋃ n ∈ Ioi (N + 1), range (d.chart n)) ∪
      d.chart (N + 1) '' (if (N + 1) % 2 = 0 then d.Kᶜ else d.Hᶜ))
  have hVo : IsOpen V := by
    apply d.isOpen_iff.mpr
    refine ⟨fun k ↦ ?_, ?_, fun _ ↦ ⟨N + 2, fun n hn y ↦
      Or.inr (Or.inl (mem_iUnion₂.mpr ⟨n, mem_Ioi.mpr (by omega), mem_range_self y⟩))⟩⟩
    · by_cases hk : N + 1 < k
      · have he : d.chart k ⁻¹' V = univ := eq_univ_of_forall fun y ↦
          Or.inr (Or.inl (mem_iUnion₂.mpr ⟨k, hk, mem_range_self y⟩))
        rw [he]; exact isOpen_univ
      · by_cases hkeq : k = N + 1
        · subst k
          have he : d.chart (N + 1) ⁻¹' V = if (N + 1) % 2 = 0 then d.Kᶜ else d.Hᶜ := by
            ext y
            constructor
            · rintro (h | h | ⟨z, hz, heq⟩)
              · simp [chart] at h
              · obtain ⟨n, hn, z, hzeq⟩ := mem_iUnion₂.mp h
                have hn' : N + 1 < n := mem_Ioi.mp hn
                obtain ⟨hs, hzy⟩ := Space.point.inj hzeq
                subst hzy
                have hnb := d.nearby hs
                have hne : n = N + 2 := by omega
                subst n
                split_ifs with hp
                · intro hyK
                  have hyH : z ∉ d.H := disjoint_right.mp d.disjoint hyK
                  simp [slot, hyH, hyK] at hs
                  omega
                · intro hyH
                  simp [slot, hyH] at hs
                  omega
              · exact (Space.point.inj heq).2 ▸ hz
            · intro hy
              exact Or.inr (Or.inr ⟨y, hy, rfl⟩)
          rw [he]
          split_ifs
          · exact d.closedK.isOpen_compl
          · exact d.closedH.isOpen_compl
        · have he : d.chart k ⁻¹' V = ∅ := by
            apply eq_empty_of_forall_notMem
            rintro y (h | h | ⟨z, hz, heq⟩)
            · simp [chart] at h
            · obtain ⟨n, hn, z, hzeq⟩ := mem_iUnion₂.mp h
              have hn' : N + 1 < n := mem_Ioi.mp hn
              obtain ⟨hs, hzy⟩ := Space.point.inj hzeq
              subst hzy
              have := d.nearby hs
              omega
            · obtain ⟨hs, hzy⟩ := Space.point.inj heq
              subst hzy
              have := d.nearby hs
              have hke : k = N := by omega
              subst k
              split_ifs at hz with hp
              · by_cases hzH : z ∈ d.H
                · simp [slot, hzH] at hs; omega
                · by_cases hzK : z ∈ d.K
                  · exact hz hzK
                  · simp [slot, hzH, hzK] at hs
              · by_cases hzH : z ∈ d.H
                · exact hz hzH
                · by_cases hzK : z ∈ d.K
                  · simp [slot, hzH, hzK] at hs; omega
                  · simp [slot, hzH, hzK] at hs
          rw [he]; exact isOpen_empty
    · rintro (h | h | ⟨z, _, h⟩)
      · cases h
      · obtain ⟨n, _, y, hy⟩ := mem_iUnion₂.mp h; cases hy
      · cases h
  refine mem_of_superset (hVo.mem_nhds (mem_insert _ _)) ?_
  rintro x (rfl | h | ⟨y, _, rfl⟩)
  · exact mem_insert _ _
  · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp h
    have hn' : N + 1 < n := mem_Ioi.mp hn
    exact mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨n, mem_Ici.mpr (by omega), mem_range_self y⟩)
  · exact mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨N + 1, mem_Ici.mpr (by omega), mem_range_self y⟩)

/-- Every lower tail is a neighbourhood of the lower ideal end. -/
theorem lowerTail_mem_nhds (N : ℤ) : d.lowerTail N ∈ 𝓝 (Space.neg : Space d) := by
  let V : Set (Space d) :=
    insert .neg ((⋃ n ∈ Iio (N - 1), range (d.chart n)) ∪
      d.chart (N - 1) '' (if (N - 1) % 2 = 0 then d.Hᶜ else d.Kᶜ))
  have hVo : IsOpen V := by
    apply d.isOpen_iff.mpr
    refine ⟨fun k ↦ ?_, fun _ ↦ ⟨N - 2, fun n hn y ↦
      Or.inr (Or.inl (mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (by omega), mem_range_self y⟩))⟩, ?_⟩
    · by_cases hk : k < N - 1
      · have he : d.chart k ⁻¹' V = univ := eq_univ_of_forall fun y ↦
          Or.inr (Or.inl (mem_iUnion₂.mpr ⟨k, hk, mem_range_self y⟩))
        rw [he]; exact isOpen_univ
      · by_cases hkeq : k = N - 1
        · subst k
          have he : d.chart (N - 1) ⁻¹' V = if (N - 1) % 2 = 0 then d.Hᶜ else d.Kᶜ := by
            ext y
            constructor
            · rintro (h | h | ⟨z, hz, heq⟩)
              · simp [chart] at h
              · obtain ⟨n, hn, z, hzeq⟩ := mem_iUnion₂.mp h
                have hn' : n < N - 1 := mem_Iio.mp hn
                obtain ⟨hs, hzy⟩ := Space.point.inj hzeq
                subst hzy
                have hnb := d.nearby hs
                have hne : n = N - 2 := by omega
                subst n
                split_ifs with hp
                · intro hzH
                  simp [slot, hzH] at hs
                  omega
                · intro hzK
                  have hzH : z ∉ d.H := disjoint_right.mp d.disjoint hzK
                  simp [slot, hzH, hzK] at hs
                  omega
              · exact (Space.point.inj heq).2 ▸ hz
            · intro hy
              exact Or.inr (Or.inr ⟨y, hy, rfl⟩)
          rw [he]
          split_ifs
          · exact d.closedH.isOpen_compl
          · exact d.closedK.isOpen_compl
        · have he : d.chart k ⁻¹' V = ∅ := by
            apply eq_empty_of_forall_notMem
            rintro y (h | h | ⟨z, hz, heq⟩)
            · simp [chart] at h
            · obtain ⟨n, hn, z, hzeq⟩ := mem_iUnion₂.mp h
              have hn' : n < N - 1 := mem_Iio.mp hn
              obtain ⟨hs, hzy⟩ := Space.point.inj hzeq
              subst hzy
              have := d.nearby hs
              omega
            · obtain ⟨hs, hzy⟩ := Space.point.inj heq
              subst hzy
              have := d.nearby hs
              have hke : k = N := by omega
              subst k
              split_ifs at hz with hp
              · by_cases hzH : z ∈ d.H
                · exact hz hzH
                · by_cases hzK : z ∈ d.K
                  · simp [slot, hzH, hzK] at hs; omega
                  · simp [slot, hzH, hzK] at hs
              · by_cases hzH : z ∈ d.H
                · simp [slot, hzH] at hs; omega
                · by_cases hzK : z ∈ d.K
                  · exact hz hzK
                  · simp [slot, hzH, hzK] at hs
          rw [he]; exact isOpen_empty
    · rintro (h | h | ⟨z, _, h⟩)
      · cases h
      · obtain ⟨n, _, y, hy⟩ := mem_iUnion₂.mp h; cases hy
      · cases h
  refine mem_of_superset (hVo.mem_nhds (mem_insert _ _)) ?_
  rintro x (rfl | h | ⟨y, _, rfl⟩)
  · exact mem_insert _ _
  · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp h
    have hn' : n < N - 1 := mem_Iio.mp hn
    exact mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨n, mem_Iic.mpr (by omega), mem_range_self y⟩)
  · exact mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨N - 1, mem_Iic.mpr (by omega), mem_range_self y⟩)

/-- The upper ideal end belongs to the closure of every full upper chain. -/
theorem pos_mem_closure_upper [Nonempty Y] (N : ℤ) :
    Space.pos ∈ closure (⋃ n ∈ Ici N, range (d.chart n)) := by
  classical
  apply mem_closure_of_tendsto (d.tendsto_pos (fun _ ↦ Classical.arbitrary Y))
  exact eventually_atTop.mpr ⟨N, fun n hn ↦ mem_iUnion₂.mpr
    ⟨n, hn, mem_range_self _⟩⟩

/-- The lower ideal end belongs to the closure of every full lower chain. -/
theorem neg_mem_closure_lower [Nonempty Y] (N : ℤ) :
    Space.neg ∈ closure (⋃ n ∈ Iic N, range (d.chart n)) := by
  classical
  apply mem_closure_of_tendsto (d.tendsto_neg (fun _ ↦ Classical.arbitrary Y))
  exact eventually_atBot.mpr ⟨N, fun n hn ↦ mem_iUnion₂.mpr
    ⟨n, hn, mem_range_self _⟩⟩

/-! ### Connectedness and local connectedness -/

/-- Each upper tail is preconnected, including its ideal endpoint. -/
theorem isPreconnected_upperTail [ConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) (N : ℤ) :
    IsPreconnected (d.upperTail N) := by
  have h := IsPreconnected.biUnion_of_chain (s := fun n ↦ range (d.chart n))
    (t := Ici N) ordConnected_Ici (fun n _ ↦ isPreconnected_range (d.continuous_chart n))
    (fun n _ _ ↦ d.adjacent_ranges_inter hH hK n)
  exact h.subset_closure (subset_insert ..)
    (insert_subset (d.pos_mem_closure_upper N) subset_closure)

/-- Each lower tail is preconnected, including its ideal endpoint. -/
theorem isPreconnected_lowerTail [ConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) (N : ℤ) :
    IsPreconnected (d.lowerTail N) := by
  have h := IsPreconnected.biUnion_of_chain (s := fun n ↦ range (d.chart n))
    (t := Iic N) ordConnected_Iic (fun n _ ↦ isPreconnected_range (d.continuous_chart n))
    (fun n _ _ ↦ d.adjacent_ranges_inter hH hK n)
  exact h.subset_closure (subset_insert ..)
    (insert_subset (d.neg_mem_closure_lower N) subset_closure)

/-- Connected levels joined along nonempty loci give a connected double Jones space. -/
theorem connectedSpace [ConnectedSpace Y] (hH : d.H.Nonempty) (hK : d.K.Nonempty) :
    ConnectedSpace (Space d) := by
  apply connectedSpace_iff_univ.mpr
  refine ⟨⟨.neg, mem_univ _⟩, ?_⟩
  have hchain := IsPreconnected.iUnion_of_chain
    (fun n ↦ isPreconnected_range (d.continuous_chart n))
    (d.adjacent_ranges_inter hH hK)
  apply hchain.subset_closure (subset_univ _)
  rintro (_ | _ | ⟨n, y⟩) _
  · exact closure_mono (iUnion₂_subset fun n _ ↦ subset_iUnion (fun n ↦ range (d.chart n)) n)
      (d.neg_mem_closure_lower 0)
  · exact closure_mono (iUnion₂_subset fun n _ ↦ subset_iUnion (fun n ↦ range (d.chart n)) n)
      (d.pos_mem_closure_upper 0)
  · obtain ⟨z, hz⟩ := d.surjective_quotient (.point n y)
    cases z with
    | neg => contradiction
    | pos => contradiction
    | layer m w => exact subset_closure (mem_iUnion.mpr ⟨m, w, hz⟩)

/-- Connected locally connected levels give a locally connected double Jones space. -/
theorem locallyConnectedSpace [ConnectedSpace Y] [LocallyConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) : LocallyConnectedSpace (Space d) := by
  apply locallyConnectedSpace_iff_connectedComponentIn_open.mpr
  intro U hU x hx
  apply d.isOpen_iff.mpr
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · rw [(d.continuous_chart n).continuousOn.preimage_connectedComponentIn x]
    exact isOpen_biUnion fun y _ ↦
      (hU.preimage (d.continuous_chart n)).connectedComponentIn
  · intro hn
    obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hU).2.1 (connectedComponentIn_subset U x hn)
    have ht : d.lowerTail N ⊆ U := insert_subset
      (connectedComponentIn_subset U x hn) (iUnion₂_subset fun n hn ↦ by
        rintro _ ⟨y, rfl⟩; exact hN n hn y)
    have hc := (d.isPreconnected_lowerTail hH hK N).subset_connectedComponentIn
      (mem_insert _ _) ht
    rw [← connectedComponentIn_eq hn] at hc
    exact ⟨N, fun n hn y ↦ hc (mem_insert_of_mem _ (mem_iUnion₂.mpr
      ⟨n, hn, mem_range_self y⟩))⟩
  · intro hp
    obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hU).2.2 (connectedComponentIn_subset U x hp)
    have ht : d.upperTail N ⊆ U := insert_subset
      (connectedComponentIn_subset U x hp) (iUnion₂_subset fun n hn ↦ by
        rintro _ ⟨y, rfl⟩; exact hN n hn y)
    have hc := (d.isPreconnected_upperTail hH hK N).subset_connectedComponentIn
      (mem_insert _ _) ht
    rw [← connectedComponentIn_eq hp] at hc
    exact ⟨N, fun n hn y ↦ hc (mem_insert_of_mem _ (mem_iUnion₂.mpr
      ⟨n, hn, mem_range_self y⟩))⟩

/-! ### Path connectedness and local path connectedness -/

private theorem continuousOn_zig {seg : ℕ → unitInterval → Space d}
    (hcont : ∀ j, Continuous (seg j)) (hglue : ∀ j, seg j 1 = seg (j + 1) 0) :
    ContinuousOn (fun s : ℝ ↦ seg ⌊s⌋₊ (projIcc 0 1 zero_le_one (s - ⌊s⌋₊))) (Ici 0) := by
  let zig (s : ℝ) : Space d := seg ⌊s⌋₊ (projIcc 0 1 zero_le_one (s - ⌊s⌋₊))
  have hseg (j : ℕ) :
      EqOn zig (fun s ↦ seg j (projIcc 0 1 zero_le_one (s - j))) (Icc (j : ℝ) (j + 1)) := by
    intro s ⟨hs0, hs1⟩
    rcases hs1.eq_or_lt with rfl | hslt
    · have hf : ⌊(j : ℝ) + 1⌋₊ = j + 1 := by
        rw [← Nat.cast_succ, Nat.floor_natCast]
      have h0 : projIcc (0 : ℝ) 1 zero_le_one (((j : ℝ) + 1) - ((j + 1 : ℕ) : ℝ)) = 0 := by
        ext; simp
      have h1 : projIcc (0 : ℝ) 1 zero_le_one ((j : ℝ) + 1 - j) = 1 := by
        ext; simp
      simp only [zig, hf, h0, h1, hglue j]
    · have hs_nonneg : 0 ≤ s := (Nat.cast_nonneg j).trans hs0
      have hf : ⌊s⌋₊ = j := (Nat.floor_eq_iff hs_nonneg).mpr ⟨hs0, hslt⟩
      simp [zig, hf]
  intro s hs
  set j := ⌊s⌋₊
  have hjle : (j : ℝ) ≤ s := Nat.floor_le hs
  have hslt : s < (j : ℝ) + 1 := Nat.lt_floor_add_one s
  rcases hjle.eq_or_lt with hjeq | hjlt
  · rcases j with _ | k
    · have hnhds : Icc (0 : ℝ) 1 ∈ 𝓝[Ici (0 : ℝ)] s := by
        rw [← hjeq, Nat.cast_zero]
        exact mem_of_superset (Ico_mem_nhdsGE zero_lt_one) Ico_subset_Icc_self
      have hc : ContinuousAt (fun x : ℝ ↦ seg 0 (projIcc 0 1 zero_le_one (x - (0 : ℕ)))) s :=
        ((hcont 0).comp (continuous_projIcc.comp (continuous_id.sub continuous_const))).continuousAt
      refine hc.continuousWithinAt.congr_of_eventuallyEq
        (Filter.eventuallyEq_of_mem hnhds fun x hx ↦ hseg 0 (by simpa using hx))
        (hseg 0 (by rw [← hjeq]; simp))
    · have hs' : s = (k : ℝ) + 1 := by rw [← hjeq]; push_cast; ring
      have hleft : ContinuousWithinAt zig (Iic s) s := by
        have hnhds : Icc (k : ℝ) (k + 1) ∈ 𝓝[Iic s] s := by
          rw [hs']
          exact mem_of_superset (Ioc_mem_nhdsLE (by linarith)) Ioc_subset_Icc_self
        have hc : ContinuousWithinAt
            (fun x : ℝ ↦ seg k (projIcc 0 1 zero_le_one (x - (k : ℝ)))) (Iic s) s :=
          ((hcont k).comp
            (continuous_projIcc.comp
              (continuous_id.sub continuous_const))).continuousAt.continuousWithinAt
        exact hc.congr_of_eventuallyEq
          (Filter.eventuallyEq_of_mem hnhds fun x hx ↦ hseg k hx)
          (hseg k (by rw [hs']; exact ⟨by linarith, le_rfl⟩))
      have hright : ContinuousWithinAt zig (Ici s) s := by
        have hnhds : Icc ((k + 1 : ℕ) : ℝ) ((k + 1 : ℕ) + 1) ∈ 𝓝[Ici s] s := by
          rw [hs']
          refine mem_of_superset
            (Ico_mem_nhdsGE (show (k : ℝ) + 1 < (k : ℝ) + 2 by linarith)) ?_
          intro x ⟨h1, h2⟩
          exact ⟨by push_cast; linarith, by push_cast; linarith⟩
        have hc : ContinuousWithinAt
            (fun x : ℝ ↦ seg (k + 1) (projIcc 0 1 zero_le_one (x - ((k + 1 : ℕ) : ℝ))))
            (Ici s) s :=
          ((hcont (k + 1)).comp
            (continuous_projIcc.comp
              (continuous_id.sub continuous_const))).continuousAt.continuousWithinAt
        exact hc.congr_of_eventuallyEq
          (Filter.eventuallyEq_of_mem hnhds fun x hx ↦ hseg (k + 1) hx)
          (hseg (k + 1) (by rw [hs']; exact ⟨by push_cast; linarith, by push_cast; linarith⟩))
      exact (continuousAt_iff_continuous_left_right.mpr ⟨hleft, hright⟩).continuousWithinAt
  · have hnhds : Icc (j : ℝ) (j + 1) ∈ 𝓝 s := Icc_mem_nhds hjlt hslt
    have hc : ContinuousAt (fun x : ℝ ↦ seg j (projIcc 0 1 zero_le_one (x - (j : ℝ)))) s :=
      ((hcont j).comp (continuous_projIcc.comp (continuous_id.sub continuous_const))).continuousAt
    exact (hc.congr
      (Filter.eventuallyEq_of_mem hnhds fun x hx ↦ (hseg j hx).symm)).continuousWithinAt

/-- Every upper tail is path connected when the level space is path connected and both
gluing loci are nonempty. -/
theorem isPathConnected_upperTail [PathConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) (M : ℤ) :
    IsPathConnected (d.upperTail M) := by
  obtain ⟨h₀, hh₀⟩ := hH
  obtain ⟨k₀, hk₀⟩ := hK
  obtain ⟨α⟩ := PathConnectedSpace.joined h₀ k₀
  let seg (j : ℕ) (r : unitInterval) : Space d :=
    if (M + j) % 2 = 0 then d.chart (M + j) (α.symm r) else d.chart (M + j) (α r)
  have hseg_cont (j : ℕ) : Continuous (seg j) := by
    dsimp only [seg]
    split_ifs
    · exact (d.continuous_chart _).comp α.symm.continuous
    · exact (d.continuous_chart _).comp α.continuous
  have hseg_glue (j : ℕ) : seg j 1 = seg (j + 1) 0 := by
    dsimp only [seg]
    by_cases hp : (M + (j : ℤ)) % 2 = 0
    · have hp' : (M + ((j + 1 : ℕ) : ℤ)) % 2 ≠ 0 := by omega
      simp only [hp, hp', ↓reduceIte, α.symm.target, α.source]
      have h1 : M + ((j + 1 : ℕ) : ℤ) = (M + j) + 1 := by omega
      rw [h1]
      exact d.chart_add_one_of_even hp hh₀
    · have hp' : (M + ((j + 1 : ℕ) : ℤ)) % 2 = 0 := by omega
      simp only [hp, hp', ↓reduceIte, α.target, α.symm.source]
      have h1 : M + ((j + 1 : ℕ) : ℤ) = (M + j) + 1 := by omega
      rw [h1]
      exact d.chart_add_one_of_odd hp hk₀
  let zig (s : ℝ) : Space d := seg ⌊s⌋₊ (projIcc 0 1 zero_le_one (s - ⌊s⌋₊))
  have hzig_cont : ContinuousOn zig (Ici 0) := d.continuousOn_zig hseg_cont hseg_glue
  let ray (t : unitInterval) : Space d :=
    if t = 1 then .pos else zig ((t : ℝ) / (1 - (t : ℝ)))
  have hray_cont : Continuous ray := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    rcases (unitInterval.le_one t).eq_or_lt with ht1 | ht1
    · have ht_eq : t = 1 := Subtype.ext ht1
      rw [ContinuousAt, show ray t = .pos by simp [ray, ht_eq]]
      refine tendsto_nhds.mpr fun U hU hpos ↦ ?_
      obtain ⟨L, hL⟩ := (d.isOpen_iff.mp hU).2.2 hpos
      let K : ℕ := Int.toNat (L - M)
      have hopen : IsOpen {u : unitInterval | 1 - 1 / ((K : ℝ) + 2) < (u : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      have htmem : t ∈ {u : unitInterval | 1 - 1 / ((K : ℝ) + 2) < (u : ℝ)} := by
        change 1 - 1 / ((K : ℝ) + 2) < (t : ℝ)
        rw [ht1]
        have : (0 : ℝ) < 1 / ((K : ℝ) + 2) := by positivity
        linarith
      filter_upwards [hopen.mem_nhds htmem] with u hu
      change ray u ∈ U
      dsimp only [ray]
      split_ifs with hu1
      · exact hpos
      · have hu1' : (u : ℝ) ≠ 1 := fun h ↦ hu1 (Subtype.ext h)
        have h1u : 0 < 1 - (u : ℝ) := sub_pos.mpr ((unitInterval.le_one u).lt_of_ne hu1')
        have hlt : 1 - (u : ℝ) < 1 / ((K : ℝ) + 2) := by
          change 1 - 1 / ((K : ℝ) + 2) < (u : ℝ) at hu; linarith
        have hK1 : (K : ℝ) ≤ (u : ℝ) / (1 - (u : ℝ)) := by
          rw [le_div_iff₀ h1u]
          have hpos2 : (0 : ℝ) < (K : ℝ) + 2 := by positivity
          have hmul : (1 - (u : ℝ)) * ((K : ℝ) + 2) < 1 := by
            rwa [lt_div_iff₀ hpos2] at hlt
          nlinarith [unitInterval.nonneg u]
        have hfl : K ≤ ⌊(u : ℝ) / (1 - (u : ℝ))⌋₊ := Nat.le_floor hK1
        have hge : L ≤ M + (⌊(u : ℝ) / (1 - (u : ℝ))⌋₊ : ℤ) := by omega
        dsimp only [zig, seg]
        split_ifs <;> exact hL _ hge _
    · have hopen : IsOpen {u : unitInterval | (u : ℝ) < 1} :=
        isOpen_lt continuous_subtypeVal continuous_const
      let f (u : unitInterval) : ℝ := (u : ℝ) / (1 - (u : ℝ))
      have hf : ContinuousAt f t :=
        continuous_subtypeVal.continuousAt.div
          (continuous_const.sub continuous_subtypeVal).continuousAt (sub_ne_zero.mpr ht1.ne')
      have hf0 : ∀ u : unitInterval, (u : ℝ) < 1 → f u ∈ Ici (0 : ℝ) := fun u hu ↦
        div_nonneg (unitInterval.nonneg u) (sub_pos.mpr hu).le
      have hcomp : ContinuousAt (zig ∘ f) t :=
        (hzig_cont (f t) (hf0 t ht1)).tendsto.comp
          (tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ hf.tendsto
            (Filter.eventually_of_mem (hopen.mem_nhds ht1) hf0))
      refine hcomp.congr ?_
      filter_upwards [hopen.mem_nhds ht1] with u hu
      have hu1 : u ≠ 1 := fun h ↦ hu.ne (congrArg Subtype.val h)
      simp [ray, f, hu1]
  let startPt : Space d := seg 0 0
  let rayPath : Path startPt .pos :=
    { toFun := ray
      continuous_toFun := hray_cont
      source' := by simp [ray, zig, startPt]
      target' := by simp [ray] }
  have hray_mem (t : unitInterval) : rayPath t ∈ d.upperTail M := by
    change ray t ∈ d.upperTail M
    dsimp only [ray]
    split_ifs
    · exact mem_insert _ _
    · dsimp only [zig, seg]
      split_ifs <;>
        exact mem_insert_of_mem _ (mem_iUnion₂.mpr
          ⟨M + ⌊_⌋₊, mem_Ici.mpr (by omega), mem_range_self _⟩)
  have hjoin_start : JoinedIn (d.upperTail M) startPt .pos := ⟨rayPath, hray_mem⟩
  have hlevel (n : ℤ) (hn : M ≤ n) (y : Y) :
      JoinedIn (d.upperTail M) (d.chart n y) (d.chart n (if n % 2 = 0 then k₀ else h₀)) := by
    obtain ⟨γ⟩ := PathConnectedSpace.joined y (if n % 2 = 0 then k₀ else h₀)
    exact ⟨γ.map (d.continuous_chart n), fun t ↦
      mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨n, hn, mem_range_self _⟩)⟩
  have hchain (j : ℕ) : JoinedIn (d.upperTail M) (seg j 0) startPt := by
    induction j with
    | zero => exact JoinedIn.refl (by simpa only [rayPath.source] using hray_mem 0)
    | succ j ih =>
      have hstep : JoinedIn (d.upperTail M) (seg j 0) (seg j 1) :=
        ⟨⟨⟨seg j, hseg_cont j⟩, rfl, rfl⟩, fun t ↦ by
          dsimp only [seg]
          split_ifs <;>
            exact mem_insert_of_mem _ (mem_iUnion₂.mpr
              ⟨M + j, mem_Ici.mpr (by omega), mem_range_self _⟩)⟩
      rw [hseg_glue j] at hstep
      exact hstep.symm.trans ih
  refine ⟨.pos, mem_insert _ _, fun {x} hx ↦ ?_⟩
  rcases hx with rfl | hx
  · exact JoinedIn.refl (mem_insert _ _)
  · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp hx
    have hn' : M ≤ n := mem_Ici.mp hn
    let j : ℕ := Int.toNat (n - M)
    have hnj : M + (j : ℤ) = n := by omega
    have hseg0 : seg j 0 = d.chart n (if n % 2 = 0 then k₀ else h₀) := by
      dsimp only [seg]
      rw [hnj]
      split_ifs <;> simp
    exact ((hlevel n hn' y).trans (hseg0 ▸ hchain j) |>.trans hjoin_start).symm

/-- Every lower tail is path connected when the level space is path connected and both
gluing loci are nonempty. -/
theorem isPathConnected_lowerTail [PathConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) (M : ℤ) :
    IsPathConnected (d.lowerTail M) := by
  obtain ⟨h₀, hh₀⟩ := hH
  obtain ⟨k₀, hk₀⟩ := hK
  obtain ⟨α⟩ := PathConnectedSpace.joined h₀ k₀
  let seg (j : ℕ) (r : unitInterval) : Space d :=
    if (M - j) % 2 = 0 then d.chart (M - j) (α r) else d.chart (M - j) (α.symm r)
  have hseg_cont (j : ℕ) : Continuous (seg j) := by
    dsimp only [seg]
    split_ifs
    · exact (d.continuous_chart _).comp α.continuous
    · exact (d.continuous_chart _).comp α.symm.continuous
  have hseg_glue (j : ℕ) : seg j 1 = seg (j + 1) 0 := by
    dsimp only [seg]
    by_cases hp : (M - (j : ℤ)) % 2 = 0
    · have hp' : (M - ((j + 1 : ℕ) : ℤ)) % 2 ≠ 0 := by omega
      simp only [hp, hp', ↓reduceIte, α.target, α.symm.source]
      have h1 : M - (j : ℤ) = (M - ((j + 1 : ℕ) : ℤ)) + 1 := by omega
      rw [h1]
      exact (d.chart_add_one_of_odd hp' hk₀).symm
    · have hp' : (M - ((j + 1 : ℕ) : ℤ)) % 2 = 0 := by omega
      simp only [hp, hp', ↓reduceIte, α.symm.target, α.source]
      have h1 : M - (j : ℤ) = (M - ((j + 1 : ℕ) : ℤ)) + 1 := by omega
      rw [h1]
      exact (d.chart_add_one_of_even hp' hh₀).symm
  let zig (s : ℝ) : Space d := seg ⌊s⌋₊ (projIcc 0 1 zero_le_one (s - ⌊s⌋₊))
  have hzig_cont : ContinuousOn zig (Ici 0) := d.continuousOn_zig hseg_cont hseg_glue
  let ray (t : unitInterval) : Space d :=
    if t = 1 then .neg else zig ((t : ℝ) / (1 - (t : ℝ)))
  have hray_cont : Continuous ray := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    rcases (unitInterval.le_one t).eq_or_lt with ht1 | ht1
    · have ht_eq : t = 1 := Subtype.ext ht1
      rw [ContinuousAt, show ray t = .neg by simp [ray, ht_eq]]
      refine tendsto_nhds.mpr fun U hU hneg ↦ ?_
      obtain ⟨L, hL⟩ := (d.isOpen_iff.mp hU).2.1 hneg
      let K : ℕ := Int.toNat (M - L)
      have hopen : IsOpen {u : unitInterval | 1 - 1 / ((K : ℝ) + 2) < (u : ℝ)} :=
        isOpen_lt continuous_const continuous_subtypeVal
      have htmem : t ∈ {u : unitInterval | 1 - 1 / ((K : ℝ) + 2) < (u : ℝ)} := by
        change 1 - 1 / ((K : ℝ) + 2) < (t : ℝ)
        rw [ht1]
        have : (0 : ℝ) < 1 / ((K : ℝ) + 2) := by positivity
        linarith
      filter_upwards [hopen.mem_nhds htmem] with u hu
      change ray u ∈ U
      dsimp only [ray]
      split_ifs with hu1
      · exact hneg
      · have hu1' : (u : ℝ) ≠ 1 := fun h ↦ hu1 (Subtype.ext h)
        have h1u : 0 < 1 - (u : ℝ) := sub_pos.mpr ((unitInterval.le_one u).lt_of_ne hu1')
        have hlt : 1 - (u : ℝ) < 1 / ((K : ℝ) + 2) := by
          change 1 - 1 / ((K : ℝ) + 2) < (u : ℝ) at hu; linarith
        have hK1 : (K : ℝ) ≤ (u : ℝ) / (1 - (u : ℝ)) := by
          rw [le_div_iff₀ h1u]
          have hpos2 : (0 : ℝ) < (K : ℝ) + 2 := by positivity
          have hmul : (1 - (u : ℝ)) * ((K : ℝ) + 2) < 1 := by
            rwa [lt_div_iff₀ hpos2] at hlt
          nlinarith [unitInterval.nonneg u]
        have hfl : K ≤ ⌊(u : ℝ) / (1 - (u : ℝ))⌋₊ := Nat.le_floor hK1
        have hle : M - (⌊(u : ℝ) / (1 - (u : ℝ))⌋₊ : ℤ) ≤ L := by omega
        dsimp only [zig, seg]
        split_ifs <;> exact hL _ hle _
    · have hopen : IsOpen {u : unitInterval | (u : ℝ) < 1} :=
        isOpen_lt continuous_subtypeVal continuous_const
      let f (u : unitInterval) : ℝ := (u : ℝ) / (1 - (u : ℝ))
      have hf : ContinuousAt f t :=
        continuous_subtypeVal.continuousAt.div
          (continuous_const.sub continuous_subtypeVal).continuousAt (sub_ne_zero.mpr ht1.ne')
      have hf0 : ∀ u : unitInterval, (u : ℝ) < 1 → f u ∈ Ici (0 : ℝ) := fun u hu ↦
        div_nonneg (unitInterval.nonneg u) (sub_pos.mpr hu).le
      have hcomp : ContinuousAt (zig ∘ f) t :=
        (hzig_cont (f t) (hf0 t ht1)).tendsto.comp
          (tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ hf.tendsto
            (Filter.eventually_of_mem (hopen.mem_nhds ht1) hf0))
      refine hcomp.congr ?_
      filter_upwards [hopen.mem_nhds ht1] with u hu
      have hu1 : u ≠ 1 := fun h ↦ hu.ne (congrArg Subtype.val h)
      simp [ray, f, hu1]
  let startPt : Space d := seg 0 0
  let rayPath : Path startPt .neg :=
    { toFun := ray
      continuous_toFun := hray_cont
      source' := by simp [ray, zig, startPt]
      target' := by simp [ray] }
  have hray_mem (t : unitInterval) : rayPath t ∈ d.lowerTail M := by
    change ray t ∈ d.lowerTail M
    dsimp only [ray]
    split_ifs
    · exact mem_insert _ _
    · dsimp only [zig, seg]
      split_ifs <;>
        exact mem_insert_of_mem _ (mem_iUnion₂.mpr
          ⟨M - ⌊_⌋₊, mem_Iic.mpr (by omega), mem_range_self _⟩)
  have hjoin_start : JoinedIn (d.lowerTail M) startPt .neg := ⟨rayPath, hray_mem⟩
  have hlevel (n : ℤ) (hn : n ≤ M) (y : Y) :
      JoinedIn (d.lowerTail M) (d.chart n y) (d.chart n (if n % 2 = 0 then h₀ else k₀)) := by
    obtain ⟨γ⟩ := PathConnectedSpace.joined y (if n % 2 = 0 then h₀ else k₀)
    exact ⟨γ.map (d.continuous_chart n), fun t ↦
      mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨n, hn, mem_range_self _⟩)⟩
  have hchain (j : ℕ) : JoinedIn (d.lowerTail M) (seg j 0) startPt := by
    induction j with
    | zero => exact JoinedIn.refl (by simpa only [rayPath.source] using hray_mem 0)
    | succ j ih =>
      have hstep : JoinedIn (d.lowerTail M) (seg j 0) (seg j 1) :=
        ⟨⟨⟨seg j, hseg_cont j⟩, rfl, rfl⟩, fun t ↦ by
          dsimp only [seg]
          split_ifs <;>
            exact mem_insert_of_mem _ (mem_iUnion₂.mpr
              ⟨M - j, mem_Iic.mpr (by omega), mem_range_self _⟩)⟩
      rw [hseg_glue j] at hstep
      exact hstep.symm.trans ih
  refine ⟨.neg, mem_insert _ _, fun {x} hx ↦ ?_⟩
  rcases hx with rfl | hx
  · exact JoinedIn.refl (mem_insert _ _)
  · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp hx
    have hn' : n ≤ M := mem_Iic.mp hn
    let j : ℕ := Int.toNat (M - n)
    have hnj : M - (j : ℤ) = n := by omega
    have hseg0 : seg j 0 = d.chart n (if n % 2 = 0 then h₀ else k₀) := by
      dsimp only [seg]
      rw [hnj]
      split_ifs <;> simp
    exact ((hlevel n hn' y).trans (hseg0 ▸ hchain j) |>.trans hjoin_start).symm

private theorem isPathConnected_union {X : Type*} [TopologicalSpace X] {A B : Set X}
    (hA : IsPathConnected A) (hB : IsPathConnected B) (hAB : (A ∩ B).Nonempty) :
    IsPathConnected (A ∪ B) := by
  obtain ⟨o, hoA, hoB⟩ := hAB
  refine ⟨o, Or.inl hoA, fun {x} hx ↦ ?_⟩
  rcases hx with hxA | hxB
  · exact (hA.joinedIn _ hoA _ hxA).mono subset_union_left
  · exact (hB.joinedIn _ hoB _ hxB).mono subset_union_right

/-- Path-connected levels joined along nonempty loci give a path-connected double Jones space. -/
theorem pathConnectedSpace [PathConnectedSpace Y] (hH : d.H.Nonempty) (hK : d.K.Nonempty) :
    PathConnectedSpace (Space d) := by
  have hup := d.isPathConnected_upperTail hH hK 0
  have hlo := d.isPathConnected_lowerTail hH hK 0
  have h0 : d.chart 0 (Classical.arbitrary Y) ∈ d.upperTail 0 ∩ d.lowerTail 0 :=
    ⟨mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨0, mem_Ici.mpr le_rfl, mem_range_self _⟩),
     mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨0, mem_Iic.mpr le_rfl, mem_range_self _⟩)⟩
  have huniv : d.upperTail 0 ∪ d.lowerTail 0 = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨(_ | _ | ⟨n, y⟩), rfl⟩ := d.surjective_quotient x
    · exact Or.inr (mem_insert _ _)
    · exact Or.inl (mem_insert _ _)
    · by_cases hn : 0 ≤ n
      · exact Or.inl (mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨n, mem_Ici.mpr hn, mem_range_self y⟩))
      · exact Or.inr (mem_insert_of_mem _
          (mem_iUnion₂.mpr ⟨n, mem_Iic.mpr (by omega), mem_range_self y⟩))
  rw [pathConnectedSpace_iff_univ, ← huniv]
  exact isPathConnected_union hup hlo ⟨_, h0⟩

private theorem isOpen_pair_chart_H {m : ℤ} (hm : m % 2 = 0) {V : Set Y}
    (hV : IsOpen V) (hK : Disjoint V d.K) :
    IsOpen (d.chart m '' V ∪ d.chart (m + 1) '' V) := by
  apply d.isOpen_iff.mpr
  refine ⟨fun k ↦ ?_, by simp [chart], by simp [chart]⟩
  have he : d.chart k ⁻¹' (d.chart m '' V ∪ d.chart (m + 1) '' V) =
      if k = m ∨ k = m + 1 then V else ∅ := by
    ext y
    constructor
    · rintro (⟨z, hz, heq⟩ | ⟨z, hz, heq⟩)
      · obtain ⟨hs, hzy⟩ := Space.point.inj heq
        subst hzy
        have hzK : z ∉ d.K := disjoint_left.mp hK hz
        have hkm : k = m ∨ k = m + 1 := by
          by_cases hzH : z ∈ d.H
          · simp [slot, hzH] at hs; omega
          · simp [slot, hzH, hzK] at hs; omega
        simpa [hkm] using hz
      · obtain ⟨hs, hzy⟩ := Space.point.inj heq
        subst hzy
        have hzK : z ∉ d.K := disjoint_left.mp hK hz
        have hkm : k = m ∨ k = m + 1 := by
          by_cases hzH : z ∈ d.H
          · simp [slot, hzH] at hs; omega
          · simp [slot, hzH, hzK] at hs; omega
        simpa [hkm] using hz
    · split_ifs with hk
      · intro hy
        rcases hk with rfl | rfl
        · exact Or.inl ⟨y, hy, rfl⟩
        · exact Or.inr ⟨y, hy, rfl⟩
      · simp
  rw [he]
  split_ifs
  · exact hV
  · exact isOpen_empty

private theorem isOpen_pair_chart_K {m : ℤ} (hm : m % 2 ≠ 0) {V : Set Y}
    (hV : IsOpen V) (hH : Disjoint V d.H) :
    IsOpen (d.chart m '' V ∪ d.chart (m + 1) '' V) := by
  apply d.isOpen_iff.mpr
  refine ⟨fun k ↦ ?_, by simp [chart], by simp [chart]⟩
  have he : d.chart k ⁻¹' (d.chart m '' V ∪ d.chart (m + 1) '' V) =
      if k = m ∨ k = m + 1 then V else ∅ := by
    ext y
    constructor
    · rintro (⟨z, hz, heq⟩ | ⟨z, hz, heq⟩)
      · obtain ⟨hs, hzy⟩ := Space.point.inj heq
        subst hzy
        have hzH : z ∉ d.H := disjoint_left.mp hH hz
        have hkm : k = m ∨ k = m + 1 := by
          by_cases hzK : z ∈ d.K
          · simp [slot, hzH, hzK] at hs; omega
          · simp [slot, hzH, hzK] at hs; omega
        simpa [hkm] using hz
      · obtain ⟨hs, hzy⟩ := Space.point.inj heq
        subst hzy
        have hzH : z ∉ d.H := disjoint_left.mp hH hz
        have hkm : k = m ∨ k = m + 1 := by
          by_cases hzK : z ∈ d.K
          · simp [slot, hzH, hzK] at hs; omega
          · simp [slot, hzH, hzK] at hs; omega
        simpa [hkm] using hz
    · split_ifs with hk
      · intro hy
        rcases hk with rfl | rfl
        · exact Or.inl ⟨y, hy, rfl⟩
        · exact Or.inr ⟨y, hy, rfl⟩
      · simp
  rw [he]
  split_ifs
  · exact hV
  · exact isOpen_empty

/-- Path-connected locally path-connected levels give a locally path-connected double Jones
space. -/
theorem locallyPathConnectedSpace [PathConnectedSpace Y] [LocallyPathConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) : LocallyPathConnectedSpace (Space d) := by
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  obtain ⟨z, rfl⟩ := d.surjective_quotient x
  cases z with
  | neg =>
    obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hO).2.1 hxO
    refine ⟨d.lowerTail N, d.lowerTail_mem_nhds N, d.isPathConnected_lowerTail hH hK N, ?_⟩
    rintro _ (rfl | h)
    · exact hOU hxO
    · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp h
      exact hOU (hN n hn y)
  | pos =>
    obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hO).2.2 hxO
    refine ⟨d.upperTail N, d.upperTail_mem_nhds N, d.isPathConnected_upperTail hH hK N, ?_⟩
    rintro _ (rfl | h)
    · exact hOU hxO
    · obtain ⟨n, hn, y, rfl⟩ := mem_iUnion₂.mp h
      exact hOU (hN n hn y)
  | layer n y =>
    change d.chart n y ∈ O at hxO
    by_cases hyH : y ∈ d.H
    · let m : ℤ := 2 * (n / 2)
      have hm : m % 2 = 0 := by omega
      have hchart_eq : d.chart n y = d.chart m y := by
        simp only [chart, slot, hyH, ↓reduceIte, Space.point.injEq, and_true]; omega
      have hchart_eq1 : d.chart m y = d.chart (m + 1) y := d.chart_add_one_of_even hm hyH
      let W : Set Y := (d.chart m ⁻¹' O) ∩ (d.chart (m + 1) ⁻¹' O) ∩ d.Kᶜ
      have hWo : IsOpen W := ((hO.preimage (d.continuous_chart m)).inter
        (hO.preimage (d.continuous_chart (m + 1)))).inter d.closedK.isOpen_compl
      have hyW : y ∈ W := ⟨⟨by change d.chart m y ∈ O; rw [← hchart_eq]; exact hxO,
        by change d.chart (m + 1) y ∈ O; rw [← hchart_eq1, ← hchart_eq]; exact hxO⟩,
        disjoint_left.mp d.disjoint hyH⟩
      obtain ⟨V, ⟨hVnhds, hVpc⟩, hVW⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis y).mem_iff.mp (hWo.mem_nhds hyW)
      have hVint_o : IsOpen (interior V) := isOpen_interior
      have hyVint : y ∈ interior V := mem_interior_iff_mem_nhds.mpr hVnhds
      have hVdisj : Disjoint (interior V) d.K :=
        disjoint_left.mpr fun w hw ↦ (hVW (interior_subset hw)).2
      refine ⟨d.chart m '' V ∪ d.chart (m + 1) '' V, ?_, ?_, ?_⟩
      · refine mem_of_superset
          ((d.isOpen_pair_chart_H hm hVint_o hVdisj).mem_nhds
            (Or.inl ⟨y, hyVint, hchart_eq.symm⟩))
          (union_subset_union (image_mono interior_subset) (image_mono interior_subset))
      · exact isPathConnected_union (hVpc.image (d.continuous_chart m))
          (hVpc.image (d.continuous_chart (m + 1)))
          ⟨d.chart m y, ⟨y, mem_of_mem_nhds hVnhds, rfl⟩,
            ⟨y, mem_of_mem_nhds hVnhds, hchart_eq1.symm⟩⟩
      · rintro _ (⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩)
        · exact hOU (hVW hw).1.1
        · exact hOU (hVW hw).1.2
    · by_cases hyK : y ∈ d.K
      · let m : ℤ := 2 * ((n + 1) / 2) - 1
        have hm : m % 2 ≠ 0 := by omega
        have hchart_eq : d.chart n y = d.chart m y := by
          simp only [chart, slot, hyH, hyK, ↓reduceIte, Space.point.injEq, and_true]; omega
        have hchart_eq1 : d.chart m y = d.chart (m + 1) y := d.chart_add_one_of_odd hm hyK
        let W : Set Y := (d.chart m ⁻¹' O) ∩ (d.chart (m + 1) ⁻¹' O) ∩ d.Hᶜ
        have hWo : IsOpen W := ((hO.preimage (d.continuous_chart m)).inter
          (hO.preimage (d.continuous_chart (m + 1)))).inter d.closedH.isOpen_compl
        have hyW : y ∈ W := ⟨⟨by change d.chart m y ∈ O; rw [← hchart_eq]; exact hxO,
          by change d.chart (m + 1) y ∈ O; rw [← hchart_eq1, ← hchart_eq]; exact hxO⟩, hyH⟩
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVW⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis y).mem_iff.mp (hWo.mem_nhds hyW)
        have hVdisj : Disjoint (interior V) d.H :=
          disjoint_left.mpr fun w hw ↦ (hVW (interior_subset hw)).2
        refine ⟨d.chart m '' V ∪ d.chart (m + 1) '' V, ?_, ?_, ?_⟩
        · refine mem_of_superset
            ((d.isOpen_pair_chart_K hm isOpen_interior hVdisj).mem_nhds
              (Or.inl ⟨y, mem_interior_iff_mem_nhds.mpr hVnhds, hchart_eq.symm⟩))
            (union_subset_union (image_mono interior_subset) (image_mono interior_subset))
        · exact isPathConnected_union (hVpc.image (d.continuous_chart m))
            (hVpc.image (d.continuous_chart (m + 1)))
            ⟨d.chart m y, ⟨y, mem_of_mem_nhds hVnhds, rfl⟩,
              ⟨y, mem_of_mem_nhds hVnhds, hchart_eq1.symm⟩⟩
        · rintro _ (⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩)
          · exact hOU (hVW hw).1.1
          · exact hOU (hVW hw).1.2
      · let W : Set Y := (d.chart n ⁻¹' O) ∩ d.Hᶜ ∩ d.Kᶜ
        have hWo : IsOpen W := ((hO.preimage (d.continuous_chart n)).inter
          d.closedH.isOpen_compl).inter d.closedK.isOpen_compl
        have hyW : y ∈ W := ⟨⟨hxO, hyH⟩, hyK⟩
        obtain ⟨V, ⟨hVnhds, hVpc⟩, hVW⟩ :=
          (LocallyPathConnectedSpace.path_connected_basis y).mem_iff.mp (hWo.mem_nhds hyW)
        have hVH : Disjoint (interior V) d.H :=
          disjoint_left.mpr fun w hw ↦ (hVW (interior_subset hw)).1.2
        have hVK : Disjoint (interior V) d.K :=
          disjoint_left.mpr fun w hw ↦ (hVW (interior_subset hw)).2
        refine ⟨d.chart n '' V, ?_, hVpc.image (d.continuous_chart n), ?_⟩
        · refine mem_of_superset
            ((d.isOpen_chart_image isOpen_interior hVH hVK n).mem_nhds
              ⟨y, mem_interior_iff_mem_nhds.mpr hVnhds, rfl⟩)
            (image_mono interior_subset)
        · rintro _ ⟨w, hw, rfl⟩
          exact hOU (hVW hw).1.1

/-! ### Countable metacompactness -/

private theorem countablyMetacompactSpace_of_subsingleton {X : Type*} [TopologicalSpace X]
    [Subsingleton X] : CountablyMetacompactSpace X := by
  refine ⟨fun U _ hUo hU ↦ ?_⟩
  rcases isEmpty_or_nonempty X with hE | ⟨⟨x⟩⟩
  · exact ⟨∅, by simp, eq_univ_of_forall fun y ↦ (hE.false y).elim,
      fun y ↦ (hE.false y).elim, by simp⟩
  · obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x : x ∈ ⋃₀ U)
    refine ⟨{u}, fun v hv ↦ (mem_singleton_iff.mp hv) ▸ hUo u hu,
      eq_univ_of_forall fun y ↦ mem_sUnion_of_mem (Subsingleton.elim y x ▸ hxu) (mem_singleton u),
      fun _ ↦ Set.toFinite _, fun v hv ↦ ⟨u, hu, (mem_singleton_iff.mp hv) ▸ subset_rfl⟩⟩

/-- Countable metacompactness passes from the level space to the double Jones space. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace Y] :
    CountablyMetacompactSpace (Space d) := by
  let C : ℕ → Set (Space d)
    | 0 => {.neg}
    | 1 => {.pos}
    | k + 2 => range (d.chart (Equiv.intEquivNat.symm k))
  refine countablyMetacompactSpace_of_countable_closed_cover C ?_ ?_ ?_
  · rintro (_ | _ | k)
    · exact d.isClosed_singleton_neg
    · exact d.isClosed_singleton_pos
    · exact (d.closedEmbedding_chart _).isClosed_range
  · apply eq_univ_of_forall
    intro x
    obtain ⟨z, rfl⟩ := d.surjective_quotient x
    cases z with
    | neg => exact mem_iUnion.mpr ⟨0, rfl⟩
    | pos => exact mem_iUnion.mpr ⟨1, rfl⟩
    | layer n y =>
      refine mem_iUnion.mpr ⟨Equiv.intEquivNat n + 2, ?_⟩
      change d.chart n y ∈ range (d.chart (Equiv.intEquivNat.symm (Equiv.intEquivNat n)))
      rw [Equiv.symm_apply_apply]
      exact mem_range_self y
  · rintro (_ | _ | k)
    · exact countablyMetacompactSpace_of_subsingleton
    · exact countablyMetacompactSpace_of_subsingleton
    · exact (Homeomorph.countablyMetacompactSpace_iff
        (d.closedEmbedding_chart (Equiv.intEquivNat.symm k)).isEmbedding.toHomeomorph).mp
        inferInstance

/-! ### Functorial maps between double Jones spaces -/

variable {Z : Type*} [TopologicalSpace Z] (e : Data Z)

/-- The label-preserving map induced by a map of level spaces. -/
def map (f : Y → Z) : Space d → Space e
  | .neg => .neg
  | .pos => .pos
  | .point n y => .point n (f y)

/-- Exact preservation of both gluing loci preserves the normalized level label. -/
theorem map_chart (f : Y → Z) (hH : f ⁻¹' e.H = d.H) (hK : f ⁻¹' e.K = d.K)
    (n : ℤ) (y : Y) : d.map e f (d.chart n y) = e.chart n (f y) := by
  have hh : f y ∈ e.H ↔ y ∈ d.H := by change y ∈ f ⁻¹' e.H ↔ _; rw [hH]
  have hk : f y ∈ e.K ↔ y ∈ d.K := by change y ∈ f ⁻¹' e.K ↔ _; rw [hK]
  change Space.point (d.slot n y) (f y) = Space.point (e.slot n (f y)) (f y)
  congr 1
  simp only [slot]
  split_ifs <;> simp_all

/-- A continuous level map preserving both gluing loci gives a continuous map of corkscrews. -/
theorem continuous_map {f : Y → Z} (hf : Continuous f)
    (hH : f ⁻¹' e.H = d.H) (hK : f ⁻¹' e.K = d.K) : Continuous (d.map e f) := by
  apply continuous_def.mpr
  intro U hU
  obtain ⟨hlevel, hneg, hpos⟩ := e.isOpen_iff.mp hU
  apply d.isOpen_iff.mpr
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · have he : d.chart n ⁻¹' (d.map e f ⁻¹' U) = f ⁻¹' (e.chart n ⁻¹' U) := by
      ext y
      simp only [mem_preimage, d.map_chart e f hH hK]
    rw [he]
    exact (hlevel n).preimage hf
  · intro hn
    obtain ⟨N, hN⟩ := hneg hn
    refine ⟨N, fun n hn y ↦ ?_⟩
    change d.map e f (d.chart n y) ∈ U
    rw [d.map_chart e f hH hK]
    exact hN n hn (f y)
  · intro hp
    obtain ⟨N, hN⟩ := hpos hp
    refine ⟨N, fun n hn y ↦ ?_⟩
    change d.map e f (d.chart n y) ∈ U
    rw [d.map_chart e f hH hK]
    exact hN n hn (f y)

/-! ### The deleted double Jones space -/

/-- The open complement of the lower ideal end in the double Jones space. -/
abbrev DeletedSpace (d : Data Y) := ↥({(Space.neg : Space d)}ᶜ : Set _)

namespace DeletedSpace

variable {d}

/-- The surviving upper ideal end of the deleted double Jones space. -/
def pos (d : Data Y) : DeletedSpace d := ⟨.pos, by simp⟩

/-- Inclusion of an integer level into the deleted double Jones space. -/
def chart (d : Data Y) (n : ℤ) (y : Y) : DeletedSpace d :=
  ⟨d.chart n y, by simp [Data.chart]⟩

/-- The canonical inclusion into the full double Jones space is an open embedding. -/
theorem isOpenEmbedding_val (d : Data Y) : IsOpenEmbedding ((↑) : DeletedSpace d → Space d) :=
  d.isClosed_singleton_neg.isOpen_compl.isOpenEmbedding_subtypeVal

/-- Each integer level remains a closed embedded copy of the level space. -/
theorem closedEmbedding_chart (d : Data Y) (n : ℤ) : IsClosedEmbedding (chart d n) :=
  IsClosedEmbedding.of_comp (g := ((↑) : DeletedSpace d → Space d)) .subtypeVal
    (d.closedEmbedding_chart n)

/-- Open sets in the deleted space are detected on all levels and upper tails. -/
theorem isOpen_iff {U : Set (DeletedSpace d)} : IsOpen U ↔
    (∀ n, IsOpen (chart d n ⁻¹' U)) ∧ (pos d ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, chart d n y ∈ U) := by
  rw [(isOpenEmbedding_val d).isOpen_iff_image_isOpen, d.isOpen_iff]
  have hm (x : DeletedSpace d) : x.val ∈ Subtype.val '' U ↔ x ∈ U :=
    Subtype.val_injective.mem_set_image
  have hn : (Space.neg : Space d) ∉ Subtype.val '' U := by
    rintro ⟨x, _, he⟩
    exact x.property he
  have he (n : ℤ) : d.chart n ⁻¹' Subtype.val '' U = chart d n ⁻¹' U :=
    Set.ext fun y ↦ hm (chart d n y)
  simp only [hn, false_implies, true_and, he]
  exact and_congr_right fun _ ↦ by
    simp_rw [← hm (pos d), ← hm (chart d _ _)]
    rfl

/-- Connected levels joined along nonempty loci give a connected deleted double Jones space. -/
theorem connectedSpace (d : Data Y) [ConnectedSpace Y] (hH : d.H.Nonempty) (hK : d.K.Nonempty) :
    ConnectedSpace (DeletedSpace d) := by
  apply connectedSpace_iff_univ.mpr
  refine ⟨⟨pos d, mem_univ _⟩, ?_⟩
  have hchain := IsPreconnected.iUnion_of_chain
    (fun n ↦ isPreconnected_range (closedEmbedding_chart d n).continuous)
    (fun n ↦ by
      obtain ⟨x, ⟨y, hy⟩, ⟨z, hz⟩⟩ := d.adjacent_ranges_inter hH hK n
      exact ⟨chart d n y, mem_range_self y, z, Subtype.ext (hz.trans hy.symm)⟩)
  have hpos_cl : pos d ∈ closure (⋃ n, range (chart d n)) := by
    classical
    have ht : Tendsto (fun n ↦ chart d n (Classical.arbitrary Y)) atTop (𝓝 (pos d)) := by
      rw [(isOpenEmbedding_val d).isInducing.tendsto_nhds_iff]
      exact d.tendsto_pos (fun _ ↦ Classical.arbitrary Y)
    exact mem_closure_of_tendsto ht (Filter.Eventually.of_forall fun n ↦
      mem_iUnion.mpr ⟨n, mem_range_self _⟩)
  apply hchain.subset_closure (subset_univ _)
  intro x _
  obtain ⟨z, hz⟩ := d.surjective_quotient x.val
  cases z with
  | neg => exact (x.property hz.symm).elim
  | pos =>
    have hx : x = pos d := Subtype.ext hz.symm
    exact hx ▸ hpos_cl
  | layer n y =>
    exact subset_closure (mem_iUnion.mpr ⟨n, y, Subtype.ext hz⟩)

/-- Connected locally connected levels give a locally connected deleted double Jones space. -/
theorem locallyConnectedSpace (d : Data Y) [ConnectedSpace Y] [LocallyConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) : LocallyConnectedSpace (DeletedSpace d) := by
  let _ := d.locallyConnectedSpace hH hK
  exact (isOpenEmbedding_val d).locallyConnectedSpace

/-- Path-connected levels joined along nonempty loci give a path-connected deleted space. -/
theorem pathConnectedSpace (d : Data Y) [PathConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) : PathConnectedSpace (DeletedSpace d) := by
  have hup := d.isPathConnected_upperTail hH hK 0
  have hsub : d.upperTail 0 ⊆ ({Space.neg}ᶜ : Set (Space d)) := by
    rintro _ (rfl | h)
    · simp
    · obtain ⟨n, _, y, rfl⟩ := mem_iUnion₂.mp h
      simp [Data.chart]
  have hjoined_pos (y : Y) : Joined (chart d 0 y) (pos d) := by
    obtain ⟨γ, hγ⟩ := hup.joinedIn _
      (mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨0, mem_Ici.mpr le_rfl, mem_range_self y⟩))
      _ (mem_insert _ _)
    exact ⟨{ toFun := fun t ↦ ⟨γ t, hsub (hγ t)⟩
             continuous_toFun := γ.continuous.subtype_mk _
             source' := Subtype.ext γ.source
             target' := Subtype.ext γ.target }⟩
  have hstep (n : ℤ) : ∃ y z : Y, chart d n y = chart d (n + 1) z := by
    obtain ⟨x, ⟨y, hy⟩, ⟨z, hz⟩⟩ := d.adjacent_ranges_inter hH hK n
    exact ⟨y, z, Subtype.ext (hy.trans hz.symm)⟩
  have hchart_join (n : ℤ) (y : Y) : Joined (chart d n y) (pos d) := by
    have hlevel (m : ℤ) (u v : Y) : Joined (chart d m u) (chart d m v) :=
      (PathConnectedSpace.joined u v).map (closedEmbedding_chart d m).continuous
    induction n using Int.induction_on generalizing y with
    | zero => exact hjoined_pos y
    | succ k ih =>
      obtain ⟨u, v, huv⟩ := hstep k
      exact ((hlevel (k + 1) y v).trans (huv ▸ Joined.refl _)).trans (ih u)
    | pred k ih =>
      obtain ⟨u, v, huv⟩ := hstep (-(k : ℤ) - 1)
      have h1 : (-(k : ℤ) - 1) + 1 = -(k : ℤ) := by omega
      rw [h1] at huv
      exact ((hlevel _ y u).trans (huv ▸ Joined.refl _)).trans (ih v)
  refine ⟨⟨pos d⟩, fun x z ↦ ?_⟩
  have hto (w : DeletedSpace d) : Joined w (pos d) := by
    obtain ⟨u, hu⟩ := d.surjective_quotient w.val
    cases u with
    | neg => exact (w.property hu.symm).elim
    | pos => exact (Subtype.ext hu.symm : w = pos d) ▸ Joined.refl _
    | layer n y => exact (Subtype.ext hu.symm : w = chart d n y) ▸ hchart_join n y
  exact (hto x).trans (hto z).symm

/-- Path-connected locally path-connected levels give a locally path-connected deleted space. -/
theorem locallyPathConnectedSpace (d : Data Y) [PathConnectedSpace Y] [LocallyPathConnectedSpace Y]
    (hH : d.H.Nonempty) (hK : d.K.Nonempty) : LocallyPathConnectedSpace (DeletedSpace d) := by
  let _ := d.locallyPathConnectedSpace hH hK
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  have hO' : IsOpen (Subtype.val '' O : Set (Space d)) :=
    (isOpenEmbedding_val d).isOpenMap O hO
  obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
    (LocallyPathConnectedSpace.path_connected_basis x.val).mem_iff.mp
      (hO'.mem_nhds ⟨x, hxO, rfl⟩)
  have hVsub : V ⊆ ({Space.neg}ᶜ : Set (Space d)) :=
    hVO.trans (by rintro _ ⟨w, _, rfl⟩; exact w.property)
  refine ⟨Subtype.val ⁻¹' V, continuous_subtypeVal.continuousAt hVnhds, ?_, ?_⟩
  · obtain ⟨p, hpV, hpj⟩ := hVpc
    refine ⟨⟨p, hVsub hpV⟩, hpV, fun {q} hq ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hpj hq
    exact ⟨{ toFun := fun t ↦ ⟨γ t, hVsub (hγ t)⟩
             continuous_toFun := γ.continuous.subtype_mk _
             source' := Subtype.ext γ.source
             target' := Subtype.ext γ.target }, hγ⟩
  · intro w hw
    obtain ⟨u, hu, huw⟩ := hVO hw
    exact hOU ((Subtype.ext huw : u = w) ▸ hu)

/-- Countable metacompactness passes from the level space to the deleted double Jones space. -/
theorem countablyMetacompactSpace (d : Data Y) [CountablyMetacompactSpace Y] :
    CountablyMetacompactSpace (DeletedSpace d) := by
  let C : ℕ → Set (DeletedSpace d)
    | 0 => {pos d}
    | k + 1 => range (chart d (Equiv.intEquivNat.symm k))
  refine countablyMetacompactSpace_of_countable_closed_cover C ?_ ?_ ?_
  · rintro (_ | k)
    · have h : ({pos d} : Set (DeletedSpace d)) = Subtype.val ⁻¹' {Space.pos} := by
        ext x; simp [pos, Subtype.ext_iff]
      change IsClosed ({pos d} : Set (DeletedSpace d))
      rw [h]
      exact d.isClosed_singleton_pos.preimage continuous_subtypeVal
    · exact (closedEmbedding_chart d _).isClosed_range
  · apply eq_univ_of_forall
    intro x
    obtain ⟨z, hz⟩ := d.surjective_quotient x.val
    cases z with
    | neg => exact (x.property hz.symm).elim
    | pos => exact mem_iUnion.mpr ⟨0, Subtype.ext hz.symm⟩
    | layer n y =>
      refine mem_iUnion.mpr ⟨Equiv.intEquivNat n + 1, ?_⟩
      change x ∈ range (chart d (Equiv.intEquivNat.symm (Equiv.intEquivNat n)))
      rw [Equiv.symm_apply_apply]
      exact ⟨y, Subtype.ext hz⟩
  · rintro (_ | k)
    · exact countablyMetacompactSpace_of_subsingleton
    · exact (Homeomorph.countablyMetacompactSpace_iff
        (closedEmbedding_chart d (Equiv.intEquivNat.symm k)).isEmbedding.toHomeomorph).mp
        inferInstance

private theorem exists_bump_at_H (d : Data Y) [CompletelyRegularSpace Y] [T2Space Y]
    (n : ℤ) (y : Y) (hyH : y ∈ d.H) (z : DeletedSpace d) (hne : chart d n y ≠ z) :
    ∃ f : C(DeletedSpace d, unitInterval), f (chart d n y) = 1 ∧ f z = 0 := by
  classical
  have hcz : IsClosed ({z} : Set (DeletedSpace d)) := isClosed_singleton
  let k₀ : ℤ := d.slot n y
  let m : ℤ := 2 * k₀
  have hm : m % 2 = 0 := by omega
  have hcm : chart d n y = chart d m y := by
    apply Subtype.ext
    change Space.point (d.slot n y) y = Space.point (d.slot m y) y
    congr 1
    simp only [slot, hyH, ↓reduceIte, k₀, m]
    omega
  have hcm1 : chart d m y = chart d (m + 1) y := Subtype.ext (d.chart_add_one_of_even hm hyH)
  let F : Set Y := d.K ∪ (chart d m ⁻¹' {z}) ∪ (chart d (m + 1) ⁻¹' {z})
  have hFc : IsClosed F :=
    (d.closedK.union (hcz.preimage (closedEmbedding_chart d m).continuous)).union
      (hcz.preimage (closedEmbedding_chart d (m + 1)).continuous)
  have hyF : y ∉ F := by
    rintro ((hK | hm') | hm1')
    · exact disjoint_left.mp d.disjoint hyH hK
    · exact hne (hcm.trans hm')
    · exact hne ((hcm.trans hcm1).trans hm1')
  obtain ⟨g, hg, hgy, hgF⟩ := CompletelyRegularSpace.completely_regular y F hFc hyF
  let fFun (x : DeletedSpace d) : unitInterval := match x.val with
    | .point k w =>
      if w ∈ d.H then (if k = k₀ then σ (g w) else 0)
      else (if k = m ∨ k = m + 1 then σ (g w) else 0)
    | _ => 0
  have hf_chart (j : ℤ) (w : Y) :
      fFun (chart d j w) = if j = m ∨ j = m + 1 then σ (g w) else 0 := by
    change (if w ∈ d.H then (if d.slot j w = k₀ then σ (g w) else 0)
      else (if d.slot j w = m ∨ d.slot j w = m + 1 then σ (g w) else 0)) = _
    by_cases hwH : w ∈ d.H
    · have hiff : d.slot j w = k₀ ↔ j = m ∨ j = m + 1 := by
        simp only [slot, hwH, ↓reduceIte, m]; omega
      simp [hwH, hiff]
    · by_cases hwK : w ∈ d.K
      · have hgw : g w = 1 := hgF (Or.inl (Or.inl hwK))
        simp [hwH, hgw]
      · simp [slot, hwH, hwK]
  have hf_cont : Continuous fFun := by
    refine continuous_def.mpr fun U hU ↦
      isOpen_iff.mpr ⟨fun j ↦ ?_, fun h0 ↦ ⟨m + 2, fun j hj w ↦ ?_⟩⟩
    · have hconst : Continuous (fun w : Y ↦
          if j = m ∨ j = m + 1 then σ (g w) else (0 : unitInterval)) := by
        by_cases hj : j = m ∨ j = m + 1
        · simp only [hj, ↓reduceIte]; exact unitInterval.continuous_symm.comp hg
        · simp only [hj, ↓reduceIte]; exact continuous_const
      have heq : fFun ∘ chart d j = fun w ↦ if j = m ∨ j = m + 1 then σ (g w) else 0 :=
        funext (hf_chart j)
      change IsOpen ((fFun ∘ chart d j) ⁻¹' U)
      rw [heq]
      exact hU.preimage hconst
    · change fFun (chart d j w) ∈ U
      rw [hf_chart]
      have hj' : ¬(j = m ∨ j = m + 1) := by omega
      simpa [hj'] using (show (0 : unitInterval) ∈ U from h0)
  refine ⟨⟨fFun, hf_cont⟩, ?_, ?_⟩
  · change fFun (chart d n y) = 1
    rw [hcm, hf_chart]
    simp [hgy]
  · obtain ⟨u, hu⟩ := d.surjective_quotient z.val
    cases u with
    | neg => exact (z.property hu.symm).elim
    | pos =>
      have hzpos : z = pos d := Subtype.ext hu.symm
      simp [hzpos, fFun, pos]
    | layer j w =>
      have hzj : z = chart d j w := Subtype.ext hu.symm
      change fFun z = 0
      rw [hzj, hf_chart]
      split_ifs with hj
      · rcases hj with rfl | rfl
        · have : g w = 1 := hgF (Or.inl (Or.inr hzj.symm))
          simp [this]
        · have : g w = 1 := hgF (Or.inr hzj.symm)
          simp [this]
      · rfl

private theorem exists_bump_at_K (d : Data Y) [CompletelyRegularSpace Y] [T2Space Y]
    (n : ℤ) (y : Y) (hyH : y ∉ d.H) (hyK : y ∈ d.K)
    (z : DeletedSpace d) (hne : chart d n y ≠ z) :
    ∃ f : C(DeletedSpace d, unitInterval), f (chart d n y) = 1 ∧ f z = 0 := by
  classical
  have hcz : IsClosed ({z} : Set (DeletedSpace d)) := isClosed_singleton
  let k₀ : ℤ := d.slot n y
  let m : ℤ := 2 * k₀ - 1
  have hm : m % 2 ≠ 0 := by omega
  have hcm : chart d n y = chart d m y := by
    apply Subtype.ext
    change Space.point (d.slot n y) y = Space.point (d.slot m y) y
    congr 1
    simp only [slot, hyH, hyK, ↓reduceIte, k₀, m]
    omega
  have hcm1 : chart d m y = chart d (m + 1) y := Subtype.ext (d.chart_add_one_of_odd hm hyK)
  let F : Set Y := d.H ∪ (chart d m ⁻¹' {z}) ∪ (chart d (m + 1) ⁻¹' {z})
  have hFc : IsClosed F :=
    (d.closedH.union (hcz.preimage (closedEmbedding_chart d m).continuous)).union
      (hcz.preimage (closedEmbedding_chart d (m + 1)).continuous)
  have hyF : y ∉ F := by
    rintro ((hH' | hm') | hm1')
    · exact hyH hH'
    · exact hne (hcm.trans hm')
    · exact hne ((hcm.trans hcm1).trans hm1')
  obtain ⟨g, hg, hgy, hgF⟩ := CompletelyRegularSpace.completely_regular y F hFc hyF
  let fFun (x : DeletedSpace d) : unitInterval := match x.val with
    | .point k w =>
      if w ∈ d.K then (if k = k₀ then σ (g w) else 0)
      else (if k = m ∨ k = m + 1 then σ (g w) else 0)
    | _ => 0
  have hf_chart (j : ℤ) (w : Y) :
      fFun (chart d j w) = if j = m ∨ j = m + 1 then σ (g w) else 0 := by
    change (if w ∈ d.K then (if d.slot j w = k₀ then σ (g w) else 0)
      else (if d.slot j w = m ∨ d.slot j w = m + 1 then σ (g w) else 0)) = _
    by_cases hwK : w ∈ d.K
    · have hwH : w ∉ d.H := disjoint_right.mp d.disjoint hwK
      have hiff : d.slot j w = k₀ ↔ j = m ∨ j = m + 1 := by
        simp only [slot, hwH, hwK, ↓reduceIte, m]; omega
      simp [hwK, hiff]
    · by_cases hwH : w ∈ d.H
      · have hgw : g w = 1 := hgF (Or.inl (Or.inl hwH))
        simp [hwK, hgw]
      · simp [slot, hwH, hwK]
  have hf_cont : Continuous fFun := by
    refine continuous_def.mpr fun U hU ↦
      isOpen_iff.mpr ⟨fun j ↦ ?_, fun h0 ↦ ⟨m + 2, fun j hj w ↦ ?_⟩⟩
    · have hconst : Continuous (fun w : Y ↦
          if j = m ∨ j = m + 1 then σ (g w) else (0 : unitInterval)) := by
        by_cases hj : j = m ∨ j = m + 1
        · simp only [hj, ↓reduceIte]; exact unitInterval.continuous_symm.comp hg
        · simp only [hj, ↓reduceIte]; exact continuous_const
      have heq : fFun ∘ chart d j = fun w ↦ if j = m ∨ j = m + 1 then σ (g w) else 0 :=
        funext (hf_chart j)
      change IsOpen ((fFun ∘ chart d j) ⁻¹' U)
      rw [heq]
      exact hU.preimage hconst
    · change fFun (chart d j w) ∈ U
      rw [hf_chart]
      have hj' : ¬(j = m ∨ j = m + 1) := by omega
      simpa [hj'] using (show (0 : unitInterval) ∈ U from h0)
  refine ⟨⟨fFun, hf_cont⟩, ?_, ?_⟩
  · change fFun (chart d n y) = 1
    rw [hcm, hf_chart]
    simp [hgy]
  · obtain ⟨u, hu⟩ := d.surjective_quotient z.val
    cases u with
    | neg => exact (z.property hu.symm).elim
    | pos =>
      have hzpos : z = pos d := Subtype.ext hu.symm
      simp [hzpos, fFun, pos]
    | layer j w =>
      have hzj : z = chart d j w := Subtype.ext hu.symm
      change fFun z = 0
      rw [hzj, hf_chart]
      split_ifs with hj
      · rcases hj with rfl | rfl
        · have : g w = 1 := hgF (Or.inl (Or.inr hzj.symm))
          simp [this]
        · have : g w = 1 := hgF (Or.inr hzj.symm)
          simp [this]
      · rfl

private theorem exists_bump_at_plain (d : Data Y) [CompletelyRegularSpace Y] [T2Space Y]
    (n : ℤ) (y : Y) (hyH : y ∉ d.H) (hyK : y ∉ d.K)
    (z : DeletedSpace d) (hne : chart d n y ≠ z) :
    ∃ f : C(DeletedSpace d, unitInterval), f (chart d n y) = 1 ∧ f z = 0 := by
  classical
  have hcz : IsClosed ({z} : Set (DeletedSpace d)) := isClosed_singleton
  let F : Set Y := d.H ∪ d.K ∪ (chart d n ⁻¹' {z})
  have hFc : IsClosed F :=
    (d.closedH.union d.closedK).union (hcz.preimage (closedEmbedding_chart d n).continuous)
  have hyF : y ∉ F := by
    rintro ((hH' | hK') | hn')
    · exact hyH hH'
    · exact hyK hK'
    · exact hne hn'
  obtain ⟨g, hg, hgy, hgF⟩ := CompletelyRegularSpace.completely_regular y F hFc hyF
  let fFun (x : DeletedSpace d) : unitInterval := match x.val with
    | .point k w => if k = n then σ (g w) else 0
    | _ => 0
  have hf_chart (j : ℤ) (w : Y) :
      fFun (chart d j w) = if j = n then σ (g w) else 0 := by
    change (if d.slot j w = n then σ (g w) else 0) = _
    by_cases hwH : w ∈ d.H
    · have hgw : g w = 1 := hgF (Or.inl (Or.inl hwH))
      simp [hgw]
    · by_cases hwK : w ∈ d.K
      · have hgw : g w = 1 := hgF (Or.inl (Or.inr hwK))
        simp [hgw]
      · simp [slot, hwH, hwK]
  have hf_cont : Continuous fFun := by
    refine continuous_def.mpr fun U hU ↦
      isOpen_iff.mpr ⟨fun j ↦ ?_, fun h0 ↦ ⟨n + 1, fun j hj w ↦ ?_⟩⟩
    · have hconst :
          Continuous (fun w : Y ↦ if j = n then σ (g w) else (0 : unitInterval)) := by
        by_cases hj : j = n
        · simp only [hj, ↓reduceIte]; exact unitInterval.continuous_symm.comp hg
        · simp only [hj, ↓reduceIte]; exact continuous_const
      have heq : fFun ∘ chart d j = fun w ↦ if j = n then σ (g w) else 0 :=
        funext (hf_chart j)
      change IsOpen ((fFun ∘ chart d j) ⁻¹' U)
      rw [heq]
      exact hU.preimage hconst
    · change fFun (chart d j w) ∈ U
      rw [hf_chart]
      have hj' : j ≠ n := by omega
      simpa [hj'] using (show (0 : unitInterval) ∈ U from h0)
  refine ⟨⟨fFun, hf_cont⟩, ?_, ?_⟩
  · change fFun (chart d n y) = 1
    rw [hf_chart]
    simp [hgy]
  · obtain ⟨u, hu⟩ := d.surjective_quotient z.val
    cases u with
    | neg => exact (z.property hu.symm).elim
    | pos =>
      have hzpos : z = pos d := Subtype.ext hu.symm
      simp [hzpos, fFun, pos]
    | layer j w =>
      have hzj : z = chart d j w := Subtype.ext hu.symm
      change fFun z = 0
      rw [hzj, hf_chart]
      split_ifs with hj
      · subst hj
        have : g w = 1 := hgF (Or.inr hzj.symm)
        simp [this]
      · rfl

/-- Separating an ordinary point of the deleted space from any distinct point via a bump
supported on at most two adjacent levels. -/
theorem exists_bump_at_chart (d : Data Y) [CompletelyRegularSpace Y] [T2Space Y]
    (n : ℤ) (y : Y) (z : DeletedSpace d) (hne : chart d n y ≠ z) :
    ∃ f : C(DeletedSpace d, unitInterval), f (chart d n y) = 1 ∧ f z = 0 := by
  by_cases hyH : y ∈ d.H
  · exact exists_bump_at_H d n y hyH z hne
  · by_cases hyK : y ∈ d.K
    · exact exists_bump_at_K d n y hyH hyK z hne
    · exact exists_bump_at_plain d n y hyH hyK z hne

/-- When the level space is completely regular and Hausdorff, the deleted double Jones space
is functionally Hausdorff. -/
theorem functionallyHausdorffSpace (d : Data Y) [CompletelyRegularSpace Y] [T2Space Y] :
    FunctionallyHausdorffSpace (DeletedSpace d) := by
  refine ⟨fun x z hxz ↦ ?_⟩
  have hord (a b : DeletedSpace d) (hap : a ≠ pos d) (hab : a ≠ b) :
      ∃ f : C(DeletedSpace d, unitInterval), f a = 1 ∧ f b = 0 := by
    obtain ⟨u, hu⟩ := d.surjective_quotient a.val
    cases u with
    | neg => exact (a.property hu.symm).elim
    | pos => exact (hap (Subtype.ext hu.symm)).elim
    | layer n y =>
      have ha : a = chart d n y := Subtype.ext hu.symm
      rw [ha] at hab ⊢
      exact exists_bump_at_chart d n y b hab
  by_cases hxp : x = pos d
  · obtain ⟨f, hfz, hfx⟩ := hord z x (hxp ▸ hxz.symm) hxz.symm
    exact ⟨f, hfx, hfz⟩
  · obtain ⟨f, hfx, hfz⟩ := hord x z hxp hxz
    exact ⟨⟨fun w ↦ σ (f w), unitInterval.continuous_symm.comp f.continuous⟩,
      by simp [hfx], by simp [hfz]⟩

/-- If every continuous `[0, 1]`-valued function on the full double Jones space agrees at the two
ends, then the deleted space is not completely regular. -/
theorem not_completelyRegularSpace (d : Data Y) [T2Space (Space d)]
    (h_eq : ∀ f : C(Space d, unitInterval), f .neg = f .pos) :
    ¬CompletelyRegularSpace (DeletedSpace d) := by
  classical
  intro h
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := t2_separation
    (show (Space.neg : Space d) ≠ .pos by intro h; cases h)
  obtain ⟨f, hf, hfp, hfo⟩ := h.completely_regular_isOpen (pos d)
    (Subtype.val ⁻¹' V) (hv.preimage continuous_subtypeVal) hV
  let F (x : Space d) : unitInterval :=
    if hx : x ≠ .neg then f ⟨x, hx⟩ else 1
  have hF (x : DeletedSpace d) : F x.val = f x := by
    simp [F, (show x.val ≠ .neg from x.property)]
  have hFU : EqOn F 1 U := by
    intro x hx
    by_cases hn : x = .neg
    · simp [F, hn]
    · exact (hF ⟨x, hn⟩).trans (hfo (show x ∉ V from disjoint_left.mp hd hx))
  have hFD : ContinuousOn F ({Space.neg}ᶜ : Set (Space d)) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr (fun x ↦ (hF x).symm)
  have hFc : Continuous F := continuous_iff_continuousAt.mpr fun x ↦ by
    by_cases hx : x = .neg
    · exact ((continuousOn_congr hFU).mpr continuousOn_const).continuousAt (hu.mem_nhds (hx ▸ hU))
    · exact hFD.continuousAt (d.isClosed_singleton_neg.isOpen_compl.mem_nhds hx)
  have eq := h_eq ⟨F, hFc⟩
  rw [show (⟨F, hFc⟩ : C(Space d, unitInterval)) .neg = 1 by simp [F],
      show (⟨F, hFc⟩ : C(Space d, unitInterval)) .pos = 0 from (hF (pos d)).trans hfp] at eq
  exact one_ne_zero eq

end DeletedSpace

end TopologyByExample.DoubleJones.Data

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PathlessDegreeZero
section _Consolidated_007

/-!
# Degree-zero homology of totally path disconnected spaces

The free module on the path components becomes the free module on the points.
In particular, finite generation of degree-zero homology over a nontrivial
coefficient ring is equivalent to finiteness of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory

universe u

namespace TopologyByExample

/-- Zeroth singular homology is the free module on the path components. -/
def singularHomologyZeroEquivFinsupp (R : Type) [CommRing R] (X : Type u)
    [TopologicalSpace X] :
    SingularHomology R X 0 ≃ₗ[R] (ZerothHomotopy X →₀ R) :=
  ((TopCat.of X).singularHomology₀Iso (ModuleCat.of R (ULift.{u} R)) ≪≫
    sigmaULiftIsoFinsupp R (ZerothHomotopy X)).toLinearEquiv

namespace TotallyPathDisconnectedSpace

variable {X : Type u} [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- When each path component is a singleton, the points themselves index a basis of
degree-zero singular homology. -/
def singularHomologyZeroEquiv (R : Type) [CommRing R] :
    SingularHomology R X 0 ≃ₗ[R] (X →₀ R) := by
  let e : X ≃ ZerothHomotopy X := Equiv.ofBijective ZerothHomotopy.mk
    ⟨fun x y h ↦ eq_of_joined x y (Quotient.exact h), ZerothHomotopy.mk_surjective⟩
  exact (singularHomologyZeroEquivFinsupp R X).trans (Finsupp.domLCongr e.symm)

/-- Over a nontrivial ring, finite generation in degree zero detects finite spaces
among totally path disconnected spaces. -/
theorem finite_zero_iff (R : Type) [CommRing R] [Nontrivial R] :
    Module.Finite R (SingularHomology R X 0) ↔ Finite X := by
  let e := singularHomologyZeroEquiv (X := X) R
  constructor
  · intro _
    exact (Module.finite_finsupp_self_iff.mp (Module.Finite.equiv e)).resolve_left
      (not_subsingleton R)
  · intro _
    exact Module.Finite.equiv e.symm

/-- A totally path disconnected space with finitely generated total homology is finite. -/
theorem finite_of_finitelyGeneratedHomology [h : FinitelyGeneratedHomologySpace X] :
    Finite X :=
  (finite_zero_iff ℤ).mp (h.fg 0)

/-- The zeroth rational Betti number of a finite totally path disconnected space is
its number of points. -/
theorem betti_zero [Finite X] : Module.finrank ℚ (SingularHomology ℚ X 0) = Nat.card X := by
  let := Fintype.ofFinite X
  rw [(singularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_finsupp_self,
    Nat.card_eq_fintype_card]

/-- Integral singular homology of a totally path disconnected space is torsion-free. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquiv (X := X) ℤ
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : X →₀ ℤ ↦ v i) h
  | succ n =>
    have := singularHomology_subsingleton (X := X) ℤ (Nat.succ_ne_zero n)
    exact Subsingleton.elim x 0

/-- A finite totally path disconnected space has finitely generated total homology. -/
theorem finitelyGeneratedHomologySpace [Finite X] : FinitelyGeneratedHomologySpace X := by
  refine ⟨⟨1, fun _ hn ↦ singularHomology_subsingleton ℤ (Nat.ne_of_gt hn)⟩, ?_⟩
  rintro (_ | n)
  · exact (finite_zero_iff ℤ).mpr inferInstance
  · have := singularHomology_subsingleton (X := X) ℤ (Nat.succ_ne_zero n)
    infer_instance

/-- For totally path disconnected spaces, finite generation of total homology is
equivalent to finiteness of the space. -/
theorem finitelyGeneratedHomologySpace_iff_finite : FinitelyGeneratedHomologySpace X ↔ Finite X :=
  ⟨fun _ ↦ finite_of_finitelyGeneratedHomology, fun _ ↦ finitelyGeneratedHomologySpace⟩

/-- A nonempty totally path disconnected space cannot have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite X := (finite_zero_iff ℚ).mp (hf 0)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    rw [betti_zero]
    exact Nat.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    have := singularHomology_subsingleton (X := X) ℚ hn
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end TotallyPathDisconnectedSpace

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.UniformConePaths
section _Consolidated_008

/-!
# Radial paths in the uniform-height cone

Each spine is parametrized by the closed unit interval. The uniform strip
condition gives continuity at the apex, without a compactness assumption on
the base. Joining through the apex gives path connectedness, and the Hausdorff
path-to-arc theorem supplies arc connectedness when the base is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*}

/-- The closed interval parametrizes a spine, with zero sent to the apex. -/
def radial (x : X) (t : unitInterval) : UniformCone X :=
  if h : 0 < t.val then of (x, ⟨t.val, h, t.property.2⟩) else apex

@[simp]
theorem radial_zero (x : X) : radial x 0 = apex := by simp [radial]

@[simp]
theorem radial_one (x : X) : radial x 1 = base x := by simp [radial, base]

/-- The height recovers the parameter of a radial point. -/
@[simp]
theorem height_radial (x : X) (t : unitInterval) : height (radial x t) = t.val := by
  dsimp only [radial]
  split_ifs with h
  · rfl
  · exact (le_antisymm (not_lt.mp h) t.property.1).symm

variable [TopologicalSpace X]

/-- A radial map is continuous on the closed interval. -/
theorem continuous_radial (x : X) : Continuous (radial x) := by
  have hpositive : ContinuousOn (radial x) {t : unitInterval | 0 < t.val} := by
    rw [continuousOn_iff_continuous_domRestrict]
    have hc : Continuous (fun t : {t : unitInterval | 0 < t.val} ↦
        (⟨t.val.val, t.property, t.val.property.2⟩ : ConeHeight)) :=
      (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
    convert continuous_of.comp (continuous_const.prodMk hc) using 1
    · funext t
      exact dite_eq_left t.property
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : 0 < t.val
  · exact (hpositive t ht).continuousAt
      ((isOpen_lt continuous_const continuous_subtypeVal).mem_nhds ht)
  · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
    subst t
    rw [continuousAt_def, radial_zero]
    intro U hU
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hU
    apply mem_of_superset ((isOpen_lt continuous_subtypeVal continuous_const).mem_nhds hε)
    intro s hs
    apply hstrip
    simpa only [mem_ofPred_eq, height_radial] using hs

/-- Every positive point can be joined to the apex. -/
theorem joined_apex_of (p : X × ConeHeight) : Joined apex (of p) := by
  let t : unitInterval := ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have h := (PathConnectedSpace.joined (0 : unitInterval) t).map (continuous_radial p.1)
  have ht : radial p.1 t = of p := by
    simp only [radial, t, dite_eq_left p.2.property.1]
  simpa only [radial_zero, ht] using h

/-- Every cone point can be joined to its apex. -/
theorem joined_apex (z : UniformCone X) : Joined apex z := by
  cases z with
  | none => exact Joined.refl apex
  | some p => exact joined_apex_of p

instance : PathConnectedSpace (UniformCone X) where
  nonempty := ⟨apex⟩
  joined x y := (joined_apex x).symm.trans (joined_apex y)

/-- A uniform-height cone over a Hausdorff space is arc connected. -/
theorem injectivelyPathConnectedSpace [T2Space X] : InjectivelyPathConnectedSpace (UniformCone X) :=
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

end TopologyByExample.UniformCone

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.UniformConeHereditarilyLindelofAndArcs
section _Consolidated_009

/-!
# Embedded-arc connectedness and hereditary Lindelöfness of uniform-height cones

The uniform-height cone `UniformCone X` is connected by embedded arcs if and only if `X` is `T₁`,
and is hereditarily Lindelöf if and only if `X` is hereditarily Lindelöf.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatW1

section HereditarilyLindelof

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a hereditarily Lindelöf space with a second countable space is hereditarily
Lindelöf. -/
theorem hereditarilyLindelofSpace_prod_of_secondCountable
    [HereditarilyLindelofSpace X] [SecondCountableTopology Y] :
    HereditarilyLindelofSpace (X × Y) := by
  refine ⟨fun s _ ↦ isLindelof_of_countable_subcover fun {ι} U hUo hU ↦ ?_⟩
  obtain ⟨ℬ, hℬc, -, hℬb⟩ := exists_countable_basis Y
  let A : Set Y → ι → Set X := fun B i ↦ ⋃ (V : Set X) (_ : IsOpen V) (_ : V ×ˢ B ⊆ U i), V
  have hAo : ∀ B i, IsOpen (A B i) := fun B i ↦
    isOpen_iUnion fun V ↦ isOpen_iUnion fun hV ↦ isOpen_iUnion fun _ ↦ hV
  have hcov : ∀ B ∈ ℬ, ∃ t : Set ι, t.Countable ∧ ⋃ i, A B i ⊆ ⋃ i ∈ t, A B i := fun B _ ↦
    (HereditarilyLindelofSpace.isHereditarilyLindelof_univ (⋃ i, A B i)
      (subset_univ _)).elim_countable_subcover (A B) (hAo B) subset_rfl
  choose t htc ht using hcov
  refine ⟨⋃ (B : Set Y) (hB : B ∈ ℬ), t B hB,
    hℬc.biUnion fun B hB ↦ htc B hB, fun ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hU hxy)
  obtain ⟨V, W, hVo, hWo, hxV, hyW, hVW⟩ := isOpen_prod_iff.mp (hUo i) x y hi
  obtain ⟨B, hBℬ, hyB, hBW⟩ := hℬb.mem_nhds_iff.mp (hWo.mem_nhds hyW)
  have hxA : x ∈ ⋃ j, A B j := mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨V, mem_iUnion.mpr ⟨hVo,
    mem_iUnion.mpr ⟨(prod_mono Subset.rfl hBW).trans hVW, hxV⟩⟩⟩⟩
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht B hBℬ hxA)
  obtain ⟨V', hV'⟩ := mem_iUnion.mp hxj
  obtain ⟨-, hV'⟩ := mem_iUnion.mp hV'
  obtain ⟨hV'sub, hxV'⟩ := mem_iUnion.mp hV'
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion₂.mpr ⟨B, hBℬ, hj⟩, hV'sub ⟨hxV', hyB⟩⟩

/-- The uniform-height cone is hereditarily Lindelöf if and only if its base is. -/
theorem uniformCone_hereditarilyLindelofSpace_iff :
    HereditarilyLindelofSpace (UniformCone X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro _
    refine ⟨fun s _ ↦ ?_⟩
    rw [UniformCone.isEmbedding_base.isInducing.isLindelof_iff]
    exact HereditarilyLindelofSpace.isHereditarilyLindelof_univ (UniformCone.base '' s)
      (subset_univ _)
  · intro _
    have hprod : HereditarilyLindelofSpace (X × ConeHeight) :=
      hereditarilyLindelofSpace_prod_of_secondCountable
    refine ⟨fun s _ ↦ ?_⟩
    have hof : IsLindelof (UniformCone.of '' (UniformCone.of ⁻¹' s)) :=
      (hprod.isHereditarilyLindelof_univ (UniformCone.of ⁻¹' s) (subset_univ _)).image
        UniformCone.continuous_of
    by_cases ha : UniformCone.apex ∈ s
    · have hseq : s = insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s)) := by
        ext z
        cases z with
        | none =>
          change UniformCone.apex ∈ s ↔
            UniformCone.apex ∈ insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s))
          simp [ha]
        | some p =>
          change UniformCone.of p ∈ s ↔
            UniformCone.of p ∈ insert UniformCone.apex (UniformCone.of '' (UniformCone.of ⁻¹' s))
          simp [UniformCone.of_ne_apex, UniformCone.of_injective.eq_iff]
      rw [hseq]
      exact hof.insert UniformCone.apex
    · have hseq : s = UniformCone.of '' (UniformCone.of ⁻¹' s) := by
        ext z
        cases z with
        | none =>
          change UniformCone.apex ∈ s ↔
            UniformCone.apex ∈ UniformCone.of '' (UniformCone.of ⁻¹' s)
          simp [ha, UniformCone.of_ne_apex]
        | some p =>
          change UniformCone.of p ∈ s ↔
            UniformCone.of p ∈ UniformCone.of '' (UniformCone.of ⁻¹' s)
          simp [UniformCone.of_injective.eq_iff]
      rw [hseq]
      exact hof

end HereditarilyLindelof

section EmbeddedArcs

open UniformCone

variable {X : Type*} [TopologicalSpace X]

private theorem isEmbedding_of_continuous_leftInv {Y : Type*} [TopologicalSpace Y]
    {f : unitInterval → Y} (hf : Continuous f) (g : Y → ℝ) (hg : Continuous g)
    (hfg : ∀ t : unitInterval, g (f t) = t.val) : IsEmbedding f := by
  refine ⟨⟨le_antisymm hf.le_induced ?_⟩,
    fun a b hab ↦ Subtype.ext (by rw [← hfg a, ← hfg b, hab])⟩
  have hcomp : g ∘ f = Subtype.val := funext hfg
  calc TopologicalSpace.induced f (inferInstance : TopologicalSpace Y)
      ≤ TopologicalSpace.induced f
          (TopologicalSpace.induced g (inferInstance : TopologicalSpace ℝ)) :=
        induced_mono hg.le_induced
    _ = TopologicalSpace.induced (g ∘ f) (inferInstance : TopologicalSpace ℝ) := induced_compose ..
    _ = TopologicalSpace.induced Subtype.val (inferInstance : TopologicalSpace ℝ) := by rw [hcomp]
    _ = (inferInstance : TopologicalSpace unitInterval) := rfl

/-- An embedded arc from the apex to any positive-height point. -/
private theorem exists_embedded_arc_apex_of (p : X × ConeHeight) :
    ∃ γ : Path (apex : UniformCone X) (of p), IsEmbedding γ := by
  let h : unitInterval → unitInterval := fun s ↦
    ⟨s.val * p.2.val, mul_nonneg s.property.1 p.2.property.1.le,
      by nlinarith [s.property.1, s.property.2, p.2.property.1, p.2.property.2]⟩
  have hh : Continuous h := (continuous_subtypeVal.mul continuous_const).subtype_mk _
  let γ : Path (apex : UniformCone X) (of p) :=
    { toFun := fun s ↦ radial p.1 (h s)
      continuous_toFun := (continuous_radial p.1).comp hh
      source' := by simp [h, radial]
      target' := by simp [h, radial, p.2.property.1] }
  refine ⟨γ, isEmbedding_of_continuous_leftInv γ.continuous (fun z ↦ height z / p.2.val)
    (continuous_height.div_const _) fun s ↦ ?_⟩
  change height (radial p.1 (h s)) / p.2.val = s.val
  rw [height_radial]
  exact mul_div_cancel_right₀ s.val p.2.property.1.ne'

/-- An embedded arc between two distinct points on the same spine. -/
private theorem exists_embedded_arc_same_spine (x : X) (t₁ t₂ : ConeHeight) (hne : t₁ ≠ t₂) :
    ∃ γ : Path (of (x, t₁)) (of (x, t₂)), IsEmbedding γ := by
  have hne' : t₁.val ≠ t₂.val := fun h ↦ hne (Subtype.ext h)
  let h : unitInterval → unitInterval := fun s ↦
    ⟨(1 - s.val) * t₁.val + s.val * t₂.val,
      add_nonneg (mul_nonneg (sub_nonneg.mpr s.property.2) t₁.property.1.le)
        (mul_nonneg s.property.1 t₂.property.1.le),
      by
        calc (1 - s.val) * t₁.val + s.val * t₂.val
            ≤ (1 - s.val) * 1 + s.val * 1 :=
              add_le_add (mul_le_mul_of_nonneg_left t₁.property.2 (sub_nonneg.mpr s.property.2))
                (mul_le_mul_of_nonneg_left t₂.property.2 s.property.1)
          _ = 1 := by ring⟩
  have hh : Continuous h :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  let γ : Path (of (x, t₁)) (of (x, t₂)) :=
    { toFun := fun s ↦ radial x (h s)
      continuous_toFun := (continuous_radial x).comp hh
      source' := by simp [h, radial, t₁.property.1]
      target' := by simp [h, radial, t₂.property.1] }
  refine ⟨γ, isEmbedding_of_continuous_leftInv γ.continuous
    (fun z ↦ (height z - t₁.val) / (t₂.val - t₁.val))
    ((continuous_height.sub continuous_const).div_const _) fun s ↦ ?_⟩
  change (height (radial x (h s)) - t₁.val) / (t₂.val - t₁.val) = s.val
  rw [height_radial]
  have hsub : t₂.val - t₁.val ≠ 0 := sub_ne_zero.mpr hne'.symm
  dsimp only [h]
  field_simp
  ring

/-- An embedded arc through the apex joining two points on distinct spines in a `T₁` base. -/
private theorem exists_embedded_arc_diff_spine [T1Space X]
    (x₁ x₂ : X) (hx : x₁ ≠ x₂) (t₁ t₂ : ConeHeight) :
    ∃ γ : Path (of (x₁, t₁)) (of (x₂, t₂)), IsEmbedding γ := by
  let h₁ : unitInterval → unitInterval := fun s ↦
    ⟨max 0 ((1 - 2 * s.val) * t₁.val), le_max_left _ _,
      max_le zero_le_one (by
        have hs := s.property.1
        have ht := t₁.property.1.le
        have ht1 := t₁.property.2
        nlinarith)⟩
  let h₂ : unitInterval → unitInterval := fun s ↦
    ⟨max 0 ((2 * s.val - 1) * t₂.val), le_max_left _ _,
      max_le zero_le_one (by
        have hs := s.property.2
        have ht := t₂.property.1.le
        have ht1 := t₂.property.2
        nlinarith)⟩
  have hh₁ : Continuous h₁ :=
    (continuous_const.max
      ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).mul
        continuous_const)).subtype_mk _
  have hh₂ : Continuous h₂ :=
    (continuous_const.max
      (((continuous_const.mul continuous_subtypeVal).sub continuous_const).mul
        continuous_const)).subtype_mk _
  let f : unitInterval → UniformCone X := fun s ↦
    if s.val ≤ 1 / 2 then radial x₁ (h₁ s) else radial x₂ (h₂ s)
  have hf_cont : Continuous f := by
    refine Continuous.if_le ((continuous_radial x₁).comp hh₁) ((continuous_radial x₂).comp hh₂)
      continuous_subtypeVal continuous_const fun s hs ↦ ?_
    have h1 : h₁ s = 0 := Subtype.ext (by simp [h₁, hs])
    have h2 : h₂ s = 0 := Subtype.ext (by simp [h₂, hs])
    rw [h1, h2, radial_zero, radial_zero]
  have hf_lt : ∀ {s : unitInterval} (hs : s.val < 1 / 2),
      f s = of (x₁, ⟨(1 - 2 * s.val) * t₁.val, mul_pos (by linarith) t₁.property.1, by
        have := s.property.1; have := t₁.property.1; have := t₁.property.2; nlinarith⟩) := by
    intro s hs
    have hpos : 0 < (1 - 2 * s.val) * t₁.val := mul_pos (by linarith) t₁.property.1
    simp only [f, hs.le, ↓reduceIte, radial, h₁, max_eq_right hpos.le, hpos, ↓reduceDIte]
  have hf_eq : ∀ {s : unitInterval}, s.val = 1 / 2 → f s = apex := by
    intro s hs
    have h1 : h₁ s = 0 := Subtype.ext (by simp [h₁, hs])
    simp only [f, hs.le, ↓reduceIte, h1, radial_zero]
  have hf_gt : ∀ {s : unitInterval} (hs : 1 / 2 < s.val),
      f s = of (x₂, ⟨(2 * s.val - 1) * t₂.val, mul_pos (by linarith) t₂.property.1, by
        have := s.property.2; have := t₂.property.1; have := t₂.property.2; nlinarith⟩) := by
    intro s hs
    have hpos : 0 < (2 * s.val - 1) * t₂.val := mul_pos (by linarith) t₂.property.1
    simp only [f, not_le.mpr hs, ↓reduceIte, radial, h₂, max_eq_right hpos.le, hpos, ↓reduceDIte]
  have hf_inj : Function.Injective f := by
    intro a b hab
    rcases lt_trichotomy a.val (1 / 2) with ha | ha | ha <;>
    rcases lt_trichotomy b.val (1 / 2) with hb | hb | hb
    · rw [hf_lt ha, hf_lt hb] at hab
      have hval := congrArg (fun p : X × ConeHeight ↦ p.2.val) (of_injective hab)
      dsimp only at hval
      exact Subtype.ext (by
        have h1 : 1 - 2 * a.val = 1 - 2 * b.val := mul_right_cancel₀ t₁.property.1.ne' hval
        linarith)
    · rw [hf_lt ha, hf_eq hb] at hab
      exact False.elim (of_ne_apex _ hab)
    · rw [hf_lt ha, hf_gt hb] at hab
      exact False.elim (hx (congrArg Prod.fst (of_injective hab)))
    · rw [hf_eq ha, hf_lt hb] at hab
      exact False.elim (of_ne_apex _ hab.symm)
    · exact Subtype.ext (ha.trans hb.symm)
    · rw [hf_eq ha, hf_gt hb] at hab
      exact False.elim (of_ne_apex _ hab.symm)
    · rw [hf_gt ha, hf_lt hb] at hab
      exact False.elim (hx (congrArg Prod.fst (of_injective hab)).symm)
    · rw [hf_gt ha, hf_eq hb] at hab
      exact False.elim (of_ne_apex _ hab)
    · rw [hf_gt ha, hf_gt hb] at hab
      have hval := congrArg (fun p : X × ConeHeight ↦ p.2.val) (of_injective hab)
      dsimp only at hval
      exact Subtype.ext (by
        have h1 : 2 * a.val - 1 = 2 * b.val - 1 := mul_right_cancel₀ t₂.property.1.ne' hval
        linarith)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro s
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    rcases lt_trichotomy s.val (1 / 2) with hs | hs | hs
    · let c := (1 - 2 * s.val) * t₁.val
      let W : Set (X × ConeHeight) :=
        {x₂}ᶜ ×ˢ {h : ConeHeight | |h.val - c| < 2 * ε * t₁.val}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.prod
        (isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const)
      refine ⟨of '' W, (isOpen_image_of hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_lt hs]
        exact mem_image_of_mem of ⟨hx, by
          change |c - c| < 2 * ε * t₁.val
          rw [sub_self, abs_zero]
          have := t₁.property.1
          positivity⟩
      · obtain ⟨p, ⟨hpx, hph⟩, hpf⟩ := hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr'] at hpf
          have hpeq := of_injective hpf
          subst hpeq
          change |(1 - 2 * r.val) * t₁.val - (1 - 2 * s.val) * t₁.val| < 2 * ε * t₁.val at hph
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have hrew : (1 - 2 * r.val) * t₁.val - (1 - 2 * s.val) * t₁.val =
              -(2 * t₁.val) * (r.val - s.val) := by ring
          rw [hrew, abs_mul, abs_neg, abs_of_pos (by linarith [t₁.property.1])] at hph
          nlinarith [t₁.property.1]
        · rw [hf_eq hr'] at hpf
          exact False.elim (of_ne_apex p hpf)
        · rw [hf_gt hr'] at hpf
          exact False.elim (hpx (congrArg Prod.fst (of_injective hpf)))
    · let δ := min (2 * ε * t₁.val) (2 * ε * t₂.val)
      have hδ : 0 < δ := lt_min (by have := t₁.property.1; positivity)
        (by have := t₂.property.1; positivity)
      refine ⟨{z : UniformCone X | height z < δ}, ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_eq hs]
        exact strip_mem_nhds hδ
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hs]
        change height (f r) < δ at hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr', height_of] at hr
          have hlt : (1 - 2 * r.val) * t₁.val < 2 * ε * t₁.val := hr.trans_le (min_le_left _ _)
          have h1 : 1 - 2 * r.val < 2 * ε := by nlinarith [t₁.property.1]
          rw [abs_of_neg (by linarith)]
          linarith
        · rw [hr', sub_self, abs_zero]
          exact hε
        · rw [hf_gt hr', height_of] at hr
          have hlt : (2 * r.val - 1) * t₂.val < 2 * ε * t₂.val := hr.trans_le (min_le_right _ _)
          have h1 : 2 * r.val - 1 < 2 * ε := by nlinarith [t₂.property.1]
          rw [abs_of_pos (by linarith)]
          linarith
    · let c := (2 * s.val - 1) * t₂.val
      let W : Set (X × ConeHeight) :=
        {x₁}ᶜ ×ˢ {h : ConeHeight | |h.val - c| < 2 * ε * t₂.val}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.prod
        (isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const)
      refine ⟨of '' W, (isOpen_image_of hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · rw [hf_gt hs]
        exact mem_image_of_mem of ⟨hx.symm, by
          change |c - c| < 2 * ε * t₂.val
          rw [sub_self, abs_zero]
          have := t₂.property.1
          positivity⟩
      · obtain ⟨p, ⟨hpx, hph⟩, hpf⟩ := hr
        rcases lt_trichotomy r.val (1 / 2) with hr' | hr' | hr'
        · rw [hf_lt hr'] at hpf
          exact False.elim (hpx (congrArg Prod.fst (of_injective hpf)))
        · rw [hf_eq hr'] at hpf
          exact False.elim (of_ne_apex p hpf)
        · rw [hf_gt hr'] at hpf
          have hpeq := of_injective hpf
          subst hpeq
          change |(2 * r.val - 1) * t₂.val - (2 * s.val - 1) * t₂.val| < 2 * ε * t₂.val at hph
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have hrew : (2 * r.val - 1) * t₂.val - (2 * s.val - 1) * t₂.val =
              (2 * t₂.val) * (r.val - s.val) := by ring
          rw [hrew, abs_mul, abs_of_pos (by linarith [t₂.property.1])] at hph
          nlinarith [t₂.property.1]
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩⟩
  · change f 0 = of (x₁, t₁)
    rw [hf_lt (show (0 : unitInterval).val < 1 / 2 by norm_num)]
    congr 1
    ext <;> simp
  · change f 1 = of (x₂, t₂)
    rw [hf_gt (show (1 / 2 : ℝ) < (1 : unitInterval).val by norm_num)]
    congr 1
    ext
    · rfl
    · simp; norm_num

private theorem isEmbedding_symm {Y : Type*} [TopologicalSpace Y] {a b : Y}
    {γ : Path a b} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : unitInterval → unitInterval) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let hsymm : Homeomorph unitInterval unitInterval :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : unitInterval → Y) = γ ∘ hsymm := funext fun t ↦ Path.symm_apply γ t
  rw [heq]
  exact hγ.comp hsymm.isEmbedding

/-- The uniform-height cone is connected by embedded arcs if and only if its base is `T₁`. -/
theorem uniformCone_embeddedArcs_connected_iff :
    ArcConnectedSpace (UniformCone X) ↔ T1Space X := by
  constructor
  · intro h
    have : T1Space (UniformCone X) := EmbeddedArcs.t1
    exact isEmbedding_base.t1Space
  · intro _
    refine ⟨fun u w huw ↦ ?_⟩
    cases u with
    | none =>
      cases w with
      | none => exact False.elim (huw rfl)
      | some q => exact exists_embedded_arc_apex_of q
    | some p =>
      cases w with
      | none =>
        obtain ⟨γ, hγ⟩ := exists_embedded_arc_apex_of p
        exact ⟨γ.symm, isEmbedding_symm hγ⟩
      | some q =>
        by_cases hx : p.1 = q.1
        · rcases p with ⟨x₁, t₁⟩
          rcases q with ⟨x₂, t₂⟩
          dsimp only at hx
          subst hx
          have ht : t₁ ≠ t₂ := fun h ↦ huw (by rw [h])
          exact exists_embedded_arc_same_spine x₁ t₁ t₂ ht
        · exact exists_embedded_arc_diff_spine p.1 q.1 hx p.2 q.2

end EmbeddedArcs

end TopologyByExample.SatW1

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.UniformConeLocalProperties
section _Consolidated_010

/-!
# Local properties of the uniform-height cone

Countable bases and local connectedness pass to the uniform-height cone.
The open positive part and the closed height-one copy reflect local path
connectedness and complete metrizability to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The uniform-height cone over a second-countable space is second countable. -/
theorem secondCountableTopology [SecondCountableTopology X] :
    SecondCountableTopology (UniformCone X) := by
  let B := countableBasis (X × ConeHeight)
  let C : Set (Set (UniformCone X)) :=
    (fun U ↦ of '' U) '' B ∪ range (fun q : ℚ ↦ {z | height z < (q : ℝ)})
  have hC : C.Countable :=
    ((countable_countableBasis _).image _).union (countable_range _)
  apply IsTopologicalBasis.secondCountableTopology (b := C) _ hC
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hU
    rcases hU with ⟨V, hV, rfl⟩ | ⟨q, rfl⟩
    · exact isOpen_image_of ((isBasis_countableBasis _).isOpen hV)
    · exact isOpen_lt continuous_height continuous_const
  · intro z U hz hU
    cases z with
    | none =>
      obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset (hU.mem_nhds hz)
      obtain ⟨q, hq0, hqε⟩ := exists_rat_btwn hε
      refine ⟨{z | height z < (q : ℝ)}, Or.inr ⟨q, rfl⟩, hq0, ?_⟩
      exact fun z hz ↦ hstrip (hz.trans hqε)
    | some p =>
      obtain ⟨V, hV, hp, hVU⟩ := (isBasis_countableBasis (X × ConeHeight)).isOpen_iff.mp
        (isOpen_iff U |>.mp hU |>.1) p hz
      exact ⟨of '' V, Or.inl ⟨V, hV, rfl⟩, ⟨p, hp, rfl⟩,
        image_subset_iff.mpr hVU⟩

/-- A regular Hausdorff second-countable space has a metrizable uniform-height cone. -/
theorem metrizableSpace [T2Space X] [RegularSpace X] [SecondCountableTopology X] :
    MetrizableSpace (UniformCone X) := by
  let := secondCountableTopology (X := X)
  infer_instance

/-- Every positive-height strip is connected through the apex. -/
theorem isPreconnected_strip {ε : ℝ} (hε : 0 < ε) :
    IsPreconnected {z : UniformCone X | height z < ε} := by
  apply isPreconnected_of_forall apex
  intro z hz
  cases z with
  | none =>
    exact ⟨{apex}, singleton_subset_iff.mpr hε, mem_singleton _, mem_singleton _,
      isPreconnected_singleton⟩
  | some p =>
    let t : unitInterval := ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩
    have ht : radial p.1 t = of p := by
      simp only [radial, t, dite_eq_left p.2.property.1]
    refine ⟨radial p.1 '' Icc (0 : unitInterval) t, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      change height (radial p.1 s) < ε
      rw [height_radial]
      exact (show (s : ℝ) ≤ p.2.val from hs.2).trans_lt hz
    · exact ⟨0, ⟨le_rfl, unitInterval.nonneg t⟩, radial_zero _⟩
    · exact ⟨t, ⟨unitInterval.nonneg t, le_rfl⟩, ht⟩
    · exact isPreconnected_Icc.image _ (continuous_radial _).continuousOn

/-- Local connectedness passes to the uniform-height cone. -/
theorem locallyConnectedSpace [LocallyConnectedSpace X] :
    LocallyConnectedSpace (UniformCone X) := by
  let : LocallyPathConnectedSpace ConeHeight :=
    (convex_Ioc (0 : ℝ) 1).locallyPathConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z U hU
  cases z with
  | none =>
    obtain ⟨ε, hε, hs⟩ := exists_strip_subset hU
    exact ⟨{z | height z < ε}, strip_mem_nhds hε, isPreconnected_strip hε, hs⟩
  | some p =>
    have hp : of ⁻¹' U ∈ 𝓝 p := (continuous_of.tendsto p).eventually hU
    obtain ⟨V, hV, hc, hs⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp
        (inferInstance : LocallyConnectedSpace (X × ConeHeight)) p _ hp
    refine ⟨of '' V, ?_, hc.image _ continuous_of.continuousOn, image_subset_iff.mpr hs⟩
    change of '' V ∈ 𝓝 (of p)
    rw [← isOpenEmbedding_of.map_nhds_eq p]
    exact Filter.image_mem_map hV

/-- Local path connectedness of the cone forces local path connectedness of its base. -/
theorem locallyPathConnectedSpace_of [LocallyPathConnectedSpace (UniformCone X)] :
    LocallyPathConnectedSpace X := by
  let : LocallyPathConnectedSpace (X × ConeHeight) :=
    isOpenEmbedding_of.locallyPathConnectedSpace
  let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  exact ((isOpenMap_fst (X := X) (Y := ConeHeight)).isQuotientMap
    continuous_fst Prod.fst_surjective).locallyPathConnectedSpace

/-- Complete metrizability of the cone passes to its closed height-one copy. -/
theorem isCompletelyMetrizableSpace_of [IsCompletelyMetrizableSpace (UniformCone X)] :
    IsCompletelyMetrizableSpace X :=
  isClosedEmbedding_base.IsCompletelyMetrizableSpace

end TopologyByExample.UniformCone

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.UniqueArcs
section _Consolidated_011

/-!
# Uniqueness of arcs in a space without simple closed curves

An excursion of one injective path outside another has boundary endpoints on
the second path. The two corresponding subarcs meet only at their endpoints
and therefore form a simple closed curve. Excluding such curves makes the
range of an arc uniquely determined by its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-- Reparametrize the part of a path between any two parameter values. -/
def arcSubpath {X : Type*} [TopologicalSpace X] {a b : X}
    (p : Path a b) (s t : I) : Path (p s) (p t) where
  toFun u := p.extend (Path.segment (s : ℝ) (t : ℝ) u)
  continuous_toFun := p.continuous_extend.comp (Path.segment (s : ℝ) (t : ℝ)).continuous
  source' := by simp
  target' := by simp

/-- A real line segment between interval points stays in the unit interval. -/
theorem arcSubpath_parameter_mem (s t u : I) : Path.segment (s : ℝ) (t : ℝ) u ∈ I := by
  apply (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).segment_subset s.property t.property
  rw [← Path.range_segment]
  exact mem_range_self u

/-- Subpaths use points only from the original path. -/
theorem range_arcSubpath_subset {X : Type*} [TopologicalSpace X] {a b : X}
    (p : Path a b) (s t : I) : range (arcSubpath p s t) ⊆ range p := by
  rintro z ⟨u, rfl⟩
  exact ⟨⟨_, arcSubpath_parameter_mem s t u⟩, (p.extend_apply _).symm⟩

/-- An injective path has injective nondegenerate subpaths. -/
theorem injective_arcSubpath {X : Type*} [TopologicalSpace X] {a b : X}
    (p : Path a b) (hp : Function.Injective p) (s t : I) (hst : s ≠ t) :
    Function.Injective (arcSubpath p s t) := by
  intro u v he
  change p.extend _ = p.extend _ at he
  rw [p.extend_apply (arcSubpath_parameter_mem s t u),
    p.extend_apply (arcSubpath_parameter_mem s t v)] at he
  exact Path.segment_injective_of_ne (Subtype.coe_injective.ne hst)
    (congrArg Subtype.val (hp he))

/-- An excursion of one arc outside another produces an embedded circle. -/
theorem exists_circle_injection_of_arc_not_subset {X : Type*} [TopologicalSpace X] [T2Space X]
    {a b : X} (p q : Path a b) (hp : Function.Injective p) (hq : Function.Injective q)
    (hnot : ¬ range p ⊆ range q) : ∃ f : C(Circle, X), Function.Injective f := by
  classical
  obtain ⟨z, ⟨t, rfl⟩, ht⟩ := not_subset.mp hnot
  let C : Peano.IntervalClosedSet :=
    { carrier := I ∩ p.extend ⁻¹' range q
      isClosed := isClosed_Icc.inter ((isCompact_range q.continuous).isClosed.preimage
        p.continuous_extend)
      subset_unitInterval := inter_subset_left
      zero_mem := ⟨by norm_num, by simp⟩
      one_mem := ⟨by norm_num, by simp⟩ }
  have htC : (t : ℝ) ∉ C.carrier := by
    intro h
    exact ht (by simpa using h.2)
  let l : I := ⟨C.left t, C.subset_unitInterval (C.left t).property⟩
  let r : I := ⟨C.right t, C.subset_unitInterval (C.right t).property⟩
  have hlr : (l : ℝ) < r := (C.left_lt htC).trans (C.lt_right htC)
  have hlr' : l ≠ r := fun he ↦ (ne_of_lt hlr) (congrArg Subtype.val he)
  have hlmem : p l ∈ range q := by
    have hm : p.extend (l : ℝ) ∈ range q := (C.left t).property.2
    simpa only [Path.extend_extends'] using hm
  have hrmem : p r ∈ range q := by
    have hm : p.extend (r : ℝ) ∈ range q := (C.right t).property.2
    simpa only [Path.extend_extends'] using hm
  obtain ⟨u, hu⟩ := hlmem
  obtain ⟨v, hv⟩ := hrmem
  have huv : u ≠ v := by
    intro he
    exact hlr' (hp (hu.symm.trans ((congrArg q he).trans hv)))
  let p' := arcSubpath p l r
  let q' : Path (p l) (p r) := (arcSubpath q u v).cast hu.symm hv.symm
  apply exists_circle_injection_of_two_arcs p' q'
    (injective_arcSubpath p hp l r hlr') (injective_arcSubpath q hq u v huv)
  rintro w ⟨⟨s, rfl⟩, hq'⟩
  have hwq : p' s ∈ range q := (range_arcSubpath_subset q u v) hq'
  let d : ℝ := Path.segment (l : ℝ) (r : ℝ) s
  have hdI : d ∈ I := arcSubpath_parameter_mem l r s
  have hd : d ∈ Icc (l : ℝ) r := by
    rw [← segment_eq_Icc hlr.le, ← Path.range_segment]
    exact mem_range_self s
  have hdC : d ∈ C.carrier := ⟨hdI, hwq⟩
  have he : d = l ∨ d = r := by
    by_contra h
    push Not at h
    exact C.not_mem_between t ⟨lt_of_le_of_ne hd.1 h.1.symm,
      lt_of_le_of_ne hd.2 h.2⟩ hdC
  change p.extend d ∈ {p l, p r}
  rcases he with he | he <;> simp [he]

/-- In a space without simple closed curves, two arcs with the same endpoints
have the same range. -/
theorem NoSimpleClosedCurve.range_eq {X : Type*} [TopologicalSpace X] [T2Space X]
    (hX : NoSimpleClosedCurve X) {a b : X} (p q : Path a b)
    (hp : Function.Injective p) (hq : Function.Injective q) : range p = range q := by
  apply Subset.antisymm
  · by_contra h
    obtain ⟨f, hf⟩ := exists_circle_injection_of_arc_not_subset p q hp hq h
    exact hX f hf
  · by_contra h
    obtain ⟨f, hf⟩ := exists_circle_injection_of_arc_not_subset q p hq hp h
    exact hX f hf

end TopologyByExample

end
end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.UniqueSequentialPaths
section _Consolidated_012

/-!
# Extracting arcs using uniqueness of sequential limits

Quotient the unit interval by equality of path values. Sequential compactness shows
that the quotient map is closed, so the quotient is Hausdorff. An arc there maps to
an injective path in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster. The section on KC spaces, where injective paths are arcs, was added by Claude Opus
5.5 (Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [UniqueSequentialLimitsSpace X]

/-- For a continuous map from a compact first-countable Hausdorff space to a space with
unique sequential limits, the quotient by equality of values is Hausdorff. -/
theorem t2Space_quotient_ker_of_uniqueSequentialLimitsSpace
    [CompactSpace Y] [FirstCountableTopology Y] [T2Space Y] {f : Y → X} (hf : Continuous f) :
    T2Space (Quotient (Setoid.ker f)) := by
  let q := Quotient.mk (Setoid.ker f)
  have hq : IsClosedMap q := by
    intro C hC
    apply isQuotientMap_quotient_mk'.isClosed_preimage.mp
    apply IsSeqClosed.isClosed
    intro u t hu ht
    change ∀ n, ∃ c ∈ C, q c = q (u n) at hu
    choose c hc he using hu
    obtain ⟨a, ha, φ, hφ, hlim⟩ := hC.isCompact.tendsto_subseq hc
    have h₁ := (hf.tendsto a).comp hlim
    have h₂ := (hf.tendsto t).comp (ht.comp hφ.tendsto_atTop)
    have he' : f ∘ c ∘ φ = f ∘ u ∘ φ := funext fun n ↦ Quotient.exact (he (φ n))
    rw [he'] at h₁
    exact ⟨a, ha, Quotient.sound (UniqueSequentialLimitsSpace.eq_of_tendsto h₁ h₂)⟩
  have hs : Function.Surjective q := Quotient.mk_surjective
  have : NormalSpace (Quotient (Setoid.ker f)) :=
    normalSpace_of_closed_continuous_surjective continuous_quotient_mk' hq hs
  have : T1Space (Quotient (Setoid.ker f)) := by
    refine ⟨fun a ↦ ?_⟩
    obtain ⟨y, rfl⟩ := hs a
    simpa only [image_singleton] using hq {y} isClosed_singleton
  infer_instance

/-- In a space with unique sequential limits, each path between distinct points contains
an injective path between the same points. -/
theorem path_contains_injective_of_uniqueSequentialLimitsSpace {x y : X} (p : Path x y)
    (hxy : x ≠ y) : ∃ r : Path x y, Function.Injective r ∧ range r ⊆ range p := by
  let Q := Quotient (Setoid.ker p)
  let q : I → Q := Quotient.mk (Setoid.ker p)
  let g : Q → X := Quotient.lift p fun _ _ h ↦ h
  have hg : Continuous g := Continuous.quotient_lift p.continuous _
  have hi : Function.Injective g := by
    intro a b
    exact Quotient.inductionOn₂ a b fun _ _ he ↦ Quotient.sound he
  have : T2Space Q := t2Space_quotient_ker_of_uniqueSequentialLimitsSpace p.continuous
  let v : Path (q 0) (q 1) := ⟨⟨q, continuous_quotient_mk'⟩, rfl, rfl⟩
  have hne : q 0 ≠ q 1 :=
    fun he ↦ hxy (p.source.symm.trans ((congrArg g he).trans p.target))
  obtain ⟨r, hr, hrange⟩ := PathLoopErasure.path_contains_injective v hne
  refine ⟨(r.map hg).cast p.source.symm p.target.symm, hi.comp hr, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨s, hs⟩ := hrange (mem_range_self t)
  exact ⟨s, congrArg g hs⟩

/-- A path-preconnected space with unique sequential limits is arc connected. -/
theorem injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace [PathPreconnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  obtain ⟨r, hr, _⟩ := path_contains_injective_of_uniqueSequentialLimitsSpace p hxy
  exact ⟨r, hr⟩

/-- A locally path-connected space with unique sequential limits is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace
    [LocallyPathConnectedSpace X] :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  let V := pathComponentIn U x
  have : PathConnectedSpace V :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hx)
  have : UniqueSequentialLimitsSpace V := by
    refine ⟨fun {u a b} ha hb ↦ Subtype.ext ?_⟩
    exact UniqueSequentialLimitsSpace.eq_of_tendsto
      ((continuous_subtypeVal.tendsto a).comp ha) ((continuous_subtypeVal.tendsto b).comp hb)
  exact ⟨V, hU.pathComponentIn x, mem_pathComponentIn_self hx,
    pathComponentIn_subset, injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace⟩

open Cardinal in
/-- Below the continuum, uniqueness of sequential limits forces total path disconnectedness. -/
theorem totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum
    (h : #X < 𝔠) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hxy
  obtain ⟨r, hr, _⟩ := path_contains_injective_of_uniqueSequentialLimitsSpace p hxy
  apply h.not_ge
  simpa only [mk_unitInterval, lift_continuum, lift_uzero] using
    lift_mk_le_lift_mk_of_injective hr

/-! ### KC spaces -/

omit [UniqueSequentialLimitsSpace X] in
/-- In a KC space, an injective path is a closed map, hence an arc. -/
theorem ArcConnectedSpace.of_kcSpace [KCSpace X] (h : InjectivelyPathConnectedSpace X) :
    ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_injective_path x y hxy
  refine ⟨p, (IsClosedEmbedding.of_continuous_injective_isClosedMap p.continuous hp
    fun C hC ↦ ?_).isEmbedding⟩
  exact KCSpace.isClosed_of_isCompact _ (hC.isCompact.image p.continuous)

omit [UniqueSequentialLimitsSpace X] in
/-- Subspaces of KC spaces are KC. -/
theorem kcSpace_subtype [KCSpace X] (V : Set X) : KCSpace V := by
  refine ⟨fun s hs ↦ ?_⟩
  have h := KCSpace.isClosed_of_isCompact _ (hs.image continuous_subtypeVal)
  have h2 : IsClosed ((Subtype.val : V → X) ⁻¹' (Subtype.val '' s)) :=
    h.preimage continuous_subtypeVal
  rwa [Subtype.val_injective.preimage_image] at h2

omit [UniqueSequentialLimitsSpace X] in
/-- In a KC space, local injective path connectedness is local arc connectedness. -/
theorem LocallyArcConnectedSpace.of_kcSpace [KCSpace X]
    (h : LocallyInjectivelyPathConnectedSpace X) : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ := h.exists_open x U hU hx
  have := kcSpace_subtype V
  exact ⟨V, hv, hxv, hs, .of_kcSpace hc⟩

end TopologyByExample

end

end _Consolidated_012
