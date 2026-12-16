/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

import Mathlib.Algebra.Module.CharacterModule
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Topology.Algebra.PontryaginDual
public import Mathlib.Topology.MetricSpace.Bounded
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2Part02
import TopologyByExample.OpenProblems.Resolved.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Resolved.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Resolved.Helpers.Dimension
public import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart02
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart15
public import TopologyByExample.OpenProblems.Resolved.MultiCataloguePart16
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part03
public import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part02
public import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
public import TopologyByExample.OpenProblems.Resolved.SpmAndArxivSurveysPart02
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Theorems.CompactAbelian.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.GeneralPart04
import TopologyByExample.Theorems.Consolidated.GeneralPart12
public import TopologyByExample.Theorems.Consolidated.PerfectNormal
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0326
public import TopologyByExample.Theorems.Consolidated.TbeOp0473
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart17`

Consolidated from 32 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: MinimalSequence.lean
section _Consolidated_001

/-!
# Convergent sequences in countably compact minimal groups

We answer Problem 23 of Dikranjan and Shakhmatov's *Selected topics from
the structure theory of topological groups* (2007) and its totally minimal
special case. The problem is recalled on page 26 of their *Characterizing
Lie groups by controlling their zero-dimensional subgroups* (arXiv:1705.03425).

Embed G densely in a compact group K. Minimality forces G to meet every
nontrivial closed normal subgroup. Suppose G contains no nontrivial
convergent sequence. We use two consequences.

* A decreasing sequence of closed normal subgroups with finite intersection
  eventually consists of finite subgroups (`Stops`).
* G meets every closed metrizable subgroup of K in a finite set (`small_trace`).

The first condition prevents infinite products of simple factors, even when
"simple" means having no proper nontrivial closed subgroup normal in K.
In a compact totally disconnected normal subgroup we find such factors by
looking at the first finite index bound at which the common kernel is finite.
This forces every such subgroup to be finite (`profinite_finite`).

For a connected abelian normal subgroup we average a rational functional
on its character group over finite conjugation orbits. This gives a countable
quotient invariant under conjugation. Its annihilator is metrizable. Taking
powers of finitely many characters then contradicts essentiality
(`dual_obstruction`).

For general connected groups we use the rank bound proved in `Packing`. At
the first rank where the common kernel is finite, the surviving connected
part from the previous rank has simple images modulo the center. The common
kernel of these maps is abelian, hence finite. Consequently each infinite
closed normal subgroup contains an infinite closed normal subgroup that
embeds into a metrizable quotient (`extract_metric`).

Iterating this construction and taking a centralizer gives the final
contradiction to `Stops` unless K itself is first countable.

For infinite minimal G, `sequence_of_dense_minimal` requires only an embedding
with dense image in a compact Hausdorff group. We use countable compactness
solely to produce this embedding.

The argument in `polar_small` adapts Lucas Wiman's `TbeOp0898.Metrizable`,
written with Claude. This proof was developed with Codex (OpenAI GPT-6) under the
direction of Evgenii Pavlov.
-/

public noncomputable section
open Set Function Filter Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.MinimalSequence

variable {K : Type} [Group K] [TopologicalSpace K]

private def ClosedNormal (A : Subgroup K) : Prop := A.Normal ∧ IsClosed (A : Set K)

/-- Countable descending chains with finite intersection become finite. -/
private def Stops (K : Type) [Group K] [TopologicalSpace K] : Prop :=
  ∀ s : ℕ → Subgroup K, Antitone s → (∀ n, ClosedNormal (s n)) →
    (↑(⨅ n, s n) : Set K).Finite → ∃ n, (s n : Set K).Finite

private def common (A : Subgroup K) (F : Set (Subgroup K)) : Subgroup K :=
  A ⊓ sInf F

omit [TopologicalSpace K] in
private theorem mem_common {A : Subgroup K} {F : Set (Subgroup K)} {x : K} :
    x ∈ common A F ↔ x ∈ A ∧ ∀ M ∈ F, x ∈ M := by
  simp only [common, Subgroup.mem_inf, Subgroup.mem_sInf]

omit [TopologicalSpace K] in
private theorem common_anti (A : Subgroup K) {F E : Set (Subgroup K)} (h : F ⊆ E) :
    common A E ≤ common A F := inf_le_inf_left _ (sInf_le_sInf h)

omit [TopologicalSpace K] in
private theorem common_le (A : Subgroup K) (F : Set (Subgroup K)) : common A F ≤ A :=
  inf_le_left

private theorem common_good {A : Subgroup K} {F : Set (Subgroup K)} (ha : ClosedNormal A)
    (h : ∀ M ∈ F, ClosedNormal M) : ClosedNormal (common A F) := by
  constructor
  · constructor
    intro x hx g
    obtain ⟨hxa, hxf⟩ := mem_common.mp hx
    exact mem_common.mpr ⟨ha.1.conj_mem x hxa g, fun m hm ↦ (h m hm).1.conj_mem x (hxf m hm) g⟩
  · have he : (common A F : Set K) = (A : Set K) ∩ ⋂ M ∈ F, (M : Set K) := by
      ext x
      simp only [SetLike.mem_coe, mem_common, mem_inter_iff, mem_iInter]
    rw [he]
    exact ha.2.inter (isClosed_biInter fun M hm ↦ (h M hm).2)

/-- A kernel maximal among proper closed K-normal subgroups contained in A.
We use the equivalent lifting property for cosets. -/
private def MaxKernel (A M : Subgroup K) : Prop :=
  ClosedNormal M ∧ M < A ∧
    ∀ L : Subgroup K, ClosedNormal L → L ≤ A → ¬ L ≤ M →
      ∀ x ∈ A, ∃ y ∈ L, x * y⁻¹ ∈ M

private def Independent (A : Subgroup K) (F : Set (Subgroup K)) : Prop :=
  ∀ M ∈ F, ¬ common A (F \ {M}) ≤ M

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K]

omit [T2Space K] in
private theorem independent_chain {A : Subgroup K} (ha : ClosedNormal A)
    {F : Set (Subgroup K)} (hf : ∀ M ∈ F, MaxKernel A M)
    (c : Set (Set (Subgroup K))) (hc : ∀ J ∈ c, J ⊆ F ∧ Independent A J)
    (hchain : IsChain (· ⊆ ·) c) : Independent A (⋃₀ c) := by
  intro M hM
  obtain ⟨J, hJ, hMJ⟩ := mem_sUnion.mp hM
  obtain ⟨hm, hlt, hlift⟩ := hf M ((hc J hJ).1 hMJ)
  obtain ⟨x, hx, hnx⟩ := Set.not_subset.mp
    (show ¬ (A : Set K) ⊆ M from hlt.not_ge)
  let T (L : c) : Set K := {y | y ∈ common A (L.val \ {M}) ∧ x * y⁻¹ ∈ M}
  have hclosed (L : c) : IsClosed (T L) := by
    have hl := common_good (F := L.val \ {M}) ha
      (fun P hp ↦ (hf P ((hc _ L.property).1 hp.1)).1)
    exact hl.2.inter (hm.2.preimage (show Continuous (fun y : K ↦ x * y⁻¹) by fun_prop))
  have hanti {L R : c} (h : L.val ⊆ R.val) : T R ⊆ T L :=
    fun _ hy ↦ ⟨common_anti A (sdiff_subset_sdiff_left h) hy.1, hy.2⟩
  have hne (L : c) : (T L).Nonempty := by
    obtain ⟨R, hr, hjr, hlr⟩ : ∃ R ∈ c, J ⊆ R ∧ L.val ⊆ R := by
      rcases hchain.total hJ L.property with h | h
      · exact ⟨_, L.property, h, Subset.rfl⟩
      · exact ⟨_, hJ, Subset.rfl, h⟩
    have hgood := common_good (F := R \ {M}) ha
      (fun P hp ↦ (hf P ((hc _ hr).1 hp.1)).1)
    obtain ⟨y, hy, hxy⟩ := hlift _ hgood (common_le _ _) ((hc _ hr).2 M (hjr hMJ)) x hx
    exact ⟨y, hanti (R := ⟨R, hr⟩) hlr ⟨hy, hxy⟩⟩
  have hdir : Directed (· ⊇ ·) T := by
    intro L R
    rcases hchain.total L.property R.property with h | h
    · exact ⟨R, hanti h, Subset.rfl⟩
    · exact ⟨L, Subset.rfl, hanti h⟩
  have : Nonempty c := ⟨⟨J, hJ⟩⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed T
    hdir hne (fun i ↦ (hclosed i).isCompact) hclosed
  have h0 := mem_iInter.mp hy ⟨J, hJ⟩
  intro hle
  have hym : y ∈ M := by
    apply hle
    refine mem_common.mpr ⟨common_le _ _ h0.1, ?_⟩
    rintro P ⟨hp, hn⟩
    obtain ⟨L, hl, hpL⟩ := mem_sUnion.mp hp
    exact (mem_common.mp (mem_iInter.mp hy ⟨L, hl⟩).1).2 P ⟨hpL, hn⟩
  exact hnx (by simpa using M.mul_mem h0.2 hym)

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
private theorem independent_insert {A : Subgroup K} (ha : ClosedNormal A)
    {F : Set (Subgroup K)} (hf : ∀ M ∈ F, MaxKernel A M) (hi : Independent A F)
    {N : Subgroup K} (hn : MaxKernel A N) (hnot : ¬ common A F ≤ N) :
    Independent A (insert N F) := by
  have hnF : N ∉ F := fun h ↦ hnot (fun _ hx ↦ (mem_common.mp hx).2 _ h)
  intro M hm
  rcases hm with rfl | hm
  · simpa only [insert_sdiff_self_of_notMem hnF] using hnot
  obtain ⟨x, hx, hnx⟩ := Set.not_subset.mp
    (show ¬ (common A (F \ {M}) : Set K) ⊆ M from hi M hm)
  obtain ⟨hxa, hxf⟩ := mem_common.mp hx
  obtain ⟨y, hy, hxy⟩ := hn.2.2 _ (common_good ha (fun P hp ↦ (hf P hp).1))
    (common_le _ _) hnot x hxa
  obtain ⟨hya, hyf⟩ := mem_common.mp hy
  intro hle
  have hmem : x * y⁻¹ ∈ M := by
    apply hle
    refine mem_common.mpr ⟨A.mul_mem hxa (A.inv_mem hya), ?_⟩
    rintro L ⟨rfl | hl, hne⟩
    · exact hxy
    · exact L.mul_mem (hxf L ⟨hl, hne⟩) (L.inv_mem (hyf L hl))
  exact hnx (by simpa using M.mul_mem hmem (hyf _ hm))

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
/-- An infinite independent family gives a descending sequence by allowing a
shrinking tail of coordinates to vary and freezing all the remaining ones. -/
private theorem independent_finite (hs : Stops K) {A : Subgroup K} (ha : ClosedNormal A)
    {F : Set (Subgroup K)} (hf : ∀ M ∈ F, MaxKernel A M) (hi : Independent A F)
    (hfin : (common A F : Set K).Finite) : F.Finite := by
  by_contra h
  let e := (show F.Infinite from h).natEmbedding
  let L (n : ℕ) := (e n).val
  let E (n : ℕ) := {M ∈ F | ∀ i ≥ n, M ≠ L i}
  let s (n : ℕ) := common A (E n)
  have hmono : Antitone s := fun _ _ hn ↦ common_anti A
    (fun _ hx ↦ ⟨hx.1, fun _ hi ↦ hx.2 _ (hn.trans hi)⟩)
  have hgood (n) : ClosedNormal (s n) := common_good ha fun M hm ↦ (hf _ hm.1).1
  have hall : (⨅ n, s n) ≤ common A F := by
    intro x hx
    rw [Subgroup.mem_iInf] at hx
    refine mem_common.mpr ⟨common_le _ _ (hx 0), fun M hm ↦ ?_⟩
    by_cases he : ∃ i, M = L i
    · obtain ⟨i, rfl⟩ := he
      refine (mem_common.mp (hx (i+1))).2 _ ⟨hm, fun j hj hji ↦ ?_⟩
      exact (Nat.ne_of_lt hj) (e.injective (Subtype.ext hji))
    · exact (mem_common.mp (hx 0)).2 _ ⟨hm, fun i _ heq ↦ he ⟨i, heq⟩⟩
  obtain ⟨n, hn⟩ := hs s hmono hgood (hfin.subset hall)
  choose x hx hnx using fun i ↦ Set.not_subset.mp
    (show ¬ (common A (F \ {L i}) : Set K) ⊆ L i from hi (L i) (e i).property)
  have hi' : Injective x := by
    intro i j he
    by_contra hij
    apply hnx i
    rw [he]
    exact (mem_common.mp (hx j)).2 _ ⟨(e i).property, fun h ↦ hij (e.injective (Subtype.ext h))⟩
  apply (Ici_infinite n).image hi'.injOn
  apply hn.subset
  rintro _ ⟨i, hi, rfl⟩
  exact common_anti A (F := E n) (E := F \ {L i}) (fun M hM ↦ ⟨hM.1, hM.2 i hi⟩) (hx i)

omit [T2Space K] in
/-- A compact subdirect product of simple factors is a product of a subfamily.
The descending chain condition reduces the family to finitely many factors. -/
private theorem finite_kernels (hs : Stops K) {A : Subgroup K} (ha : ClosedNormal A)
    (F : Set (Subgroup K)) (hf : ∀ M ∈ F, MaxKernel A M)
    (hfin : (common A F : Set K).Finite) :
    ∃ E ⊆ F, E.Finite ∧ (common A E : Set K).Finite := by
  let S := {E : Set (Subgroup K) | E ⊆ F ∧ Independent A E}
  obtain ⟨E, _, hE, hmax⟩ := zorn_subset_nonempty S (fun c hc hchain _ ↦
    ⟨⋃₀ c, ⟨sUnion_subset fun J hj ↦ (hc hj).1,
      independent_chain ha hf c (fun _ h ↦ hc h) hchain⟩, fun _ hj ↦ subset_sUnion_of_mem hj⟩)
    ∅ ⟨empty_subset _, by simp [Independent]⟩
  have hE' : (common A E : Set K).Finite := by
    apply hfin.subset
    intro x hx
    refine mem_common.mpr ⟨common_le _ _ hx, fun M hm ↦ ?_⟩
    by_cases h : common A E ≤ M
    · exact h hx
    have h' := independent_insert ha (fun P hp ↦ hf P (hE.1 hp)) hE.2 (hf M hm) h
    have hmE : M ∈ E := hmax ⟨insert_subset hm hE.1, h'⟩ (subset_insert M E) (mem_insert M E)
    exact (mem_common.mp hx).2 _ hmE
  exact ⟨E, hE.1, independent_finite hs ha (fun P hp ↦ hf P (hE.1 hp)) hE.2 hE', hE'⟩

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
private theorem good_inf {A B : Subgroup K} (ha : ClosedNormal A) (hb : ClosedNormal B) :
    ClosedNormal (A ⊓ B) := by
  have := ha.1
  have := hb.1
  exact ⟨inferInstance, ha.2.inter hb.2⟩

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
private theorem good_iInf {ι : Type} {f : ι → Subgroup K} (hf : ∀ i, ClosedNormal (f i)) :
    ClosedNormal (⨅ i, f i) := by
  refine ⟨Subgroup.normal_iInf_normal fun i ↦ (hf i).1, ?_⟩
  have he : (↑(⨅ i, f i) : Set K) = ⋂ i, (f i : Set K) := by
    ext x
    exact Subgroup.mem_iInf.trans mem_iInter.symm
  rw [he]
  exact isClosed_iInter fun i ↦ (hf i).2

private def MetricKernel (N : Subgroup K) : Prop := ClosedNormal N ∧ IsGδ (N : Set K)

private def Separates (K : Type) [Group K] [TopologicalSpace K] : Prop :=
  ∀ x : K, x ≠ 1 → ∃ N : Subgroup K, MetricKernel N ∧ x ∉ N

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
private theorem metric_inf {A B : Subgroup K} (ha : MetricKernel A) (hb : MetricKernel B) :
    MetricKernel (A ⊓ B) := ⟨good_inf ha.1 hb.1, ha.2.inter hb.2⟩

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
private theorem metric_iInf {ι : Type} [Countable ι] {f : ι → Subgroup K}
    (hf : ∀ i, MetricKernel (f i)) : MetricKernel (⨅ i, f i) := by
  refine ⟨good_iInf fun i ↦ (hf i).1, ?_⟩
  have he : (↑(⨅ i, f i) : Set K) = ⋂ i, (f i : Set K) := by
    ext x
    exact Subgroup.mem_iInf.trans mem_iInter.symm
  rw [he]
  exact IsGδ.iInter fun i ↦ (hf i).2

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
/-- A compact set away from 1 is avoided by one closed normal Gδ subgroup. -/
private theorem metric_avoid (hd : Separates K) {S : Set K} (hs : IsCompact S) (hne : 1 ∉ S) :
    ∃ N : Subgroup K, MetricKernel N ∧ Disjoint S (N : Set K) := by
  let I := {N : Subgroup K // MetricKernel N}
  have hdis : Disjoint S (⋂ i : I, (i.val : Set K)) := by
    refine disjoint_left.mpr fun x hx hxs ↦ ?_
    obtain ⟨M, hm, hxm⟩ := hd x (fun he ↦ hne (he ▸ hx))
    exact hxm (mem_iInter.mp hxs ⟨M, hm⟩)
  obtain ⟨i, hi⟩ := hs.elim_finite_subfamily_closed (fun i : I ↦ (i.val : Set K))
    (fun i ↦ i.property.1.2) hdis
  refine ⟨⨅ j : i, j.val.val, metric_iInf fun j ↦ j.val.property, ?_⟩
  refine hi.mono_right fun x hx ↦ mem_iInter₂.mpr fun j hj ↦ ?_
  exact Subgroup.mem_iInf.mp hx ⟨j, hj⟩

omit [T2Space K] in
/-- A maximal proper closed invariant kernel in A contains the trace of a
metrizable quotient kernel. -/
private theorem max_metric (hd : Separates K) {A M : Subgroup K} (ha : ClosedNormal A)
    (hm : MaxKernel A M) : ∃ N : Subgroup K, MetricKernel N ∧ A ⊓ N ≤ M := by
  obtain ⟨x, hx, hnx⟩ := Set.not_subset.mp (show ¬ (A : Set K) ⊆ M from hm.2.1.not_ge)
  let S := {y : K | x * y⁻¹ ∈ M}
  have hS : IsClosed S :=
    hm.1.2.preimage (show Continuous (fun y : K ↦ x * y⁻¹) by fun_prop)
  obtain ⟨N, hn, hdis⟩ := metric_avoid hd hS.isCompact
    (show (1 : K) ∉ S by simpa [S] using hnx)
  refine ⟨N, hn, ?_⟩
  by_contra h
  obtain ⟨y, hy, hxy⟩ := hm.2.2 _ (good_inf ha hn.1) inf_le_left h x hx
  exact disjoint_left.mp hdis hxy hy.2

omit [T2Space K] in
private theorem metric_disjoint (hs : Stops K) (hd : Separates K)
    {A : Subgroup K} (ha : ClosedNormal A)
    (F : Set (Subgroup K)) (hf : ∀ M ∈ F, MaxKernel A M)
    (hfin : (common A F : Set K).Finite) :
    ∃ N : Subgroup K, MetricKernel N ∧ Disjoint A N := by
  obtain ⟨E, hE, hfe, hfin'⟩ := finite_kernels hs ha F hf hfin
  have : Finite E := hfe.to_subtype
  choose D hD hle using fun e : E ↦ max_metric hd ha (hf _ (hE e.property))
  obtain ⟨N, hn, hN⟩ := metric_avoid hd (hfin'.sdiff (t := {1})).isCompact
    (fun h ↦ h.2 rfl)
  refine ⟨N ⊓ ⨅ e, D e, metric_inf hn (metric_iInf hD), disjoint_iff.mpr ?_⟩
  apply eq_bot_iff.mpr
  intro x hx
  by_contra h
  apply disjoint_left.mp hN _ hx.2.1
  exact ⟨mem_common.mpr ⟨hx.1, fun M hm ↦
    hle ⟨M, hm⟩ ⟨hx.1, Subgroup.mem_iInf.mp hx.2.2 ⟨M, hm⟩⟩⟩, h⟩

private def AbelianNormalFinite (K : Type) [Group K] [TopologicalSpace K] : Prop :=
  ∀ A : Subgroup K, ClosedNormal A → (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) → (A : Set K).Finite

omit [CompactSpace K] in
/-- Recursively choose decreasing Gδ kernels Dₙ so that each contains an infinite
normal subgroup disjoint from the next. For D their intersection, each of these
subgroups centralizes D. Intersecting Dₙ with the centralizer of D now gives a
descending chain of infinite closed normal subgroups with abelian intersection. -/
private theorem exists_finite_kernel (hs : Stops K) (hf : AbelianNormalFinite K)
    (hstep : ∀ D : Subgroup K, MetricKernel D → (D : Set K).Infinite →
      ∃ A N : Subgroup K, ClosedNormal A ∧ A ≤ D ∧ (A : Set K).Infinite ∧ MetricKernel N ∧
        Disjoint A N) : ∃ D : Subgroup K, MetricKernel D ∧ (D : Set K).Finite := by
  classical
  by_contra! h
  let I := {N : Subgroup K // MetricKernel N}
  let top : I := ⟨⊤, ⟨inferInstance, isClosed_univ⟩, isOpen_univ.isGδ⟩
  choose A N ha hle hi hn hd using fun d : I ↦ hstep d.val d.property (h _ d.property)
  let d : ℕ → I := Nat.rec top fun _ i ↦ ⟨i.val ⊓ N i, metric_inf i.property (hn i)⟩
  let f (n) := (d n).val
  have hanti : Antitone f := antitone_nat_of_succ_le fun _ ↦ inf_le_left
  let C := ⨅ n, f n
  have hc : ClosedNormal C := good_iInf fun n ↦ (d n).property.1
  let Z := Subgroup.centralizer (C : Set K)
  have := hc.1
  have hz : ClosedNormal Z := ⟨inferInstance, Set.isClosed_centralizer _⟩
  let s (n) := f n ⊓ Z
  have hs' : Antitone s := fun _ _ h ↦ inf_le_inf_right _ (hanti h)
  have hfin : (↑(⨅ n, s n) : Set K).Finite := by
    apply (hf (C ⊓ Z) (good_inf hc hz) (fun x hx y hy ↦ hy.2 x hx.1)).subset
    intro x hx
    rw [SetLike.mem_coe, Subgroup.mem_iInf] at hx
    exact ⟨Subgroup.mem_iInf.mpr fun n ↦ (hx n).1, (hx 0).2⟩
  obtain ⟨n, hn'⟩ := hs s hs' (fun i ↦ good_inf (d i).property.1 hz) hfin
  apply hi (d n)
  apply hn'.subset
  intro x hx
  have hcn : C ≤ N (d n) := (iInf_le f (n + 1)).trans inf_le_right
  exact ⟨hle _ hx, fun y hy ↦
    (Subgroup.commute_of_normal_of_disjoint C (A (d n)) hc.1 (ha _).1
      ((hd _).symm.mono_left hcn) y x hy hx).eq⟩

private theorem good_sup {A B : Subgroup K} (ha : ClosedNormal A) (hb : ClosedNormal B) :
    ClosedNormal (A ⊔ B) := by
  have := ha.1
  have := hb.1
  refine ⟨inferInstance, ?_⟩
  have he : (↑(A ⊔ B) : Set K) =
      (fun p : K × K ↦ p.1 * p.2) '' ((A : Set K) ×ˢ (B : Set K)) := by
    ext x
    rw [SetLike.mem_coe, Subgroup.mem_sup_of_normal_right]
    constructor
    · rintro ⟨a, ha, b, hb, rfl⟩
      exact ⟨(a, b), ⟨ha, hb⟩, rfl⟩
    · rintro ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩
      exact ⟨a, ha, b, hb, rfl⟩
  rw [he]
  exact ((ha.2.prod hb.2).isCompact.image continuous_mul).isClosed

/-- In a compact totally disconnected K-normal subgroup we can separate
points by finite quotients whose kernels are still normal in K. -/
private theorem separate_profinite {C : Subgroup K} (hc : ClosedNormal C)
    [TotallyDisconnectedSpace C] (x : K) (hx : x ∈ C) (hne : x ≠ 1) :
    ∃ N : Subgroup K, ClosedNormal N ∧ N ≤ C ∧ N.relIndex C ≠ 0 ∧ x ∉ N := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc.2.isCompact
  let y : C := ⟨x, hx⟩
  have hy : (1 : C) ∈ ({y}ᶜ : Set C) := fun e ↦ hne
    (congrArg Subtype.val (show y = 1 from (mem_singleton_iff.mp e).symm))
  obtain ⟨B, hb, hby⟩ := TbeOp0322.exists_open_subgroup
    (isClosed_singleton.isOpen_compl.mem_nhds hy)
  have hb' : IsOpen (B : Set C) := B.isOpen_of_mem_nhds hb
  let H := B.map C.subtype
  have hH : IsClosed (H : Set K) :=
    ((show IsClosed (B : Set C) from (⟨B, hb'⟩ : OpenSubgroup C).isClosed).isCompact.image
      continuous_subtypeVal).isClosed
  let N := H.normalCore
  have hclosed : IsClosed (N : Set K) := by
    have he : (N : Set K) = ⋂ g : K, (fun z ↦ g * z * g⁻¹) ⁻¹' (H : Set K) := by
      ext z
      rw [mem_iInter]
      rfl
    rw [he]
    exact isClosed_iInter fun g ↦ hH.preimage (by fun_prop)
  refine ⟨N, ⟨inferInstance, hclosed⟩, H.normalCore_le.trans ?_, ?_, ?_⟩
  · rintro _ ⟨z, _, rfl⟩
    exact z.property
  · obtain ⟨W, hw, hW⟩ := isOpen_induced_iff.mp hb'
    have hw1 : (1 : K) ∈ W := show (1 : C) ∈ Subtype.val ⁻¹' W from hW.symm ▸ B.one_mem
    obtain ⟨V, hv, hV⟩ := TbeOp0898.exists_conj_mem_of_countablyCompact (hw.mem_nhds hw1)
    have ho : IsOpen (N.subgroupOf C : Set C) := by
      apply Subgroup.isOpen_of_mem_nhds (g := (1 : C))
      refine mem_of_superset (show Subtype.val ⁻¹' V ∈ 𝓝 (1 : C) from
        (continuous_subtypeVal.tendsto (1 : C)) hv) ?_
      intro z hz g
      let t : C := ⟨g * z.val * g⁻¹, hc.1.conj_mem _ z.property g⟩
      have ht : t ∈ Subtype.val ⁻¹' W := hV g _ hz
      rw [hW] at ht
      exact ⟨t, ht, rfl⟩
    have := (N.subgroupOf C).quotient_finite_of_isOpen ho
    exact (N.subgroupOf C).index_ne_zero_of_finite
  · intro h
    obtain ⟨z, hz, he⟩ := H.normalCore_le h
    exact hby hz (show z = y from Subtype.ext he)

omit [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
/-- Strict enlargement inside C decreases a nonzero relative index. -/
private theorem index_drop {C N P : Subgroup K} (hn : N.relIndex C ≠ 0) (h : N < P)
    (hp : P ≤ C) : P.relIndex C ≠ 0 ∧ P.relIndex C < N.relIndex C := by
  have he := Subgroup.relIndex_mul_relIndex N P C h.le hp
  have hp' : P.relIndex C ≠ 0 := by
    intro ho
    rw [ho, mul_zero] at he
    exact hn he.symm
  have h1 : N.relIndex P ≠ 1 := fun he ↦ h.not_ge (Subgroup.relIndex_eq_one.mp he)
  have h0 : N.relIndex P ≠ 0 := by
    intro ho
    rw [ho, zero_mul] at he
    exact hn he.symm
  refine ⟨hp', ?_⟩
  rw [← he]
  exact lt_mul_of_one_lt_left (Nat.pos_of_ne_zero hp') (by omega)

private theorem profinite_finite (hs : Stops K) {C : Subgroup K}
    (hc : ClosedNormal C) [TotallyDisconnectedSpace C] : (C : Set K).Finite := by
  classical
  let F (n : ℕ) := {N : Subgroup K | ClosedNormal N ∧ N ≤ C ∧ N.relIndex C ≠ 0 ∧ N.relIndex C ≤ n}
  let R (n : ℕ) := common C (F n)
  have hr (n) : ClosedNormal (R n) :=
    common_good hc (fun N hN ↦ hN.1)
  have hanti : Antitone R :=
    fun _ _ h ↦ common_anti C fun _ hN ↦ ⟨hN.1, hN.2.1, hN.2.2.1, hN.2.2.2.trans h⟩
  have hall : (↑(⨅ n, R n) : Set K).Finite := by
    apply (finite_singleton (1 : K)).subset
    intro x hx
    rw [SetLike.mem_coe, Subgroup.mem_iInf] at hx
    by_contra h
    obtain ⟨N, hn, hle, hi, hnx⟩ := separate_profinite hc x (common_le _ _ (hx 0)) h
    exact hnx ((mem_common.mp (hx (N.relIndex C))).2 _ ⟨hn, hle, hi, le_rfl⟩)
  have hw := hs R hanti hr hall
  generalize hm : Nat.find hw = m
  cases m with
  | zero =>
    have he : R 0 = C := by
      apply le_antisymm (common_le _ _)
      intro x hx
      exact mem_common.mpr ⟨hx, fun _ hn ↦ (hn.2.2.1 (Nat.eq_zero_of_le_zero hn.2.2.2)).elim⟩
    simpa only [hm, he] using Nat.find_spec hw
  | succ n =>
    let A := R n
    have ha : ClosedNormal A := hr n
    have hac : A ≤ C := common_le _ _
    have hi : (A : Set K).Infinite := Nat.find_min hw (by omega : n < Nat.find hw)
    have hnext : (R (n + 1) : Set K).Finite := hm ▸ Nat.find_spec hw
    let E := {M | ∃ N ∈ F (n + 1), ¬ A ≤ N ∧ M = A ⊓ N}
    have he (M) (hM : M ∈ E) : MaxKernel A M ∧ M.relIndex A ≠ 0 := by
      obtain ⟨N, ⟨hn, hnc, hni, hnle⟩, hnA, rfl⟩ := hM
      refine ⟨⟨good_inf ha hn, lt_of_le_not_ge inf_le_left
        (fun h ↦ hnA (h.trans inf_le_right)), ?_⟩, ?_⟩
      · intro L hl hlA hne x hx
        have hp : N < N ⊔ L :=
          lt_of_le_not_ge le_sup_left fun h ↦ hne (le_inf hlA (le_sup_right.trans h))
        obtain ⟨h1, h2⟩ := index_drop hni hp (sup_le hnc (hlA.trans hac))
        have hx' : x ∈ N ⊔ L := (mem_common.mp hx).2 _
          ⟨good_sup hn hl, sup_le hnc (hlA.trans hac), h1, by omega⟩
        have := hl.1
        obtain ⟨u, hu, y, hy, rfl⟩ := Subgroup.mem_sup_of_normal_right.mp hx'
        exact ⟨y, hy, A.mul_mem hx (A.inv_mem (hlA hy)), by simpa using hu⟩
      · rw [Subgroup.inf_relIndex_left]
        exact mt (Subgroup.relIndex_eq_zero_of_le_right hac) hni
    have hefin : (common A E : Set K).Finite := by
      apply hnext.subset
      intro x hx
      obtain ⟨hxa, hxe⟩ := mem_common.mp hx
      refine mem_common.mpr ⟨hac hxa, fun N hn ↦ ?_⟩
      by_cases h : A ≤ N
      · exact h hxa
      · exact (hxe (A ⊓ N) ⟨N, hn, h, rfl⟩).2
    obtain ⟨D, hd, hfd, hfin⟩ := finite_kernels hs ha E (fun M h ↦ (he M h).1) hefin
    have : Finite D := hfd.to_subtype
    have hindex : (⨅ i : D, i.val).relIndex A ≠ 0 :=
      Subgroup.relIndex_iInf_ne_zero (fun i : D ↦ (he _ (hd i.property)).2)
    have hfinite : (↑((⨅ i : D, i.val) ⊓ A) : Set K).Finite := by
      apply hfin.subset
      intro x hx
      exact mem_common.mpr ⟨hx.2, fun M hm ↦ Subgroup.mem_iInf.mp hx.1 ⟨M, hm⟩⟩
    have := hfinite.to_subtype
    have hcard := Subgroup.relIndex_mul_card (⨅ i : D, i.val) A
    have : Infinite A := hi.to_subtype
    have hpos := Nat.card_pos (α := ↥((⨅ i : D, i.val) ⊓ A))
    exact False.elim ((mul_ne_zero hindex hpos.ne') (hcard.trans Nat.card_eq_zero_of_infinite))

/-- Identity component of A, considered inside the ambient group. -/
private def part (A : Subgroup K) : Subgroup K :=
  (Subgroup.connectedComponentOfOne A).map A.subtype

omit [CompactSpace K] [T2Space K] in
private theorem coe_part (A : Subgroup K) :
    (part A : Set K) = connectedComponentIn (A : Set K) (1 : K) :=
  (connectedComponentIn_eq_image A.one_mem).symm

omit [CompactSpace K] [T2Space K] in
private theorem connected_part (A : Subgroup K) : IsPreconnected (part A : Set K) := by
  rw [coe_part]
  exact isPreconnected_connectedComponentIn

omit [CompactSpace K] [T2Space K] in
private theorem part_le (A : Subgroup K) : part A ≤ A := by
  rintro _ ⟨x, _, rfl⟩
  exact x.property

private theorem part_good {A : Subgroup K} (ha : ClosedNormal A) : ClosedNormal (part A) := by
  constructor
  · constructor
    intro x hx g
    let f : K → K := fun y ↦ g * y * g⁻¹
    have hpre := (connected_part A).image f (by fun_prop)
    have he : (1 : K) ∈ f '' (part A : Set K) := ⟨1, (part A).one_mem, by simp [f]⟩
    have hs : f '' (part A : Set K) ⊆ A := by
      rintro _ ⟨y, hy, rfl⟩
      exact ha.1.conj_mem _ (part_le _ hy) g
    rw [← SetLike.mem_coe, coe_part]
    exact hpre.subset_connectedComponentIn he hs ⟨x, hx, rfl⟩
  · have : CompactSpace A := isCompact_iff_compactSpace.mp ha.2.isCompact
    exact ((isClosed_connectedComponent (x := (1 : A))).isCompact.image
      continuous_subtypeVal).isClosed

omit [CompactSpace K] [T2Space K] in
private theorem tdisconnected_of_part {A : Subgroup K} (h : part A = ⊥) :
    TotallyDisconnectedSpace A := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_one]
  apply Subset.antisymm _ (singleton_subset_iff.mpr mem_connectedComponent)
  intro x hx
  apply Subtype.ext
  have hmem : x.val ∈ part A := ⟨x, hx, rfl⟩
  rw [h] at hmem
  exact hmem

omit [CompactSpace K] [T2Space K] in
private theorem comm_part {A P : Subgroup K} (ha : IsPreconnected (A : Set K))
    (hp : ClosedNormal P) {x y : K} (hx : x ∈ P) (hy : y ∈ A) :
    y * x * y⁻¹ * x⁻¹ ∈ part P := by
  let f : K → K := fun z ↦ z * x * z⁻¹ * x⁻¹
  have him := ha.image f (by fun_prop)
  have he : (1 : K) ∈ f '' (A : Set K) := ⟨1, A.one_mem, by simp [f]⟩
  have hs : f '' (A : Set K) ⊆ P := by
    rintro _ ⟨z, _, rfl⟩
    exact P.mul_mem (hp.1.conj_mem x hx z) (P.inv_mem hx)
  rw [← SetLike.mem_coe, coe_part]
  exact him.subset_connectedComponentIn he hs ⟨y, hy, rfl⟩

private def centralMod (A N : Subgroup K) [N.Normal] : Subgroup K :=
  A ⊓ (Subgroup.centralizer (A.map (QuotientGroup.mk' N) : Set (K ⧸ N))).comap
    (QuotientGroup.mk' N)

omit [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
private theorem mem_centralMod {A N : Subgroup K} [N.Normal] {x : K} :
    x ∈ centralMod A N ↔ x ∈ A ∧ ∀ y ∈ A, y * x * y⁻¹ * x⁻¹ ∈ N := by
  let q := QuotientGroup.mk' N
  have hcomm (y : K) : q y * q x = q x * q y ↔ y * x * y⁻¹ * x⁻¹ ∈ N := by
    rw [← QuotientGroup.eq_one_iff]
    change _ ↔ q _ = 1
    rw [map_mul, map_mul, map_mul, map_inv, map_inv, mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
  refine and_congr_right fun _ ↦ ⟨fun h y hy ↦ (hcomm y).mp (h (q y) ⟨y, hy, rfl⟩), ?_⟩
  rintro h _ ⟨y, hy, rfl⟩
  exact (hcomm y).mpr (h y hy)

omit [T2Space K] [CompactSpace K] in
private theorem centralMod_good {A N : Subgroup K} [N.Normal]
    (ha : ClosedNormal A) (hn : IsClosed (N : Set K)) : ClosedNormal (centralMod A N) := by
  have := ha.1
  have : IsClosed (N : Set K) := hn
  let q := QuotientGroup.mk' N
  have : (A.map q).Normal := Subgroup.Normal.map inferInstance q (QuotientGroup.mk'_surjective N)
  exact good_inf ha ⟨inferInstance, (Set.isClosed_centralizer (A.map q : Set (K ⧸ N))).preimage
    QuotientGroup.continuous_mk⟩

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
private theorem rank_mono {n : ℕ} {N : Subgroup K} (h : Rank n N) : Rank (n + 1) N := by
  induction n generalizing N with
  | zero => exact fun A ha hcl hc hne ↦ False.elim (hne (h A ha hcl hc))
  | succ n ih => exact fun A ha hcl hc hne ↦ ih (h A ha hcl hc hne)

private theorem simple_mod {A N : Subgroup K} [N.Normal] (ha : ClosedNormal A)
    (hc : IsPreconnected (A : Set K)) (hn : IsClosed (N : Set K))
    {m : ℕ} (hr : Rank (m + 1) N)
    (hlow : ∀ M : Subgroup K, ClosedNormal M → Rank m M → A ≤ M)
    (hneq : ¬ A ≤ centralMod A N) : MaxKernel A (centralMod A N) := by
  refine ⟨centralMod_good ha hn, lt_of_le_not_ge inf_le_left hneq, ?_⟩
  intro L hl hla hne y hy
  have hnl : ¬ part L ≤ N := by
    intro h
    apply hne
    intro x hx
    exact mem_centralMod.mpr ⟨hla hx, fun _ hz ↦ h (comm_part hc hl hx hz)⟩
  have hpl := part_good hl
  have hr' := hr _ hpl.1 hpl.2 (connected_part L) hnl
  have hlarge := hlow _ (good_sup ⟨inferInstance, hn⟩ hpl) hr' hy
  have := hpl.1
  obtain ⟨u, hu, x, hx, rfl⟩ := Subgroup.mem_sup_of_normal_right.mp hlarge
  refine ⟨x, part_le _ hx, mem_centralMod.mpr ⟨A.mul_mem hy (A.inv_mem (hla (part_le _ hx))), ?_⟩⟩
  intro v hv
  have hu' : u * x * x⁻¹ ∈ N := by simpa using hu
  exact N.mul_mem (Subgroup.Normal.conj_mem _ hu' v) (N.inv_mem hu')

/-- Take the first rank cutting the identity component to zero. Modulo the
center, the surviving part from the previous rank embeds as a product of
simple factors with the action of the ambient group. -/
private theorem extract_metric (hs : Stops K) (hd : Separates K)
    (hb : ∀ x : K, x ≠ 1 → ∃ (N : Subgroup K) (n : ℕ),
      ClosedNormal N ∧ x ∉ N ∧ Rank n N)
    (habel : AbelianNormalFinite K) (C : Subgroup K)
    (hc : ClosedNormal C) (hi : (C : Set K).Infinite) :
    ∃ A N : Subgroup K, ClosedNormal A ∧ A ≤ C ∧ (A : Set K).Infinite ∧ MetricKernel N ∧
      Disjoint A N := by
  classical
  let F (m : ℕ) := {N : Subgroup K | ClosedNormal N ∧ Rank m N}
  let R (m : ℕ) := common C (F m)
  have hg (n) : ClosedNormal (R n) := common_good hc fun N hn ↦ hn.1
  have hanti : Antitone R := antitone_nat_of_succ_le fun n ↦ common_anti C
    (fun N hn ↦ ⟨hn.1, rank_mono hn.2⟩)
  have hall : (↑(⨅ n, R n) : Set K).Finite := by
    apply (finite_singleton (1 : K)).subset
    intro x hx
    by_contra h
    obtain ⟨N, n, hn, hxn, hr⟩ := hb x h
    exact hxn ((mem_common.mp (Subgroup.mem_iInf.mp hx n)).2 _ ⟨hn, hr⟩)
  have hw := hs R hanti hg hall
  generalize hm : Nat.find hw = m
  cases m with
  | zero =>
    have hr : (R 0 : Set K).Finite := hm ▸ Nat.find_spec hw
    have hp := part_good hc
    have hpart : part C ≤ R 0 := by
      intro x hx
      exact mem_common.mpr ⟨part_le _ hx, fun M hM ↦
        hM.2 _ hp.1 hp.2 (connected_part C) hx⟩
    have hbot : part C = ⊥ := by
      apply eq_bot_iff.mpr
      intro x hx
      exact (connected_part C).isDiscrete_iff_subsingleton.mp (hr.subset hpart).isDiscrete
        hx (part C).one_mem
    have := tdisconnected_of_part hbot
    exact (hi (profinite_finite hs hc)).elim
  | succ n =>
    let A := part (R n)
    have ha : ClosedNormal A := part_good (hg n)
    have hac : A ≤ C := (part_le (R n)).trans (common_le _ _)
    have hpa : IsPreconnected (A : Set K) := connected_part _
    have hr : (R (n + 1) : Set K).Finite := hm ▸ Nat.find_spec hw
    have hia : (A : Set K).Infinite := by
      intro hf
      have hbot : part (R n) = ⊥ := by
        apply eq_bot_iff.mpr
        intro x hx
        exact hpa.isDiscrete_iff_subsingleton.mp hf.isDiscrete hx A.one_mem
      have := tdisconnected_of_part hbot
      exact Nat.find_min hw (by omega : n < Nat.find hw) (profinite_finite hs (hg n))
    let E := {M : Subgroup K | ∃ (N : Subgroup K) (hN : N.Normal),
      IsClosed (N : Set K) ∧ Rank (n + 1) N ∧ ¬ A ≤ centralMod A N ∧ M = centralMod A N}
    have he (M) (hM : M ∈ E) : MaxKernel A M := by
      obtain ⟨N, hN, hcl, hR, hne, rfl⟩ := hM
      exact simple_mod ha hpa hcl hR
        (fun P hp hr x hx ↦ (mem_common.mp (part_le (R n) hx)).2 _ ⟨hp, hr⟩) hne
    let B := common A E
    have hB : ClosedNormal B := common_good ha (fun M hm ↦ (he M hm).1)
    have hcomm (x : K) (hx : x ∈ B) (y : K) (hy : y ∈ A) : y * x * y⁻¹ * x⁻¹ ∈ R (n + 1) := by
      have hxA := common_le A E hx
      refine mem_common.mpr ⟨C.mul_mem (hc.1.conj_mem _ (hac hxA) y) (C.inv_mem (hac hxA)), ?_⟩
      rintro N ⟨⟨hN, hcl⟩, hR⟩
      have hmod : x ∈ centralMod A N := by
        by_cases h : A ≤ centralMod A N
        · exact h hxA
        · exact (mem_common.mp hx).2 _ ⟨N, hN, hcl, hR, h, rfl⟩
      exact (mem_centralMod.mp hmod).2 _ hy
    have hfin : (B : Set K).Finite := by
      apply habel B hB
      intro x hx y hy
      let f (z : K) := z * x * z⁻¹ * x⁻¹
      have him := hpa.image f (by fun_prop)
      have hsub : f '' (A : Set K) ⊆ R (n + 1) := by
        rintro _ ⟨z, hz, rfl⟩
        exact hcomm x hx z hz
      have hd' : (f '' (A : Set K)).Subsingleton :=
        him.isDiscrete_iff_subsingleton.mp (hr.subset hsub).isDiscrete
      have hxy : f y = 1 := hd' ⟨y, common_le A E hy, rfl⟩ ⟨1, A.one_mem, by simp [f]⟩
      unfold f at hxy
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hxy
      exact hxy.symm
    obtain ⟨N, hn, hdis⟩ := metric_disjoint hs hd ha E he hfin
    exact ⟨A, N, ha, hac, hia, hn, hdis⟩

section Mean

variable {G X Y : Type} [Group G] [MulAction G X] [MulAction G Y]

private def avg (S : Finset X) (f : X → ℚ) : ℚ := (∑ x ∈ S, f x) / S.card

/-- Equivariant maps between finite orbits have equally sized fibers. -/
private theorem avg_map (f : X → Y) (hf : ∀ g : G, ∀ x, f (g • x) = g • f x)
    (x : X) (S : Finset X) (T : Finset Y)
    (hs : ∀ z, z ∈ S ↔ ∃ g : G, g • x = z)
    (ht : ∀ y, y ∈ T ↔ ∃ g : G, g • f x = y)
    (P : Y → ℚ) : avg S (P ∘ f) = avg T P := by
  classical
  let F y := S.filter fun z ↦ f z = y
  have hx : x ∈ F (f x) := Finset.mem_filter.mpr ⟨(hs _).mpr ⟨1, one_smul _ _⟩, rfl⟩
  have hcard (y) (hy : y ∈ T) : (F y).card = (F (f x)).card := by
    obtain ⟨g, rfl⟩ := (ht y).mp hy
    symm
    refine Finset.card_bij' (fun z _ ↦ g • z) (fun z _ ↦ g⁻¹ • z) ?_ ?_ ?_ ?_
    · intro z hz
      obtain ⟨ha, hb⟩ := Finset.mem_filter.mp hz
      obtain ⟨t, rfl⟩ := (hs _).mp ha
      apply Finset.mem_filter.mpr
      exact ⟨(hs _).mpr ⟨g * t, mul_smul _ _ _⟩, by rw [hf, hb]⟩
    · intro z hz
      obtain ⟨ha, hb⟩ := Finset.mem_filter.mp hz
      obtain ⟨t, rfl⟩ := (hs _).mp ha
      apply Finset.mem_filter.mpr
      exact ⟨(hs _).mpr ⟨g⁻¹ * t, mul_smul _ _ _⟩, by rw [hf, hb, inv_smul_smul]⟩
    · exact fun _ _ ↦ inv_smul_smul _ _
    · exact fun _ _ ↦ smul_inv_smul _ _
  have hmaps (z) (hz : z ∈ S) : f z ∈ T := by
    obtain ⟨g, rfl⟩ := (hs z).mp hz
    exact (ht _).mpr ⟨g, (hf g _).symm⟩
  have hsum (Q : Y → ℚ) : (∑ z ∈ S, Q (f z)) = (F (f x)).card * ∑ y ∈ T, Q y := by
    rw [← Finset.sum_fiberwise_of_maps_to hmaps, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro y hy
    change (∑ z ∈ F y, Q (f z)) = _
    rw [Finset.sum_congr rfl (g := fun _ ↦ Q y)
      (fun z hz ↦ congrArg Q (Finset.mem_filter.mp hz).2), Finset.sum_const,
      nsmul_eq_mul, hcard y hy]
  have he : (S.card : ℚ) = (F (f x)).card * (T.card : ℚ) := by
    simpa using hsum (fun _ ↦ 1)
  have hp : ((F (f x)).card : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (Finset.card_pos.mpr ⟨_, hx⟩).ne'
  unfold avg
  simp only [comp_apply, hsum, he, mul_div_mul_left _ _ hp]

variable {Γ : Type} [CommGroup Γ] [MulAction G Γ]

private theorem invariant_mean (φ : Γ → ℚ) (hadd : ∀ x y, φ (x * y) = φ x + φ y)
    (hact : ∀ g : G, ∀ x y : Γ, g • (x * y) = (g • x) * (g • y))
    (hfin : ∀ x : Γ, (MulAction.orbit G x).Finite) :
    ∃ ψ : Γ → ℚ, (∀ x y, ψ (x * y) = ψ x + ψ y) ∧
      (∀ (g : G) (x : Γ), ψ (g • x) = ψ x) ∧
      ∀ x : Γ, (∀ g : G, g • x = x) → ψ x = φ x := by
  classical
  let O (x) := (hfin x).toFinset
  have ho (x z) : z ∈ O x ↔ ∃ g : G, g • x = z := (hfin x).mem_toFinset
  refine ⟨fun x ↦ avg (O x) φ, ?_, ?_, ?_⟩
  · intro x y
    have hpair : (MulAction.orbit G (x,y)).Finite := by
      apply ((hfin x).prod (hfin y)).subset
      rintro _ ⟨g, rfl⟩
      exact ⟨⟨g, rfl⟩, ⟨g, rfl⟩⟩
    let S := hpair.toFinset
    have hs (z) : z ∈ S ↔ ∃ g : G, g • (x,y) = z := hpair.mem_toFinset
    change avg (O (x * y)) φ = avg (O x) φ + avg (O y) φ
    rw [← avg_map (fun p : Γ × Γ ↦ p.1 * p.2) (fun g p ↦ (hact g p.1 p.2).symm)
        (x,y) S _ hs (ho _) φ,
      ← avg_map Prod.fst (fun (g : G) p ↦ rfl) (x,y) S _ hs (ho _) φ,
      ← avg_map Prod.snd (fun (g : G) p ↦ rfl) (x,y) S _ hs (ho _) φ]
    simp only [avg, comp_apply, hadd, Finset.sum_add_distrib, add_div]
  · intro g x
    have he : O (g • x) = O x := by
      ext z
      rw [ho, ho]
      exact ⟨by rintro ⟨t, rfl⟩; exact ⟨t * g, mul_smul _ _ _⟩,
        by rintro ⟨t, rfl⟩; exact ⟨t * g⁻¹, by rw [mul_smul, inv_smul_smul]⟩⟩
    change avg (O (g • x)) φ = avg (O x) φ
    rw [he]
  · intro x hx
    have he : O x = {x} := by
      ext z
      rw [ho, Finset.mem_singleton]
      exact ⟨by rintro ⟨g, rfl⟩; exact hx g, fun h ↦ ⟨1, (one_smul _ _).trans h.symm⟩⟩
    simp [he, avg]

end Mean

section Rational

variable {G Γ : Type} [Group G] [CommGroup Γ] [MulAction G Γ]

private theorem rational_on_char (χ : Γ) (hχ : ¬ IsOfFinOrder χ) :
    ∃ φ : Γ → ℚ, (∀ x y, φ (x * y) = φ x + φ y) ∧ φ χ = 1 := by
  let e : ℤ →+ Additive Γ := {
    toFun := fun n ↦ .ofMul (χ ^ n)
    map_zero' := by simp
    map_add' := by intro m n; simp [zpow_add] }
  have he : Injective e := fun _ _ h ↦
    (injective_zpow_iff_not_isOfFinOrder.mpr hχ) (Additive.ofMul.injective h)
  obtain ⟨f, hf⟩ := (Module.Baer.of_divisible ℚ).extension_property_addMonoidHom e he
    (Int.castRingHom ℚ).toAddMonoidHom
  refine ⟨fun γ ↦ f (.ofMul γ), fun x y ↦ map_add f (.ofMul x) (.ofMul y), ?_⟩
  simpa [e] using DFunLike.congr_fun hf 1

private theorem finite_translates
    (hact : ∀ g : G, ∀ x y : Γ, g • (x * y) = (g • x) * (g • y))
    (hfin : ∀ x : Γ, (MulAction.orbit G x).Finite)
    (χ : Γ) (hχ : ¬ IsOfFinOrder χ) :
    ∃ ψ : Γ → ℚ, (∀ x y, ψ (x * y) = ψ x + ψ y) ∧ ψ χ = 1 ∧
      ∃ J : Set G, J.Finite ∧ ∀ g : G, ∃ t ∈ J, ∀ x : Γ, ψ (g • x) = ψ (t • x) := by
  classical
  obtain ⟨φ, hφ, hφχ⟩ := rational_on_char χ hχ
  let U := MulAction.stabilizer G χ
  have h'u (x : Γ) : (MulAction.orbit U x).Finite := by
    apply (hfin x).subset
    rintro _ ⟨u, rfl⟩
    exact ⟨u.val, rfl⟩
  obtain ⟨ψ, hψ, hu, hχ⟩ := invariant_mean φ hφ (fun u : U ↦ hact u.val) h'u
  refine ⟨ψ, hψ, (hχ χ (fun u ↦ u.property)).trans hφχ, ?_⟩
  choose s hs using fun x : MulAction.orbit G χ ↦ (show ∃ g : G, g • χ = x.val from x.property)
  have : Finite (MulAction.orbit G χ) := (hfin χ).to_subtype
  refine ⟨range (fun x ↦ (s x)⁻¹), finite_range _, fun g ↦ ?_⟩
  let i : MulAction.orbit G χ := ⟨g⁻¹ • χ, g⁻¹, rfl⟩
  have hi : s i • χ = g⁻¹ • χ := hs i
  have hm : g * s i ∈ U := by
    change (g * s i) • χ = χ
    rw [mul_smul, hi, smul_inv_smul]
  refine ⟨_, mem_range_self i, fun x ↦ ?_⟩
  have hh := hu ⟨_, hm⟩ ((s i)⁻¹ • x)
  change ψ ((g * s i) • ((s i)⁻¹ • x)) = _ at hh
  rwa [mul_smul, smul_inv_smul] at hh

private theorem rational_den (T : Set ℚ) (ht : T.Finite) :
    ∃ c : ℕ, 0 < c ∧ ∀ q ∈ T, ∃ z : ℤ, (c : ℚ) * q = (z : ℚ) := by
  classical
  let c := ∏ q ∈ ht.toFinset, q.den
  refine ⟨c, Finset.prod_pos (fun q _ ↦ q.den_pos), fun q hq ↦ ?_⟩
  obtain ⟨a, ha⟩ := show q.den ∣ c from Finset.dvd_prod_of_mem _ (ht.mem_toFinset.mpr hq)
  refine ⟨a * q.num, ?_⟩
  rw [ha, mul_comm q.den, Nat.cast_mul, mul_assoc, Rat.den_mul_eq_num, Int.cast_mul,
    Int.cast_natCast]

private def scaledKernel (G : Type) [Group G] [MulAction G Γ]
    (ψ : Γ → ℚ) (hψ : ∀ x y, ψ (x * y) = ψ x + ψ y)
    (hact : ∀ g : G, ∀ x y : Γ, g • (x * y) = (g • x) * (g • y)) (c k : ℕ) : Subgroup Γ :=
  Subgroup.ofDiv
    {x | ∀ g : G, ∃ z : ℤ, (c : ℚ) * ψ (g • x) = (k : ℚ) * z}
    (by
      refine ⟨1, fun g ↦ ⟨0, ?_⟩⟩
      have h : ψ (g • (1 : Γ)) = ψ (g • 1) + ψ (g • 1) := by
        simpa only [hψ, mul_one] using (congrArg ψ (hact g 1 1))
      simp [show ψ (g • (1 : Γ)) = 0 by linarith])
    (by
      intro x hx y hy g
      obtain ⟨u, hu⟩ := hx g
      obtain ⟨v, hv⟩ := hy g
      refine ⟨u-v, ?_⟩
      rw [← div_eq_mul_inv]
      have h := congrArg ψ (hact g (x/y) y)
      rw [div_mul_cancel, hψ] at h
      rw [Int.cast_sub, mul_sub, ← hu, ← hv, h, mul_add, add_sub_cancel_right])

end Rational

section Dual
open CompactAbelian
variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A] [CompactSpace A]
  [T2Space A]
variable {G : Type} [Group G]

private def polar (M : Subgroup (ContinuousMonoidHom A Circle)) : Subgroup A where
  carrier := {x | ∀ χ ∈ M, χ x = 1}
  one_mem' := fun χ _ ↦ map_one χ
  mul_mem' hx hy χ hχ := by rw [map_mul, hx χ hχ, hy χ hχ, one_mul]
  inv_mem' hx χ hχ := by rw [map_inv, hx χ hχ, inv_one]

omit [IsTopologicalGroup A] [CompactSpace A] [T2Space A] in
private theorem polar_closed (M : Subgroup (ContinuousMonoidHom A Circle)) :
    IsClosed (polar M : Set A) := by
  have : (polar M : Set A) = ⋂ χ ∈ M, {x | χ x = 1} := by ext; simp [polar]
  rw [this]
  exact isClosed_biInter fun χ _ ↦ isClosed_eq χ.continuous continuous_const

private theorem polar_small [MulAction G (ContinuousMonoidHom A Circle)]
    (ψ : ContinuousMonoidHom A Circle → ℚ) (hψ : ∀ x y, ψ (x * y) = ψ x + ψ y)
    (hact : ∀ g : G, ∀ x y : ContinuousMonoidHom A Circle, g • (x * y) = (g • x) * (g • y))
    (J : Set G) (hj : J.Finite)
    (hjt : ∀ g : G, ∃ t ∈ J, ∀ x : ContinuousMonoidHom A Circle, ψ (g • x) = ψ (t • x)) :
    FirstCountableTopology (polar (scaledKernel G ψ hψ hact 1 0)) := by
  classical
  let Γ := ContinuousMonoidHom A Circle
  let M := scaledKernel G ψ hψ hact 1 0
  let C := polar M
  let code (χ : Γ) : J → ℚ := fun t ↦ ψ (t.val • χ)
  have : Finite J := hj.to_subtype
  choose r hr using fun i : range code ↦ i.property
  let f : C → (range code → Circle) := fun x i ↦ r i x
  have hf : Continuous f := continuous_pi fun i ↦ (r i).continuous.comp continuous_subtypeVal
  have hi : Injective f := by
    intro x y he
    have hall (χ : Γ) : χ x = χ y := by
      let i : range code := ⟨code χ, mem_range_self _⟩
      have hm : (χ / r i) ∈ M := by
        intro g
        obtain ⟨t, ht, hte⟩ := hjt g
        have he' : ψ (t • r i) = ψ (t • χ) := congrFun (hr i) ⟨t, ht⟩
        have h := congrArg ψ (hact t (χ / r i) (r i))
        rw [div_mul_cancel, hψ, he'] at h
        refine ⟨0, ?_⟩
        rw [hte, Nat.cast_one, one_mul, Int.cast_zero, mul_zero]
        exact (add_right_cancel (h.symm.trans (zero_add _).symm))
      have hx : χ x / r i x = 1 := x.property _ hm
      have hy : χ y / r i y = 1 := y.property _ hm
      rw [div_eq_one.mp hx, div_eq_one.mp hy]
      exact congrFun he i
    apply Subtype.ext
    by_contra hne
    obtain ⟨χ, hχ⟩ := compactAbelianCharsSeparate A inferInstance inferInstance inferInstance
      (x.val / y.val) (mt div_eq_one.mp hne)
    exact hχ (by rw [map_div, hall χ, div_self'])
  have : CompactSpace C := isCompact_iff_compactSpace.mp (polar_closed M).isCompact
  have : MetrizableSpace C := (hf.isClosedEmbedding hi).isEmbedding.metrizableSpace
  exact inferInstanceAs (FirstCountableTopology C)

/-- A nontrivial connected compact abelian normal subgroup has a nontrivial
first countable part, and that part must meet an essential subgroup infinitely.
The finite group of supposed exceptions is removed by raising a finite set
of detecting characters to a carefully chosen power. -/
private theorem dual_obstruction [MulAction G (ContinuousMonoidHom A Circle)]
    (hact : ∀ g : G, ∀ x y : ContinuousMonoidHom A Circle, g • (x * y) = (g • x) * (g • y))
    (hfin : ∀ x : ContinuousMonoidHom A Circle, (MulAction.orbit G x).Finite)
    (H : Subgroup A)
    (hsmall : ∀ C : Subgroup A, IsClosed (C : Set A) → FirstCountableTopology C →
      (↑(H ⊓ C) : Set A).Finite)
    (hess : ∀ M : Subgroup (ContinuousMonoidHom A Circle),
      (∀ g : G, ∀ x ∈ M, g • x ∈ M) → M ≠ ⊤ → ∃ a ∈ H, a ∈ polar M ∧ a ≠ 1)
    (χ : ContinuousMonoidHom A Circle) (hχ : ¬ IsOfFinOrder χ) : False := by
  classical
  obtain ⟨ψ, hψ, hψχ, J, hj, hjt⟩ := finite_translates hact hfin χ hχ
  let M := scaledKernel G ψ hψ hact 1 0
  let F := H ⊓ polar M
  have : Finite F := (hsmall _ (polar_closed M) (polar_small ψ hψ hact J hj hjt)).to_subtype
  let I := {a : F // a.val ≠ 1}
  choose e he using fun i : I ↦ compactAbelianCharsSeparate A inferInstance inferInstance
    inferInstance i.val.val i.property
  let T := ⋃ i : I, ψ '' MulAction.orbit G (e i)
  have ht : T.Finite := finite_iUnion fun i ↦ (hfin (e i)).image ψ
  obtain ⟨c, hc, hc'⟩ := rational_den T ht
  let k := Nat.card F * c + 1
  have hk : c < k := Nat.lt_succ_of_le (Nat.le_mul_of_pos_left c Nat.card_pos)
  let L := scaledKernel G ψ hψ hact c k
  have hl : ∀ g : G, ∀ x ∈ L, g • x ∈ L := by
    intro g x hx b
    rw [← mul_smul]
    exact hx (b * g)
  have hne : L ≠ ⊤ := by
    intro h
    have hχL : χ ∈ L := h.symm ▸ Subgroup.mem_top χ
    obtain ⟨z, hz⟩ := hχL 1
    rw [one_smul, hψχ, mul_one] at hz
    have hzi : (c : ℤ) = (k : ℤ) * z := by exact_mod_cast hz
    have hd : k ∣ c := by exact_mod_cast (show (k : ℤ) ∣ c from ⟨z, hzi⟩)
    exact hk.not_ge (Nat.le_of_dvd hc hd)
  obtain ⟨a, ha, hL, ha1⟩ := hess L hl hne
  have haM : a ∈ polar M := by
    intro γ hγ
    apply hL γ
    intro g
    obtain ⟨z, hz⟩ := hγ g
    simp only [Nat.cast_one, one_mul, Nat.cast_zero, zero_mul] at hz
    exact ⟨0, by rw [hz, mul_zero, Int.cast_zero, mul_zero]⟩
  let i : I := ⟨⟨a, ha, haM⟩, ha1⟩
  have hp (g : G) (n : ℕ) : ψ (g • (e i ^ n)) = (n : ℚ) * ψ (g • e i) := by
    induction n with
    | zero =>
      have h := congrArg ψ (hact g 1 1)
      rw [mul_one, hψ] at h
      rw [pow_zero, Nat.cast_zero, zero_mul]
      exact add_right_cancel (h.symm.trans (zero_add _).symm)
    | succ n ih => rw [pow_succ, hact, hψ, ih, Nat.cast_succ, add_mul, one_mul]
  have hpow : e i ^ k ∈ L := by
    intro g
    obtain ⟨z, hz⟩ := hc' _ (mem_iUnion.mpr ⟨i, g • e i, ⟨g, rfl⟩, rfl⟩)
    exact ⟨z, by rw [hp, ← hz, mul_left_comm]⟩
  have heq : a ^ Nat.card F = 1 :=
    congrArg Subtype.val (pow_card_eq_one' (x := i.val))
  have hk' : a ^ k = a := by simp [k, pow_succ, pow_mul, heq]
  apply he i
  have h := hL _ hpow
  rw [ContinuousMonoidHom.pow_apply, ← map_pow, hk'] at h
  exact h

end Dual

omit [IsTopologicalGroup K] [T2Space K] in
private theorem eventually_small (s : ℕ → Subgroup K) (hs : Antitone s)
    (hc : ∀ n, ClosedNormal (s n)) (U : Set K) (hU : IsOpen U)
    (h : (↑(⨅ n, s n) : Set K) ⊆ U) : ∀ᶠ n in atTop, (s n : Set K) ⊆ U := by
  have hdisj : Disjoint Uᶜ (⋂ n, (s n : Set K)) := by
    refine disjoint_left.mpr fun x hx hxs ↦ hx (h ?_)
    exact Subgroup.mem_iInf.mpr (mem_iInter.mp hxs)
  obtain ⟨n, hn⟩ := hU.isClosed_compl.isCompact.elim_directed_family_closed _
    (fun i ↦ (hc i).2) hdisj (fun i j ↦
      ⟨max i j, hs (le_max_left i j), hs (le_max_right i j)⟩)
  filter_upwards [eventually_ge_atTop n] with m hm x hx
  exact by_contra fun hxu ↦ disjoint_left.mp hn hxu (hs hm hx)

/-- Near the identity the descending sequence can be cut down to closed normal
subgroups converging to the identity, even when its intersection is finite. -/
private theorem cut_tail (s : ℕ → Subgroup K) (hs : Antitone s)
    (hc : ∀ n, ClosedNormal (s n)) (hfin : (↑(⨅ n, s n) : Set K).Finite)
    (hi : ∀ n, (s n : Set K).Infinite) :
    ∃ t : ℕ → Subgroup K, Antitone t ∧ (∀ n, ClosedNormal (t n)) ∧
      (∀ n, t n ≠ ⊥) ∧ (⨅ n, t n) = ⊥ := by
  let S : Set K := ↑(⨅ n, s n)
  let U := (S \ {1})ᶜ
  have hu : U ∈ 𝓝 (1 : K) :=
    (hfin.sdiff (t := {1})).isClosed.isOpen_compl.mem_nhds (by simp)
  have hprod : Tendsto (fun p : K × K ↦ p.1 * p.2⁻¹) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    rw [← nhds_prod_eq]
    simpa using (show Continuous fun p : K × K ↦ p.1 * p.2⁻¹ by fun_prop).tendsto (1, 1)
  obtain ⟨B, hB, C, hC, hbc⟩ := mem_prod_iff.mp (hprod hu)
  obtain ⟨W, hw, hcl, hwc⟩ := exists_mem_nhds_isClosed_subset (inter_mem hB hC)
  let V := {x : K | ∀ g : K, g * x * g⁻¹ ∈ W}
  have hv : V ∈ 𝓝 (1 : K) := by
    obtain ⟨T, ht, hT⟩ := TbeOp0898.exists_conj_mem_of_countablyCompact hw
    exact mem_of_superset ht fun x hx g ↦ hT g x hx
  have hvw : V ⊆ W := fun x hx ↦ by simpa using hx 1
  have hvc : IsClosed V := by
    have he : V = ⋂ g : K, (fun x ↦ g * x * g⁻¹) ⁻¹' W := by ext; simp [V]
    rw [he]
    exact isClosed_iInter fun g ↦ hcl.preimage (by fun_prop)
  have hsmall : ∀ x ∈ V, ∀ y ∈ V, x * y⁻¹ ∈ U := fun x hx y hy ↦
    hbc (mk_mem_prod (hwc (hvw hx)).1 (hwc (hvw hy)).2)
  have hv1 := mem_of_mem_nhds hv
  have hcap : S ∩ V ⊆ {1} := by
    rintro x ⟨hx, hxv⟩
    by_contra hne
    exact hsmall x hxv 1 hv1 (by simpa using (show x ∈ S \ {1} from ⟨hx, hne⟩))
  let R := (fun p : K × K ↦ p.1 * p.2⁻¹) '' (V ×ˢ V)
  have hR : IsClosed R :=
    ((hvc.prod hvc).isCompact.image (show Continuous fun p : K × K ↦ p.1 * p.2⁻¹ by
      fun_prop)).isClosed
  have hSO : S ⊆ interior V ∪ Rᶜ := by
    intro x hx
    by_cases hxR : x ∈ R
    · obtain ⟨⟨y, z⟩, hyz, rfl⟩ := hxR
      have he : y * z⁻¹ = 1 := by
        by_contra h
        exact hsmall _ hyz.1 _ hyz.2 ⟨hx, h⟩
      exact .inl (show y * z⁻¹ ∈ interior V by rw [he]; exact mem_interior_iff_mem_nhds.mpr hv)
    · exact .inr hxR
  obtain ⟨n, hn⟩ := eventually_atTop.mp (eventually_small s hs hc _
    (isOpen_interior.union hR.isOpen_compl) hSO)
  have hmul (i : ℕ) (x y : K) (hx : x ∈ (s (n+i) : Set K) ∩ V) (hy : y ∈ (s (n+i) : Set K) ∩ V) :
      x * y⁻¹ ∈ (s (n+i) : Set K) ∩ V := by
    have hm := (s (n+i)).mul_mem hx.1 ((s (n+i)).inv_mem hy.1)
    refine ⟨hm, interior_subset ((hn _ (Nat.le_add_right n i) hm).resolve_right ?_)⟩
    exact fun h ↦ h ⟨(x, y), ⟨hx.2, hy.2⟩, rfl⟩
  let t (i : ℕ) : Subgroup K := {
    carrier := (s (n+i) : Set K) ∩ V
    one_mem' := ⟨(s _).one_mem, hv1⟩
    inv_mem' := fun {x} hx ↦ by simpa using hmul i 1 x ⟨(s _).one_mem, hv1⟩ hx
    mul_mem' := fun {x y} hx hy ↦ by
      have hy' := hmul i 1 y ⟨(s _).one_mem, hv1⟩ hy
      simpa using hmul i x _ hx hy' }
  refine ⟨t, fun i j hij x hx ↦ ⟨hs (Nat.add_le_add_left hij n) hx.1, hx.2⟩,
    fun i ↦ ⟨?_, (hc (n+i)).2.inter hvc⟩, fun i ↦ ?_, ?_⟩
  · constructor
    intro x hx g
    refine ⟨(hc _).1.conj_mem _ hx.1 _, fun a ↦ ?_⟩
    simpa only [mul_inv_rev, mul_assoc] using hx.2 (a * g)
  · have : Infinite (s (n+i)) := (hi _).to_subtype
    let f := Infinite.natEmbedding (s (n+i))
    obtain ⟨a, b, hab, hq, _⟩ := TbeOp0898.exists_lt_mem_of_countablyCompact
      (fun j ↦ (f j).val) hv
    intro he
    have hx : (f a).val⁻¹ * (f b).val ∈ t i :=
      ⟨(s _).mul_mem ((s _).inv_mem (f a).property) (f b).property, hq⟩
    rw [he, Subgroup.mem_bot, inv_mul_eq_one] at hx
    exact hab.ne (f.injective (Subtype.ext hx))
  · apply eq_bot_iff.mpr
    intro x hx
    rw [Subgroup.mem_iInf] at hx
    exact hcap ⟨Subgroup.mem_iInf.mpr fun i ↦ hs (Nat.le_add_left i n) (hx i).1, (hx 0).2⟩

private theorem nontrivial_seq {G : Type} [Group G] [TopologicalSpace G] [T2Space G]
    (x : ℕ → G) (hx : ∀ n, x n ≠ 1) (ht : Tendsto x atTop (𝓝 1)) :
    HasNontrivialConvergentSequence G := by
  have hi : (range x).Infinite := by
    intro h
    obtain ⟨i, he⟩ := h.isClosed.mem_of_tendsto ht
      (Eventually.of_forall fun n ↦ mem_range_self n)
    exact hx i he
  let y := hi.natEmbedding
  let z (n) := (y n).val
  have hz : Injective z := Subtype.val_injective.comp y.injective
  refine ⟨⟨z, 1, hz, ?_⟩⟩
  rw [← Nat.cofinite_eq_atTop] at ht ⊢
  intro U hU
  have hfin := mem_cofinite.mp (show x ⁻¹' U ∈ cofinite from ht hU)
  apply mem_cofinite.mpr
  apply ((hfin.image x).preimage hz.injOn).subset
  intro i hi
  obtain ⟨j, hj⟩ := (y i).property
  refine ⟨j, ?_, hj⟩
  change z i ∉ U at hi
  change x j ∉ U
  rwa [hj]

private def EssentialRange {G : Type} [Group G] (f : G →* K) : Prop :=
  ∀ N : Subgroup K, ClosedNormal N → N ≠ ⊥ → ∃ g, f g ∈ N ∧ g ≠ 1

omit [CompactSpace K] in
private theorem essential_range {G : Type} [Group G] [TopologicalSpace G] (f : G →* K)
    (hf : Continuous f) (hd : DenseRange f) (hm : IsMinimalGroup G) : EssentialRange f := by
  intro N hN hn
  have := hN.1
  by_contra! h
  exact TbeOp1153.not_isMinimalGroup_of_closedSubgroup f hf hd N hN.2 hn h hm

private theorem stops_of_no_seq {G : Type} [Group G] [TopologicalSpace G] [T2Space G]
    (f : G →* K) (hf : IsEmbedding f) (he : EssentialRange f)
    (hn : ¬ HasNontrivialConvergentSequence G) : Stops K := by
  intro s hs hc hfin
  by_contra! hi
  obtain ⟨t, ht, hct, hne, hbot⟩ := cut_tail s hs hc hfin hi
  choose x hx hx1 using fun n ↦ he (t n) (hct n) (hne n)
  apply hn
  apply nontrivial_seq x hx1
  rw [hf.tendsto_nhds_iff, map_one]
  intro U hU
  obtain ⟨V, hVU, hv, hv1⟩ := mem_nhds_iff.mp hU
  have hv' : (↑(⨅ n, t n) : Set K) ⊆ V := by simpa [hbot] using hv1
  change ∀ᶠ n in atTop, f (x n) ∈ U
  filter_upwards [eventually_small t ht hct V hv hv'] with n hn
  exact hVU (hn (hx n))

open CompactAbelian

omit [CompactSpace K] [T2Space K] in
private theorem small_trace {G B : Type} [Group G] [TopologicalSpace G] [T2Space G]
    [TopologicalSpace B] [CompactSpace B] [FirstCountableTopology B]
    (f : G →* K) (hf : IsEmbedding f) (hn : ¬ HasNontrivialConvergentSequence G)
    (j : B → K) (hj : Continuous j) (hi : Injective j) :
    {x : B | j x ∈ f.range}.Finite := by
  by_contra h
  let s := {x : B | j x ∈ f.range}
  have : Infinite s := (show s.Infinite from h).to_subtype
  let e := Infinite.natEmbedding s
  choose a ha using fun n ↦ (show ∃ z : G, f z = j (e n).val from (e n).property)
  obtain ⟨b, u, hu, hlim⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ (e n).val)
  have hlim' : Tendsto (fun n ↦ f (a (u n))) atTop (𝓝 (j b)) := by
    simp_rw [ha]
    exact (hj.tendsto b).comp hlim
  apply hn
  apply nontrivial_seq (fun n ↦ (a (u n))⁻¹ * a (u (n + 1)))
  · intro n h
    have he := congrArg f (inv_mul_eq_one.mp h)
    rw [ha, ha] at he
    exact (Nat.ne_of_lt (Nat.lt_succ_self n))
      (hu.injective (e.injective (Subtype.ext (hi he))))
  · rw [hf.tendsto_nhds_iff, map_one]
    simpa only [comp_def, map_mul, map_inv, inv_mul_cancel] using
      hlim'.inv.mul (hlim'.comp (tendsto_add_atTop_nat 1))

private theorem char_infinite {B : Type} [CommGroup B] [TopologicalSpace B]
    [PreconnectedSpace B] (χ : ContinuousMonoidHom B Circle) (b : B) (hb : χ b ≠ 1) :
    ¬ IsOfFinOrder χ := by
  intro h
  obtain ⟨n, hn, he⟩ := h.exists_pow_eq_one
  have ho : IsOfFinOrder (circleRootGen n) := isOfFinOrder_iff_pow_eq_one.mpr
    ⟨n, hn, mem_circleRoots.mp (circleRootGen_mem hn.ne')⟩
  have hfin : (range χ).Finite := by
    have : Finite (Subgroup.zpowers (circleRootGen n)) := ho.finite_zpowers
    apply (Set.toFinite (Subgroup.zpowers (circleRootGen n) : Set Circle)).subset
    rintro _ ⟨x, rfl⟩
    obtain ⟨m, hm⟩ := exists_eq_circleRootGen_zpow hn.ne' (z := χ x)
      (by rw [← ContinuousMonoidHom.pow_apply, he]; rfl)
    exact ⟨m, hm.symm⟩
  have hs : (range χ).Subsingleton :=
    (isPreconnected_range χ.continuous).isDiscrete_iff_subsingleton.mp hfin.isDiscrete
  exact hb (hs (mem_range_self b) ⟨1, map_one χ⟩)

private theorem no_infinite_abelian {G : Type} [Group G] [TopologicalSpace G] [T2Space G]
    (f : G →* K) (hf : IsEmbedding f) (he : EssentialRange f)
    (hn : ¬ HasNontrivialConvergentSequence G) (hs : Stops K) :
    AbelianNormalFinite K := by
  classical
  intro C hc hcomm
  by_contra h
  let A := part C
  have ha : ClosedNormal A := part_good hc
  have hne : ¬ (A : Set K) ⊆ {1} := by
    intro h
    have := tdisconnected_of_part (show part C = ⊥ from eq_bot_iff.mpr h)
    exact ‹¬ (C : Set K).Finite› (profinite_finite hs hc)
  obtain ⟨x, hx, hx1⟩ := Set.not_subset.mp hne
  let a : A := ⟨x, hx⟩
  have ha1 : a ≠ 1 := fun h ↦ hx1 (congrArg Subtype.val h)
  have : A.Normal := ha.1
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.2.isCompact
  have : PreconnectedSpace A := isPreconnected_iff_preconnectedSpace.mp (connected_part C)
  let : CommGroup A := { (inferInstance : Group A) with
    mul_comm := fun u v ↦ Subtype.ext
      (hcomm _ (part_le C u.property) _ (part_le C v.property)) }
  obtain ⟨χ, hχ⟩ := compactAbelianCharsSeparate A inferInstance inferInstance inferInstance a ha1
  let ρ (g : K) : ContinuousMonoidHom A A :=
    ⟨(MulAut.conjNormal g : MulAut A).toMonoidHom,
      Continuous.subtype_mk (show Continuous fun z : A ↦ g * z.val * g⁻¹ by fun_prop) _⟩
  let Γ := ContinuousMonoidHom A Circle
  let : MulAction K Γ := {
    smul := fun g γ ↦ γ.comp (ρ g⁻¹)
    one_smul := by
      intro γ
      apply ContinuousMonoidHom.ext
      intro x
      change γ (MulAut.conjNormal (1 : K)⁻¹ x) = γ x
      simp
    mul_smul := by
      intro g t γ
      apply ContinuousMonoidHom.ext
      intro x
      change γ (MulAut.conjNormal (g * t)⁻¹ x) =
        γ (MulAut.conjNormal t⁻¹ (MulAut.conjNormal g⁻¹ x))
      rw [mul_inv_rev, map_mul]
      rfl }
  have hact (g : K) (u v : Γ) : g • (u * v) = (g • u) * (g • v) := rfl
  have hfin (γ : Γ) : (MulAction.orbit K γ).Finite := by
    have : DiscreteTopology Γ := inferInstanceAs (DiscreteTopology (PontryaginDual A))
    apply IsCompact.finite_of_discrete
    change IsCompact (range (fun g : K ↦ g • γ))
    apply isCompact_range
    apply ContinuousMonoidHom.continuous_of_continuous_uncurry
    apply γ.continuous.comp
      (show Continuous (fun p : K × A ↦ ρ p.1⁻¹ p.2) from
        Continuous.subtype_mk (show Continuous fun p : K × A ↦ p.1⁻¹ * p.2.val * (p.1⁻¹)⁻¹ by
          fun_prop) _)
  let H := f.range.comap A.subtype
  apply dual_obstruction hact hfin H _ _ χ (char_infinite χ a hχ)
  · intro B hb hb'
    have : CompactSpace B := isCompact_iff_compactSpace.mp hb.isCompact
    have hfin := small_trace f hf hn (fun x : B ↦ x.val.val) (by fun_prop)
      (Subtype.val_injective.comp Subtype.val_injective)
    apply (hfin.image Subtype.val).subset
    intro y hy
    exact ⟨⟨y, hy.2⟩, hy.1, rfl⟩
  · intro M hm hne
    let P := (polar M).map A.subtype
    have hp : ClosedNormal P := by
      refine ⟨?_, ((polar_closed M).isCompact.image continuous_subtypeVal).isClosed⟩
      constructor
      rintro _ ⟨y, hy, rfl⟩ g
      refine ⟨MulAut.conjNormal g y, ?_, rfl⟩
      intro γ hγ
      have h := hy _ (hm g⁻¹ γ hγ)
      change γ (ρ (g⁻¹)⁻¹ y) = 1 at h
      rw [inv_inv] at h
      exact h
    have hpne : P ≠ ⊥ := by
      intro h
      apply hne
      apply eq_top_iff.mpr
      intro γ _
      apply TbeOp0898.mem_of_separating
      intro y hy
      have hy' : y.val ∈ P := ⟨y, hy, rfl⟩
      rw [h] at hy'
      exact Subtype.ext hy'
    obtain ⟨g, hg, hg1⟩ := he P hp hpne
    obtain ⟨y, hy, hy'⟩ := hg
    refine ⟨y, ⟨g, hy'.symm⟩, hy, ?_⟩
    rintro rfl
    exact hg1 (hf.injective (hy'.symm.trans (map_one f).symm))

private theorem force_first_countable
    (hb : ∀ x : K, x ≠ 1 → ∃ (N : Subgroup K) (n : ℕ), N.Normal ∧ IsClosed (N : Set K) ∧
      IsGδ (N : Set K) ∧ x ∉ N ∧ Rank n N)
    (hs : Stops K) (ha : AbelianNormalFinite K) : FirstCountableTopology K := by
  have hd : Separates K := by
    intro x hx
    obtain ⟨N, _, hn, hc, hg, he, _⟩ := hb x hx
    exact ⟨N, ⟨⟨hn, hc⟩, hg⟩, he⟩
  have hb' : ∀ x : K, x ≠ 1 → ∃ (N : Subgroup K) (n : ℕ),
      ClosedNormal N ∧ x ∉ N ∧ Rank n N := by
    intro x hx
    obtain ⟨N, n, hn, hc, _, he, hr⟩ := hb x hx
    exact ⟨N, n, ⟨hn, hc⟩, he, hr⟩
  obtain ⟨N, hn, hf⟩ := exists_finite_kernel hs ha
    (fun C hc ↦ extract_metric hs hd hb' ha C hc.1)
  obtain ⟨M, hm, he⟩ := metric_avoid hd (hf.sdiff (t := {1})).isCompact (fun h ↦ h.2 rfl)
  have heq : (N : Set K) ∩ M = {1} := by
    refine Subset.antisymm (fun x hx ↦ by_contra fun h ↦
      disjoint_left.mp he ⟨hx.1, h⟩ hx.2) (singleton_subset_iff.mpr ⟨N.one_mem, M.one_mem⟩)
  have hg : IsGδ ({1} : Set K) := heq ▸ hn.2.inter hm.2
  apply firstCountableTopology_of_regularSpace_of_isGδ_closure
  · intro x
    have heq : closure {x} = (fun y ↦ y * x⁻¹) ⁻¹' ({1} : Set K) := by
      ext y
      simp
    rw [heq]
    exact hg.preimage (by fun_prop)
  · exact fun _ ↦ ⟨univ, univ_mem, isCompact_univ.isCountablyCompact⟩

/-- An infinite group embedded as a dense minimal subgroup of a compact
Hausdorff group contains an injective convergent sequence. -/
theorem sequence_of_dense_minimal {G : Type} [Group G] [TopologicalSpace G] [Infinite G]
    (hm : IsMinimalGroup G) (f : G →* K) (hf : IsEmbedding f) (hd : DenseRange f) :
    HasNontrivialConvergentSequence G := by
  have := hm.2.1
  by_contra hn
  have he := essential_range f hf.continuous hd hm
  have hs := stops_of_no_seq f hf he hn
  have ha := no_infinite_abelian f hf he hn hs
  have := force_first_countable bounded_kernel hs ha
  exact (Set.infinite_range_of_injective hf.injective)
    (small_trace f hf hn id continuous_id injective_id)

/-- Every infinite countably compact minimal group contains an injective convergent sequence. -/
theorem op0242 :
    TopologicalGroups.DikranjanShakhmatovCountablyCompactMinimalHasConvSeq := by
  intro G _ _ hi hm hcc
  have := hm.1
  have := hm.2.1
  obtain ⟨K, _, _, _, _, _, f, hf, hd⟩ := TbeOp0898.exists_compact_completion G
  exact sequence_of_dense_minimal hm f hf hd

/-- The same conclusion for totally minimal groups follows by using the identity map. -/
theorem op1576 :
    RecentProgress3Part1.CountablyCompactTotallyMinimalGroupHasConvSeq := by
  intro G _ t hi hcc hm
  apply op0242 G hi _ hcc
  refine ⟨hm.1, hm.2.1, ?_⟩
  intro t' ht hg hT
  have ho := @hm.2.2 G _ t' (MonoidHom.id G) hg hT (continuous_id_iff_le.mpr ht)
    surjective_id
  apply le_antisymm _ ht
  intro U hU
  simpa only [MonoidHom.coe_id, image_id] using ho U hU

end TopologyByExample.OpenProblems.Solutions.MinimalSequence

end
end _Consolidated_001

-- Source: TreeLike/PeriodicPointFree/TopTools.lean
section _Consolidated_002

/-!
# General-topology tools for tree-like continua

This file collects facts about spaces with tree covers (`HasTreeCovers`) used to recognise
tree-like continua.

* `hasTreeCovers_of_separating`: a compact metrizable space has tree covers if it carries a
  sequence of continuous surjections onto Hausdorff spaces with tree covers, each factoring
  through the next, which together separate points. A single map far enough along the sequence
  has all its fibres inside members of a given open cover, and a tree cover of its target pulls
  back.
* `connectedSpace_of_hasTreeRefinements`: a nonempty space with tree refinements is connected.
* `hasTreeCovers_of_isClosed`: a closed connected subset of a space with tree covers has tree
  covers.
* `image_iInter_range_iterate`, `isClosed_iInter_range_iterate`,
  `isConnected_iInter_range_iterate`: for a self-map `f` of a compact Hausdorff space, the
  intersection of the ranges of the iterates of `f` is closed, is mapped onto itself by `f`, and
  is connected when the space is.
* `isTreeLikeContinuum_of_hasTreeCovers`: a nontrivial compact metrizable Hausdorff space with
  tree covers is a tree-like continuum in the sense of the catalogue.
* `not_all_three_of_ppf`: a self-map without periodic points of a tree-like continuum, restricted
  to the intersection of the ranges of its iterates, becomes a surjection without periodic points
  of a tree-like continuum, so it settles negatively the three catalogue forms of the
  periodic-point question for tree-like continua.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Connectedness -/

section Connected

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty space with tree covers is connected. -/
theorem connectedSpace_of_hasTreeCovers [Nonempty X] (h : HasTreeCovers X) : ConnectedSpace X := by
  refine connectedSpace_iff_clopen.mpr ⟨‹_›, fun s hs ↦ ?_⟩
  have hWo : ∀ i, IsOpen (![s, sᶜ] i) := by
    intro i
    fin_cases i
    · exact hs.isOpen
    · exact hs.isClosed.isOpen_compl
  have hWc : ⋃ i, ![s, sᶜ] i = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ s
    · exact ⟨0, hx⟩
    · exact ⟨1, hx⟩
  obtain ⟨ι, _, G, U, hT, hR⟩ := h 2 ![s, sᶜ] hWo hWc
  have hside : ∀ j, U j ⊆ s ∨ U j ⊆ sᶜ := by
    intro j
    obtain ⟨i, hi⟩ := hR j
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr hi
  have hadj : ∀ a b, G.Adj a b → U a ⊆ s → U b ⊆ s := by
    intro a b hab ha
    obtain ⟨x, hxa, hxb⟩ := (hT.adj_iff a b hab.ne).mp hab
    rcases hside b with hb | hb
    · exact hb
    · exact absurd (ha hxa) (hb hxb)
  have hreach : ∀ a b (_ : G.Walk a b), U a ⊆ s → U b ⊆ s := by
    intro a b w
    induction w with
    | nil => exact id
    | cons h _ ih => exact fun ha ↦ ih (hadj _ _ h ha)
  have : Nonempty ι := hT.isTree.connected.nonempty
  obtain ⟨j₀⟩ := this
  rcases hside j₀ with h₀ | h₀
  · right
    refine eq_univ_of_univ_subset ?_
    rw [← hT.iUnion_eq]
    refine iUnion_subset fun j ↦ ?_
    obtain ⟨w⟩ := hT.isTree.connected.preconnected j₀ j
    exact hreach _ _ w h₀
  · left
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hx' : x ∈ ⋃ j, U j := by rw [hT.iUnion_eq]; trivial
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    rcases hside j with hjs | hjs
    · obtain ⟨w⟩ := hT.isTree.connected.preconnected j j₀
      obtain ⟨y, hy⟩ := hT.nonempty j₀
      exact h₀ hy (hreach _ _ w hjs hy)
    · exact hjs hj hx

/-- A nonempty space with tree refinements is connected. -/
theorem connectedSpace_of_hasTreeRefinements [Nonempty X] (h : HasTreeRefinements X) :
    ConnectedSpace X :=
  connectedSpace_of_hasTreeCovers (hasTreeCovers_of_hasTreeRefinements h)

end Connected

/-- A nontrivial compact metrizable Hausdorff space with tree covers is a tree-like continuum in
the sense of the catalogue. -/
theorem isTreeLikeContinuum_of_hasTreeCovers {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [MetrizableSpace X] [Nontrivial X] (h : HasTreeCovers X) :
    TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X :=
  have hr := hasTreeRefinements_of_treeCovers h
  ⟨⟨⟨inferInstance, inferInstance, connectedSpace_of_hasTreeRefinements hr, inferInstance⟩,
    inferInstance⟩, hr⟩

/-! ### The eventual image of a self-map -/

section Iterate

variable {X : Type*}

/-- The range of `f^[k + 1]` lies in the range of `f^[k]`. -/
theorem range_iterate_succ_subset (f : X → X) (k : ℕ) :
    Set.range (f^[k + 1]) ⊆ Set.range (f^[k]) := by
  rw [Function.iterate_succ]
  exact range_comp_subset_range _ _

/-- The ranges of the iterates of a self-map decrease. -/
theorem antitone_range_iterate (f : X → X) : Antitone fun k ↦ Set.range (f^[k]) :=
  antitone_nat_of_succ_le (range_iterate_succ_subset f)

/-- `f` maps the range of `f^[k]` onto the range of `f^[k + 1]`. -/
theorem image_range_iterate (f : X → X) (k : ℕ) :
    f '' Set.range (f^[k]) = Set.range (f^[k + 1]) := by
  rw [Function.iterate_succ', range_comp]

variable [TopologicalSpace X]

/-- In a compact Hausdorff space, the intersection of the ranges of the iterates of a continuous
self-map is closed. -/
theorem isClosed_iInter_range_iterate [CompactSpace X] [T2Space X] (f : C(X, X)) :
    IsClosed (⋂ k, Set.range (f^[k])) :=
  isClosed_iInter fun k ↦ (isCompact_range (f.continuous.iterate k)).isClosed

/-- In a compact Hausdorff space, a continuous self-map maps the intersection of the ranges of
its iterates onto itself. -/
theorem image_iInter_range_iterate [CompactSpace X] [T2Space X] (f : C(X, X)) :
    f '' (⋂ k, Set.range (f^[k])) = ⋂ k, Set.range (f^[k]) := by
  apply Subset.antisymm
  · refine (image_iInter_subset _ _).trans fun y hy ↦ mem_iInter.mpr fun k ↦ ?_
    have hk := mem_iInter.mp hy k
    rw [image_range_iterate] at hk
    exact range_iterate_succ_subset f k hk
  · intro y hy
    have hcl : ∀ k, IsClosed (f ⁻¹' {y} ∩ Set.range (f^[k])) := fun k ↦
      (isClosed_singleton.preimage f.continuous).inter
        (isCompact_range (f.continuous.iterate k)).isClosed
    have hne : ∀ k, (f ⁻¹' {y} ∩ Set.range (f^[k])).Nonempty := by
      intro k
      obtain ⟨x, hx, hfx⟩ : y ∈ f '' Set.range (f^[k]) := by
        rw [image_range_iterate]
        exact mem_iInter.mp hy (k + 1)
      exact ⟨x, hfx, hx⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun k ↦ f ⁻¹' {y} ∩ Set.range (f^[k]))
      (fun k ↦ inter_subset_inter_right _ (range_iterate_succ_subset f k))
      hne (hcl 0).isCompact hcl
    exact ⟨x, mem_iInter.mpr fun k ↦ (mem_iInter.mp hx k).2, (mem_iInter.mp hx 0).1⟩

/-- In a compact connected Hausdorff space, the intersection of the ranges of the iterates of a
continuous self-map is connected. -/
theorem isConnected_iInter_range_iterate [CompactSpace X] [T2Space X] [ConnectedSpace X]
    (f : C(X, X)) : IsConnected (⋂ k, Set.range (f^[k])) :=
  CompactLimits.isConnected_iInter _ (antitone_range_iterate f)
    (fun k ↦ isCompact_range (f.continuous.iterate k))
    (fun k ↦ (isCompact_range (f.continuous.iterate k)).isClosed)
    (fun k ↦ isConnected_range (f.continuous.iterate k))

end Iterate

/-! ### Separating sequences of maps -/

/-- A compact metrizable space has tree covers if it carries a sequence of continuous surjections
`σ k` onto Hausdorff spaces with tree covers such that `σ (k + 1)` determines `σ k` and the maps
together separate points: some `σ k` has every fibre inside a member of a given finite open
cover, and a tree cover of its target refining the images of that cover pulls back. -/
theorem hasTreeCovers_of_separating {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {T : ℕ → Type*} [∀ k, TopologicalSpace (T k)] [∀ k, T2Space (T k)]
    (σ : ∀ k, C(X, T k)) (hsurj : ∀ k, Function.Surjective (σ k))
    (hmono : ∀ k x x', σ (k + 1) x = σ (k + 1) x' → σ k x = σ k x')
    (hsep : ∀ x x', x ≠ x' → ∃ k, σ k x ≠ σ k x')
    (htree : ∀ k, HasTreeCovers (T k)) : HasTreeCovers X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  intro n W hWo hWc
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hWo (by rw [hWc])
  let F : ℕ → Set (X × X) := fun k ↦ {p | σ k p.1 = σ k p.2}
  have hFmono : Antitone F := antitone_nat_of_succ_le fun k p hp ↦ hmono k p.1 p.2 hp
  have hFcl : ∀ k, IsClosed (F k) := fun k ↦
    isClosed_eq ((σ k).continuous.comp continuous_fst) ((σ k).continuous.comp continuous_snd)
  have hO : IsOpen {p : X × X | dist p.1 p.2 < δ} :=
    isOpen_lt (continuous_fst.dist continuous_snd) continuous_const
  have hsub : (⋂ k, F k) ⊆ {p : X × X | dist p.1 p.2 < δ} := by
    intro p hp
    by_cases he : p.1 = p.2
    · simp [he, hδ]
    · obtain ⟨k, hk⟩ := hsep _ _ he
      exact absurd (mem_iInter.mp hp k) hk
  obtain ⟨k, hk⟩ := exists_subset_nhds_of_isCompact' hFmono.directed_ge
    (fun k ↦ (hFcl k).isCompact) hFcl (hO.mem_nhdsSet.mpr hsub)
  have hfib : ∀ x, ∃ i, ∀ x', σ k x' = σ k x → x' ∈ W i := by
    intro x
    obtain ⟨i, hi⟩ := hball x (mem_univ x)
    exact ⟨i, fun x' hx' ↦ hi (hk (show (x', x) ∈ F k from hx'))⟩
  let V : Fin n → Set (T k) := fun i ↦ (σ k '' (W i)ᶜ)ᶜ
  have hVo : ∀ i, IsOpen (V i) := fun i ↦
    ((σ k).continuous.isClosedMap _ (hWo i).isClosed_compl).isOpen_compl
  have hVc : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun t ↦ ?_
    obtain ⟨x, rfl⟩ := hsurj k t
    obtain ⟨i, hi⟩ := hfib x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rintro ⟨x', hx', he⟩
    exact hx' (hi x' he)
  obtain ⟨ι, hι, G, U, hT, hR⟩ := htree k n V hVo hVc
  refine ⟨ι, hι, G, fun j ↦ σ k ⁻¹' U j, hT.preimage (σ k).continuous (hsurj k), fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hR j
  refine ⟨i, fun x hx ↦ ?_⟩
  by_contra hxW
  exact hi hx ⟨x, hxW, rfl⟩

/-! ### Closed connected subsets -/

/-- A closed connected subset of a space with tree covers has tree covers: extend an open cover of
the subset by the complement, refine it by a tree cover, and keep the traces of the members that
meet the subset. The new nerve is a subgraph of the old tree, and it is connected because the
subset is. -/
theorem hasTreeCovers_of_isClosed {X : Type*} [TopologicalSpace X] (h : HasTreeCovers X)
    {C : Set X} (hC : IsClosed C) (hconn : IsConnected C) : HasTreeCovers C := by
  classical
  intro n W hWo hWc
  choose O hOo hOW using fun i ↦ isOpen_induced_iff.mp (hWo i)
  let W' : Fin (n + 1) → Set X := Fin.cons Cᶜ O
  have hW'o : ∀ i, IsOpen (W' i) := by
    intro i
    induction i using Fin.cases with
    | zero => simpa [W'] using hC.isOpen_compl
    | succ i => simpa [W'] using hOo i
  have hW'c : ⋃ i, W' i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ C
    · have hxW : (⟨x, hx⟩ : C) ∈ ⋃ i, W i := hWc ▸ mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxW
      rw [← hOW i] at hi
      exact mem_iUnion.mpr ⟨i.succ, by simpa [W'] using hi⟩
    · exact mem_iUnion.mpr ⟨0, by simpa [W'] using hx⟩
  obtain ⟨ι, hι, G, U, hT, hR⟩ := h (n + 1) W' hW'o hW'c
  let κ : Type := {j : ι // (U j ∩ C).Nonempty}
  let U' : κ → Set C := fun j ↦ Subtype.val ⁻¹' U j.val
  have hU'o : ∀ j, IsOpen (U' j) := fun j ↦ (hT.isOpen j.val).preimage continuous_subtypeVal
  have hU'ne : ∀ j, (U' j).Nonempty := fun j ↦
    let ⟨x, hxU, hxC⟩ := j.property
    ⟨⟨x, hxC⟩, hxU⟩
  have hcov : ∀ x : C, ∃ j : κ, x ∈ U' j := fun x ↦
    have hx : x.val ∈ ⋃ i, U i := hT.iUnion_eq ▸ mem_univ _
    let ⟨j, hj⟩ := mem_iUnion.mp hx
    ⟨⟨j, x.val, hj, x.property⟩, hj⟩
  have hsub : nerveGraph U' ≤ G.comap (Function.Embedding.subtype _) := by
    rintro a b ⟨hab, x, hxa, hxb⟩
    exact (hT.adj_iff a.val b.val fun he ↦ hab (Subtype.ext he)).mpr ⟨x.val, hxa, hxb⟩
  have hconnG : (nerveGraph U').Connected := by
    have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hconn
    obtain ⟨x₀, hx₀⟩ := hconn.nonempty
    obtain ⟨j₀, -⟩ := hcov ⟨x₀, hx₀⟩
    have : Nonempty κ := ⟨j₀⟩
    let A : Set C := ⋃ j ∈ {j | (nerveGraph U').Reachable j₀ j}, U' j
    have hstep : ∀ a b (y : C), (nerveGraph U').Reachable j₀ a → y ∈ U' a → y ∈ U' b →
        (nerveGraph U').Reachable j₀ b := by
      intro a b y ha hya hyb
      by_cases hab : a = b
      · exact hab ▸ ha
      · exact ha.trans (SimpleGraph.Adj.reachable ⟨hab, y, hya, hyb⟩)
    have hAo : IsOpen A := isOpen_biUnion fun j _ ↦ hU'o j
    have hAc : IsOpen Aᶜ := by
      refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
      obtain ⟨b, hb⟩ := hcov y
      refine ⟨U' b, fun z hz hzA ↦ ?_, hU'o b, hb⟩
      obtain ⟨a, ha, hza⟩ := mem_iUnion₂.mp hzA
      exact hy (mem_iUnion₂.mpr ⟨b, hstep a b z ha hza hz, hb⟩)
    have hA : A = univ := by
      rcases isClopen_iff.mp ⟨isOpen_compl_iff.mp hAc, hAo⟩ with hA | hA
      · obtain ⟨x, hx⟩ := hU'ne j₀
        have hxA : x ∈ A := mem_iUnion₂.mpr ⟨j₀, SimpleGraph.Reachable.refl _, hx⟩
        rw [hA] at hxA
        exact hxA.elim
      · exact hA
    have hall : ∀ b, (nerveGraph U').Reachable j₀ b := fun b ↦ by
      obtain ⟨y, hy⟩ := hU'ne b
      have hyA : y ∈ A := hA ▸ mem_univ y
      obtain ⟨a, ha, hya⟩ := mem_iUnion₂.mp hyA
      exact hstep a b y ha hya hy
    exact SimpleGraph.Connected.mk fun a b ↦ (hall a).symm.trans (hall b)
  refine ⟨κ, inferInstance, nerveGraph U', U',
    ⟨⟨hconnG, (hT.isTree.isAcyclic.of_comap _).anti hsub⟩, hU'o, hU'ne, ?_,
      fun i j hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩, ?_⟩, ?_⟩
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hcov x)
  · intro a b c hab hbc hac
    have h3 := hT.inter_inter_eq_empty a.val b.val c.val (fun he ↦ hab (Subtype.ext he))
      (fun he ↦ hbc (Subtype.ext he)) (fun he ↦ hac (Subtype.ext he))
    simp only [U', ← preimage_inter, h3, preimage_empty]
  · intro j
    obtain ⟨i, hi⟩ := hR j.val
    induction i using Fin.cases with
    | zero =>
      obtain ⟨x, hxU, hxC⟩ := j.property
      exact absurd hxC (by simpa [W'] using hi hxU)
    | succ i =>
      refine ⟨i, ?_⟩
      rw [← hOW i]
      exact preimage_mono (by simpa [W'] using hi)

/-! ### Periodic-point-free self-maps -/

open TopologyByExample.OpenProblems in
/-- A continuous self-map without periodic points of a tree-like continuum gives negative answers
to the three catalogue forms of the periodic-point question for tree-like continua. The
intersection `C` of the ranges of the iterates of `f` is a closed connected subset onto which `f`
maps, so `C` is a tree-like continuum (it has two points because `f` has no fixed point) and `f`
restricts to a surjection of `C` without periodic points. -/
theorem not_all_three_of_ppf {X : Type} [TopologicalSpace X]
    (hX : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X) (f : C(X, X))
    (hf : ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint := by
  obtain ⟨⟨⟨_, hc, hconn, ht2⟩, hm⟩, htr⟩ := hX
  have htc : HasTreeCovers X := hasTreeCovers_of_hasTreeRefinements htr
  have hCcl := isClosed_iInter_range_iterate f
  have hCconn := isConnected_iInter_range_iterate f
  have himg := image_iInter_range_iterate f
  set C := ⋂ k, Set.range ((⇑f)^[k])
  have : CompactSpace C := isCompact_iff_compactSpace.mp hCcl.isCompact
  have hmaps : MapsTo f C C := fun x hx ↦ himg ▸ mem_image_of_mem f hx
  let g : C(C, C) := ⟨fun x ↦ ⟨f x, hmaps x.property⟩,
    (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have hg_iter : ∀ n (x : C), ((⇑g)^[n] x).val = (⇑f)^[n] x.val := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]
      rfl
  have hgs : Function.Surjective g := by
    rintro ⟨y, hy⟩
    rw [← himg] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨⟨x, hx⟩, rfl⟩
  have : Nontrivial C := by
    obtain ⟨x, hx⟩ := hCconn.nonempty
    refine ⟨⟨⟨x, hx⟩, g ⟨x, hx⟩, fun h ↦ hf 1 one_pos x ?_⟩⟩
    exact (congrArg Subtype.val h).symm
  exact PeriodicPoint.not_all_three_of_surjective_ppf ⟨C, inferInstance, g,
    isTreeLikeContinuum_of_hasTreeCovers (hasTreeCovers_of_isClosed htc hCcl hCconn),
    g.continuous, hgs, fun n hn x hx ↦ hf n hn x.val (by rw [← hg_iter, hx])⟩

end TopologyByExample.TreeLike.PeriodicPointFree

end
end _Consolidated_002

-- Source: WeakDimension/Metric.lean
section _Consolidated_003

/-!
# Weak infinite-dimensionality and binary covers

In a normal paracompact space, weak infinite-dimensionality is equivalent to the existence of
disjoint selections for sequences of binary open covers. The closed-map selection theorem then
gives a weak infinite-dimensionality theorem for metrizable domains above a C-space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Weak infinite-dimensionality supplies a disjoint selection for any sequence of binary
open covers. -/
theorem binary_screens_of_weak (h : IsWeaklyInfiniteDimensional X)
    {U : ℕ → Bool → Set X} (hu : Rows U) : Screens U := by
  obtain ⟨A, B, hsep, hc⟩ := h (fun n ↦ (U n true)ᶜ) (fun n ↦ (U n false)ᶜ) (fun n ↦ by
    refine ⟨((hu n).1 true).isClosed_compl, ((hu n).1 false).isClosed_compl,
      Set.disjoint_left.mpr fun x ha hb ↦ ?_⟩
    obtain ⟨b, hxb⟩ := (hu n).2 x
    cases b
    · exact hb hxb
    · exact ha hxb)
  let V (n : ℕ) (b : Bool) := if b then B n else A n
  refine ⟨V, fun n b ↦ ?_, fun n i j hij ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨ha, hb, hd, hta, hfb⟩ := hsep n
    cases b
    · exact ⟨ha, disjoint_compl_right_iff_subset.mp (hd.mono_right hfb)⟩
    · exact ⟨hb, disjoint_compl_right_iff_subset.mp (hd.symm.mono_right hta)⟩
  · cases i <;> cases j
    · exact (hij rfl).elim
    · exact (hsep n).2.2.1
    · exact (hsep n).2.2.1.symm
    · exact (hij rfl).elim
  · by_contra! hx
    apply Set.eq_empty_iff_forall_notMem.mp hc x
    exact mem_iInter.mpr fun n h' ↦ h'.elim (hx n false) (hx n true)

/-- Shrinking a selected cover produces partitions for the corresponding closed pairs. -/
theorem weak_of_binary_screens [NormalSpace X] [ParacompactSpace X]
    (h : ∀ U : ℕ → Bool → Set X, Rows U → Screens U) : IsWeaklyInfiniteDimensional X := by
  intro A B hab
  let U (n : ℕ) (b : Bool) := if b then (A n)ᶜ else (B n)ᶜ
  have hu : Rows U := by
    intro n
    obtain ⟨ha, hb, hd⟩ := hab n
    constructor
    · rintro (_ | _)
      · exact hb.isOpen_compl
      · exact ha.isOpen_compl
    · intro x
      by_cases hx : x ∈ A n
      · exact ⟨false, Set.disjoint_left.mp hd hx⟩
      · exact ⟨true, hx⟩
  obtain ⟨V, hv, hd, hc⟩ := h U hu
  let W (p : ℕ × Bool) := V p.1 p.2
  have hfull : ⋃ p, W p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, b, hb⟩ := hc x
    exact mem_iUnion.mpr ⟨(n, b), hb⟩
  obtain ⟨R, hro, hrU, hrf, hrv⟩ := precise_refinement W (fun p ↦ (hv p.1 p.2).1) hfull
  obtain ⟨C, hcU, hcl, hcr⟩ := exists_iUnion_eq_closed_subset hro hrf.point_finite hrU
  have hcv (n : ℕ) (b : Bool) : C (n, b) ⊆ V n b := (hcr _).trans (hrv _)
  have sep (n : ℕ) : ∃ S T : Set X, IsOpen S ∧ IsOpen T ∧ Disjoint S T ∧
      A n ∪ C (n, false) ⊆ S ∧ B n ∪ C (n, true) ⊆ T := by
    obtain ⟨ha, hb, hd'⟩ := hab n
    have hdis : Disjoint (A n ∪ C (n, false)) (B n ∪ C (n, true)) := by
      rw [Set.disjoint_union_left, Set.disjoint_union_right, Set.disjoint_union_right]
      refine ⟨⟨hd', ?_⟩, ?_, ?_⟩
      · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n true).2 (hcv n true hy) hx
      · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n false).2 (hcv n false hx) hy
      · exact (hd n (show false ≠ true by decide)).mono (hcv n false) (hcv n true)
    obtain ⟨S, T, hs, ht, hsa, htb, hst⟩ :=
      normal_separation (ha.union (hcl _)) (hb.union (hcl _)) hdis
    exact ⟨S, T, hs, ht, hst, hsa, htb⟩
  choose S T hs ht hst hsa htb using sep
  refine ⟨S, T, fun n ↦ ⟨hs n, ht n, hst n, subset_union_left.trans (hsa n),
    subset_union_left.trans (htb n)⟩, Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨⟨n, b⟩, hb⟩ := mem_iUnion.mp (hcU.symm ▸ mem_univ x : x ∈ ⋃ p, C p)
  apply mem_iInter.mp hx n
  cases b
  · exact Or.inl (hsa n (Or.inr hb))
  · exact Or.inr (htb n (Or.inr hb))

/-- Weak infinite-dimensionality is equivalent to screening all binary open covers. -/
theorem weak_iff_binary_screens [MetrizableSpace X] :
    IsWeaklyInfiniteDimensional X ↔ ∀ U : ℕ → Bool → Set X, Rows U → Screens U := by
  have : ParacompactSpace X := TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
  exact ⟨fun h _ ↦ binary_screens_of_weak h, weak_of_binary_screens⟩

/-- A closed continuous map from a metrizable space to a C-space has a weakly
infinite-dimensional domain if all of its fibers are weakly infinite-dimensional. -/
theorem weak_of_closed_map [MetrizableSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hy : IsCSpace Y)
    (hs : ∀ y : Y, IsWeaklyInfiniteDimensional ↥(f ⁻¹' {y})) :
    IsWeaklyInfiniteDimensional X := by
  apply weak_iff_binary_screens.mpr
  intro U hu
  refine screens_of_closed_map hf hcl hy hu fun r y ↦ binary_screens_of_weak (hs y) fun n ↦ ?_
  exact ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩

/-- TBE-OP-0091 implies TBE-OP-0253 by giving the base space property C. -/
theorem tbe_op_0091_implies_0253 (h : WeaklyInfiniteDimCompactMetricIsCSpace) :
    RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid := by
  intro X Y _ _ f hcX hmX hcY hmY hf hy hs
  exact weak_of_closed_map hf hf.isClosedMap (h Y hcY hmY hy) hs

/-- TBE-OP-0515 implies its compact metrizable specialization, TBE-OP-0091. -/
theorem tbe_op_0515_implies_0091 (h : WeaklyInfiniteDimMetrizableIsCSpace) :
    WeaklyInfiniteDimCompactMetricIsCSpace :=
  fun X _ _ hm hw ↦ h X hm hw

private theorem propertyC_of_single_point (x : X) (h : ∀ y : X, y = x) : IsCSpace X := by
  intro U hU
  obtain ⟨O, hOU, hxO⟩ := mem_sUnion.mp ((hU 0).2.symm ▸ mem_univ x : x ∈ ⋃₀ U 0)
  let V (n : ℕ) : Set (Set X) := if n = 0 then {O} else ∅
  refine ⟨V, fun n ↦ ?_, eq_univ_of_forall fun y ↦ ?_⟩
  · by_cases hn : n = 0
    · subst n
      change (∀ v ∈ V 0, IsOpen v ∧ ∃ u ∈ U 0, v ⊆ u) ∧ (V 0).PairwiseDisjoint id
      rw [show V 0 = {O} by simp [V]]
      refine ⟨?_, subsingleton_singleton.pairwise _⟩
      intro v hv
      have he : v = O := mem_singleton_iff.mp hv
      subst v
      exact ⟨(hU 0).1 O hOU, O, hOU, Subset.rfl⟩
    · simp [V, hn]
  · have hyO : y ∈ O := h y ▸ hxO
    exact mem_iUnion.mpr ⟨0, mem_sUnion.mpr ⟨O, by simp [V], hyO⟩⟩

/-- TBE-OP-0515 is equivalent to the closed-map statement with weakly
infinite-dimensional metrizable base and C-space fibers. -/
theorem tbe_op_0515_iff_closed_map :
    WeaklyInfiniteDimMetrizableIsCSpace ↔
      ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
        MetrizableSpace X → MetrizableSpace Y → Continuous f → IsClosedMap f →
        IsWeaklyInfiniteDimensional Y → (∀ y : Y, IsCSpace ↥(f ⁻¹' {y})) → IsCSpace X := by
  constructor
  · intro h X Y _ _ f hmX hmY hf hc hy hs
    exact propertyC_of_closed_map hf hc (h Y hmY hy) hs
  · intro h X _ hm hw
    refine h X X id hm hm continuous_id (fun S hS ↦ by simpa using hS) hw fun y ↦ ?_
    exact propertyC_of_single_point ⟨y, rfl⟩
      (fun x ↦ Subtype.ext (mem_singleton_iff.mp x.property))

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_003

-- Source: CantorOrbit/Bula.lean
section _Consolidated_004

/-!
# An open map with Cantor fibers and no two disjoint closed sections

Take the product of the antipodal projections on spheres of dimensions
`1, 2, 4, 8, …`. For each real function on the domain, some fiber is a set
of constancy. Thus a single function cannot map every fiber onto the interval.
Also two disjoint closed sets meeting every fiber would admit a continuous
function with values zero and one on the two sets.

On a finite block the nonconstant Walsh coefficients of a function on a sign
orbit transform by the corresponding characters. At some point these
coefficients all vanish simultaneously. Compactness then gives constancy
on an infinite orbit from the closed conditions for the finite blocks.

This is Dranishnikov's example from *A fibration that does not accept two disjoint
many-valued sections* (1990), Theorem 1, as described by Gutev in *Selections and
Higher Separation Axioms* (2020), §6.5. The argument here uses ordered simplices
and a count of sign changes modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

open Set

/-- Each continuous real function on the finite product is constant on a sign orbit. -/
theorem finite_orbit : FiniteOrbitProperty :=
  finite_of_zero (commonZero_of_fine fine_chains)

/-- Every continuous real function on the countable product is constant on
one entire fiber of the same open map. -/
theorem constant_fiber {u : SphereProduct → ℝ} (hu : Continuous u) :
    ∃ y : OrbitSpace, ∀ a b : SphereProduct, orbitProjection a = y →
      orbitProjection b = y → u a = u b := by
  obtain ⟨x, hx⟩ := exists_constant_sign_orbit finite_orbit hu
  refine ⟨orbitProjection x, ?_⟩
  intro a b ha hb
  obtain ⟨e, rfl⟩ := orbitProjection_eq_iff.mp ha.symm
  obtain ⟨e', rfl⟩ := orbitProjection_eq_iff.mp hb.symm
  exact (hx e).trans (hx e').symm

/-- Buła's interval question has a negative answer, even for a product of double covers. -/
theorem not_1605 : ¬ Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction :=
  not_bula finite_orbit

/-- There need not exist two disjoint closed sets mapping onto the target, even when
every fiber is a Cantor space. -/
theorem not_2239 :
    ¬ PearlTopologyProceedings2.Lewis166BulaOpenMapInfiniteFibersDisjointClosedOntoSubsets := by
  intro h
  have hinf (y : OrbitSpace) : (orbitProjection ⁻¹' {y}).Infinite := by
    obtain ⟨e⟩ := orbitProjection_fiber_cantor y
    exact infinite_coe_iff.mp (Infinite.of_injective e.symm e.symm.injective)
  obtain ⟨F, H, hF, hH, hd, hf, hh⟩ := h SphereProduct OrbitSpace orbitProjection
    inferInstance inferInstance inferInstance inferInstance continuous_orbitProjection
    isOpenMap_orbitProjection orbitProjection_surjective hinf
  obtain ⟨u, h₀, h₁, _⟩ := exists_continuous_zero_one_of_isClosed hF hH hd
  obtain ⟨y, hy⟩ := constant_fiber u.continuous
  obtain ⟨a, ha, ea⟩ := show y ∈ orbitProjection '' F from hf.symm ▸ mem_univ _
  obtain ⟨b, hb, eb⟩ := show y ∈ orbitProjection '' H from hh.symm ▸ mem_univ _
  exact zero_ne_one ((h₀ ha).symm.trans ((hy a b ea eb).trans (h₁ hb)))

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_004

-- Source: TbeOp4894.lean
section _Consolidated_005

/-!
# TBE-OP-4894: a second-countable $T_0$ Scott space that is not core-compact

We prove `FrontierMined.NonHausdorffFrontierSecondCountableScottNotCoreCompact`: there is a
second-countable $T_0$ Scott space that is not core-compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4894

open TopologyByExample.OpenProblems

/-- TBE-OP-4894 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
second-countable $T_0$ Scott space that is not core-compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierSecondCountableScottNotCoreCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_coreCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.secondCountableTopology (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4894

end
end _Consolidated_005

-- Source: TbeOp4901.lean
section _Consolidated_006

/-!
# TBE-OP-4901: a second-countable $T_0$ Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierSecondCountableScottNotLocallyCompact`: there is a
second-countable $T_0$ Scott space that is not locally compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4901

