/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.MetricSpace.Closeds
public import TopologyByExample.Theorems.TinyBundle008
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0932`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0932/Levels.lean
section _Consolidated_001

/-!
# Continuous decompositions into subcontinua of fixed Whitney value

For a continuum with nested intersecting subcontinua, every point belongs to a unique
subcontinuum of each intermediate Whitney value. Boundary bumping supplies a continuum
strictly between any two nested ones. Compactness then gives the desired intermediate
value, and a closed graph yields continuous dependence on the point.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X]

/-- The connected members of the Vietoris hyperspace form a closed set. -/
theorem isClosed_connected_compacts :
    IsClosed {K : NonemptyCompacts X | IsConnected (K : Set X)} := by
  classical
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  intro K hK
  have hdis : ¬IsPreconnected (K : Set X) := fun h ↦ hK ⟨K.nonempty, h⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed K.isCompact.isClosed] at hdis
  push Not at hdis
  obtain ⟨A, B, hA, hB, hcover, hAB, hKA, hKB⟩ := hdis
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
  let S := {L : NonemptyCompacts X | (L : Set X) ⊆ U ∪ V} ∩
    {L : NonemptyCompacts X | ((L : Set X) ∩ U).Nonempty} ∩
    {L : NonemptyCompacts X | ((L : Set X) ∩ V).Nonempty}
  refine ⟨S, ?_, ?_, ?_⟩
  · rintro L ⟨⟨hc, hu⟩, hv⟩ hLc
    obtain ⟨z, _, hzU, hzV⟩ := hLc.isPreconnected U V hU hV hc hu hv
    exact hUV.notMem_of_mem_left hzU hzV
  · exact ((NonemptyCompacts.isOpen_subsets_of_isOpen (hU.union hV)).inter
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU)).inter
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hV)
  · obtain ⟨a, ha, haB⟩ := not_subset.mp hKB
    obtain ⟨b, hb, hbA⟩ := not_subset.mp hKA
    exact ⟨⟨hcover.trans (union_subset_union hAU hBV),
      a, ha, hAU ((hcover ha).resolve_right haB)⟩,
      b, hb, hBV ((hcover hb).resolve_left hbA)⟩

/-- There is a subcontinuum strictly between any properly nested pair of subcontinua. -/
theorem exists_intermediate_continuum {A B : NonemptyCompacts X}
    (hA : IsConnected (A : Set X)) (hB : IsConnected (B : Set X)) (hAB : A < B) :
    ∃ C : NonemptyCompacts X, IsConnected (C : Set X) ∧ A < C ∧ C < B := by
  obtain ⟨b, hbB, hbA⟩ := exists_of_ssubset (show (A : Set X) ⊂ B from hAB)
  obtain ⟨U, V, hU, hV, hAU, hbV', hUV⟩ := normal_separation A.isCompact.isClosed
    (isClosed_singleton (x := b)) (disjoint_singleton_right.mpr hbA)
  have hbV : b ∈ V := hbV' (mem_singleton b)
  obtain ⟨x, hx⟩ := A.nonempty
  let F := (B : Set X) \ V
  have hAF : (A : Set X) ⊆ F := fun a ha ↦ ⟨hAB.le ha, hUV.notMem_of_mem_left (hAU ha)⟩
  have hxF := hAF hx
  let C := connectedComponentIn F x
  have hAC : (A : Set X) ⊆ C := hA.2.subset_connectedComponentIn hx hAF
  have hCF : C ⊆ F := connectedComponentIn_subset F x
  have hCc : IsCompact C := by
    let : CompactSpace F := isCompact_iff_compactSpace.mp (B.isCompact.diff hV)
    rw [show C = Subtype.val '' connectedComponent (⟨x, hxF⟩ : F) from
      connectedComponentIn_eq_image hxF]
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  obtain ⟨z, hzC, hzV⟩ := connectedComponentIn_diff_inter_closure_nonempty hB.2 B.isCompact
    hV ⟨b, hbB, hbV⟩ hxF
  let K : NonemptyCompacts X := ⟨⟨C, hCc⟩, x, hAC hx⟩
  refine ⟨K, isConnected_connectedComponentIn_iff.mpr hxF, lt_of_le_not_ge hAC ?_,
    lt_of_le_not_ge (fun a ha ↦ (hCF ha).1) ?_⟩
  · intro hCA
    exact (hUV.closure_right hU).notMem_of_mem_left (hAU (hCA hzC)) hzV
  · intro hBC
    exact (hCF (hBC hbB)).2 hbV

/-- Two intersecting subcontinua at the same strictly increasing Whitney value coincide. -/
theorem level_unique (hnest : HasNestedSubcontinua X) {w : NonemptyCompacts X → ℝ}
    (hm : StrictMono w) {A B : NonemptyCompacts X}
    (hA : IsConnected (A : Set X)) (hB : IsConnected (B : Set X))
    (hi : ((A : Set X) ∩ B).Nonempty) (heq : w A = w B) : A = B := by
  have hcomp : A ≤ B ∨ B ≤ A := hnest A B A.isCompact hA.2 B.isCompact hB.2 hi
  rcases hcomp with hab | hba
  · exact hab.eq_of_not_lt (fun h ↦ (hm h).ne heq)
  · exact (hba.eq_of_not_lt (fun h ↦ (hm h).ne heq.symm)).symm

variable [CompactSpace X] [ConnectedSpace X]

private theorem exists_level_through (hnest : HasNestedSubcontinua X)
    (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (hm : StrictMono w)
    (hzero : ∀ x : X, w {x} = 0) {t : ℝ} (ht : 0 < t) (hmax : t < w ⊤) (x : X) :
    ∃ K : NonemptyCompacts X, x ∈ K ∧ IsConnected (K : Set X) ∧ w K = t := by
  let P := {K : NonemptyCompacts X | x ∈ K} ∩ {K | IsConnected (K : Set X)}
  have hP : IsClosed P :=
    (NonemptyCompacts.isClosed_setOfPred_mem.preimage
      (continuous_const.prodMk continuous_id)).inter isClosed_connected_compacts
  obtain ⟨A, ⟨⟨hxA, hA⟩, hAt⟩, hAmax⟩ :=
    (hP.inter (isClosed_le hw continuous_const)).isCompact.exists_isMaxOn
      (show (P ∩ {K | w K ≤ t}).Nonempty from
        ⟨{x}, ⟨by simp, isConnected_singleton⟩, (hzero x).trans_le ht.le⟩) hw.continuousOn
  obtain ⟨B, ⟨⟨hxB, hB⟩, htB⟩, hBmin⟩ :=
    (hP.inter (isClosed_le continuous_const hw)).isCompact.exists_isMinOn
      (show (P ∩ {K | t ≤ w K}).Nonempty from
        ⟨⊤, ⟨mem_univ x, isConnected_univ⟩, hmax.le⟩) hw.continuousOn
  obtain hAt | hAt := (show w A ≤ t from hAt).lt_or_eq
  swap
  · exact ⟨A, hxA, hA, hAt⟩
  obtain htB | htB := (show t ≤ w B from htB).lt_or_eq
  swap
  · exact ⟨B, hxB, hB, htB.symm⟩
  have hwAB := hAt.trans htB
  have hcomp : A ≤ B ∨ B ≤ A :=
    hnest A B A.isCompact hA.2 B.isCompact hB.2 ⟨x, hxA, hxB⟩
  have hAB : A < B :=
    lt_of_le_not_ge (hcomp.resolve_right (fun h ↦ hwAB.not_ge (hm.monotone h)))
      (fun h ↦ hwAB.not_ge (hm.monotone h))
  obtain ⟨C, hC, hAC, hCB⟩ := exists_intermediate_continuum hA hB hAB
  have hCP : C ∈ P := ⟨hAC.le hxA, hC⟩
  rcases le_total (w C) t with hle | hge
  · exact (not_le_of_gt (hm hAC) (isMaxOn_iff.mp hAmax C ⟨hCP, hle⟩)).elim
  · exact (not_le_of_gt (hm hCB) (isMinOn_iff.mp hBmin C ⟨hCP, hge⟩)).elim

/-- The unique subcontinuum of an intermediate Whitney value through a point varies
continuously with that point in a continuum with nested intersecting subcontinua. -/
theorem exists_continuous_level (hnest : HasNestedSubcontinua X)
    (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (hm : StrictMono w)
    (hzero : ∀ x : X, w {x} = 0) {t : ℝ} (ht : 0 < t) (hmax : t < w ⊤) :
    ∃ q : X → NonemptyCompacts X, Continuous q ∧
      ∀ x, x ∈ q x ∧ IsConnected ((q x : NonemptyCompacts X) : Set X) ∧ w (q x) = t := by
  choose q hmem hconn hval using exists_level_through hnest w hw hm hzero ht hmax
  refine ⟨q, continuous_of_isClosed_graph ?_, fun x ↦ ⟨hmem x, hconn x, hval x⟩⟩
  have heq : Function.graph q =
      {p : X × NonemptyCompacts X | p.1 ∈ p.2} ∩
        Prod.snd ⁻¹' {K | IsConnected (K : Set X)} ∩ {p | w p.2 = t} := by
    ext ⟨x, K⟩
    constructor
    · rintro (rfl : q x = K)
      exact ⟨⟨hmem x, hconn x⟩, hval x⟩
    · rintro ⟨⟨hxK, hK⟩, hwK⟩
      exact level_unique hnest hm (hconn x) hK ⟨x, hmem x, hxK⟩ ((hval x).trans hwK.symm)
  rw [heq]
  exact (NonemptyCompacts.isClosed_setOfPred_mem.inter
    (isClosed_connected_compacts.preimage continuous_snd)).inter
    (isClosed_eq (hw.comp continuous_snd) continuous_const)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_001

-- Source: TbeOp0932/MetricCone.lean
section _Consolidated_002

/-!
# Continuous metrics above a background metric

A closed subset of the space of continuous functions on the square parametrizes compatible
metrics. Their diameters vary continuously with both the metric and the compact set.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

/-- Continuous metrics on the square that dominate the original distance. -/
abbrev MetricKernel (X : Type) [MetricSpace X] :=
  {d : C(X × X, ℝ) // (∀ x, d (x, x) = 0) ∧ (∀ x y, d (x, y) = d (y, x)) ∧
    (∀ x y z, d (x, z) ≤ d (x, y) + d (y, z)) ∧ (∀ x y, dist x y ≤ d (x, y))}

variable {X : Type} [MetricSpace X]

/-- The original distance is a member of the metric cone. -/
instance : Nonempty (MetricKernel X) :=
  ⟨⟨⟨fun p ↦ dist p.1 p.2, continuous_fst.dist continuous_snd⟩,
    dist_self, dist_comm, dist_triangle, fun _ _ ↦ le_rfl⟩⟩

variable [CompactSpace X]

/-- Uniform limits within the cone satisfy the metric constraints. -/
instance : CompleteSpace (MetricKernel X) := by
  let S := {d : C(X × X, ℝ) | (∀ x, d (x, x) = 0) ∧ (∀ x y, d (x, y) = d (y, x)) ∧
    (∀ x y z, d (x, z) ≤ d (x, y) + d (y, z)) ∧ (∀ x y, dist x y ≤ d (x, y))}
  suffices hs : IsClosed S from hs.completeSpace_coe
  change IsClosed {d : C(X × X, ℝ) | _ ∧ _ ∧ _ ∧ _}
  simp only [ofPred_and, ofPred_forall]
  apply IsClosed.inter _ (IsClosed.inter _ (IsClosed.inter _ _))
  · exact isClosed_iInter fun x ↦ isClosed_eq (continuous_eval_const (x, x)) continuous_const
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
      isClosed_eq (continuous_eval_const (x, y)) (continuous_eval_const (y, x))
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ isClosed_iInter fun z ↦
      isClosed_le (continuous_eval_const (x, z))
        ((continuous_eval_const (x, y)).add (continuous_eval_const (y, z)))
  · exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
      isClosed_le continuous_const (continuous_eval_const (x, y))

/-- The kernel is the distance on the graph of its distance functions in the sup norm. -/
theorem kernel_realization (d : MetricKernel X) :
    ∃ (Y : Type) (_ : MetricSpace Y) (e : X ≃ₜ Y), ∀ x y, dist (e x) (e y) = d.val (x, y) := by
  let g (x : X) := (x, d.val.curry x)
  let e : X ≃ₜ range g := (isEmbedding_graph d.val.curry.continuous).toHomeomorph
  refine ⟨range g, inferInstance, e, fun x y ↦ ?_⟩
  change max (dist x y) (dist (d.val.curry x) (d.val.curry y)) = d.val (x, y)
  have h₀ : 0 ≤ d.val (x, y) := dist_nonneg.trans (d.property.2.2.2 x y)
  refine le_antisymm (max_le (d.property.2.2.2 x y) ?_) ?_
  · apply (ContinuousMap.dist_le h₀).2
    intro z
    change |d.val (x, z) - d.val (y, z)| ≤ d.val (x, y)
    have h := d.property.2.2.1 y x z
    rw [d.property.2.1 y x] at h
    exact abs_sub_le_iff.mpr ⟨by linarith [d.property.2.2.1 x y z], by linarith⟩
  · apply le_trans _ (le_max_right _ _)
    have h := ContinuousMap.dist_apply_le_dist (f := d.val.curry x) (g := d.val.curry y) y
    simpa only [ContinuousMap.curry_apply, Real.dist_eq, d.property.1 y, sub_zero,
      abs_of_nonneg h₀] using h

private noncomputable def maxVal (K : NonemptyCompacts ℝ) : ℝ := sSup (K : Set ℝ)

private theorem greatest_maxVal (K : NonemptyCompacts ℝ) : IsGreatest (K : Set ℝ) (maxVal K) :=
  ⟨K.isCompact.sSup_mem K.nonempty, fun _ hx ↦ le_csSup K.isCompact.bddAbove hx⟩

private theorem continuous_maxVal : Continuous maxVal := by
  rw [OrderTopology.continuous_iff]
  intro a
  constructor
  · convert NonemptyCompacts.isOpen_inter_nonempty_of_isOpen (isOpen_Ioi (a := a)) using 1
    ext K
    change a < maxVal K ↔ ∃ x, x ∈ K ∧ a < x
    exact ⟨fun h ↦ ⟨_, (greatest_maxVal K).1, h⟩, fun ⟨_, hx, h⟩ ↦
      h.trans_le ((greatest_maxVal K).2 hx)⟩
  · convert NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_Iio (a := a)) using 1
    ext K
    change maxVal K < a ↔ ∀ ⦃x⦄, x ∈ K → x < a
    exact ⟨fun h _ hx ↦ ((greatest_maxVal K).2 hx).trans_lt h, fun h ↦ h (greatest_maxVal K).1⟩

/-- The largest value of a metric kernel on a nonempty compact square. -/
noncomputable def kernelDiam (d : MetricKernel X) (K : NonemptyCompacts X) : ℝ :=
  sSup (((K ×ˢ K).map d.val d.val.continuous : NonemptyCompacts ℝ) : Set ℝ)

omit [CompactSpace X] in
/-- A compact set contains a pair at maximum kernel distance. -/
theorem kernelDiam_attained (d : MetricKernel X) (K : NonemptyCompacts X) :
    ∃ x ∈ K, ∃ y ∈ K, d.val (x, y) = kernelDiam d K := by
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, he⟩ := (greatest_maxVal ((K ×ˢ K).map d.val d.val.continuous)).1
  exact ⟨x, hx, y, hy, he⟩

omit [CompactSpace X] in
/-- Every distance between two points of a compactum is at most its kernel diameter. -/
theorem le_kernelDiam (d : MetricKernel X) (K : NonemptyCompacts X) {x y : X}
    (hx : x ∈ K) (hy : y ∈ K) : d.val (x, y) ≤ kernelDiam d K :=
  (greatest_maxVal ((K ×ˢ K).map d.val d.val.continuous)).2 ⟨(x, y), ⟨hx, hy⟩, rfl⟩

/-- Diameter is jointly continuous in the uniform metric on kernels and the Vietoris topology. -/
theorem continuous_kernelDiam :
    Continuous (fun p : MetricKernel X × NonemptyCompacts X ↦ kernelDiam p.1 p.2) := by
  apply continuous_maxVal.comp
  apply Continuous.nonemptyCompacts_map' (NonemptyCompacts.continuous_prod.comp
    (continuous_snd.prodMk continuous_snd))
  exact continuous_eval.comp ((continuous_subtypeVal.comp (continuous_fst.comp continuous_fst))
    |>.prodMk continuous_snd)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_002

-- Source: TbeOp0932/WhitneySize.lean
section _Consolidated_003

/-!
# A Whitney size on the hyperspace of a compact metric space

We sum the oscillations of distances from the points of a fixed dense sequence.
A point outside a compact set has a neighborhood in which these distances separate the set
from every compact superset containing the point.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X]

private theorem dist_le_radius (z : X) (K : NonemptyCompacts X) {x : X} (hx : x ∈ K) :
    dist x z ≤ dist K {z} := by
  change dist x z ≤ hausdorffDist (K : Set X) {z}
  rw [← infDist_singleton]
  exact infDist_le_hausdorffDist_of_mem hx (edist_ne_top K ({z} : NonemptyCompacts X))

private theorem radius_le (z : X) (K : NonemptyCompacts X) {r : ℝ}
    (hr : 0 ≤ r) (h : ∀ x ∈ K, dist x z ≤ r) : dist K {z} ≤ r := by
  change hausdorffDist (K : Set X) {z} ≤ r
  apply hausdorffDist_le_of_mem_dist hr
  · exact fun x hx ↦ ⟨z, rfl, h x hx⟩
  · rintro y (rfl : y = z)
    obtain ⟨x, hx⟩ := K.nonempty
    exact ⟨x, hx, (dist_comm _ _).trans_le (h x hx)⟩

private noncomputable def osc (z : X) (K : NonemptyCompacts X) : ℝ :=
  dist K {z} - infDist z K

private theorem osc_continuous (z : X) : Continuous (osc z) :=
  (continuous_id.dist continuous_const).sub (NonemptyCompacts.lipschitz_infDist_const z).continuous

private theorem osc_nonneg (z : X) (K : NonemptyCompacts X) : 0 ≤ osc z K := by
  obtain ⟨x, hx⟩ := K.nonempty
  exact sub_nonneg.mpr ((infDist_le_dist_of_mem hx).trans <|
    (dist_comm z x).trans_le (dist_le_radius z K hx))

private theorem radius_mono (z : X) {K L : NonemptyCompacts X} (h : K ≤ L) :
    dist K {z} ≤ dist L {z} :=
  radius_le _ _ dist_nonneg fun _ hx ↦ dist_le_radius z L (h hx)

private theorem osc_mono (z : X) : Monotone (osc z) := fun K _ h ↦
  sub_le_sub (radius_mono z h) (infDist_le_infDist_of_subset h K.nonempty)

private theorem osc_singleton (z x : X) : osc z {x} = 0 := by
  change hausdorffDist {x} {z} - infDist z {x} = 0
  simp [dist_comm]

private theorem osc_le_diam [CompactSpace X] (z : X) (K : NonemptyCompacts X) :
    osc z K ≤ diam (univ : Set X) := by
  apply (sub_le_self _ infDist_nonneg).trans
  exact radius_le _ _ diam_nonneg fun x _ ↦
    dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x) (mem_univ z)

private theorem exists_osc_lt [SeparableSpace X] [Nonempty X] {K L : NonemptyCompacts X}
    (h : K < L) : ∃ n, osc (denseSeq X n) K < osc (denseSeq X n) L := by
  obtain ⟨y, hyL, hyK⟩ := Set.not_subset.mp (show ¬ (L : Set X) ⊆ K from h.not_ge)
  have hpos := (K.isCompact.isClosed.notMem_iff_infDist_pos K.nonempty).mp hyK
  obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq X) y
    (infDist y K / 2) (half_pos hpos)
  have hnear : infDist (denseSeq X n) L ≤ dist y (denseSeq X n) :=
    (infDist_le_dist_of_mem hyL).trans_eq (dist_comm _ _)
  have hfar := infDist_le_infDist_add_dist (x := y) (y := denseSeq X n) (s := (K : Set X))
  refine ⟨n, ?_⟩
  dsimp only [osc]
  linarith [radius_mono (denseSeq X n) h.le]

/-- Every nonempty compact metric space admits a continuous Whitney size on its nonempty
compact subsets, vanishing on singletons and increasing strictly under proper inclusion. -/
theorem exists_whitney_size (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X] :
    ∃ w : NonemptyCompacts X → ℝ, Continuous w ∧ (∀ x : X, w {x} = 0) ∧
      (∀ K, 0 ≤ w K) ∧ StrictMono w := by
  let f (n : ℕ) (K : NonemptyCompacts X) := ((1 : ℝ) / 2) ^ n * osc (denseSeq X n) K
  let u (n : ℕ) := ((1 : ℝ) / 2) ^ n * diam (univ : Set X)
  have hu : Summable u := summable_geometric_two.mul_right _
  have hf (n : ℕ) (K : NonemptyCompacts X) : 0 ≤ f n K :=
    mul_nonneg (by positivity) (osc_nonneg _ _)
  have hle (n : ℕ) (K : NonemptyCompacts X) : f n K ≤ u n :=
    mul_le_mul_of_nonneg_left (osc_le_diam _ _) (by positivity)
  have hs (K : NonemptyCompacts X) : Summable (fun n ↦ f n K) :=
    .of_nonneg_of_le (fun n ↦ hf n K) (fun n ↦ hle n K) hu
  refine ⟨fun K ↦ ∑' n, f n K, continuous_tsum (fun n ↦ ?_) hu ?_, ?_, ?_, ?_⟩
  · exact continuous_const.mul (osc_continuous _)
  · exact fun n K ↦ (Real.norm_of_nonneg (hf n K)).trans_le (hle n K)
  · intro x
    simp [f, osc_singleton]
  · exact fun K ↦ tsum_nonneg (fun n ↦ hf n K)
  · intro K L h
    obtain ⟨n, hn⟩ := exists_osc_lt h
    exact (hs K).tsum_lt_tsum (i := n)
      (fun k ↦ mul_le_mul_of_nonneg_left (osc_mono _ h.le) (by positivity))
      (mul_lt_mul_of_pos_left hn (by positivity)) (hs L)

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_003

-- Source: TbeOp0932/Perturb.lean
section _Consolidated_004

/-!
# Increasing diameter for continua crossing fibers

For a continuous decomposition into compact fibers, add a small capped multiple of the
Hausdorff distance between the fibers to the original metric. Diameters within a single
fiber stay fixed. In a connected union of distinct fibers, a nearby whole fiber supplies a
point whose distance from the opposite endpoint of the smaller continuum has increased.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

private theorem exists_close_point {Y : Type*} [MetricSpace Y] (P Q : NonemptyCompacts Y)
    {u : Y} (hu : u ∈ P) : ∃ v ∈ Q, dist u v ≤ dist P Q := by
  obtain ⟨v, hv, heq⟩ := Q.isCompact.exists_infDist_eq_dist Q.nonempty u
  exact ⟨v, hv, heq ▸ Metric.infDist_le_hausdorffDist_of_mem hu (edist_ne_top P Q)⟩

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

private theorem capped_dist_triangle (u v z : Y) {r : ℝ} (hr : 0 ≤ r) :
    min r (dist u z) ≤ min r (dist u v) + min r (dist v z) := by
  rcases le_total r (dist u v) with huv | huv
  · rw [min_eq_left huv]
    exact (min_le_left _ _).trans (le_add_of_nonneg_right (le_min hr dist_nonneg))
  rw [min_eq_right huv]
  rcases le_total r (dist v z) with hvz | hvz
  · rw [min_eq_left hvz]
    exact (min_le_left _ _).trans (le_add_of_nonneg_left dist_nonneg)
  rw [min_eq_right hvz]
  exact (min_le_right _ _).trans (dist_triangle _ _ _)

private theorem exists_diameter_gain (e : X ≃ₜ Y)
    (q : X → NonemptyCompacts X) (hq : Continuous q) (hmem : ∀ x, x ∈ q x)
    (hfib : ∀ x z, z ∈ q x → q z = q x) {r : ℝ} (hr : 0 < r)
    (B : NonemptyCompacts X) (hB : IsConnected (B : Set X))
    (hsub : ∀ b ∈ B, q b ≤ B) (hne : ∃ a ∈ B, ∃ b ∈ B, q a ≠ q b)
    {x y : X} (hx : x ∈ B) (hxy : q x = q y) :
    ∃ z ∈ B, dist (e x) (e y) <
      dist (e z) (e y) + 2 * min r (dist ((q z).map e e.continuous)
        ((q y).map e e.continuous)) := by
  let F (a : X) := (q a).map e e.continuous
  have hF : Continuous F := e.continuous.nonemptyCompacts_map.comp hq
  have hsep : ∃ b ∈ B, F x ≠ F b := by
    by_contra! h
    obtain ⟨a, ha, b, hb, hab⟩ := hne
    exact hab (NonemptyCompacts.map_injective e.continuous e.injective
      ((h a ha).symm.trans (h b hb)))
  obtain ⟨b, hb, hxb⟩ := hsep
  let ρ := min r (dist (F x) (F b))
  have hρ : 0 < ρ := lt_min hr (dist_pos.mpr hxb)
  have hρr : ρ ≤ r := min_le_left _ _
  obtain ⟨c, hc, hcρ⟩ := hB.2.intermediate_value hx hb
    ((continuous_const.dist hF).continuousOn) (show ρ ∈ Icc (dist (F x) (F x))
      (dist (F x) (F b)) from ⟨by simpa using hρ.le, min_le_right _ _⟩)
  obtain ⟨_, ⟨z, hz, rfl⟩, hclose⟩ := exists_close_point (F x) (F c)
    (show e x ∈ F x from mem_image_of_mem e (hmem x))
  have hzx : F z = F c := congrArg (NonemptyCompacts.map e e.continuous) (hfib c z hz)
  have hyx : F y = F x := congrArg (NonemptyCompacts.map e e.continuous) hxy.symm
  refine ⟨z, hsub c hc hz, ?_⟩
  change dist (e x) (e y) < dist (e z) (e y) + 2 * min r (dist (F z) (F y))
  change dist (F x) (F c) = ρ at hcρ
  rw [hzx, hyx, dist_comm (F c), hcρ, min_eq_right hρr]
  rw [hcρ] at hclose
  linarith [dist_triangle (e x) (e z) (e y)]

variable {T : Type} [MetricSpace T] [CompactSpace T]

/-- Perturb a compatible distance kernel so that every continuum lying in one fiber
has smaller diameter than a containing continuum made up of multiple whole fibers. -/
theorem improve_kernel (d : MetricKernel T) {ε : ℝ} (hε : 0 < ε)
    (q : T → NonemptyCompacts T) (hq : Continuous q) (hmem : ∀ x, x ∈ q x)
    (hfib : ∀ x z, z ∈ q x → q z = q x) :
    ∃ d' : MetricKernel T, dist d' d < ε ∧
      ∀ A B : NonemptyCompacts T, IsConnected (B : Set T) → A ≤ B →
        (∀ x ∈ A, ∀ y ∈ A, q x = q y) → (∀ y ∈ B, q y ≤ B) →
        (∃ x ∈ B, ∃ y ∈ B, q x ≠ q y) → kernelDiam d' A < kernelDiam d' B := by
  obtain ⟨Y, m, e, he⟩ := kernel_realization d
  let F (x : T) := (q x).map e e.continuous
  have hF : Continuous F := e.continuous.nonemptyCompacts_map.comp hq
  let r := ε / 4
  have hr : 0 < r := by dsimp [r]; positivity
  let k : C(T × T, ℝ) := ⟨fun p ↦ d.val p + 2 * min r (dist (F p.1) (F p.2)),
    d.val.continuous.add (continuous_const.mul
      (continuous_const.min ((hF.comp continuous_fst).dist (hF.comp continuous_snd))))⟩
  have hk : ∀ x y, k (x, y) = d.val (x, y) + 2 * min r (dist (F x) (F y)) := fun _ _ ↦ rfl
  let d' : MetricKernel T := ⟨k, by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro x
      simp [hk, d.property.1, hr.le]
    · intro x y
      rw [hk, hk, d.property.2.1 x y, dist_comm]
    · intro x y z
      simp only [hk]
      linarith [d.property.2.2.1 x y z, capped_dist_triangle (F x) (F y) (F z) hr.le]
    · intro x y
      rw [hk]
      linarith [d.property.2.2.2 x y, le_min hr.le (dist_nonneg (x := F x) (y := F y))]⟩
  refine ⟨d', ?_, ?_⟩
  · change dist k d.val < ε
    apply (ContinuousMap.dist_lt_iff hε).mpr
    rintro ⟨x, y⟩
    rw [Real.dist_eq, hk, add_sub_cancel_left, abs_of_nonneg (by positivity)]
    linarith [show min r (dist (F x) (F y)) ≤ ε / 4 from min_le_left _ _]
  · intro A B hB hAB hconst hwhole hmany
    obtain ⟨x, hx, y, hy, hxy⟩ := kernelDiam_attained d' A
    have hqxy := hconst x hx y hy
    have hFxy : F x = F y := congrArg (NonemptyCompacts.map e e.continuous) hqxy
    change k (x, y) = kernelDiam d' A at hxy
    rw [hk, hFxy, dist_self, min_eq_right hr.le, mul_zero, add_zero] at hxy
    obtain ⟨z, hz, hgain⟩ :=
      exists_diameter_gain e q hq hmem hfib hr B hB hwhole hmany (hAB hx) hqxy
    rw [he, he] at hgain
    have hgain' : d.val (x, y) < k (z, y) := hgain
    exact hxy ▸ hgain'.trans_le (le_kernelDiam d' B hz (hAB hy))

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_004

-- Source: TbeOp0932/Baire.lean
section _Consolidated_005

/-!
# Simultaneous diameter inequalities

Two rational thresholds select a compact family of nested pairs of subcontinua. For a
continuous family of candidate diameters, strict inequality on this whole compact family
defines an open condition on the parameter. An intermediate Whitney level reduces density
to a perturbation separating members inside one fiber from continua meeting several fibers.
The Baire category theorem imposes all the inequalities at once.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

variable {X D : Type*} [MetricSpace X] [MetricSpace D]

private def pairs (w : NonemptyCompacts X → ℝ) (a b : ℝ) :
    Set (NonemptyCompacts X × NonemptyCompacts X) :=
  {p | (IsConnected (p.1 : Set X) ∧ IsConnected (p.2 : Set X)) ∧
    p.1 ≤ p.2 ∧ w p.1 ≤ a ∧ b ≤ w p.2}

private theorem pairs_closed (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (a b : ℝ) :
    IsClosed (pairs w a b) :=
  ((isClosed_connected_compacts.preimage continuous_fst).inter
    (isClosed_connected_compacts.preimage continuous_snd)).inter
      ((isClosed_le continuous_fst continuous_snd).inter
        ((isClosed_le (hw.comp continuous_fst) continuous_const).inter
          (isClosed_le continuous_const (hw.comp continuous_snd))))

variable [CompactSpace X]

private theorem isOpen_separating_parameters (f : D → NonemptyCompacts X → ℝ)
    (hf : Continuous (fun p : D × NonemptyCompacts X ↦ f p.1 p.2))
    (w : NonemptyCompacts X → ℝ) (hw : Continuous w) (a b : ℝ) :
    IsOpen {d | ∀ p ∈ pairs w a b, f d p.1 < f d p.2} := by
  let bad : Set (D × (NonemptyCompacts X × NonemptyCompacts X)) :=
    Prod.snd ⁻¹' pairs w a b ∩ {z | f z.1 z.2.2 ≤ f z.1 z.2.1}
  have hbad : IsClosed bad := ((pairs_closed w hw a b).preimage continuous_snd).inter
    (isClosed_le (hf.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))
      (hf.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))))
  convert (isClosedMap_fst_of_compactSpace bad hbad).isOpen_compl using 1
  ext d
  constructor
  · rintro hd ⟨⟨_, p⟩, ⟨hp, hle⟩, rfl⟩
    exact (hd p hp).not_ge hle
  · intro hd p hp
    exact lt_of_not_ge fun h ↦ hd ⟨(d, p), ⟨hp, h⟩, rfl⟩

variable [ConnectedSpace X] [BaireSpace D] [Nonempty D]

/-- In a Baire space of continuous candidate diameters, the ability to separate continua
on opposite sides of a single continuous decomposition gives one parameter separating all
properly nested pairs of subcontinua. -/
theorem exists_strict_parameter (hnest : HasNestedSubcontinua X)
    (f : D → NonemptyCompacts X → ℝ)
    (hf : Continuous (fun p : D × NonemptyCompacts X ↦ f p.1 p.2))
    (improve : ∀ (d : D) {ε : ℝ}, 0 < ε → ∀ q : X → NonemptyCompacts X,
      Continuous q → (∀ x, x ∈ q x) → (∀ x z, z ∈ q x → q z = q x) →
      ∃ d' : D, dist d' d < ε ∧ ∀ A B : NonemptyCompacts X,
        IsConnected (B : Set X) → A ≤ B → (∀ x ∈ A, ∀ y ∈ A, q x = q y) →
        (∀ y ∈ B, q y ≤ B) → (∃ x ∈ B, ∃ y ∈ B, q x ≠ q y) → f d' A < f d' B) :
    ∃ d : D, ∀ A B : NonemptyCompacts X, IsConnected (A : Set X) →
      IsConnected (B : Set X) → A < B → f d A < f d B := by
  obtain ⟨w, hw, hzero, hpos, hm⟩ := exists_whitney_size X
  let I := {p : ℚ × ℚ // 0 ≤ (p.1 : ℝ) ∧ (p.1 : ℝ) < p.2 ∧ (p.2 : ℝ) ≤ w ⊤}
  let U (i : I) := {d | ∀ p ∈ pairs w i.val.1 i.val.2, f d p.1 < f d p.2}
  have hopen (i : I) : IsOpen (U i) := isOpen_separating_parameters f hf w hw _ _
  have hdense (i : I) : Dense (U i) := by
    rcases i with ⟨⟨a, b⟩, ha, hab, hb⟩
    let t : ℝ := ((a : ℝ) + b) / 2
    have hat : (a : ℝ) < t := by dsimp [t]; linarith
    have htb : t < (b : ℝ) := by dsimp [t]; linarith
    obtain ⟨q, hq, hpoint⟩ := exists_continuous_level hnest w hw hm hzero
      (ha.trans_lt hat) (htb.trans_le hb)
    have hfib (x z : X) (hz : z ∈ q x) : q z = q x :=
      level_unique hnest hm (hpoint z).2.1 (hpoint x).2.1 ⟨z, (hpoint z).1, hz⟩
        ((hpoint z).2.2.trans (hpoint x).2.2.symm)
    apply Metric.dense_iff.mpr
    intro d ε hε
    obtain ⟨d', hd', hs⟩ := improve d hε q hq (fun x ↦ (hpoint x).1) hfib
    refine ⟨d', hd', ?_⟩
    rintro ⟨A, B⟩ ⟨⟨hA, hB⟩, hAB, hAa, hbB⟩
    have below (x : X) (hx : x ∈ A) : A ≤ q x := by
      have hc : A ≤ q x ∨ q x ≤ A := hnest A (q x) A.isCompact hA.2 (q x).isCompact
        (hpoint x).2.1.2 ⟨x, hx, (hpoint x).1⟩
      exact hc.resolve_right fun h ↦ hat.not_ge
        ((hpoint x).2.2.symm.trans_le ((hm.monotone h).trans hAa))
    have above (x : X) : ¬ B ≤ q x := fun h ↦ htb.not_ge
      (hbB.trans ((hm.monotone h).trans_eq (hpoint x).2.2))
    apply hs A B hB hAB
    · exact fun x hx y hy ↦ (hfib x y (below x hx hy)).symm
    · intro y hy
      have hc : q y ≤ B ∨ B ≤ q y := hnest (q y) B (q y).isCompact (hpoint y).2.1.2
        B.isCompact hB.2 ⟨y, (hpoint y).1, hy⟩
      exact hc.resolve_right (above y)
    · obtain ⟨x, hx⟩ := B.nonempty
      obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp (show ¬ (B : Set X) ⊆ q x from above x)
      exact ⟨x, hx, y, hy, fun heq ↦ hy' (heq ▸ (hpoint y).1)⟩
  obtain ⟨d, hd⟩ := (dense_iInter_of_isOpen hopen hdense).nonempty
  refine ⟨d, fun A B hA hB hAB ↦ ?_⟩
  obtain ⟨a, hAa, haB⟩ := exists_rat_btwn (hm hAB)
  obtain ⟨b, hab, hbB⟩ := exists_rat_btwn haB
  let i : I := ⟨(a, b), (hpos A).trans hAa.le, hab, hbB.le.trans (hm.monotone le_top)⟩
  exact (mem_iInter.mp hd i) (A, B) ⟨⟨hA, hB⟩, hAB.le, hAa.le, hbB.le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_005
