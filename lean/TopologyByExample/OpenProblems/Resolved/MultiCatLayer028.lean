/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Algebra.Module.CharacterModule
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.Topology.Algebra.PontryaginDual
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.Theorems.Consolidated.GeneralLayer012
import TopologyByExample.Theorems.Consolidated.GeneralLayer014
import TopologyByExample.Theorems.Consolidated.GeneralLayer030
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer028`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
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
  have hu' : u * x * x⁻¹ ∈ N := by simpa only [mul_inv_cancel_right] using hu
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
    simpa only [Finset.sum_const, nsmul_eq_mul, mul_one] using hsum (fun _ ↦ 1)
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
    simp only [avg, he, Finset.sum_singleton, Finset.card_singleton, Nat.cast_one, div_one]

end Mean

section Rational

variable {G Γ : Type} [Group G] [CommGroup Γ] [MulAction G Γ]

private theorem rational_on_char (χ : Γ) (hχ : ¬ IsOfFinOrder χ) :
    ∃ φ : Γ → ℚ, (∀ x y, φ (x * y) = φ x + φ y) ∧ φ χ = 1 := by
  let e : ℤ →+ Additive Γ := {
    toFun := fun n ↦ .ofMul (χ ^ n)
    map_zero' := by simp only [zpow_ofNat, pow_zero, ofMul_one]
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
  have : (polar M : Set A) = ⋂ χ ∈ M, {x | χ x = 1} := by ext; simp only [polar,
      Subgroup.coe_set_mk, Submonoid.coe_set_mk, Subsemigroup.coe_set_mk, mem_ofPred_eq, mem_iInter]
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
  have hk' : a ^ k = a := by simp only [pow_succ, pow_mul, heq, one_pow, one_mul, k]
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
    simpa only [inv_one,
        mul_one] using (show Continuous fun p : K × K ↦ p.1 * p.2⁻¹ by fun_prop).tendsto (1, 1)
  obtain ⟨B, hB, C, hC, hbc⟩ := mem_prod_iff.mp (hprod hu)
  obtain ⟨W, hw, hcl, hwc⟩ := exists_mem_nhds_isClosed_subset (inter_mem hB hC)
  let V := {x : K | ∀ g : K, g * x * g⁻¹ ∈ W}
  have hv : V ∈ 𝓝 (1 : K) := by
    obtain ⟨T, ht, hT⟩ := TbeOp0898.exists_conj_mem_of_countablyCompact hw
    exact mem_of_superset ht fun x hx g ↦ hT g x hx
  have hvw : V ⊆ W := fun x hx ↦ by simpa only [one_mul, inv_one, mul_one] using hx 1
  have hvc : IsClosed V := by
    have he : V = ⋂ g : K, (fun x ↦ g * x * g⁻¹) ⁻¹' W := by ext; simp only [mem_ofPred_eq,
        mem_iInter, mem_preimage, V]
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
  have hv' : (↑(⨅ n, t n) : Set K) ⊆ V := by simpa only [hbot, Subgroup.coe_bot,
      singleton_subset_iff] using hv1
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
      simp only [inv_one, map_one, MulAut.one_apply]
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
      simp only [finite_singleton, Finite.isClosed, IsClosed.closure_eq, mem_singleton_iff,
          preimage_mul_right_singleton, inv_inv, one_mul]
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