open TopologyByExample.OpenProblems

/-- TBE-OP-4901 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
second-countable $T_0$ Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierSecondCountableScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_locallyCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.secondCountableTopology (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4901

end
end _Consolidated_006

-- Source: TbeOp4902.lean
section _Consolidated_007

/-!
# TBE-OP-4902: a first-countable $T_0$ Scott space that is not core-compact

We prove `FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact`: there is a
first-countable $T_0$ Scott space that is not core-compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4902

open TopologyByExample.OpenProblems

/-- TBE-OP-4902 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
first-countable $T_0$ Scott space that is not core-compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierFirstCountableScottNotCoreCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_coreCompactSpace,
    SmythRat.firstCountableTopology (Y := ℚ),
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4902

end
end _Consolidated_007

-- Source: TbeOp4892.lean
section _Consolidated_008

/-!
# TBE-OP-4892: a sober Scott space that is not a Baire space

We prove `FrontierMined.NonHausdorffFrontierSoberScottNotBaire`: there is a sober Scott space that
is not a Baire space. The witness is the space of nonempty compact subsets of `ℚ` with the upper
Vietoris topology (`SmythCarrier ℚ` with `smythTopology`), whose properties are proved in the files
of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4892

open TopologyByExample.OpenProblems

/-- TBE-OP-4892 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
sober Scott space that is not a Baire space. -/
theorem proved : FrontierMined.NonHausdorffFrontierSoberScottNotBaire :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_baireSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.soberSpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4892

end
end _Consolidated_008

-- Source: TbeOp4895.lean
section _Consolidated_009

/-!
# TBE-OP-4895: a sober Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierSoberScottNotLocallyCompact`: there is a sober Scott
space that is not locally compact. The witness is the space of nonempty compact subsets of `ℚ` with
the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`), whose properties are proved in
the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4895

open TopologyByExample.OpenProblems

/-- TBE-OP-4895 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
sober Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierSoberScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_locallyCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.soberSpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4895

end
end _Consolidated_009

-- Source: TbeOp4898.lean
section _Consolidated_010

/-!
# TBE-OP-4898: a well-filtered $T_0$ Scott space that is not core-compact

We prove `FrontierMined.NonHausdorffFrontierWellFilteredScottNotCoreCompact`: there is a
well-filtered $T_0$ Scott space that is not core-compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4898

open TopologyByExample.OpenProblems

/-- TBE-OP-4898 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
well-filtered $T_0$ Scott space that is not core-compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredScottNotCoreCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_coreCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ),
    SmythRat.wellFilteredSpace (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4898

end
end _Consolidated_010

-- Source: TbeOp4899.lean
section _Consolidated_011

/-!
# TBE-OP-4899: a well-filtered $T_0$ Scott space that is not locally compact

We prove `FrontierMined.NonHausdorffFrontierWellFilteredScottNotLocallyCompact`: there is a
well-filtered $T_0$ Scott space that is not locally compact. The witness is the space of nonempty
compact subsets of `ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`),
whose properties are proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4899

open TopologyByExample.OpenProblems

/-- TBE-OP-4899 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
well-filtered $T_0$ Scott space that is not locally compact. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredScottNotLocallyCompact :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_locallyCompactSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ),
    SmythRat.wellFilteredSpace (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4899

end
end _Consolidated_011

-- Source: TbeOp4900.lean
section _Consolidated_012

/-!
# TBE-OP-4900: a well-filtered $T_0$ Scott space that is not a Baire space

We prove `FrontierMined.NonHausdorffFrontierWellFilteredScottNotBaire`: there is a well-filtered
$T_0$ Scott space that is not a Baire space. The witness is the space of nonempty compact subsets of
`ℚ` with the upper Vietoris topology (`SmythCarrier ℚ` with `smythTopology`), whose properties are
proved in the files of `Solutions/SmythRat/`.

The space is the compact hyperspace of `ℚ` of Xie and Kou, *The Cartesian closedness of
c-spaces*, AIMS Mathematics 7 (2022), Example 4.4, p. 16322 (read), restricted to nonempty
compact sets; that example states first countability and the failure of core compactness. The
proofs here, and the further properties used, were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4900

open TopologyByExample.OpenProblems

/-- TBE-OP-4900 holds: the nonempty compact subsets of `ℚ` with the upper Vietoris topology form a
well-filtered $T_0$ Scott space that is not a Baire space. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredScottNotBaire :=
  ⟨SpmAndArxivSurveys.SmythCarrier ℚ, SpmAndArxivSurveys.smythTopology ℚ,
    SmythRat.not_baireSpace,
    SmythRat.scottTopologySpace (Y := ℚ),
    SmythRat.t0Space (Y := ℚ),
    SmythRat.wellFilteredSpace (Y := ℚ)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4900

end
end _Consolidated_012

-- Source: DimensionGap/Square.lean
section _Consolidated_013

/-!
# A square that raises large inductive dimension

Lift one interval with a second interval as a parameter. Then lift the
second interval with the first lift as a parameter. This preserves the
covering dimension lower bound for the square. Each lifted interval has
large inductive dimension at most one, so their disjoint sum works.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

open Solutions.TbeOp1242

/-- TBE-OP-1198. The disjoint sum of two interval lifts has a clopen
basis and large inductive dimension at most one. Its square contains
their product as a clopen subspace of covering dimension at least two. -/
theorem not_1198 : ¬ Opit1GeneralContinuaAlgCp.MrowkaMetricIndZeroSquareLargeInd := by
  let I := Fin 1 → unitInterval
  obtain ⟨X, _, _, hx, hi, h₁⟩ := exists_cube_lift (exists_step I) 1
  obtain ⟨Y, _, _, hy, hj, h₂⟩ := exists_cube_lift (exists_step X) 1
  refine sum_square hy hx hj.ind_le hi.ind_le fun h ↦ square_not_le (h₁ 1 ?_)
  exact coveringDimLe_of_homeomorph (Homeomorph.prodComm I X) (h₂ 1 h)

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_013

-- Source: Dimension/SipachevaTargets.lean
section _Consolidated_014

/-!
# Four catalogue problems from a pair of spaces with a positive-dimensional product

Given spaces `C₁` and `S₂` with the properties of `SipachevaSpaces`, Sipacheva's groups
`G₁ = LinFreeBoolean C₁` and `supportSubgroup S₂ ≤ CantorFreeBoolean` satisfy the hypotheses of
`TargetReductions`, so they settle TBE-OP-2815, TBE-OP-0901 and TBE-OP-0243 negatively and
TBE-OP-0676 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable {C₁ : Type} [TopologicalSpace C₁] {S₂ : Set (ℕ → Bool)}

/-- The data of `SipachevaSpaces`, unpacked into a retraction of `G₁ × supportSubgroup S₂` onto
`C₁ × S₂`, together with the instances needed by the reductions. -/
theorem exists_retraction (h : SipachevaSpaces C₁ S₂) :
    TotallySeparatedSpace C₁ ∧ LindelofSpace (LinFreeBoolean C₁) ∧
    ∃ (s : C₁ × S₂ → LinFreeBoolean C₁ × supportSubgroup S₂)
      (r : LinFreeBoolean C₁ × supportSubgroup S₂ → C₁ × S₂),
      Continuous s ∧ Continuous r ∧ ∀ z, r (s z) = z := by
  obtain ⟨a, ha, hac, hbase⟩ := h.exists_tree
  refine ⟨totallySeparatedSpace_of_injective ha hac,
    lindelofSpace_linFreeBoolean h.lindelofSpace_pi, ?_⟩
  by_cases hne : Nonempty (C₁ × S₂)
  · obtain ⟨⟨x₀, y₀⟩⟩ := hne
    refine ⟨Prod.map ιLin inclS₂, Prod.map (retractionG₁ a x₀) (retractionS₂ y₀),
      continuous_ιLin.prodMap continuous_inclS₂,
      (continuous_retractionG₁ ha hac x₀ hbase).prodMap (continuous_retractionS₂ y₀),
      fun z => ?_⟩
    obtain ⟨x, y⟩ := z
    exact Prod.ext (retractionG₁_ιLin a x₀ x) (retractionS₂_inclS₂ y₀ y)
  · have : IsEmpty (C₁ × S₂) := not_nonempty_iff.1 hne
    exact absurd stronglyZeroDimensional_of_isEmpty h.not_stronglyZeroDimensional

/-- TBE-OP-2815 fails, given `SipachevaSpaces`. -/
theorem not_productRFactorizableAndSubgroupSigmaCompact_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_productRFactorizableAndSubgroupSigmaCompact (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0901 fails, given `SipachevaSpaces`. -/
theorem not_moscowLindelofGroupProductDimFormula_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ TopologicalGroups.MoscowLindelofGroupProductDimFormula := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_moscowLindelofGroupProductDimFormula (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0676 holds, given `SipachevaSpaces`. -/
theorem moscowTopologicalGroupProductDimExceedsSum_of_spaces (h : SipachevaSpaces C₁ S₂) :
    Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact moscowTopologicalGroupProductDimExceedsSum (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0243 fails, given `SipachevaSpaces`. -/
theorem not_dikranjanShakhmatovSubgroupDimMonotonicity_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_dikranjanShakhmatovSubgroupDimMonotonicity (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

end TopologyByExample.Dimension.SipachevaReduction

end
end _Consolidated_014

-- Source: TbeOp1123.lean
section _Consolidated_015

/-!
# Compact `G_δ` subsets of Tychonoff paratopological groups are dyadic (A–T 4.1.5)

Problem TBE-OP-1123 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 4.1.5, Tychonoff case) asks whether every compact `G_δ` subset of
a Tychonoff paratopological group is dyadic. The answer is yes: a Tychonoff space is Hausdorff,
so this follows from `TbeOp3236.proved`; the empty set is dyadic by definition.

The general Hausdorff argument (`TbeOp3236.proved`) was written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this file was written
by Claude. No published source recording this answer was found. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1123

/-- Every compact `G_δ` subset of a Tychonoff paratopological group is dyadic. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetTychonoffParaDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG inferInstance hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp1123

end
end _Consolidated_015

-- Source: TbeOp1495.lean
section _Consolidated_016

/-!
# Compact `G_δ` subsets of Hausdorff paratopological groups are dyadic (A–T 4.1.5)

Problem TBE-OP-1495 (A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related
Structures*, 2008, Open Problem 4.1.5, Hausdorff case) asks whether every compact `G_δ` subset of
a Hausdorff paratopological group is dyadic. The answer is yes: this is the statement of
`TbeOp3236.proved` without the nonemptiness hypothesis, and the empty set is dyadic by
definition. The book assumes only that topologies are `T₁`, so its unqualified question is about
`T₁` paratopological groups; that more general case is not addressed here.

The general Hausdorff argument (`TbeOp3236.proved`) was written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this file was written
by Claude. No published source recording this answer was found. Not claimed as new; not checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1495

/-- Every compact `G_δ` subset of a Hausdorff paratopological group is dyadic. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At415CompactGDeltaSubsetHausdorffParaDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG hT hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp1495

end
end _Consolidated_016

-- Source: TbeOp2440.lean
section _Consolidated_017

/-!
# Compact `G_δ` subsets of Tychonoff paratopological groups are dyadic

Problem TBE-OP-2440 (Arhangel'skii's question, as recorded by M. Tkachenko, *Paratopological
and semitopological groups versus topological groups*, Recent Progress in General Topology III,
Problem 3.17) asks whether every compact `G_δ` subset of a Tychonoff paratopological group is
dyadic. The answer is yes: a Tychonoff space is Hausdorff, so this is a corollary of the
Hausdorff case `TbeOp3236.proved`; the empty set is dyadic by definition.

The argument and the proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2440

/-- Every compact Gδ subset of a Tychonoff paratopological group is dyadic. -/
theorem proved : RecentProgress3Part2.ArhangelskiiCompactGDeltaInParatopGroupDyadic := by
  intro G _ _ K hG hT hK hg
  rcases K.eq_empty_or_nonempty with he | hn
  · subst K
    exact ⟨inferInstance, inferInstance, Or.inl inferInstance⟩
  · exact TbeOp3236.proved G K hG inferInstance hK hn hg

end TopologyByExample.OpenProblems.Solutions.TbeOp2440

end
end _Consolidated_017

-- Source: Tomita.lean
section _Consolidated_018

/-!
# A free ultrafilter guaranteeing convergent sequences in infinite p-compact groups

We answer Tomita's Problem S24, Pearl (ed.), *Problems from Topology Proceedings*
(2003), p. 56.

Suppose each free ultrafilter p has an infinite p-compact group Gₚ with no
nontrivial convergent sequence. In the product of their compact completions
choose a countable sequence injective in every coordinate. Closing the subgroup
it generates gives a separable compact group B. This group is dyadic.

Inside B choose a dense set D of size at most continuum such that each sequence
in D has a convergent subsequence in B. For this take images of finite-support
points of a Cantor cube, as in the dyadic sequence proof in the project's
CompactHausdorffTransfers. Adjoin one such subsequential limit per sequence.

The Hewitt–Marczewski–Pondiczery theorem gives one free ultrafilter p such
that all the chosen points and limits are p-limits of words in our generators.
Consequently their projections to the compact completion of Gₚ lie in Gₚ.
The projection of D is infinite by density, giving the desired contradiction.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.Tomita
open TopologyByExample.SetTheory PearlTopologyProceedings1

section Cube

/-- Points supported on finite sets suffice to meet every open set. -/
private theorem finite_point {ι : Type} {U : Set (ι → Bool)} (ho : IsOpen U) (h : U.Nonempty) :
    ∃ z ∈ U, {i | z i = true}.Finite := by
  classical
  obtain ⟨x, hx⟩ := h
  obtain ⟨S, V, hV, hS⟩ := isOpen_pi_iff.mp ho x hx
  let z (i : ι) := if i ∈ S then x i else false
  refine ⟨z, hS ?_, S.finite_toSet.subset ?_⟩
  · intro i hi
    simpa only [z, Finset.mem_coe.mp hi, ite_true] using (hV i hi).2
  · intro i hi
    by_contra hn
    change i ∉ S at hn
    exact Bool.false_ne_true (by simpa only [z, hn, ite_false, mem_ofPred_eq] using hi)

/-- The supports of a sequence together use only countably many coordinates. -/
private theorem finite_subseq {ι : Type} (d : ℕ → ι → Bool)
    (hd : ∀ n, {i | d n i = true}.Finite) :
    ∃ z : ι → Bool, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (d ∘ φ) atTop (𝓝 z) := by
  classical
  let J := ⋃ n, {i | d n i = true}
  have : Countable J := (countable_iUnion fun n ↦ (hd n).countable).to_subtype
  let g : ℕ → J → Bool := fun n i ↦ d n i.val
  obtain ⟨z, _, φ, hφ, ht⟩ := isSeqCompact_univ (x := g) fun _ ↦ trivial
  refine ⟨fun i ↦ if hi : i ∈ J then z ⟨i, hi⟩ else false, φ, hφ, tendsto_pi_nhds.mpr ?_⟩
  intro i
  by_cases hi : i ∈ J
  · rw [dite_eq_left hi]
    exact tendsto_pi_nhds.mp ht ⟨i, hi⟩
  · rw [dite_eq_right hi]
    have hz (n : ℕ) : d n i = false := Bool.eq_false_iff.mpr fun h ↦
      hi (mem_iUnion.mpr ⟨n, h⟩)
    simp only [comp_apply, hz]
    exact tendsto_const_nhds

/-- The interiors of closures of subsets of the dense sequence form a base.
Choose a finite-support representative over each nonempty basic open set. -/
private theorem dense_points {B : Type} [TopologicalSpace B] [RegularSpace B]
    (d : ℕ → B) (hd : DenseRange d) {ι : Type} (f : (ι → Bool) → B)
    (hf : Continuous f) (hs : Surjective f) :
    ∃ a : Set ℕ → B, DenseRange a ∧ ∀ s : ℕ → Set ℕ, ∃ z : B, ∃ φ : ℕ → ℕ,
      StrictMono φ ∧ Tendsto (fun n ↦ a (s (φ n))) atTop (𝓝 z) := by
  classical
  let U (A : Set ℕ) := interior (closure (d '' A))
  have aux (A : Set ℕ) : ∃ z : ι → Bool, {i | z i = true}.Finite ∧
      ((U A).Nonempty → f z ∈ U A) := by
    by_cases h : (U A).Nonempty
    · obtain ⟨z, hz, hfin⟩ := finite_point (isOpen_interior.preimage hf)
        (h.preimage' (fun y _ ↦ hs y))
      exact ⟨z, hfin, fun _ ↦ hz⟩
    · exact ⟨fun _ ↦ false, by simp, fun ha ↦ (h ha).elim⟩
  choose w hw hmem using aux
  refine ⟨f ∘ w, ?_, ?_⟩
  · intro b
    apply mem_closure_iff.mpr
    intro V hV hb
    obtain ⟨F, hbF, hF, hfV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hb)
    obtain ⟨W, hWF, hW, hbW⟩ := mem_nhds_iff.mp hbF
    have hwV := (closure_minimal hWF hF).trans hfV
    let A := d ⁻¹' W
    have hW' : W ⊆ U A := by
      apply interior_maximal _ hW
      unfold A
      rw [image_preimage_eq_inter_range]
      exact fun y hy ↦ hW.inter_closure ⟨hy, hd y⟩
    exact ⟨_, hwV (closure_mono (image_preimage_subset d W)
      (interior_subset (hmem A ⟨b, hW' hbW⟩))), mem_range_self A⟩
  · intro s
    obtain ⟨z, φ, hφ, ht⟩ := finite_subseq (w ∘ s) fun n ↦ hw _
    exact ⟨f z, φ, hφ, (hf.tendsto z).comp ht⟩

end Cube

/-- A single free ultrafilter suffices for the prescribed continuum many limits. -/
private theorem common_filter {B : Type} [TopologicalSpace B] (d : ℕ → B) (hd : DenseRange d)
    (L : (ℕ → Set ℕ) → B) :
    ∃ p : BetaNatRemainder, ∀ i, ∃ t : ℕ → ℕ, Tendsto (d ∘ t) (p.val : Filter ℕ) (𝓝 (L i)) := by
  classical
  let I := ℕ → Set ℕ
  have hI : #I ≤ #(ℕ → Bool) := by
    unfold I
    rw [mk_arrow, mk_arrow, mk_set, mk_bool, mk_nat, lift_id, lift_id, lift_id,
      ← power_mul, aleph0_mul_aleph0]
  obtain ⟨e⟩ := hI
  have : SeparableSpace (I → ℕ) := CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨g, hg⟩ := exists_dense_seq (I → ℕ)
  let a := fun n : ℕ ↦ Pi.map (fun _ : I ↦ d) (g n)
  have ha : DenseRange a :=
    (DenseRange.piMap (f := fun _ : I ↦ d) (fun _ ↦ hd)).comp hg
      (continuous_pi fun i ↦ continuous_of_discreteTopology.comp (continuous_apply i))
  let b (n : ℕ) := a (Nat.unpair n).1
  have hlim : MapClusterPt L cofinite b := by
    apply mapClusterPt_iff_frequently.mpr
    intro U hU
    obtain ⟨V, hVU, hV, hv⟩ := mem_nhds_iff.mp hU
    obtain ⟨m, hm⟩ := ha.exists_mem_open hV ⟨L, hv⟩
    apply frequently_cofinite_iff_infinite.mpr
    have hi : Injective (Nat.pair m) := by
      intro i j h
      simpa using congrArg (fun t ↦ (Nat.unpair t).2) h
    apply (infinite_range_of_injective hi).mono
    rintro _ ⟨n, rfl⟩
    simpa [b] using hVU hm
  obtain ⟨p, hp, ht⟩ := mapClusterPt_iff_ultrafilter.mp hlim
  exact ⟨⟨p, hp⟩, fun i ↦ ⟨fun n ↦ g (Nat.unpair n).1 i, tendsto_pi_nhds.mp ht i⟩⟩

private def Reach {B : Type} [TopologicalSpace B] (p : BetaNatRemainder)
    (d : FreeGroup ℕ → B) (x : B) : Prop :=
  ∃ t : ℕ → FreeGroup ℕ, Tendsto (d ∘ t) (p.val : Filter ℕ) (𝓝 x)

/-- The image of the free group gives a dense sequence. The same ultrafilter
reaches every selected point and every selected subsequential limit. -/
private theorem rich_filter {B : Type} [Group B] [TopologicalSpace B] [IsTopologicalGroup B]
    [CompactSpace B] [T2Space B] (d : FreeGroup ℕ → B) (hd : DenseRange d) :
    ∃ (p : BetaNatRemainder) (a : Set ℕ → B), DenseRange a ∧ (∀ i, Reach p d (a i)) ∧
      ∀ s : ℕ → Set ℕ, ∃ z : B, Reach p d z ∧
        ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun n ↦ a (s (φ n))) atTop (𝓝 z) := by
  have : Countable (FreeGroup ℕ) := FreeGroup.toWord_injective.countable
  obtain ⟨w, hw⟩ := exists_surjective_nat (FreeGroup ℕ)
  have hd' : DenseRange (d ∘ w) := by
    unfold DenseRange
    rw [range_comp, hw.range_eq, image_univ]
    exact hd
  have hdy := TbeOp3236.proved B univ continuous_mul inferInstance
    isCompact_univ univ_nonempty isOpen_univ.isGδ
  obtain ⟨ι, g, hg, hgs⟩ := hdy.out.2.2.resolve_left (fun h ↦ h.false ⟨1, mem_univ _⟩)
  obtain ⟨a, ha, hs⟩ := dense_points (d ∘ w) hd' (Subtype.val ∘ g)
    (continuous_subtypeVal.comp hg) (fun y ↦ by
      obtain ⟨x, hx⟩ := hgs ⟨y, mem_univ _⟩
      exact ⟨x, congrArg Subtype.val hx⟩)
  choose L φ hφ ht using hs
  obtain ⟨p, hp⟩ := common_filter (d ∘ w) hd' L
  have hL (s) : Reach p d (L s) := by
    obtain ⟨t, ht⟩ := hp s
    exact ⟨w ∘ t, ht⟩
  refine ⟨p, a, ha, fun i ↦ ?_, fun s ↦ ⟨_, hL s, _, hφ s, ht s⟩⟩
  have he : a i = L (fun _ ↦ i) := tendsto_nhds_unique tendsto_const_nhds (ht (fun _ ↦ i))
  exact he.symm ▸ hL (fun _ ↦ i)

/-- A counterexample group embeds in a compact group. All p-limits of sequences
of words still belong to the embedded copy of the original group. -/
private theorem counterexample (H : PearlS24EveryUltrafilterPCompactGroupNoConvSeq)
    (p : BetaNatRemainder) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (f : FreeGroup ℕ →* K),
      Injective (f ∘ FreeGroup.of) ∧
        ∀ (u : ℕ → K) (z : K), (∀ n, Reach p f (u n)) → Reach p f z →
          Tendsto u atTop (𝓝 z) → ¬ Injective u := by
  obtain ⟨G, _, _, _, _, _, hp, hn⟩ := H p.val p.property
  have hc : CountablyCompactSpace G := by
    refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
    obtain ⟨z, hz⟩ := hp u
    exact ⟨z, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
      ⟨p.val, Nat.cofinite_eq_atTop ▸ p.property, hz⟩⟩
  obtain ⟨K, _, _, _, _, _, i, hi, _⟩ := TbeOp0898.exists_compact_completion G
  let g := Infinite.natEmbedding G
  let F : FreeGroup ℕ →* G := FreeGroup.lift g
  let f := i.comp F
  have hmem (x : K) (hx : Reach p f x) : ∃ y, i y = x := by
    obtain ⟨t, ht⟩ := hx
    obtain ⟨y, hy⟩ := hp (F ∘ t)
    exact ⟨y, tendsto_nhds_unique ((hi.continuous.tendsto y).comp hy) ht⟩
  refine ⟨K, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, f,
    ?_, fun u z hu hz ht hinj ↦ ?_⟩
  · intro n m he
    apply g.injective
    apply hi.injective
    simpa only [f, F, comp_apply, MonoidHom.comp_apply, FreeGroup.lift_apply_of] using he
  · choose v hv using fun n ↦ hmem _ (hu n)
    obtain ⟨y, rfl⟩ := hmem _ hz
    have he : i ∘ v = u := funext hv
    rw [← he] at ht hinj
    exact hn ⟨⟨v, y, Injective.of_comp hinj, hi.tendsto_nhds_iff.mpr ht⟩⟩

/-- A continuous map with infinite image takes infinitely many distinct values
on every dense set, provided the target is Hausdorff. -/
private theorem choose_distinct {B K : Type} [TopologicalSpace B] [TopologicalSpace K] [T2Space K]
    (a : Set ℕ → B) (ha : DenseRange a) (π : B → K) (hπ : Continuous π)
    (h : (range π).Infinite) :
    ∃ s : ℕ → Set ℕ, Injective (fun n ↦ π (a (s n))) := by
  have hinf : (range (π ∘ a)).Infinite := by
    intro hfin
    apply h
    refine hfin.subset ?_
    rw [← hfin.isClosed.closure_eq, range_comp]
    rintro _ ⟨b, rfl⟩
    exact image_closure_subset_closure_image hπ ⟨b, ha b, rfl⟩
  let e := hinf.natEmbedding
  choose s hs using fun n ↦ (e n).property
  exact ⟨s, fun i j hij ↦ e.injective (Subtype.ext ((hs i).symm.trans (hij.trans (hs j))))⟩

/-- TBE-OP-1159. Some free ultrafilter p forces a nontrivial convergent
sequence in every infinite Hausdorff p-compact group. -/
theorem op1159 : ¬ PearlS24EveryUltrafilterPCompactGroupNoConvSeq := by
  classical
  intro H
  choose K gK tK hK cK sK f hf using counterexample H
  let F : FreeGroup ℕ →* ∀ p, K p := MonoidHom.pi f
  let B := F.range.topologicalClosure
  have : CompactSpace B :=
    isCompact_iff_compactSpace.mp F.range.isClosed_topologicalClosure.isCompact
  let d : FreeGroup ℕ → B := inclusion subset_closure ∘ rangeFactorization F
  have hd : DenseRange d :=
    ((denseRange_inclusion_iff subset_closure).2 subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  obtain ⟨p, a, ha, hra, hs⟩ := rich_filter d hd
  let π : B → K p := fun b ↦ b.val p
  have hπ : Continuous π := (continuous_apply p).comp continuous_subtypeVal
  have hinf : (range π).Infinite :=
    (infinite_range_of_injective (hf p).1).mono (by
      rintro _ ⟨n, rfl⟩
      exact ⟨d (FreeGroup.of n), rfl⟩)
  obtain ⟨s, hinj⟩ := choose_distinct a ha π hπ hinf
  obtain ⟨z, hz, φ, hφ, ht⟩ := hs s
  have hr (x : B) (hx : Reach p d x) : Reach p (f p) (π x) := by
    obtain ⟨t, ht⟩ := hx
    exact ⟨t, (hπ.tendsto x).comp ht⟩
  exact (hf p).2 (fun n ↦ π (a (s (φ n)))) (π z) (fun _ ↦ hr _ (hra _)) (hr z hz)
    ((hπ.tendsto z).comp ht) (hinj.comp hφ.injective)

end TopologyByExample.OpenProblems.Solutions.Tomita

end
end _Consolidated_018

-- Source: TbeOp0562/Shells.lean
section _Consolidated_019

/-!
# Splitting the shells in an internal resolution

The obstruction to convergence uses the splitting family inside the model.
An infinite set approaching a point admits a countably infinite subset
distinguished from that point by a common countable stage. The corresponding
shell numbers form an infinite subset of the integers in the model. Splitting
this set would force both colours to occur arbitrarily close to the point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A p 𝒮 : ZFSet.{0}}

private theorem omega_injection (ha : A ∈ M) (hp : p ∈ M)
    (hi : ¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n) :
    HasInjectionIn M ZFSet.omega (A \ {p}) := by
  have hd := sdiff_mem ha (singleton_mem hp)
  obtain ⟨θ, hθ, hθo, f, hf, hinj, hsur⟩ := exists_hasBijectionIn_ordinal hd
  have hsub : ZFSet.omega ⊆ θ := by
    rcases isOrdinal_omega.mem_trichotomous hθo with h | h | h
    · exact hθo.isTransitive _ h
    · exact h ▸ fun _ hi ↦ hi
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp h
      have hfin : IsFiniteIn M (A \ {p}) := ⟨n, f, hf, hinj, hsur⟩
      apply (hi ((isFiniteIn_iff_exists_hasInjectionIn_omega ha).mp ?_)).elim
      refine isFiniteIn_of_subset ha (insert_mem hp hd) ?_ (isFiniteIn_insert hp hd hfin)
      intro x hx
      by_cases hxp : x = p
      · exact ZFSet.mem_insert_iff.mpr (Or.inl hxp)
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sdiff.mpr ⟨hx, mt ZFSet.mem_singleton.mp hxp⟩)
  exact hasInjectionIn_trans omega_mem hθ hd (hasInjectionIn_of_subset omega_mem hsub)
    ⟨f, hf, hinj⟩

private theorem range_countable {f : ZFSet.{0}} (hf : f ∈ M)
    (h : ZFSet.IsFunc ZFSet.omega X f) : IsCountableIn M (ran f) := by
  have hdom := dom_eq_of_isFunc h
  refine isCountableIn_of_hasSurjectionIn (ran_mem hf) omega_mem
    ⟨f, hf, hdom ▸ (isFunction_of_isFunc h).isFunc_dom_ran, ?_⟩ isCountableIn_omega
  intro y hy
  obtain ⟨x, hxy⟩ := mem_ran.mp hy
  exact ⟨x, (ZFSet.pair_mem_prod.mp (h.1 hxy)).1, hxy⟩

private theorem differs_at {x y κ : ZFSet.{0}} (hx : x ⊆ κ) (hy : y ⊆ κ) (hne : x ≠ y) :
    ∃ i ∈ κ, ¬ (i ∈ x ↔ i ∈ y) := by
  by_contra! h
  exact hne (ZFSet.ext fun i ↦ ⟨fun hi ↦ (h i (hx hi)).mp hi, fun hi ↦ (h i (hy hi)).mpr hi⟩)

private theorem differs_before {x y i α : ZFSet.{0}} (hi : i ∈ α) (h : ¬ (i ∈ x ↔ i ∈ y)) :
    x ∩ α ≠ y ∩ α := by
  intro he
  apply h
  have hxy : i ∈ x ∩ α ↔ i ∈ y ∩ α := he ▸ Iff.rfl
  simpa only [ZFSet.mem_inter, hi, and_true] using hxy

/-- A countable set away from a point is already separated from it by the
projections to a single countable stage. -/
private theorem common_stage (ha : A ∈ M) (haX : A ⊆ powersetIn M (aleph1In M))
    (hi : ¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n)
    (hp : p ∈ powersetIn M (aleph1In M)) :
    ∃ B ∈ M, B ⊆ A ∧ B.toSet.Infinite ∧ ∃ α ∈ aleph1In M, ∀ x ∈ B, x ∩ α ≠ p ∩ α := by
  have hw := aleph1In_mem (M := M)
  obtain ⟨hpM, hps⟩ := (mem_powersetIn hw).mp hp
  obtain ⟨f, hf, hinj⟩ := omega_injection ha hpM hi
  let Step := fun n (_ : ZFSet.{0}) i ↦ ∃ x ∈ A, ZFSet.pair n x ∈ f ∧ ¬ (i ∈ x ↔ i ∈ p)
  have hd : Definable3 M Step :=
    (Delta0Pred.bex_const trans ha ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).and
      ((Delta0Pred.mem nonempty 3 0).iff (Delta0Pred.mem_const hpM 3)).not)).toDefinable
  obtain ⟨g, hg, hstep⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hw
    omega_mem_aleph1In hd (fun n hn _ _ _ _ ↦ by
      obtain ⟨x, hnx, _⟩ := hinj.1.2 n hn
      obtain ⟨hx, hne⟩ := ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hinj.1.1 hnx)).2
      obtain ⟨i, hwi, hdiff⟩ := differs_at ((mem_powersetIn hw).mp (haX hx)).2 hps
        (mt ZFSet.mem_singleton.mpr hne)
      exact ⟨i, hwi, x, hx, hnx, hdiff⟩)
  obtain ⟨hgM, hgf⟩ := (TransitiveModel.mem_funsIn omega_mem hw).mp hg
  have hs : ran g ⊆ aleph1In M := by
    intro i hi
    obtain ⟨n, hn⟩ := mem_ran.mp hi
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hn)).2
  obtain ⟨α, hα, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hgM) hs
    (range_countable hgM hgf)
  refine ⟨ran f, ran_mem hf, ?_, ?_, α, hα, ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := mem_ran.mp hx
    exact (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hinj.1.1 hn)).2).1
  · have hfinj : Function.Injective (fun n : ℕ ↦ apply f (zfNat n)) :=
      fun n m h ↦ zfNat_injective (hinj.apply_inj (zfNat_mem_omega n) (zfNat_mem_omega m) h)
    refine (Set.infinite_range_of_injective hfinj).mono ?_
    rintro _ ⟨n, rfl⟩
    exact mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hinj.1)
      ((dom_eq_of_isFunc hinj.1).symm ▸ zfNat_mem_omega n)⟩
  · intro x hx
    obtain ⟨n, hnx⟩ := mem_ran.mp hx
    have hn := (ZFSet.pair_mem_prod.mp (hinj.1.1 hnx)).1
    obtain ⟨y, _, hny, hdif⟩ := hstep n hn
    obtain rfl := (isFunction_of_isFunc hinj.1).2 _ _ _ hnx hny
    exact differs_before (hb _ (mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hn)⟩)) hdif

/-- Shells at a point over each stage of the resolution. Off the fibre the
shell number is locally constant. Near the point the numbers grow without
bound, and each splitter eventually decides their colour. -/
def ShellsIn (M : Set ZFSet.{0}) [TransitiveModel M] (T 𝒮 : ZFSet.{0}) : Prop :=
  let X := powersetIn M (aleph1In M)
  ∀ p ∈ X, ∀ α ∈ aleph1In M, ∃ r ∈ M, ZFSet.IsFunc X ZFSet.omega r ∧
    (∀ y ∈ X, y ∩ α ≠ p ∩ α → ∃ V ∈ T, y ∈ V ∧
      ∀ z ∈ V, z ∩ α ≠ p ∩ α ∧ apply r z = apply r y) ∧
    (∀ N ∈ ZFSet.omega, ∃ U ∈ T, p ∈ U ∧
      ∀ x ∈ U, x ∩ α ≠ p ∩ α → N ∈ apply r x) ∧
    ∀ S ∈ 𝒮, ∃ U ∈ T, p ∈ U ∧
      ((∀ x ∈ U, x ∩ α ≠ p ∩ α → apply r x ∈ S) ∨
        ∀ x ∈ U, x ∩ α ≠ p ∩ α → apply r x ∉ S)

/-- Local constancy away from each fibre separates points. -/
theorem ShellsIn.hausdorff (h : ShellsIn M T 𝒮) :
    HausdorffIn (powersetIn M (aleph1In M)) T := by
  intro a ha b hb hne
  obtain ⟨i, hi, hd⟩ := differs_at ((mem_powersetIn aleph1In_mem).mp hb).2
    ((mem_powersetIn aleph1In_mem).mp ha).2 hne.symm
  obtain ⟨r, _, hr, hloc, hlarge, _⟩ := h a ha (insert i i) (isLimitOrdinal_aleph1In.2.2 i hi)
  obtain ⟨V, hv, hbV, hV⟩ := hloc b hb (differs_before (ZFSet.mem_insert _ _) hd)
  obtain ⟨U, hu, haU, hU⟩ := hlarge _ (apply_mem_codomain hr hb)
  refine ⟨U, hu, V, hv, haU, hbV, fun z _ ⟨hzU, hzV⟩ ↦ ?_⟩
  obtain ⟨hdiff, heq⟩ := hV z hzV
  exact ZFSet.mem_irrefl _ (heq ▸ hU z hzU hdiff : apply r b ∈ apply r b)

private theorem infinite_of_unbounded (hi : IsInfiniteSubOmega A) : A.toSet.Infinite := by
  intro hfin
  obtain ⟨m, hm⟩ := (hfin.preimage zfNat_injective.injOn).bddAbove
  obtain ⟨n, hn, hmn⟩ := hi.2 _ (zfNat_mem_omega m)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hi.1 hn)
  exact (zfNat_mem_iff.mp hmn).not_ge (hm (show k ∈ zfNat ⁻¹' A.toSet from hn))

/-- The splitting argument can be carried out using just the sets in the model. -/
theorem ShellsIn.not_converges (h : ShellsIn M T 𝒮)
    (hsplit : ∀ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S)) :
    ¬ ConvergesIn M (powersetIn M (aleph1In M)) T := by
  rintro ⟨p, hp, A, ha, has, hi, hconv⟩
  obtain ⟨B, hb, hba, hbi, α, hα, hdiff⟩ := common_stage ha has hi hp
  obtain ⟨r, hr, hrf, _, hlarge, hdecide⟩ := h p hp α hα
  let D := ZFSet.sep (fun n ↦ ∃ x ∈ B, ZFSet.pair x n ∈ r) ZFSet.omega
  have hd : D ∈ M := by
    apply sep_mem_of_definable _ omega_mem
    exact (Delta0Pred.bex_const trans hb
      (Delta0Pred.pair_mem_const trans nonempty hr 0 1)).toDefinable
  have hflarge : IsInfiniteSubOmega D := by
    refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
    obtain ⟨U, hu, hpu, hU⟩ := hlarge N hN
    obtain ⟨F, hf, _, hfin, huf⟩ := hconv U hu hpu
    have hff := finite_members ((isFiniteIn_iff_exists_hasInjectionIn_omega hf).mpr hfin)
    obtain ⟨x, hx, hnot⟩ := Set.not_subset.mp (fun hsub ↦ hbi (hff.subset hsub))
    have hxB : x ∈ B := hx
    obtain ⟨n, hxn, _⟩ := hrf.2 x (has (hba hxB))
    refine ⟨n, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hrf.1 hxn)).2, x, hxB, hxn⟩, ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hrf) hxn]
    exact hU x ((huf x (hba hxB)).resolve_right hnot) (hdiff x hxB)
  obtain ⟨S, hs, hin, hout⟩ := hsplit D ((mem_powersetIn omega_mem).mpr ⟨hd, hflarge.1⟩)
    hflarge
  obtain ⟨U, hu, hpu, hU⟩ := hdecide S hs
  obtain ⟨F, hf, _, hfin, huf⟩ := hconv U hu hpu
  have hff := (finite_members ((isFiniteIn_iff_exists_hasInjectionIn_omega hf).mpr hfin)).image
    (apply r)
  have hboth {C : ZFSet.{0}} (hc : IsInfiniteSubOmega C) (hsub : C ⊆ D) :
      ∃ x ∈ U, x ∩ α ≠ p ∩ α ∧ apply r x ∈ C := by
    obtain ⟨n, hn, hn'⟩ := Set.not_subset.mp (fun hsub' ↦
      infinite_of_unbounded hc (hff.subset hsub'))
    obtain ⟨x, hx, hxn⟩ := (ZFSet.mem_sep.mp (hsub hn)).2
    have he := apply_eq_of_mem (isFunction_of_isFunc hrf) hxn
    exact ⟨x, (huf x (hba hx)).resolve_right fun hxf ↦ hn' ⟨x, hxf, he⟩, hdiff x hx, he ▸ hn⟩
  rcases hU with hU | hU
  · obtain ⟨x, hx, hdiff', hn⟩ := hboth hout fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1
    exact (ZFSet.mem_sdiff.mp hn).2 (hU x hx hdiff')
  · obtain ⟨x, hx, hdiff', hn⟩ := hboth hin fun _ hy ↦ (ZFSet.mem_inter.mp hy).1
    exact hU x hx hdiff' (ZFSet.mem_inter.mp hn).2

/-- A compact resolution for an internal family of subsets of `ω` of
size at most `ℵ₁`. The topology must be compact, with uncountably many clopen
coordinates, and must realize the shell conditions for that family. -/
def CompactResolutionIn (M : Set ZFSet.{0}) [TransitiveModel M] (𝒮 : ZFSet.{0}) : Prop :=
  let X := powersetIn M (aleph1In M)
  ∃ T ∈ M, IsTopologyIn M X T ∧ CompactIn M X T false ∧ ShellsIn M T 𝒮 ∧
    ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧ ClopenCoordinates X T I

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end
end _Consolidated_019

-- Source: TbeOp0179.lean
section _Consolidated_020

/-!
# Countable spread of the square does not imply a countable network

The cosmic form of Todorčević's Conjecture (M) asks whether every regular `T₁` space whose
square has no uncountable discrete subspace has a countable network. A space with a countable
network is hereditarily separable and hereditarily Lindelöf, so this form implies the original
Conjecture (M), which asks only for those two properties. The original conjecture fails in ZFC.
Assaf Shani's *On Moore's partition* (2016), Theorems 13–14 and Corollary 15, gives a two-column
coloring of the first uncountable ordinal; Shani records an earlier announcement by Yinhe Peng and
Liuzhen Wu. Marking the diagonal of each color profile of this coloring gives a regular
nonseparable `T₁` space whose square has countable spread. That space is constructed and verified
in `TopologyByExample.OpenProblems.Solutions.TbeOp0018`, and we deduce from it that the cosmic
form fails as well. The same space refutes the version of the question asked by Gruenhage and Moore,
whose hypothesis is stated with discrete subsets instead of the spread.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0179

open Cardinal
open TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
open TopologyByExample.OpenProblems.CompactaAndHomogeneity

/-- A cosmic space is hereditarily separable. -/
theorem hereditarilySeparableSpace_of_isCosmicSpace {X : Type*} [TopologicalSpace X]
    (h : IsCosmicSpace X) : HereditarilySeparableSpace X := by
  obtain ⟨-, -, 𝒩, h𝒩c, h𝒩⟩ := h
  have : CountableNetwork X := ⟨𝒩, h𝒩c, fun x U hU hx ↦ h𝒩 U hU x hx⟩
  exact CountableNetwork.hereditarilySeparable

/-- The cosmic form of Conjecture (M) implies the original form: a cosmic space is hereditarily
separable and hereditarily Lindelöf. -/
theorem squareCountableSpread_of_cosmic (h : TodorcevicConjectureMCosmic) :
    TodorcevicConjectureMSquareCountableSpread := fun X _ hr ht hs ↦
  have hc : IsCosmicSpace X := h X hr ht hs
  ⟨hereditarilySeparableSpace_of_isCosmicSpace hc,
    TbeOp1242.hereditarilyLindelofSpace_of_isCosmicSpace hc⟩

/-- Countable spread of the square of a regular `T₁` space does not imply that the space is
cosmic. -/
theorem disproved : ¬ TodorcevicConjectureMCosmic := fun h ↦
  TbeOp0018.disproved (squareCountableSpread_of_cosmic h)

/-- In a space of countable spread every discrete subset is countable. -/
theorem countable_of_isDiscrete {Y : Type} [TopologicalSpace Y] (hs : topSpread Y ≤ ℵ₀)
    {D : Set Y} (hD : IsDiscrete D) : D.Countable :=
  Set.countable_coe_iff.mp (mk_le_aleph0_iff.mp ((TbeOp0442.le_spread D hD).trans hs))

/-- The question of Gruenhage and Moore, stated with discrete subsets of the square, implies the
cosmic form of Conjecture (M), stated with the spread of the square. -/
theorem cosmic_of_squareNoUncountableDiscrete
    (h : GruenhageMooreSquareNoUncountableDiscreteCosmic) : TodorcevicConjectureMCosmic :=
  fun X _ hr ht hs ↦ h X hr ht fun _ hD ↦ countable_of_isDiscrete hs hD

/-- A regular `T₁` space whose square has no uncountable discrete subspace need not be cosmic. -/
theorem disproved_squareNoUncountableDiscrete :
    ¬ GruenhageMooreSquareNoUncountableDiscreteCosmic := fun h ↦
  disproved (cosmic_of_squareNoUncountableDiscrete h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0179

end
end _Consolidated_020

-- Source: TbeOp2253.lean
section _Consolidated_021

/-!
# TBE-OP-2253: the countable power of Johnstone's dcpo is `C_σ`-determined

Problem 9 of Zhao's list (*Directed complete posets determined by Scott closed set lattices and
related work*, Questions and Answers in General Topology 40(2) (2022), 91–106) asks whether the
countable power `J^ℕ` of Johnstone's non-sober dcpo `J = ℕ × (ℕ ∪ {∞})`, ordered by
`(m, n) ≤ (m', n')` iff `m = m'` and `n ≤ n'`, or `n' = ∞` and `n ≤ m'`, is `C_σ`-determined.
Chen and He answer it positively (*Cσ-unique dcpos: intrinsic characterizations and
counterexamples*, arXiv:2609.40191, preprint, Theorem 4.7, for every power `J^I`); both were read
directly. `proved` proves `ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined`.

The proof (`TbeOp2253.Reconstruct`, `TbeOp2253.Johnstone`, `TbeOp2253.Power`) follows the
structure of Chen–He's Theorems 4.3, 4.6 and 4.7, with our own streamlining: generators with
finite principal ideals instead of generators with `C_σ`-unique (quasicontinuous) principal
ideals, and a direct order-theoretic argument for the step that uses local domination. The
results of Ho, Goubault-Larrecq, Jung and Xi that Chen–He quote (their Proposition 4.1) were not
read; the parts we need are proved here. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380

/-! ### Invariance of `C_σ`-determinacy under order isomorphisms -/

section Invariance

variable {P P' : Type} [PartialOrder P] [PartialOrder P']

/-- Images of Scott-closed sets under order isomorphisms are Scott-closed. -/
theorem ScottClosed.image_orderIso (φ : P ≃o P') {F : Set P} (hF : ScottClosed F) :
    ScottClosed (φ '' F) := by
  refine ⟨fun a b hba ha ↦ ?_, fun d hd hne hdir a ha ↦ ?_⟩
  · obtain ⟨x, hx, rfl⟩ := ha
    refine ⟨φ.symm b, hF.1 ?_ hx, φ.apply_symm_apply b⟩
    rwa [← φ.le_iff_le, φ.apply_symm_apply]
  · have hd' : φ.symm '' d ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨x, hx, rfl⟩ := hd hy
      rwa [φ.symm_apply_apply]
    have hmem := hF.2 hd' (hne.image _)
      (directedOn_image_of_monotone φ.symm.monotone hdir) ((φ.symm.isLUB_image').2 ha)
    exact ⟨_, hmem, φ.apply_symm_apply a⟩

/-- An order isomorphism induces an order isomorphism of Scott-closed-set lattices. -/
def clMap (φ : P ≃o P') : Cl P ≃o Cl P' where
  toFun F := Cl.mk (φ '' F.val) (ScottClosed.image_orderIso φ F.scottClosed)
  invFun G := Cl.mk (φ.symm '' G.val) (ScottClosed.image_orderIso φ.symm G.scottClosed)
  left_inv F := Subtype.ext (φ.toEquiv.symm_image_image F.val)
  right_inv G := Subtype.ext (φ.toEquiv.image_symm_image G.val)
  map_rel_iff' := image_subset_image_iff φ.injective

/-- **`C_σ`-determinacy is invariant under order isomorphisms.** -/
theorem isCSigmaDetermined_of_orderIso (φ : P ≃o P') (h : IsCSigmaDetermined P) :
    IsCSigmaDetermined P' := by
  refine ⟨fun D hne hdir ↦ ?_, fun Q _ hQ ⟨e, he⟩ ↦ ?_⟩
  · have hdir' : DirectedOn (· ≤ ·) D := hdir
    obtain ⟨s, hs1, hs2⟩ := h.1 (φ.symm '' D) (hne.image _) fun x hx y hy ↦
      directedOn_image_of_monotone φ.symm.monotone hdir' x hx y hy
    have hs : IsLUB (φ.symm '' D) s := ⟨fun x hx ↦ hs1 x hx, fun u hu ↦ hs2 u hu⟩
    have hs' : IsLUB D (φ s) := by
      have := φ.symm.isLUB_image.1 hs
      rwa [OrderIso.symm_symm] at this
    exact ⟨φ s, fun x hx ↦ hs'.1 hx, fun u hu ↦ hs'.2 hu⟩
  · obtain ⟨g, hg⟩ := h.2 Q hQ ⟨(clMap φ).toEquiv.trans e, fun F₁ F₂ ↦ by
      change F₁ ≤ F₂ ↔ e (clMap φ F₁) ≤ e (clMap φ F₂)
      rw [← (clMap φ).le_iff_le]
      exact he _ _⟩
    refine ⟨φ.symm.toEquiv.trans g, fun x y ↦ ?_⟩
    change x ≤ y ↔ g (φ.symm x) ≤ g (φ.symm y)
    rw [← hg, φ.symm.le_iff_le]

end Invariance

/-! ### Johnstone's order on `ℕ × Option ℕ` -/

/-- The identification of `ℕ × Option ℕ` with `JPt`. -/
def toJPt : JohnstoneCarrier ≃ JPt where
  toFun a := match a.2 with
    | some n => JPt.fin a.1 n
    | none => JPt.inf a.1
  invFun x := match x with
    | JPt.fin m n => (m, some n)
    | JPt.inf m => (m, none)
  left_inv a := by rcases a with ⟨m, _ | n⟩ <;> rfl
  right_inv x := by cases x <;> rfl

/-- The catalogue's `johnstoneLe` is the order of `JPt`. -/
theorem johnstoneLe_iff (a b : JohnstoneCarrier) : johnstoneLe a b ↔ toJPt a ≤ toJPt b := by
  rcases a with ⟨m, _ | n⟩ <;> rcases b with ⟨m', _ | n'⟩ <;> exact Iff.rfl

/-- **TBE-OP-2253 (Chen–He, Theorem 4.7, `I = ℕ`).** The countable power of Johnstone's dcpo is
`C_σ`-determined. -/
theorem proved : ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined := by
  intro J _ e he
  let ψ : J ≃o JPt := ⟨e.trans toJPt, fun {a b} ↦ by
    change toJPt (e a) ≤ toJPt (e b) ↔ a ≤ b
    rw [he, johnstoneLe_iff]⟩
  let Ψ : (ℕ → J) ≃o (ℕ → JPt) := ⟨Equiv.piCongrRight fun _ ↦ ψ.toEquiv, fun {f g} ↦ by
    change (fun i ↦ ψ (f i)) ≤ (fun i ↦ ψ (g i)) ↔ f ≤ g
    simp only [Pi.le_def, ψ.le_iff_le]⟩
  exact isCSigmaDetermined_of_orderIso Ψ.symm isCSigmaDetermined_jPow

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end
end _Consolidated_021

-- Source: TbeOp0326.lean
section _Consolidated_022

/-!
# A countably tight topological group whose square fails countable tightness

We answer Comfort's Question 1A.15 in *Open Problems in Topology* and the
paratopological group question of Arhangel'skii and Tkachenko (Problem 5.2.8).

Moore's simultaneous oscillations on finite blocks give a coloring with a finite degree
bound on each row. For rectangles respecting these bounds, we can prescribe a matrix of
colors. We use the nonzero binary vectors of length two as colors. Linear tests using
these vectors, together with the degree filtration, define a Hausdorff group topology
on the direct sum of the binary planes. The matrix property gives countable tightness.
The two generators in each plane witness its failure in the square.

The oscillation argument follows J. T. Moore, *A solution to the L space problem and
related ZFC constructions*, arXiv version, Lemma 4.1 (1)–(2). See also A. Shani,
*On Moore's partition*, Theorem 9, and the fixed-width coloring in Section 5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

/-- TBE-OP-0326. There exists a countably tight Hausdorff topological group whose
square fails countable tightness. -/
public theorem comfort :
    TopologicalGroups.ComfortCountablyTightGroupNonCountablyTightSquare := by
  obtain ⟨_, _, hc⟩ := exists_rowPattern Color exists_blockOsc
  exact comfort_of_rowPattern hc

/-- TBE-OP-1930. The same group gives an example among paratopological groups. -/
public theorem paratopological :
    ArhangelskiiTkachenkoGroups1.At528ZfcParaCountablyTightNonCountablyTightSquare := by
  obtain ⟨G, g, t, hG, hT, hC, hP⟩ := comfort
  exact ⟨G, g, t, continuous_mul, hT, hC, hP⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end _Consolidated_022

-- Source: TbeOp0473/Square.lean
section _Consolidated_023

/-!
# An open family witnessing uncountable o-tightness in the square

The pairs of generators from TbeOp0326.Group lie in open rectangles fixing one row.
An upper test cannot annihilate both prescribed values in the same rectangle,
because the color has a nonzero coordinate and no other row can cancel its action.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open ArhangelskiiTkachenkoGroups1

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- The rectangle prescribing the two generators at a fixed row. -/
def rectangle (α : Ω) : Set (Rows × Rows) :=
  {x | x α = (1, 0)} ×ˢ {x | x α = (0, 1)}

theorem rectangle_open (d : Ω → ℕ) (c : Ω → Ω → Color) (α : Ω) :
    letI := (kernelBasis d c).topology
    IsOpen (rectangle α) := by
  let := (kernelBasis d c).topology
  have h (v : Row) : IsOpen {x : Rows | x α = v} := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦
      ((kernelBasis d c).nhds_hasBasis x).mem_iff.mpr
        ⟨_, ⟨d α + 1, ∅, rfl⟩, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    have he : z α = 0 := Finsupp.notMem_support_iff.mp
      fun ha ↦ Nat.not_succ_le_self _ (hz.1 α ha)
    change (x + z) α = v
    rw [Finsupp.add_apply, he, add_zero]
    exact hx
  exact (h _).prod (h _)

private theorem single_mem_kernel {n : ℕ} {α : Ω} {F : Finset Ω}
    (hn : n ≤ d α) (hF : ∀ β ∈ F, β ≤ α) (v : Row) :
    Finsupp.single α v ∈ rowKernel d c n F := by
  constructor
  · intro γ hγ
    have : γ = α := Finset.mem_singleton.mp (Finsupp.support_single_subset hγ)
    exact this.symm ▸ hn
  · intro β hβ γ
    by_cases he : α = γ
    · subst γ
      simp [weight, not_lt.mpr (hF β hβ), dot]
    rw [Finsupp.single_eq_of_ne (Ne.symm he), map_zero]

theorem not_o_tight_square (hc : RowConstant d c) :
    letI := (kernelBasis d c).topology
    ¬ IsCountablyOTight (Rows × Rows) := by
  let := (kernelBasis d c).topology
  have h := (kernelBasis d c).nhds_zero_hasBasis
  have hprod := h.prod_nhds h
  have hcl : ((0, 0) : Rows × Rows) ∈ closure (⋃₀ range rectangle) := by
    rw [mem_closure_iff_frequently, hprod.frequently_iff]
    rintro ⟨_, _⟩ ⟨⟨n, E, rfl⟩, ⟨m, F, rfl⟩⟩
    obtain ⟨α, hα, hd⟩ := hc.1 (max n m) ((E ∪ F).sup id)
    have hle (β) (hβ : β ∈ E ∪ F) : β ≤ α :=
      (Finset.le_sup (f := id) hβ).trans hα.le
    refine ⟨rowPair α,
      ⟨single_mem_kernel ((le_max_left _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_left _ hβ)) _,
       single_mem_kernel ((le_max_right _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_right _ hβ)) _⟩,
      mem_sUnion.mpr ⟨_, mem_range_self α, ?_⟩⟩
    simp [rectangle, rowPair]
  intro ht
  obtain ⟨C, hC, hcount, hzero⟩ :=
    ht (range rectangle) _ (by rintro _ ⟨α, rfl⟩; exact rectangle_open d c α) hcl
  choose i hi using fun U : C ↦ hC U.property
  have := hcount.to_subtype
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hbase : (rowKernel d c 0 {β} : Set Rows) ∈ kernelBasis d c := ⟨0, {β}, rfl⟩
  rw [mem_closure_iff_frequently, hprod.frequently_iff] at hzero
  obtain ⟨p, ⟨hp, hq⟩, hpC⟩ :=
    hzero (rowKernel d c 0 {β}, rowKernel d c 0 {β}) ⟨hbase, hbase⟩
  obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hpC
  let α := i ⟨U, hU⟩
  have hlt : α < β := (hγ (mem_range_self _)).trans_lt hβ
  have he : rectangle α = U := hi ⟨U, hU⟩
  rw [← he] at hu
  have h₁ : dot (weight c α β) (p.1 α) = 0 := hp.2 _ (Finset.mem_singleton_self _) α
  have h₂ : dot (weight c α β) (p.2 α) = 0 := hq.2 _ (Finset.mem_singleton_self _) α
  rw [show p.1 α = (1, 0) from hu.1] at h₁
  rw [show p.2 α = (0, 1) from hu.2] at h₂
  refine (c α β).property (Prod.ext ?_ ?_)
  · simpa [weight, hlt, dot] using h₁
  · simpa [weight, hlt, dot] using h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end
end
end _Consolidated_023

-- Source: TbeOp1151.lean
section _Consolidated_024

/-!
# Evaluation need not induce an isomorphism of Bohr compactifications

We answer Wu's question in Galindo, Hernández and Wu, *Open Problems in Topology II*,
Chapter 42, Question 4. Use the discrete group of null-homotopic maps of the quaternionic
sphere from the counterexample to Question 3. Restriction to the compact family of point
representations defines a homomorphism from the Chu quasi-dual to the group of continuous
maps of the sphere. It takes the element constructed there to the identity map. A continuous
character on the mapping group detects this map and vanishes on every null-homotopic map.
It therefore distinguishes the two compactifications with their prescribed evaluation maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Opit2Ch38To55 TbeOp0464

/-- Restriction to the compact family of point representations as a homomorphism. -/
def traceHom : D →* C(ThreeSphere, ThreeSphere) where
  toFun a := traceMap (unpack a)
  map_one' := (traceMap_eval (unpack 1) 1 (epsilon_apply 1)).trans rfl
  map_mul' a b := by
    ext x : 1
    apply Function.LeftInverse.injective
      (show Function.LeftInverse firstRow quat from firstRow_quat)
    apply Subtype.ext
    rw [ContinuousMap.mul_apply, quat_mul, quat_traceMap, quat_traceMap, quat_traceMap]
    rfl

/-- No compatible isomorphism exists for the Bohr compactifications of this example. -/
theorem not_wuBohrCompactificationOfChuQuasiDual :
    ¬ WuBohrCompactificationOfChuQuasiDual := by
  intro hw
  obtain ⟨K, _, _, χ, _, _, _, hχ, hnull, hn⟩ := exists_character
  obtain ⟨B, _, _, i, hB, ht, hc, hi, hd, hu⟩ := exists_bohr G
  obtain ⟨C, _, _, j, hC, ht', hc', hj, hd', hv⟩ := exists_bohr D
  obtain ⟨Φ, hΦ, _, he⟩ := hw G inferInstance inferInstance inferInstance isMAP D unpack
    inferInstance (fun _ π ↦ π.property.1) (fun _ _ _ _ ↦ rfl) B C i j epsilon
    hB ht hc hC ht' hc' hi hd hj hd' epsilon_apply hu hv
  have htH : Continuous traceHom := traceMap.continuous.comp unpack.continuous
  obtain ⟨F, ⟨hF, hFj⟩, _⟩ := hv K (χ.comp traceHom) inferInstance inferInstance inferInstance
    (hχ.comp htH)
  have eq : (fun x ↦ F (Φ x)) = fun _ ↦ (1 : K) := by
    funext x
    exact EqOn.closure (s := range i) (by
      rintro _ ⟨g, rfl⟩
      change F (Φ (i g)) = 1
      rw [he g, hFj, MonoidHom.comp_apply]
      have e : traceHom (epsilon g) = g.toMap := traceMap_eval _ _ (epsilon_apply g)
      rw [e, hnull]) (hF.comp hΦ) (continuous_const (y := (1 : K))) (hd x)
  let p := unpack.symm patch
  have h : traceHom p = ContinuousMap.id ThreeSphere := traceMap_patch
  have ht := congrFun eq (Φ.symm (j p))
  change F (Φ (Φ.symm (j p))) = 1 at ht
  rw [Φ.apply_symm_apply, hFj, MonoidHom.comp_apply, h] at ht
  exact hn ht

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end
end _Consolidated_024

-- Source: TbeOp1757/Transfer.lean
section _Consolidated_025

/-!
# From box-null sets of reals to box-null sets of binary expansions

`cantorBoxNull_expansions`: if `X ⊆ ℝ` is box-null (`TbeOp1003.IsBoxNull`), then the set of all
binary expansions of the points of `X` (both expansions of a dyadic rational included) is
box-null in the Cantor space (`CantorBoxNull`).

The point is that a ball of radius `2⁻ᴸ` around `y` only meets expansions whose first `L` digits
give a partial sum `m / 2ᴸ` with `⌊2ᴸ y⌋ - 1 ≤ m ≤ ⌊2ᴸ y⌋ + 1`, and that the first `L` digits are
determined by that partial sum (`eq_of_psum_eq`). So `B` balls give at most `3 B` prefixes. This
is the counting step of the proof of Corollary 5.2 in O. Zindulka, *Null-additive sets and
packing measures* (preprint, arXiv:2610.05283), where the preimage of a set of diameter `δ` under
the binary-expansion map is covered by three sets of diameter at most `δ`; the details here are
our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (IsBoxNull)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The partial sum `∑_{i<L} x i / 2^(i+1)` of a binary sequence, as in `IsBinaryExpansionOf`. -/
noncomputable def psum (L : ℕ) (x : ℕ → Bool) : ℝ :=
  (Finset.range L).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0)

/-- Partial sums are nonnegative. -/
theorem psum_nonneg (L : ℕ) (x : ℕ → Bool) : 0 ≤ psum L x :=
  Finset.sum_nonneg fun i _ => by split_ifs <;> positivity

/-- Partial sums are at most `1 - 2⁻ᴸ`. -/
theorem psum_le (L : ℕ) (x : ℕ → Bool) : psum L x ≤ 1 - (1 / 2 : ℝ) ^ L := by
  induction L with
  | zero => simp [psum]
  | succ L ih =>
    simp only [psum, Finset.sum_range_succ] at ih ⊢
    have : (if x L then ((1 : ℝ) / 2) ^ (L + 1) else 0) ≤ (1 / 2 : ℝ) ^ (L + 1) := by
      split_ifs <;> first | exact le_rfl | positivity
    rw [pow_succ] at this ⊢
    linarith

/-- Peeling off the first digit. -/
theorem psum_succ (L : ℕ) (x : ℕ → Bool) :
    psum (L + 1) x = (if x 0 then 1 / 2 else 0) + psum L (fun i => x (i + 1)) / 2 := by
  simp only [psum, Finset.sum_range_succ', Finset.sum_div]
  rw [add_comm]
  congr 1
  · split_ifs <;> norm_num
  · refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> ring

/-- The first `L` digits are determined by the partial sum. -/
theorem eq_of_psum_eq {L : ℕ} {x x' : ℕ → Bool} (h : psum L x = psum L x') :
    ∀ i < L, x i = x' i := by
  induction L generalizing x x' with
  | zero => intro i hi; omega
  | succ L ih =>
    rw [psum_succ, psum_succ] at h
    have ha := psum_nonneg L (fun i => x (i + 1))
    have hb := psum_le L (fun i => x (i + 1))
    have ha' := psum_nonneg L (fun i => x' (i + 1))
    have hb' := psum_le L (fun i => x' (i + 1))
    have hp : (0 : ℝ) < (1 / 2) ^ L := by positivity
    have h0 : x 0 = x' 0 := by
      cases hx : x 0 <;> cases hx' : x' 0 <;> simp only [hx, hx'] at h ⊢ <;>
        simp at h <;> nlinarith
    rw [h0] at h
    have htail := ih (x := fun i => x (i + 1)) (x' := fun i => x' (i + 1)) (by linarith)
    intro i hi
    rcases i with _ | i
    · exact h0
    · exact htail i (by omega)

/-- `2ᴸ` times a partial sum is an integer. -/
theorem exists_int_psum (L : ℕ) (x : ℕ → Bool) : ∃ m : ℤ, psum L x * 2 ^ L = m := by
  induction L generalizing x with
  | zero => exact ⟨0, by simp [psum]⟩
  | succ L ih =>
    obtain ⟨m, hm⟩ := ih (fun i => x (i + 1))
    refine ⟨(if x 0 then 2 ^ L else 0) + m, ?_⟩
    rw [psum_succ, pow_succ]
    split_ifs
    · push_cast; rw [← hm]; ring
    · push_cast; rw [← hm]; ring

/-- `B k / 3 → ∞` when `B k → ∞`. -/
theorem tendsto_div_three {B : ℕ → ℕ} (hB : Tendsto B atTop atTop) :
    Tendsto (fun k => B k / 3) atTop atTop := by
  refine tendsto_atTop.2 fun m => ?_
  filter_upwards [tendsto_atTop.1 hB (3 * m)] with k hk
  exact (Nat.le_div_iff_mul_le (by norm_num)).2 (by omega)

/-- **Expansions of a box-null set of reals form a box-null subset of the Cantor space.** -/
theorem cantorBoxNull_expansions {X : Set ℝ} (hX : IsBoxNull X) :
    CantorBoxNull {x | ∃ r ∈ X, IsBinaryExpansionOf x r} := by
  classical
  intro ℓ B hB
  obtain ⟨S, hXS, hS⟩ := hX (fun k => (1 / 2 : ℝ) ^ ℓ k) (fun k => by positivity) _
    (tendsto_div_three hB)
  refine ⟨fun j => {x | ∃ r ∈ S j, IsBinaryExpansionOf x r}, fun x ⟨r, hr, hxr⟩ => ?_,
    fun j => ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hXS hr)
    exact mem_iUnion.2 ⟨j, r, hj, hxr⟩
  filter_upwards [hS j] with k ⟨F, hF, hFS⟩
  set L := ℓ k
  set T : Set (ℕ → Bool) := {x | ∃ r ∈ S j, IsBinaryExpansionOf x r}
  -- a witness in `T` for each value of `2ᴸ · psum`
  have hw : ∀ m : ℤ, ∃ w : ℕ → Bool, (∃ x ∈ T, psum L x * 2 ^ L = m) → psum L w * 2 ^ L = m := by
    intro m
    by_cases hm : ∃ x ∈ T, psum L x * 2 ^ L = m
    · obtain ⟨x, -, hx⟩ := hm
      exact ⟨x, fun _ => hx⟩
    · exact ⟨fun _ => false, fun h' => absurd h' hm⟩
  choose w hw using hw
  refine ⟨(F ×ˢ range 3).image fun p => w (⌊p.1 * 2 ^ L⌋ + p.2 - 1), ?_, fun x hx => ?_⟩
  · calc _ ≤ (F ×ˢ range 3).card := Finset.card_image_le
      _ = F.card * 3 := by rw [Finset.card_product, Finset.card_range]
      _ ≤ B k / 3 * 3 := Nat.mul_le_mul_right _ hF
      _ ≤ B k := Nat.div_mul_le_self _ _
  obtain ⟨r, hr, hxr⟩ := hx
  obtain ⟨y, hy, hry⟩ := mem_iUnion₂.1 (hFS hr)
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hry
  obtain ⟨m, hm⟩ := exists_int_psum L x
  have h2L : (0 : ℝ) < 2 ^ L := by positivity
  have hhalf : (1 / 2 : ℝ) ^ L * 2 ^ L = 1 := by rw [← mul_pow]; norm_num
  have hlo : psum L x ≤ r := (hxr L).1
  have hhi : r ≤ psum L x + (1 / 2 : ℝ) ^ L := (hxr L).2
  -- `m` is within one of `⌊2ᴸ y⌋`
  have hm1 : (m : ℝ) ≤ r * 2 ^ L := by rw [← hm]; exact mul_le_mul_of_nonneg_right hlo h2L.le
  have hm2 : r * 2 ^ L ≤ m + 1 := by
    rw [← hm, ← hhalf, ← add_mul]; exact mul_le_mul_of_nonneg_right hhi h2L.le
  have hy1 : (r - y) * 2 ^ L < 1 := by rw [← hhalf]; exact mul_lt_mul_of_pos_right hry.2 h2L
  have hy2 : -1 < (r - y) * 2 ^ L := by
    rw [← hhalf, ← neg_mul]; exact mul_lt_mul_of_pos_right hry.1 h2L
  set f := ⌊y * 2 ^ L⌋
  have hf1 : (f : ℝ) ≤ y * 2 ^ L := Int.floor_le _
  have hf2 : y * 2 ^ L < f + 1 := Int.lt_floor_add_one _
  have hlow : f - 1 ≤ m := by
    have : (f : ℝ) - 2 < m := by nlinarith
    have : f - 2 < m := by exact_mod_cast this
    omega
  have hhigh : m ≤ f + 1 := by
    have : (m : ℝ) < f + 2 := by nlinarith
    have : m < f + 2 := by exact_mod_cast this
    omega
  refine ⟨w m, Finset.mem_image.2 ⟨(y, (m - f + 1).toNat), Finset.mem_product.2 ⟨hy,
    Finset.mem_range.2 (by omega)⟩, ?_⟩, ?_⟩
  · congr 1
    have : ((m - f + 1).toNat : ℤ) = m - f + 1 := Int.toNat_of_nonneg (by omega)
    simp only [this, f]; ring
  · have hwm := hw m ⟨x, ⟨r, hr, hxr⟩, hm⟩
    refine eq_of_psum_eq ?_
    have := hwm.trans hm.symm
    exact (mul_left_inj' h2L.ne').1 this.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp1757

end
end _Consolidated_025

-- Source: TbeOp0502/Scalar.lean
section _Consolidated_026

/-!
# Scalar perturbations of the doubling map

We use the real line as a coordinate along the dense ray, with the two symmetries of
the fold. The last condition is an approximate nesting formulation of the crooked
iteration property in P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, §2.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- A perturbation of the doubling map that expands intervals and bends their images. -/
structure Scalar where
  /-- The perturbed map on the real line. -/
  u : ℝ → ℝ
  /-- Continuity before folding. -/
  cont : Continuous u
  /-- Reflection symmetry. -/
  odd : ∀ x, u (-x) = -u x
  /-- Translation rule. -/
  period : ∀ (k : ℤ) (x : ℝ), u (2 * k + x) = 4 * k + u x
  /-- Uniform bound on the perturbation. -/
  near : ∀ x, |u x - 2 * x| ≤ 1 / 8
  /-- Lower bound on the expansion of every compact interval. -/
  expands : ∀ I : Set ℝ, IsCompact I → IsConnected I →
    (3 / 2) * Metric.diam I ≤ Metric.diam (u '' I)
  /-- Intersecting intervals have approximately nested images under a common iterate
  whenever their combined image stays within the specified diameter bound. -/
  bends : ∀ μ δ : ℝ, 0 < μ → 0 < δ → ∃ n : ℕ, ∀ I J : Set ℝ,
    IsCompact I → IsConnected I → IsCompact J → IsConnected J → (I ∩ J).Nonempty →
    Metric.diam (u^[n] '' (I ∪ J)) ≤ μ →
    (∀ x ∈ u^[n] '' I, ∃ y ∈ u^[n] '' J, |x - y| ≤ δ) ∨
      (∀ x ∈ u^[n] '' J, ∃ y ∈ u^[n] '' I, |x - y| ≤ δ)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end
end _Consolidated_026

-- Source: TreeLike/SmallDisplacement/Product.lean
section _Consolidated_027

/-!
# A product construction for small-displacement fixed-point-free maps

Let `B` be a compact metrizable Hausdorff space, `f : B → B` a continuous map without fixed
points, `Z ⊆ B` a closed set mapped into itself by `f`, and `ζ ∈ Z`. Inside the countable power
`ℕ → B` consider the set `seqSpace ζ Z` of sequences that equal `ζ` before some index `k` and lie
in `Z` after it (the coordinate `k` is free). This set is closed (`isClosed_seqSpace`), hence
compact metrizable.

For each `N` the map `seqMap f N` keeps the coordinates below `N`, applies `f` at the coordinate
`N` and puts `ζ` at the coordinates beyond `N`. It maps `seqSpace ζ Z` into itself (this is where
`f '' Z ⊆ Z` is used) and has no fixed point, since it moves the coordinate `N`. As it fixes the
coordinates below `N`, its displacement is uniformly small for large `N` in any compatible metric.

To see that `seqSpace ζ Z` is tree-like, take continuous surjections `σ m : B → T m` onto
Hausdorff spaces, each determined by the next and jointly separating points. Applying `σ m` to the
first `m + 1` coordinates maps `seqSpace ζ Z` onto the staircase `stair (σ m ζ) (σ m '' Z) m`
(`sigmaMap`, `sigmaMap_surjective`); these maps again form a separating sequence, so
`seqSpace ζ Z` has tree covers as soon as every staircase does (`hasTreeCovers_seqSpace`). The
conclusion `not_lewis28_of_fpf_of_stair` then gives a negative answer to Bellamy's question
whether a tree-like continuum has an `ε > 0` such that every map moving each point less than `ε`
has a fixed point.

The space and the maps follow the proof of Theorem 4.2 of P. Minc, *A tree-like continuum
admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46 (1992),
99-106, with a single factor `B` in place of the paper's sequence of factors (only
fixed-point-freeness is needed here, not the absence of periodic points of small period). The
proof of tree-likeness through maps onto staircases is the agents' own; it replaces the paper's
Proposition 4.1, whose proof rests on results of Case-Chamberlin and Sher that were not obtained.
The argument has not been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TreeLike.SmallDisplacement

variable {B : Type*} [TopologicalSpace B]

/-- The sequences in `B` that equal `ζ` before some index `k` and lie in `Z` after it. -/
def seqSpace (ζ : B) (Z : Set B) : Set (ℕ → B) :=
  {x | ∃ k, (∀ j < k, x j = ζ) ∧ ∀ j, k < j → x j ∈ Z}

/-- If `ζ ∈ Z` and `Z` is closed in a T1 space, then `seqSpace ζ Z` is closed. -/
theorem isClosed_seqSpace [T1Space B] {ζ : B} {Z : Set B} (hZ : IsClosed Z) (hζ : ζ ∈ Z) :
    IsClosed (seqSpace ζ Z) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hex : ∃ k, x k ≠ ζ := by
    by_contra h
    push Not at h
    exact hx ⟨0, fun j hj ↦ absurd hj (Nat.not_lt_zero j), fun j _ ↦ (h j).symm ▸ hζ⟩
  let k := Nat.find hex
  have hk : x k ≠ ζ := Nat.find_spec hex
  have hbelow : ∀ j < k, x j = ζ := fun j hj ↦ by
    by_contra h
    exact Nat.find_min hex hj h
  obtain ⟨j, hkj, hj⟩ : ∃ j, k < j ∧ x j ∉ Z := by
    by_contra h
    push Not at h
    exact hx ⟨k, hbelow, h⟩
  refine ⟨{y | y k ≠ ζ ∧ y j ∉ Z}, ?_, ?_, ⟨hk, hj⟩⟩
  · rintro y ⟨hyk, hyj⟩ ⟨k', hk'1, hk'2⟩
    rcases lt_trichotomy k' k with h | h | h
    · exact hyj (hk'2 j (h.trans hkj))
    · exact hyj (hk'2 j (h ▸ hkj))
    · exact hyk (hk'1 k h)
  · exact ((isOpen_compl_singleton.preimage (continuous_apply k)).inter
      ((continuous_apply j : Continuous fun y : ℕ → B ↦ y j).isOpen_preimage _
        hZ.isOpen_compl))

/-- The underlying map of `seqMap`: keep the coordinates below `N`, apply `f` at `N`, and put `ζ`
beyond `N`. -/
def seqMapFun (f : B → B) (ζ : B) (N : ℕ) (x : ℕ → B) : ℕ → B :=
  fun j ↦ if j < N then x j else if j = N then f (x N) else ζ

/-- `seqMapFun f ζ N` is continuous when `f` is. -/
theorem continuous_seqMapFun {f : B → B} (hf : Continuous f) (ζ : B) (N : ℕ) :
    Continuous (seqMapFun f ζ N) := by
  refine continuous_pi fun j ↦ ?_
  unfold seqMapFun
  split_ifs
  · exact continuous_apply j
  · exact hf.comp (continuous_apply N)
  · exact continuous_const

omit [TopologicalSpace B] in
/-- `seqMapFun f ζ N` maps `seqSpace ζ Z` into itself when `f` maps `Z` into itself and `ζ ∈ Z`. -/
theorem mapsTo_seqMapFun {f : B → B} {ζ : B} {Z : Set B} (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (N : ℕ) : MapsTo (seqMapFun f ζ N) (seqSpace ζ Z) (seqSpace ζ Z) := by
  rintro x ⟨k, hk1, hk2⟩
  by_cases hkN : k < N
  · refine ⟨k, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [seqMapFun, ite_eq_left (hj.trans hkN), hk1 j hj]
    · simp only [seqMapFun]
      split_ifs with h1 h2
      · exact hk2 j hj
      · exact hfZ (hk2 N hkN)
      · exact hζ
  · refine ⟨N, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [seqMapFun, ite_eq_left hj]
      exact hk1 j (lt_of_lt_of_le hj (not_lt.mp hkN))
    · simp only [seqMapFun, ite_eq_right (not_lt.mpr hj.le), ite_eq_right hj.ne']
      exact hζ

/-- The self-map of `seqSpace ζ Z` that keeps the coordinates below `N`, applies `f` at the
coordinate `N` and puts `ζ` at the coordinates beyond `N`. -/
def seqMap {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z) (N : ℕ) :
    C(seqSpace ζ Z, seqSpace ζ Z) where
  toFun x := ⟨seqMapFun f ζ N x, mapsTo_seqMapFun hfZ hζ N x.property⟩
  continuous_toFun :=
    ((continuous_seqMapFun f.continuous ζ N).comp continuous_subtypeVal).subtype_mk _

/-- `seqMap` does not change the coordinates below `N`. -/
theorem seqMap_apply_of_lt {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    {N j : ℕ} (hj : j < N) (x : seqSpace ζ Z) : (seqMap f hfZ hζ N x).val j = x.val j := by
  change seqMapFun f ζ N x.val j = x.val j
  simp only [seqMapFun, ite_eq_left hj]

/-- `seqMap` applies `f` at the coordinate `N`. -/
theorem seqMap_apply_self {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (N : ℕ) (x : seqSpace ζ Z) : (seqMap f hfZ hζ N x).val N = f (x.val N) := by
  change seqMapFun f ζ N x.val N = f (x.val N)
  simp only [seqMapFun, lt_irrefl, ite_false, ite_true]

/-- If `f` has no fixed point then neither has `seqMap`. -/
theorem seqMap_ne {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (hf : ∀ b, f b ≠ b) (N : ℕ) (x : seqSpace ζ Z) : seqMap f hfZ hζ N x ≠ x := by
  intro h
  apply hf (x.val N)
  rw [← seqMap_apply_self f hfZ hζ N x, h]

section Sigma

variable {T : ℕ → Type*} [∀ m, TopologicalSpace (T m)] {ζ : B} {Z : Set B}

/-- Applying `σ m` to the first `m + 1` coordinates maps `seqSpace ζ Z` into the staircase of
`σ m ζ` and `σ m '' Z`. -/
theorem mapsTo_sigma (σ : ∀ m, C(B, T m)) (m : ℕ) (x : ℕ → B) (hx : x ∈ seqSpace ζ Z) :
    (fun j : Fin (m + 1) ↦ σ m (x j)) ∈ stair (σ m ζ) (σ m '' Z) m := by
  obtain ⟨k, hk1, hk2⟩ := hx
  by_cases hkm : k ≤ m
  · refine ⟨⟨k, Nat.lt_succ_of_le hkm⟩, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [hk1 j hj]
    · exact mem_image_of_mem _ (hk2 j hj)
  · refine ⟨Fin.last m, fun j hj ↦ ?_, fun j hj ↦ absurd hj (not_lt.mpr (Fin.le_last j))⟩
    have hj' : (j : ℕ) < m := hj
    simp only [hk1 j (hj'.trans (not_le.mp hkm))]

/-- The map from `seqSpace ζ Z` to the staircase of `σ m ζ` and `σ m '' Z` applying `σ m` to the
first `m + 1` coordinates. -/
def sigmaMap (σ : ∀ m, C(B, T m)) (m : ℕ) : C(seqSpace ζ Z, stair (σ m ζ) (σ m '' Z) m) where
  toFun x := ⟨fun j ↦ σ m (x.val j), mapsTo_sigma σ m x.val x.property⟩
  continuous_toFun := (continuous_pi fun j : Fin (m + 1) ↦
    (σ m).continuous.comp ((continuous_apply (j : ℕ)).comp continuous_subtypeVal)).subtype_mk _

/-- The coordinates of `sigmaMap σ m x`. -/
theorem sigmaMap_apply (σ : ∀ m, C(B, T m)) (m : ℕ) (x : seqSpace ζ Z) (j : Fin (m + 1)) :
    (sigmaMap σ m x).val j = σ m (x.val j) := rfl

/-- If `σ m` is surjective and `ζ ∈ Z`, then `sigmaMap σ m` is surjective. -/
theorem sigmaMap_surjective (σ : ∀ m, C(B, T m)) (m : ℕ) (hs : Function.Surjective (σ m))
    (hζ : ζ ∈ Z) : Function.Surjective (sigmaMap (ζ := ζ) (Z := Z) σ m) := by
  classical
  rintro ⟨v, k, hk1, hk2⟩
  choose g hg using hs
  let zp : T m → B := fun t ↦ if h : t ∈ σ m '' Z then h.choose else ζ
  have hzpZ : ∀ t, zp t ∈ Z := fun t ↦ by
    by_cases h : t ∈ σ m '' Z
    · simp only [zp, dite_eq_left h]
      exact h.choose_spec.1
    · simp only [zp, dite_eq_right h]
      exact hζ
  have hzpσ : ∀ t ∈ σ m '' Z, σ m (zp t) = t := fun t h ↦ by
    simp only [zp, dite_eq_left h]
    exact h.choose_spec.2
  let x : ℕ → B := fun i ↦
    if h : i < m + 1 then
      (if (⟨i, h⟩ : Fin (m + 1)) < k then ζ
        else if (⟨i, h⟩ : Fin (m + 1)) = k then g (v k) else zp (v ⟨i, h⟩))
    else ζ
  have hx : x ∈ seqSpace ζ Z := by
    refine ⟨k, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · have hjm : j < m + 1 := hj.trans k.isLt
      have hjk : (⟨j, hjm⟩ : Fin (m + 1)) < k := hj
      simp only [x, dite_eq_left hjm, ite_eq_left hjk]
    · by_cases hjm : j < m + 1
      · have hjk : k < (⟨j, hjm⟩ : Fin (m + 1)) := hj
        simp only [x, dite_eq_left hjm, ite_eq_right (not_lt.mpr hjk.le), ite_eq_right hjk.ne']
        exact hzpZ _
      · simp only [x, dite_eq_right hjm]
        exact hζ
  refine ⟨⟨x, hx⟩, Subtype.ext (funext fun j ↦ ?_)⟩
  rw [sigmaMap_apply]
  have hj : (j : ℕ) < m + 1 := j.isLt
  simp only [x, dite_eq_left hj, Fin.eta]
  split_ifs with h1 h2
  · exact (hk1 j h1).symm
  · rw [hg, h2]
  · exact hzpσ _ (hk2 j (lt_of_le_of_ne (not_lt.mp h1) (Ne.symm h2)))

/-- If `σ (m + 1)` determines `σ m`, then `sigmaMap σ (m + 1)` determines `sigmaMap σ m`. -/
theorem sigmaMap_mono (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b') (m : ℕ) (x x' : seqSpace ζ Z)
    (h : sigmaMap σ (m + 1) x = sigmaMap σ (m + 1) x') : sigmaMap σ m x = sigmaMap σ m x' := by
  refine Subtype.ext (funext fun j ↦ ?_)
  rw [sigmaMap_apply, sigmaMap_apply]
  apply hmono
  have := congrArg (fun v ↦ v.val ⟨j, by omega⟩) h
  simpa only [sigmaMap_apply] using this

/-- Agreement under `σ n` implies agreement under `σ m` for `m ≤ n`, when each `σ (k + 1)`
determines `σ k`. -/
theorem sigma_eq_of_le (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b') {m n : ℕ} (hmn : m ≤ n)
    {b b' : B} (h : σ n b = σ n b') : σ m b = σ m b' := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact ih (hmono n b b' h)

/-- If the `σ m` separate points of `B`, then the maps `sigmaMap σ m` separate points of
`seqSpace ζ Z`. -/
theorem sigmaMap_sep (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b') (x x' : seqSpace ζ Z) (hne : x ≠ x') :
    ∃ m, sigmaMap σ m x ≠ sigmaMap σ m x' := by
  obtain ⟨j, hj⟩ : ∃ j, x.val j ≠ x'.val j := by
    by_contra h
    push Not at h
    exact hne (Subtype.ext (funext h))
  obtain ⟨m₀, hm₀⟩ := hsep _ _ hj
  refine ⟨max m₀ j, fun h ↦ hm₀ (sigma_eq_of_le σ hmono (le_max_left m₀ j) ?_)⟩
  have := congrArg (fun v ↦ v.val ⟨j, Nat.lt_succ_of_le (le_max_right m₀ j)⟩) h
  simpa only [sigmaMap_apply] using this

end Sigma

/-- `seqSpace ζ Z` has tree covers when `B` is compact metrizable, `Z` is closed and contains
`ζ`, and there is a separating sequence of continuous surjections `σ m` of `B` onto Hausdorff
spaces, each determined by the next, such that every staircase of `σ m ζ` and `σ m '' Z` has tree
covers. -/
theorem hasTreeCovers_seqSpace [CompactSpace B] [MetrizableSpace B]
    {T : ℕ → Type*} [∀ m, TopologicalSpace (T m)] [∀ m, T2Space (T m)] (σ : ∀ m, C(B, T m))
    (hsurj : ∀ m, Function.Surjective (σ m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b') {ζ : B} {Z : Set B} (hZ : IsClosed Z)
    (hζ : ζ ∈ Z) (hstair : ∀ m, HasTreeCovers (stair (σ m ζ) (σ m '' Z) m)) :
    HasTreeCovers (seqSpace ζ Z) := by
  have : CompactSpace (seqSpace ζ Z) :=
    isCompact_iff_compactSpace.mp (isClosed_seqSpace hZ hζ).isCompact
  exact PeriodicPointFree.hasTreeCovers_of_separating (sigmaMap σ)
    (fun m ↦ sigmaMap_surjective σ m (hsurj m) hζ) (sigmaMap_mono σ hmono)
    (sigmaMap_sep σ hmono hsep) hstair

open TopologyByExample.OpenProblems in
/-- A negative answer to Bellamy's small-displacement question for tree-like continua, from one
compact metrizable Hausdorff space `B` with two points, a fixed-point-free self-map `f`, a closed
set `Z` mapped into itself by `f`, a point `ζ ∈ Z`, and a separating sequence of continuous
surjections `σ m` onto Hausdorff spaces, each determined by the next, whose staircases of `σ m ζ`
and `σ m '' Z` have tree covers. The space `seqSpace ζ Z` is then a tree-like continuum, and the
maps `seqMap f N` are fixed-point free with displacement tending to zero. The space and the maps
follow P. Minc (1992), Theorem 4.2, with one factor `B`. -/
theorem not_lewis28_of_fpf_of_stair {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    [MetrizableSpace B] [Nontrivial B] (f : C(B, B)) (hf : ∀ b, f b ≠ b) {Z : Set B}
    (hZ : IsClosed Z) (hfZ : Set.MapsTo f Z Z) {ζ : B} (hζ : ζ ∈ Z)
    {T : ℕ → Type} [∀ m, TopologicalSpace (T m)] [∀ m, T2Space (T m)] (σ : ∀ m, C(B, T m))
    (hsurj : ∀ m, Function.Surjective (σ m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b')
    (hstair : ∀ m, HasTreeCovers (stair (σ m ζ) (σ m '' Z) m)) :
    ¬ PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp := by
  intro H
  have : CompactSpace (seqSpace ζ Z) :=
    isCompact_iff_compactSpace.mp (isClosed_seqSpace hZ hζ).isCompact
  let e : B → seqSpace ζ Z := fun b ↦ ⟨fun j ↦ if j = 0 then b else ζ, 0,
    fun j hj ↦ absurd hj (Nat.not_lt_zero j),
    fun j hj ↦ by simp only [ite_eq_right hj.ne']; exact hζ⟩
  have : Nontrivial (seqSpace ζ Z) := by
    obtain ⟨b, b', hbb'⟩ := exists_pair_ne B
    refine ⟨e b, e b', fun h ↦ hbb' ?_⟩
    simpa [e] using congrArg (fun x : seqSpace ζ Z ↦ x.val 0) h
  have htree := hasTreeCovers_seqSpace σ hsurj hmono hsep hZ hζ hstair
  let M : MetricSpace (seqSpace ζ Z) := metrizableSpaceMetric (seqSpace ζ Z)
  obtain ⟨ε, hε, hfix⟩ :=
    H (seqSpace ζ Z) (PeriodicPointFree.isTreeLikeContinuum_of_hasTreeCovers htree)
  obtain ⟨N, hN⟩ := exists_dist_lt_of_forall_lt_eq (fun n (x : seqSpace ζ Z) ↦ x.val n)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal)
    (fun x y h ↦ Subtype.ext (funext h)) hε
  obtain ⟨x, hx⟩ := hfix (seqMap f hfZ hζ N) (seqMap f hfZ hζ N).continuous
    fun x ↦ hN _ _ fun n hn ↦ (seqMap_apply_of_lt f hfZ hζ hn x).symm
  exact seqMap_ne f hfZ hζ hf N x hx

end TopologyByExample.TreeLike.SmallDisplacement

end
end _Consolidated_027

-- Source: WeakDimension/Thin.lean
section _Consolidated_028

/-!
# Thinning a compactum while preserving failure of a selection problem

Given a sequence of covers without a disjoint selection, use one block to test
each real function in a separating family. On every compact C-subspace, some
level of the function is entirely covered. Thus the remainder has no nontrivial
connected compact C-subspace. If the remainder had property C, the reserved
block would complete a selection on the original space.

For property C we use the compact-subspace conclusion of Theorem 7.8 in
Fedorchuk, *Weakly infinite-dimensional spaces* (2007). The same argument for
binary covers gives a reduction to zero-dimensional fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1


variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]

/-- Restrict one infinite block to a closed set on which it still has no solution.
Every compact set that solves the other blocks meets this closed set in a totally
disconnected set. -/
theorem thin_covers {ι : ℕ → Type} {U : ∀ n, ι n → Set X} (hu : Rows U) (hn : ¬ Screens U) :
    ∃ S : Set X, IsClosed S ∧
      ¬ Screens (fun n i ↦ (Subtype.val : S → X) ⁻¹' U (Nat.pair 0 n) i) ∧
      ∀ K : Set X, IsCompact K →
        (∀ r, Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair (r + 1) n) i)) →
        IsTotallyDisconnected (S ∩ K) := by
  obtain ⟨t, ht, hsep⟩ := exists_separators X
  let e := Nat.pairEquiv
  let B (r n : ℕ) := U (e (r, n))
  choose W ho hd hc using fun r ↦
    select_compact_levels (U := B (r + 1)) (fun n ↦ hu _) (ht r)
  let S := (⋃ r, ⋃ n, ⋃ i, W r n i)ᶜ
  have hs : IsClosed S := (isOpen_iUnion fun r ↦ isOpen_iUnion fun n ↦
    isOpen_iUnion fun i ↦ (ho r n i).1).isClosed_compl
  refine ⟨S, hs, ?_, ?_⟩
  swap
  · intro K hk hK T hT hconn a ha b hb
    by_contra hne
    obtain ⟨r, h₀, h₁⟩ := hsep a b hne
    obtain ⟨c, hcc, hlev⟩ := hc r K hk (hK r)
    obtain ⟨x, hx, he⟩ := hconn.intermediate_value ha hb (ht r).continuousOn
      (show c ∈ Icc (t r a) (t r b) by rwa [h₀, h₁])
    obtain ⟨n, i, hi⟩ := hlev x (hT hx).2 he
    exact (hT hx).1 (mem_iUnion.mpr ⟨r, mem_iUnion₂.mpr ⟨n, i, hi⟩⟩)
  intro hS
  apply hn
  obtain ⟨V, hv, hvd, hcov⟩ := ambient_selections (S := S) (U := B 0) (fun n ↦ hu _) hS
  let Z : ∀ p : ℕ × ℕ, ι (e p) → Set X := fun
    | (0, n) => V n
    | (r + 1, n) => W r n
  refine ⟨Equiv.piCongrLeft (fun n ↦ ι n → Set X) e Z, ?_, ?_, fun x ↦ ?_⟩
  · intro n
    obtain ⟨⟨r, j⟩, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    cases r
    · exact hv j
    · exact ho _ j
  · intro n
    obtain ⟨⟨r, j⟩, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    cases r
    · exact hvd j
    · exact hd _ j
  · by_cases hx : x ∈ S
    · obtain ⟨n, i, hi⟩ := hcov x hx
      refine ⟨e (0, n), i, ?_⟩
      rw [Equiv.piCongrLeft_apply_apply]
      exact hi
    · obtain ⟨r, hr⟩ := mem_iUnion.mp (not_not.mp hx)
      obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hr
      refine ⟨e (r + 1, n), i, ?_⟩
      rw [Equiv.piCongrLeft_apply_apply]
      exact hi

/-- Extract a closed subspace still without property C in which every compact
C-subspace is totally disconnected. -/
theorem exists_nonC_remainder (hn : ¬ IsCSpace X) :
    ∃ S : Set X, IsClosed S ∧ ¬ IsCSpace S ∧
      ∀ K : Set X, K ⊆ S → IsCompact K → IsCSpace K → IsTotallyDisconnected K := by
  by_contra h
  apply hn
  apply propertyC_of_screens
  intro ι U hu
  by_contra hbad
  obtain ⟨S, hs, hS, ht⟩ := thin_covers hu hbad
  have localC (K : Set X) (hK : IsCSpace K) (r : ℕ) :
      Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair r n) i) :=
    screens_of_propertyC hK fun n ↦
      ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩
  refine h ⟨S, hs, fun hc ↦ hS (localC _ hc 0), fun K hsub hk hK ↦ ?_⟩
  simpa only [inter_eq_self_of_subset_right hsub] using ht K hk (fun r ↦ localC _ hK (r + 1))

/-- In a strongly infinite-dimensional compactum there is a closed strongly
infinite-dimensional subspace meeting each weakly infinite-dimensional compact
subset of the original space in a totally disconnected set. -/
theorem exists_strong_remainder (hn : ¬ IsWeaklyInfiniteDimensional X) :
    ∃ S : Set X, IsClosed S ∧ ¬ IsWeaklyInfiniteDimensional S ∧
      ∀ K : Set X, IsCompact K → IsWeaklyInfiniteDimensional K →
        IsTotallyDisconnected (S ∩ K) := by
  by_contra h
  apply hn
  apply weak_iff_binary_screens.mpr
  intro U hu
  by_contra hbad
  obtain ⟨S, hs, hS, ht⟩ := thin_covers hu hbad
  have localW (K : Set X) (hK : IsWeaklyInfiniteDimensional K) (r : ℕ) :
      Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair r n) i) :=
    binary_screens_of_weak hK fun n ↦
      ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩
  exact h ⟨S, hs, fun hw ↦ hS (localW _ hw 0), fun K hk hK ↦
    ht K hk (fun r ↦ localW _ hK (r + 1))⟩

/-- A negative answer to TBE-OP-0091 supplies the compactum in TBE-OP-0490. -/
theorem tbe_op_0490_of_not_0091 (h : ¬ WeaklyInfiniteDimCompactMetricIsCSpace) :
    ContinuaAndDimension.WeaklyInfiniteDimCompactumNoOneDimSubcompactum := by
  by_contra hn
  apply h
  intro X _ _ _ hw
  by_contra hc
  obtain ⟨S, hs, hbad, ht⟩ := exists_nonC_remainder hc
  exact hn (tbe_op_0490_of_no_C_pieces hw hs hbad ht)

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_028

-- Source: TbeOp0928/Ray.lean
section _Consolidated_029

/-!
# A ray winding around a triod

We use the geometry of Illanes's example in Topology Proceedings 32
(2008), 55–74. Each integer marks a visit to a tip. The three tips
are visited cyclically. The extra coordinate separates the visits
and tends to zero at the limiting triod.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

/-- Cyclic labels for the three arms. -/
abbrev L := Fin 3

open scoped Fin.CommRing

/-- Ambient coordinates for the triod. -/
abbrev V := L → ℝ

/-- A point of one arm. -/
def arm (i : L) (t : ℝ) : V := Pi.single i t

theorem arm_c (i : L) : Continuous (arm i) := by
  apply continuous_pi
  intro j
  simp only [arm, Pi.single_apply]
  split <;> fun_prop

/-- The triod. -/
def fork : Set V := ⋃ i, arm i '' Icc 0 1

theorem compact_fork : IsCompact fork :=
  isCompact_iUnion fun i => isCompact_Icc.image (arm_c i)

theorem mem_fork {i : L} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : arm i t ∈ fork :=
  mem_iUnion.mpr ⟨i, t, ht, rfl⟩

/-- The triangular traversal, used at nonnegative real times. -/
def walk (t : ℝ) : V :=
  let n := ⌊t + 1 / 2⌋₊
  arm n (1 - 2 * |t - n|)

theorem walk_eq {n : ℕ} {t : ℝ} (hl : n - (1 / 2 : ℝ) ≤ t) (hu : t ≤ n + (1 / 2 : ℝ)) :
    walk t = arm n (1 - 2 * |t - n|) := by
  have hm : 0 ≤ t + 1 / 2 := by linarith
  rcases hu.eq_or_lt with h | h
  · subst t
    rw [walk, show (n : ℝ) + 1 / 2 + 1 / 2 = ↑(n + 1 : ℕ) by push_cast; ring, Nat.floor_natCast]
    dsimp
    push_cast
    rw [show (n : ℝ) + 1 / 2 - (n + 1) = -(1 / 2) by ring, abs_neg, add_sub_cancel_left]
    norm_num [arm]
  · simp only [walk, Nat.floor_eq_iff hm |>.mpr
      (show (n : ℝ) ≤ t + 1 / 2 ∧ t + 1 / 2 < n + 1 from ⟨by linarith, by linarith⟩)]

theorem walk_nat (n : ℕ) : walk n = arm n 1 := by
  rw [walk_eq (n := n) (by linarith) (by linarith)]
  simp

theorem walk_c : Continuous walk := by
  have aux (n : ℕ) : ContinuousOn walk (Iic ((n : ℝ) + 1 / 2)) := by
    induction n with
    | zero =>
      apply ((arm_c 0).comp (show Continuous
            (fun t : ℝ => 1 - 2 * |t|) by fun_prop)).continuousOn.congr
      intro t ht
      change t ≤ (↑(0 : ℕ) : ℝ) + 1 / 2 at ht
      rcases le_total (-(1 / 2)) t with h | h
      · simpa using walk_eq (n := 0) (by simpa using h) ht
      · have he : ⌊t + 1 / 2⌋₊ = 0 := Nat.floor_eq_zero.mpr (by linarith)
        rw [walk, he]; simp
    | succ n ih =>
      have hc : ContinuousOn walk (Icc ((n : ℝ) + 1 / 2) (↑(n + 1 : ℕ) + (1 / 2 : ℝ))) := by
        apply ((arm_c ↑(n + 1 : ℕ)).comp
          (show Continuous
            (fun t : ℝ => 1 - 2 * |t - ↑(n + 1 : ℕ)|) by fun_prop)).continuousOn.congr
        intro t ht
        exact walk_eq (by push_cast; linarith [ht.1]) ht.2
      apply (ih.union_of_isClosed hc isClosed_Iic isClosed_Icc).mono
      exact fun t ht => (le_total t _).imp_right fun h => ⟨h, ht⟩
  apply continuous_iff_continuousAt.mpr
  intro t
  obtain ⟨n, hn⟩ := exists_nat_gt t
  exact (aux n).continuousAt (Iic_mem_nhds (by linarith))

theorem walk_mem {t : ℝ} (ht : 0 ≤ t) : walk t ∈ fork := by
  have hl := Nat.floor_le (show 0 ≤ t + 1 / 2 by linarith)
  have hu := Nat.lt_floor_add_one (t + 1 / 2)
  apply mem_fork
  exact ⟨by rw [sub_nonneg]; cases le_total 0 (t - ↑⌊t + 1 / 2⌋₊) with
    | inl hp => rw [abs_of_nonneg hp]; linarith
    | inr hp => rw [abs_of_nonpos hp]; linarith, by linarith [abs_nonneg (t - ↑⌊t + 1 / 2⌋₊)]⟩

/-- The graph of the traversal together with the limiting triod. -/
def region : Set (ℝ × V) :=
  {x | x ∈ Icc (0 : ℝ) 1 ×ˢ fork ∧ (x.1 = 0 ∨ walk (x.1⁻¹ - 1) = x.2)}

/-- Illanes's space in triod coordinates. -/
abbrev X := ↥region

theorem region_compact : IsCompact region := by
  have hc : IsClosed {x : ℝ × V | x.1 = 0 ∨ walk (x.1⁻¹ - 1) = x.2} := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    have h : x.1 ≠ 0 ∧ walk (x.1⁻¹ - 1) ≠ x.2 := not_or.mp hx
    have hp : ContinuousAt (fun y : ℝ × V => walk (y.1⁻¹ - 1)) x := walk_c.continuousAt.comp
      (((continuous_fst.continuousAt (x := x)).inv₀ h.1).sub (continuousAt_const (y := (1 : ℝ))))
    filter_upwards [(continuous_fst.continuousAt.ne_iff_eventually_ne continuousAt_const).mp h.1,
      (hp.ne_iff_eventually_ne continuous_snd.continuousAt).mp h.2] with y hy he
    exact not_or.mpr ⟨hy, he⟩
  exact (isCompact_Icc.prod compact_fork).inter_right hc

instance : CompactSpace X := isCompact_iff_compactSpace.mp region_compact

/-- Geometric height above the triod. -/
def ht (x : X) := x.val.1

/-- Projection onto the triod. -/
def pos (x : X) := x.val.2

theorem ht_c : Continuous ht := continuous_subtypeVal.fst

theorem pos_c : Continuous pos := continuous_subtypeVal.snd

/-- The height at time t. -/
def z (t : ℝ) := (1 + t)⁻¹

theorem z_mem {t : ℝ} (ht : 0 ≤ t) : z t ∈ Icc (0 : ℝ) 1 :=
  ⟨by unfold z; positivity, inv_le_one_of_one_le₀ (by linarith)⟩

theorem z_pos {t : ℝ} (ht : 0 ≤ t) : 0 < z t := by unfold z; positivity

theorem z_anti : StrictAntiOn z (Ici (0 : ℝ)) := by
  intro t ht s hs h
  have : 0 ≤ s := hs
  exact (inv_lt_inv₀ (by positivity : 0 < 1 + s)
    (by have : 0 ≤ t := ht; linarith : 0 < 1 + t)).mpr (by linarith)

/-- A point of the ray. -/
def run (t : ℝ) : X :=
  ⟨(z (max t 0), walk (max t 0)), ⟨z_mem (le_max_right ..), walk_mem (le_max_right ..)⟩,
    Or.inr (by simp [z])⟩

theorem run_c : Continuous run := by
  have hc : Continuous fun x : ℝ => max x 0 := continuous_id.max continuous_const
  exact (((continuous_const.add hc).inv₀
    (fun x => by change 1 + max x 0 ≠ 0; linarith [le_max_right x 0])).prodMk
      (walk_c.comp hc)).subtype_mk _

theorem run_ht {t : ℝ} (h : 0 ≤ t) : ht (run t) = z t := by simp [ht, run, max_eq_left h]

theorem run_pos {t : ℝ} (h : 0 ≤ t) : pos (run t) = walk t := by simp [pos, run, max_eq_left h]

/-- Base point at a prescribed triod position. -/
def base (v : V) (hv : v ∈ fork) : X := ⟨(0, v), ⟨by norm_num, hv⟩, Or.inl rfl⟩

theorem cases_X (x : X) : ht x = 0 ∨ ∃ t : ℝ, 0 ≤ t ∧ x = run t := by
  rcases x.property.2 with e | e
  · exact Or.inl e
  by_cases h : ht x = 0
  · exact Or.inl h
  have hp : 0 < ht x := lt_of_le_of_ne x.property.1.1.1 (Ne.symm h)
  have hm := sub_nonneg.mpr ((one_le_inv₀ hp).mpr x.property.1.1.2)
  right
  refine ⟨_, hm, Subtype.ext (Prod.ext ?_ ?_)⟩
  · change ht x = ht (run _)
    rw [run_ht hm, z, show 1 + ((ht x)⁻¹ - 1) = (ht x)⁻¹ by ring, inv_inv]
  · exact e.symm.trans (run_pos hm).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end
end _Consolidated_029

-- Source: TbeOp1572.lean
section _Consolidated_030

/-!
# An arbitrary product of `ℝ`-factorizable groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problems 4.3(C) and 4.23(a))
whether an arbitrary product of `ℝ`-factorizable Hausdorff topological groups is
`ℝ`-factorizable. E. Reznichenko's 2023 example answers it negatively already for two factors; we
disprove `RecentProgress2.TkachenkoArbitraryProductRFactorizableGroupsRFactorizable` with the
family indexed by `Bool` whose members are his groups `G₂ = B(L(A])` and `H₂ = B(R[B))`
(`ReznichenkoExample.lean`). They are Lindelöf, hence `ℝ`-factorizable by Tkachenko's theorem, and
the product `∀ i : Bool, _` is isomorphic, as a topological group, to `G₂ × H₂`, which is not
`ℝ`-factorizable.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1572

universe u

/-- `ℝ`-factorizability is invariant under isomorphisms of groups that are homeomorphisms. -/
theorem isRFactorizableGroup_of_mulEquiv {G G' : Type u} [Group G] [Group G'] [TopologicalSpace G]
    [TopologicalSpace G'] (e : G ≃* G') (he : Continuous e) (he' : Continuous e.symm)
    (h : IsRFactorizableGroup G) : IsRFactorizableGroup G' := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, hT2, hsc, hπ, hs, hg, hfg⟩ := h (f ∘ e) (hf.comp he)
  refine ⟨H, inferInstance, inferInstance, π.comp e.symm.toMonoidHom, g, hH, hT2, hsc,
    hπ.comp he', hs.comp e.symm.surjective, hg, fun x => ?_⟩
  simpa using hfg (e.symm x)

/-- The arbitrary-product question has a negative answer, already for a family of two groups. -/
theorem disproved : ¬ TkachenkoArbitraryProductRFactorizableGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, -, hGR, hH, hH2, -, -, hHR, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  let F : Bool → Type := fun b => cond b G H
  let iG : ∀ b, Group (F b) := fun b => match b with
    | true => ‹Group G›
    | false => ‹Group H›
  let iT : ∀ b, TopologicalSpace (F b) := fun b => match b with
    | true => ‹TopologicalSpace G›
    | false => ‹TopologicalSpace H›
  have hF : ∀ b, IsTopologicalGroup (F b) ∧ T2Space (F b) ∧ IsRFactorizableGroup (F b) := by
    intro b
    cases b
    · exact ⟨hH, hH2, hHR⟩
    · exact ⟨hG, hG2, hGR⟩
  let e : (∀ b, F b) ≃* G × H :=
    { toFun := fun p => (p true, p false)
      invFun := fun q b => match b with
        | true => q.1
        | false => q.2
      left_inv := fun p => by funext b; cases b <;> rfl
      right_inv := fun q => rfl
      map_mul' := fun _ _ => rfl }
  have he : Continuous e := (continuous_apply true).prodMk (continuous_apply false)
  have he' : Continuous e.symm := continuous_pi fun b => by
    cases b
    · exact continuous_snd
    · exact continuous_fst
  exact hGH (isRFactorizableGroup_of_mulEquiv e he he' (h Bool F hF))

end TopologyByExample.OpenProblems.Solutions.TbeOp1572

end
end _Consolidated_030

-- Source: TbeOp1573.lean
section _Consolidated_031

/-!
# The product of two Lindelöf groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problem 4.23(d)) whether the
product of two Lindelöf Hausdorff topological groups is `ℝ`-factorizable. E. Reznichenko answered
it negatively in 2023; we disprove
`RecentProgress2.TkachenkoProductTwoLindelofGroupsRFactorizable` with his groups
`G₂ = B(L(A])` and `H₂ = B(R[B))` (`ReznichenkoExample.lean`).

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1573

/-- The product of two Lindelöf Hausdorff topological groups need not be `ℝ`-factorizable. -/
theorem disproved : ¬ TkachenkoProductTwoLindelofGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, hGL, -, hH, hH2, -, hHL, -, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  exact hGH (h G H hG hG2 hGL hH hH2 hHL)

end TopologyByExample.OpenProblems.Solutions.TbeOp1573

end
end _Consolidated_031

-- Source: TbeOp1574.lean
section _Consolidated_032

/-!
# The product of two `ℝ`-factorizable groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problem 4.23(b)) whether the
product of two `ℝ`-factorizable Hausdorff topological groups is `ℝ`-factorizable. E. Reznichenko
answered it negatively in 2023; we disprove
`RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable`. His groups
`G₂ = B(L(A])` and `H₂ = B(R[B))` (`ReznichenkoExample.lean`) are Lindelöf, hence
`ℝ`-factorizable by Tkachenko's theorem, and their product is not `ℝ`-factorizable.
O. Sipacheva (arXiv:2303.08878) independently found another non-`ℝ`-factorizable product of
`ℝ`-factorizable groups, which is not formalized here.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1574

/-- The product of two `ℝ`-factorizable Hausdorff topological groups need not be
`ℝ`-factorizable. -/
theorem disproved : ¬ TkachenkoProductTwoRFactorizableGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, -, hGR, hH, hH2, -, -, hHR, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  exact hGH (h G H hG hG2 hGR hH hH2 hHR)

end TopologyByExample.OpenProblems.Solutions.TbeOp1574

end
end _Consolidated_032
