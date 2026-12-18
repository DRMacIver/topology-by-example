/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.Separation.Connected
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FragaRodriguesWallace
import TopologyByExample.Spaces.SparseTwin003
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CoverMore
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.LinesWithOrigins
import all TopologyByExample.Theorems.OrderMoreUpper
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer059`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Clouds.lean
section _Consolidated_001

/-!
# Semiregular extensions by isolated points

Give every point of a space its own uncountable set of isolated neighbours.
An open set must contain all but countably many of the neighbours of each
old point it contains. The old space embeds as a closed subspace.

Trim an open set by removing the neighbours of every old point outside
it. The result is regular open, since each excluded old point has
uncountably many isolated neighbours missing from the closure. This gives
a basis of regular open sets.

Countable subsets of the added points are closed and discrete. This
preserves sequential discreteness and anticompactness. We apply this to
the cocountable real line and the split ultrafilter space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.Clouds

open FrontierMined

private inductive Y (X : Type)
  | old (x : X)
  | point (x : X) (r : ℝ)

open Y

variable {X : Type} [TopologicalSpace X]

private instance : TopologicalSpace (Y X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ x, old x ∈ U → {r | point x r ∉ U}.Countable
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun x h ↦ ((hu.2 x h.1).union (hv.2 x h.2)).mono ?_⟩
    exact fun _ hn ↦ not_and_or.mp hn
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro x ⟨U, hu, h⟩
      refine ((ha U hu).2 x h).mono ?_
      exact fun _ hn hx ↦ hn (mem_sUnion.mpr ⟨_, hu, hx⟩)

private theorem isolated {V : Set (Y X)} (h : ∀ x, old x ∉ V) : IsOpen V := by
  refine ⟨?_, fun x hx ↦ (h x hx).elim⟩
  rw [show old ⁻¹' V = ∅ from eq_empty_iff_forall_notMem.mpr h]
  exact isOpen_empty

private theorem closed_old : IsClosedEmbedding (old : X → Y X) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · exact continuous_def.mpr fun _ ho ↦ ho.1
  · exact fun _ _ h ↦ old.inj h
  · intro S hs
    apply isOpen_compl_iff.mp
    constructor
    · rw [preimage_compl, preimage_image_eq _ (show Function.Injective (@old X)
        from fun _ _ h ↦ old.inj h)]
      exact hs.isOpen_compl
    · intro x _
      simp only [mem_compl_iff, mem_image, reduceCtorEq, and_false, exists_false,
          not_false_eq_true, not_true_eq_false, ofPred_false, countable_empty]

private theorem point_open (x : X) (r : ℝ) : IsOpen ({point x r} : Set (Y X)) :=
  isolated (by simp)

private theorem point_closed (x : X) (r : ℝ) : IsClosed ({point x r} : Set (Y X)) := by
  apply isOpen_compl_iff.mp
  constructor
  · simp only [preimage, mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true,
      ofPred_true, isOpen_univ]
  · intro y _
    exact (countable_singleton r).mono (by simp [subset_def])

private instance [T1Space X] : T1Space (Y X) where
  t1 z := by
    cases z with
    | old x => rw [← image_singleton]; exact closed_old.isClosedMap _ isClosed_singleton
    | point x r => exact point_closed x r

private def proj : Y X → X
  | old x => x
  | point x _ => x

private theorem cont_proj : Continuous (proj : Y X → X) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu, fun x h ↦ ?_⟩
  change x ∈ U at h
  simp only [mem_preimage, proj, h, not_true_eq_false, ofPred_false, countable_empty]

private instance : SemiregularSpace (Y X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro z U hz hu
  cases z with
  | point x r =>
    refine ⟨_, ?_, mem_singleton (point x r), singleton_subset_iff.mpr hz⟩
    exact isRegularOpen_iff.mpr
      (by rw [(point_closed x r).closure_eq, (point_open x r).interior_eq])
  | old x =>
    let V := U ∩ proj ⁻¹' (old ⁻¹' U)
    have hv : IsOpen V := hu.inter (hu.1.preimage cont_proj)
    refine ⟨V, ?_, ⟨hz, hz⟩, inter_subset_left⟩
    apply isRegularOpen_iff.mpr
    refine Subset.antisymm ?_ (hv.subset_interior_iff.mpr subset_closure)
    have hc (y : X) (r : ℝ) (h : point y r ∈ closure V) : point y r ∈ V := by
      obtain ⟨w, hw, hwv⟩ := mem_closure_iff.mp h _ (point_open y r) rfl
      exact (mem_singleton_iff.mp hw) ▸ hwv
    rintro (y | ⟨y, r⟩) h
    · have hcnt : {r | point y r ∉ interior (closure V)}.Countable :=
        (show IsOpen (interior (closure V)) from isOpen_interior).2 y h
      obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp
        (fun he ↦ not_countable_univ (he ▸ hcnt : (univ : Set ℝ).Countable))
      have hy := (hc y r (interior_subset (not_not.mp hr))).2
      exact ⟨hy, hy⟩
    · exact hc y r (interior_subset h)

private def label : Y X → ℝ
  | old _ => 0
  | point _ r => r

private theorem avoid {S : Set (Y X)} (hs : S.Countable) (h : ∀ x, old x ∉ S) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  constructor
  · convert isOpen_univ using 1
    exact eq_univ_of_forall h
  · intro x _
    refine (hs.image label).mono ?_
    exact fun r hr ↦ ⟨point x r, not_not.mp hr, rfl⟩

private instance [SequentiallyDiscreteSpace X] : SequentiallyDiscreteSpace (Y X) where
  eventually_eq_of_tendsto u z h := by
    cases z with
    | point x r => exact h ((point_open x r).mem_nhds rfl)
    | old x =>
      let S := range u \ range old
      have hs : IsClosed S := avoid ((countable_range u).mono sdiff_subset)
        (fun y hy ↦ hy.2 (mem_range_self _))
      have hp : Tendsto (proj ∘ u) atTop (𝓝 x) := (cont_proj.tendsto _).comp h
      filter_upwards [h (hs.isOpen_compl.mem_nhds (show old x ∉ S from
        fun hy ↦ hy.2 (mem_range_self _))),
        SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hp] with n hn he
      obtain ⟨y, hy⟩ := by_contra (p := u n ∈ range old)
        fun h' ↦ hn ⟨mem_range_self n, h'⟩
      change proj (u n) = x at he
      rw [← hy] at he ⊢
      exact congrArg old he

private instance [SequentiallyDiscreteSpace X] : UniqueSequentialLimitsSpace (Y X) where
  eq_of_tendsto ha hb := by
    obtain ⟨_, h, k⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ha).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hb)).exists
    exact h.symm.trans k

private instance [AnticompactSpace X] : AnticompactSpace (Y X) where
  finite_of_isCompact K hk := by
    have hbase := AnticompactSpace.finite_of_isCompact _ (hk.image cont_proj)
    have hfin : (K \ range old).Finite := by
      by_contra h
      obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
      have he (x : X) (hx : old x ∈ S) : False := (hs hx).2 (mem_range_self x)
      have hclosed := avoid hc he
      have hsub : S ⊆ K := hs.trans sdiff_subset
      refine hi ((hk.of_isClosed_subset hclosed hsub).finite ?_)
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rintro (x | ⟨x, r⟩) hx
      · exact (he _ hx).elim
      · exact ⟨_, point_open x r, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    refine (hfin.union (hbase.image old)).subset fun z hz ↦ ?_
    cases z with
    | old x => exact Or.inr ⟨x, ⟨_, hz, rfl⟩, rfl⟩
    | point x r => exact Or.inl ⟨hz, by simp⟩

private abbrev C := Y (CocountableTopology ℝ)
private abbrev D := Y DoubleUltrafilter.Space

private instance : SequentiallyDiscreteSpace (CocountableTopology ℝ) :=
  AnticompactSpace.sequentiallyDiscreteSpace

private instance : KCSquare C := kcSquare_of_t1Space_of_anticompactSpace
private instance : KCSpace C := kcSpace_of_kcSquare
private instance : DSpace C := dSpace_of_t1Space

private theorem not_sober : ¬SoberSpace C := by
  intro h
  exact DomainTheorySeedValues.cocountableReal_not_soberSpace
    { toQuasiSober := closed_old.quasiSober, toT0Space := inferInstance }

private instance : SequentiallyDiscreteSpace DoubleUltrafilter.Space :=
  DoubleUltrafilter.sequentiallyDiscreteSpace

private theorem incoherent : ¬CoherentSpace D := by
  intro h
  have hs (S : Set D) : IsSaturated S := by
    refine isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_
    have he : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hab
    exact he ▸ ha
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun A B ha _ hb _ ↦ ?_⟩
  have hi := h.isCompact_inter _ _ (ha.image closed_old.continuous) (hs _)
    (hb.image closed_old.continuous) (hs _)
  rw [← image_inter closed_old.injective] at hi
  exact closed_old.isInducing.isCompact_iff.mpr hi

private theorem not_kc : ¬KCSpace D :=
  fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_square : ¬KCSquare D :=
  fun _ ↦ not_kc kcSpace_of_kcSquare

private theorem not_t2 : ¬T2Space D :=
  fun _ ↦ not_kc kcSpace_of_t2Space

public section

/-- TBE-OP-8634. Semiregular, sequentially discrete, not coherent. -/
theorem op8634 : Curated100Frontier8634 :=
  ⟨D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9176. Semiregular, sequentially discrete, not KC. -/
theorem op9176 : Curated100Frontier9176 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9614. A $d$-space, semiregular, not sober. -/
theorem op9614 : Curated100Frontier9614 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9655. Semiregular, $T_1$, not sober. -/
theorem op9655 : Curated100Frontier9655 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9700. Semiregular, sequentially discrete, not Hausdorff. -/
theorem op9700 : Curated100Frontier9700 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- TBE-OP-9745. Semiregular, sequentially discrete, not KC square. -/
theorem op9745 : Curated100Frontier9745 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-9985. Semiregular, sequentially discrete, not sober. -/
theorem op9985 : Curated100Frontier9985 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10029. KC, semiregular, not sober. -/
theorem op10029 : Curated100Frontier10029 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10114. Semiregular, unique sequential limits, not sober. -/
theorem op10114 : Curated100Frontier10114 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10227. KC square, semiregular, not sober. -/
theorem op10227 : Curated100Frontier10227 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10346. Semiregular, totally path disconnected, not sober. -/
theorem op10346 : Curated100Frontier10346 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10530. Semiregular, unique sequential limits, not coherent. -/
theorem op10530 : Curated100Frontier10530 :=
  ⟨D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10885. Semiregular, not coherent, not admitting a nontrivial convergent sequence. -/
theorem op10885 : Curated100Frontier10885 :=
  ⟨D, inferInstance, inferInstance, incoherent,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

open Cardinal in
/-- TBE-OP-10868. A regular open set is determined by its trace on a dense subset. -/
theorem op10868 : ¬Curated100Frontier10868 := by
  rintro ⟨Z, _, h, _, hn⟩
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense Z
  let B := {U : Set Z | IsRegularOpen U}
  let trace (U : B) := (Subtype.val : D → Z) ⁻¹' U.val
  have he (U : B) : interior (closure (Subtype.val '' trace U)) = U.val := by
    have hp : IsRegularOpen U.val := U.property
    have hs : Subtype.val '' trace U = D ∩ U.val := by
      ext z
      exact ⟨by rintro ⟨d, hd, rfl⟩; exact ⟨d.property, hd⟩,
        fun hz ↦ ⟨⟨z, hz.1⟩, hz.2, rfl⟩⟩
    rw [hs, show closure (D ∩ U.val) = closure U.val from
      Subset.antisymm (closure_mono inter_subset_right)
        (closure_minimal (fun z hz ↦ hp.isOpen.closure_inter ⟨hdense z, hz⟩) isClosed_closure)]
    exact hp
  have hi : Function.Injective trace := by
    intro U V h
    exact Subtype.ext (by rw [← he U, ← he V, h])
  refine hn ⟨B, h.isTopologicalBasis, (mk_le_of_injective hi).trans ?_⟩
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hd)

end

end TopologyByExample.OpenProblems.Solutions.Clouds

end _Consolidated_001

-- Source: CuratedWitnesses/FragaRodriguesGroup.lean
section _Consolidated_002

/-!
# Witnesses from the Fraga–Rodrigues countably compact group

The Fraga–Rodrigues group is a Hausdorff countably compact topological group with no nontrivial
convergent sequence, in which some countable set has noncompact closure. A $T_1$ space without
nontrivial convergent sequences is sequentially discrete. If the group were radial it would be a
P-space, and a countably compact $T_1$ P-space is finite, hence compact, so every closure would
be compact. Hence the group is not radial.

These facts settle TBE-OP-10419 and 10814 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.FragaRodriguesGroup

open FrontierMined TopologyByExample.Spaces.FragaRodriguesWallace

/-- The Fraga–Rodrigues countably compact group, as a carrier for the witnesses below. -/
abbrev X : Type := FragaRodriguesGroup

attribute [local instance] group_t2Space group_countablyCompactSpace

private theorem sequentiallyDiscrete : SequentiallyDiscreteSpace X :=
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    group_not_hasNontrivialConvergentSequence

private theorem not_radialSpace : ¬RadialSpace X := fun _ => by
  have := sequentiallyDiscrete
  have : PSpace X := SequentiallyDiscreteSpace.pSpace_of_radialSpace
  have : Finite X := PSpace.finite_of_countablyCompactSpace
  exact group_not_omegaBounded fun _ _ => isClosed_closure.isCompact

/-- TBE-OP-10419: a space admitting a topological group structure, with no nontrivial convergent
sequence, that is not radial. -/
theorem op10419 : Curated100Frontier10419 :=
  ⟨X, inferInstance, group_admitsTopologicalGroupStructure,
    group_not_hasNontrivialConvergentSequence, not_radialSpace⟩

/-- TBE-OP-10814: a sequentially discrete space admitting a topological group structure that is
not radial. -/
theorem op10814 : Curated100Frontier10814 :=
  ⟨X, inferInstance, group_admitsTopologicalGroupStructure, sequentiallyDiscrete, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.FragaRodriguesGroup

end

end _Consolidated_002

-- Source: ManyOrigins.lean
section _Consolidated_003

/-!
# Large anticompact spaces

Split the extra point of the single-ultrafilter space into more than
`2 ^ 𝔠` origins. The isolated natural numbers remain dense. A compact set
meets only finitely many origins, and its projection is finite as well.
A second family uses the cocountable topology on the index set.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.ManyOrigins

open WithOrigins FrontierMined

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private abbrev B := SingleUltrafilter (hyperfilter ℕ)
private noncomputable abbrev p := SingleUltrafilter.point (hyperfilter ℕ)
private abbrev X := WithOrigins B p J
private noncomputable def j : J := Classical.arbitrary J

private instance : TotallySeparatedSpace B := SingleUltrafilter.totallySeparatedSpace_hyperfilter
private instance : AnticompactSpace B := SingleUltrafilter.anticompactSpace_hyperfilter

private theorem size : ¬ #X ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (f := (origin : J → X)) origin_injective)).not_ge

private instance : AnticompactSpace X where
  finite_of_isCompact K hk := by
    have hp := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_proj)
    have ho := finite_setOf_origin_mem hk
    refine ((hp.image (chart j)).union (ho.image origin)).subset ?_
    intro x hx
    obtain ⟨y,i,rfl⟩ := exists_mk x
    by_cases hy : y = p
    · subst y
      exact Or.inr ⟨i,hx,rfl⟩
    exact Or.inl ⟨y,⟨_,hx,rfl⟩,mk_eq_mk_of_ne hy j i⟩

private instance : TotallyDisconnectedSpace X := by
  constructor
  intro S _ hc
  have he : (proj '' S).Subsingleton :=
    (hc.image proj continuous_proj.continuousOn).subsingleton
  intro x hx y hy
  obtain ⟨a,i,rfl⟩ := exists_mk x
  obtain ⟨b,k,rfl⟩ := exists_mk y
  have hab : a = b := he (mem_image_of_mem proj hx) (mem_image_of_mem proj hy)
  subst b
  by_cases ha : a = p
  · subst a
    by_contra hne
    have sub : S ⊆ range (chart i : B → X) ∪ ({origin i} : Set X)ᶜ := by
      intro z _
      by_cases hz : z = origin i
      · exact Or.inl ⟨p,hz.symm⟩
      exact Or.inr hz
    obtain ⟨z,hz,⟨u,hu⟩,hn⟩ := hc _ _ (isOpen_range_chart i) isClosed_singleton.isOpen_compl
      sub ⟨_,hx,p,rfl⟩ ⟨_,hy,Ne.symm hne⟩
    apply hn
    subst z
    have h : u = p := he (mem_image_of_mem proj hz) (mem_image_of_mem proj hx)
    rw [h]
    rfl
  exact mk_eq_mk_of_ne ha i k

private noncomputable def D : Set X := proj ⁻¹' {p}ᶜ

private theorem countable_D : D.Countable := by
  apply (countable_range (chart j : B → X)).mono
  intro x hx
  obtain ⟨a,i,rfl⟩ := exists_mk x
  exact ⟨a,mk_eq_mk_of_ne hx j i⟩

private theorem dense_D : Dense D := by
  intro x
  obtain ⟨a,i,rfl⟩ := exists_mk x
  rw [mem_closure_iff]
  intro U hu hx
  by_cases h : a = p
  · subst a
    by_contra hn
    have eq : chart i ⁻¹' U = {p} := by
      ext b
      exact ⟨fun hb ↦ by_contra fun h' ↦ hn ⟨chart i b,hb,h'⟩,fun hb ↦ by
        rw [mem_singleton_iff] at hb
        subst b
        exact hx⟩
    apply SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ)
    rw [← eq]
    exact hu.preimage (continuous_chart i)
  exact ⟨_,hx,h⟩

private instance : SeparableSpace X := ⟨D,countable_D,dense_D⟩

private theorem not_cdh : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨e,he⟩ := h.out D (insert (origin j) D) countable_D dense_D
    (countable_D.insert _) (dense_D.mono (subset_insert _ _))
  -- A homeomorphism preserves the set of isolated points.
  have isolated (x : X) (hx : x ∈ D) : IsOpen {x} := by
    obtain ⟨a,i,rfl⟩ := exists_mk x
    simpa only [image_singleton,chart_apply,proj_mk] using
      (isOpenMap_chart (p := p) i _ (SingleUltrafilter.isOpen_singleton_of_ne hx))
  obtain ⟨x,hx,he'⟩ := (show (origin j : X) ∈ e '' D by rw [he]; exact mem_insert _ _)
  have ho' := e.isOpenMap _ (isolated x hx)
  rw [image_singleton,he'] at ho'
  apply SingleUltrafilter.not_isOpen_singleton_point (F := hyperfilter ℕ)
  have h' := ho'.preimage (continuous_chart j)
  rw [show (chart j : B → X) ⁻¹' {origin j} = {p} from
    Set.ext fun x ↦ (chart_injective j).eq_iff] at h'
  exact h'

private instance : KCSquare X := kcSquare_of_t1Space_of_anticompactSpace
private instance : KCSpace X := kcSpace_of_kcSquare
private instance : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
private instance : SequentiallyDiscreteSpace X := AnticompactSpace.sequentiallyDiscreteSpace

private abbrev Y := CocountableTopology J

private theorem big : ¬ #Y ≤ 2 ^ 𝔠 := by
  rw [mk_congr (WithTopology.equiv J (cocountableTopology J))]
  exact large.not_ge

private instance : HereditarilyLindelofSpace Y := CoverMore.cocountable J
private instance : SequentiallyDiscreteSpace Y := AnticompactSpace.sequentiallyDiscreteSpace


/-- TBE-OP-8068. Split the free ultrafilter into many origins. -/
public theorem op8068 : Curated100Frontier8068 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8476. Split the free ultrafilter into many origins. -/
public theorem op8476 : Curated100Frontier8476 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8683. Split the free ultrafilter into many origins. -/
public theorem op8683 : Curated100Frontier8683 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8965. Split the free ultrafilter into many origins. -/
public theorem op8965 : Curated100Frontier8965 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9194. Split the free ultrafilter into many origins. -/
public theorem op9194 : Curated100Frontier9194 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9195. Split the free ultrafilter into many origins. -/
public theorem op9195 : Curated100Frontier9195 :=
  ⟨X,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9284. Split the free ultrafilter into many origins. -/
public theorem op9284 : Curated100Frontier9284 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9715. Split the free ultrafilter into many origins. -/
public theorem op9715 : Curated100Frontier9715 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9761. Split the free ultrafilter into many origins. -/
public theorem op9761 : Curated100Frontier9761 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9810. Split the free ultrafilter into many origins. -/
public theorem op9810 : Curated100Frontier9810 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-9879. Split the free ultrafilter into many origins. -/
public theorem op9879 : Curated100Frontier9879 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-10124. Split the free ultrafilter into many origins. -/
public theorem op10124 : Curated100Frontier10124 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-10242. Split the free ultrafilter into many origins. -/
public theorem op10242 : Curated100Frontier10242 :=
  ⟨X,inferInstance,inferInstance,size,not_cdh⟩

/-- TBE-OP-8428. Use the cocountable topology on the index set. -/
public theorem op8428 : Curated100Frontier8428 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-8719. Use the cocountable topology on the index set. -/
public theorem op8719 : Curated100Frontier8719 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-8955. Use the cocountable topology on the index set. -/
public theorem op8955 : Curated100Frontier8955 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9174. Use the cocountable topology on the index set. -/
public theorem op9174 : Curated100Frontier9174 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9308. Use the cocountable topology on the index set. -/
public theorem op9308 : Curated100Frontier9308 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9478. Use the cocountable topology on the index set. -/
public theorem op9478 : Curated100Frontier9478 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-9629. Use the cocountable topology on the index set. -/
public theorem op9629 : Curated100Frontier9629 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

/-- TBE-OP-10395. Use the cocountable topology on the index set. -/
public theorem op10395 : Curated100Frontier10395 :=
  ⟨Y,inferInstance,inferInstance,inferInstance,big⟩

end TopologyByExample.OpenProblems.Solutions.ManyOrigins

end _Consolidated_003

-- Source: OrdinalWeight.lean
section _Consolidated_004

/-!
# Long well-orders in the upper topology

Every nonempty open set has a least element and hence belongs to every
basis. Distinct points below the last produce distinct open rays. We
also consider the cofinite and cocountable topologies for the variants
involving paths and sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.OrdinalWeight

open FrontierMined RightOrderSourceRepresentatives CompactHausdorff
open SizeTwoGapResolutions WithUpper

private abbrev X (A : Type) := WithUpper (WithTop A)

variable {A : Type} [LinearOrder A] [WellFoundedLT A]

private instance : NoetherianSpace (X A) := upper_noetherian
private instance : HereditarilyLindelofSpace (X A) := hereditarilyLindelofSpace_of_noetherian
private instance : SoberSpace (X A) := upper_sober fun S _ ↦ by
  obtain ⟨x,hx,hs⟩ := WellFounded.has_min (wellFounded_lt (α := WithTop A))
    (upperBounds S) ⟨⊤,fun _ _ ↦ le_top⟩
  exact ⟨x,hx,fun y hy ↦ le_of_not_gt (hs y hy)⟩

private instance : WellFilteredSpace (X A) := wellFilteredSpace_of_soberSpace

omit [WellFoundedLT A] in
private theorem hyper : PreirreducibleSpace (X A) := by
  constructor
  intro U V hu hv hU hV
  obtain ⟨x,_,hx⟩ := hU
  obtain ⟨y,_,hy⟩ := hV
  exact ⟨max x y,trivial,IsUpper.isUpperSet_of_isOpen hu (le_max_left _ _) hx,
    IsUpper.isUpperSet_of_isOpen hv (le_max_right _ _) hy⟩

omit [WellFoundedLT A] in
private theorem complete_normal : CompletelyNormalSpace (X A) := by
  constructor
  intro S T hS hT
  rcases S.eq_empty_or_nonempty with rfl|⟨x,hx⟩
  · simp only [nhdsSet_empty, disjoint_bot_left]
  rcases T.eq_empty_or_nonempty with rfl|⟨y,hy⟩
  · simp only [nhdsSet_empty, disjoint_bot_right]
  rcases le_total x y with h|h
  · exact (disjoint_left.mp hT hx (closure_mono (singleton_subset_iff.mpr hy)
      (by rw [IsUpper.closure_singleton]; exact h))).elim
  exact (disjoint_left.mp hS (closure_mono (singleton_subset_iff.mpr hx)
    (by rw [IsUpper.closure_singleton]; exact h)) hy).elim

private theorem rigid : RigidSpace (X A) := by
  constructor
  intro e
  let f : WithTop A ≃o WithTop A := {
    toEquiv := (toUpper.trans e.toEquiv).trans toUpper.symm
    map_rel_iff' := by
      intro x y
      change e (toUpper x) ≤ e (toUpper y) ↔ toUpper x ≤ toUpper y
      rw [← IsUpper.specializes_iff,← IsUpper.specializes_iff]
      exact e.isEmbedding.isInducing.specializes_iff }
  ext x
  exact congrArg toUpper (DFunLike.congr_fun (Subsingleton.elim f (OrderIso.refl _)) (ofUpper x))

private theorem lower (h : 𝔠 < #A) : ¬WeightAtMostContinuum (X A) := by
  intro hw
  obtain ⟨B,hb,hc⟩ := hw.out
  let r (a : A) := Ioi (toUpper (a : WithTop A))
  have mem (a : A) : r a ∈ B := by
    have wf : WellFoundedLT (X A) := inferInstanceAs (WellFoundedLT (WithTop A))
    obtain ⟨x,hx,hm⟩ := WellFounded.has_min wf (r a)
      ⟨toUpper (⊤ : WithTop A),WithTop.coe_lt_top a⟩
    obtain ⟨U,hu,hs,hsu⟩ := hb.exists_subset_of_mem_open hx isOpen_Ioi
    rw [← Set.Subset.antisymm hsu (fun z hz ↦
      IsUpper.isUpperSet_of_isOpen (hb.isOpen hu) (le_of_not_gt (hm z hz)) hs)]
    exact hu
  let f (a : A) : B := ⟨r a,mem a⟩
  have hf : Function.Injective f := by
    intro a b he
    have h' : r a = r b := congrArg Subtype.val he
    apply le_antisymm
    · by_contra! hba
      have hh : toUpper (a : WithTop A) ∈ r b := WithTop.coe_lt_coe.mpr hba
      rw [← h'] at hh
      exact lt_irrefl (toUpper (a : WithTop A)) hh
    by_contra! hab
    have hh : toUpper (b : WithTop A) ∈ r a := WithTop.coe_lt_coe.mpr hab
    rw [h'] at hh
    exact lt_irrefl (toUpper (b : WithTop A)) hh
  exact h.not_ge ((mk_le_of_injective hf).trans hc)

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev K : Type := ((2 : Cardinal) ^ 𝔠).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private theorem size : ¬ #(X J) ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (f := fun j : J ↦ toUpper (j : WithTop J))
    (toUpper.injective.comp WithTop.coe_injective))).not_ge

private theorem upper : #(X K) ≤ 2 ^ 𝔠 := by
  change #(Option K) ≤ 2 ^ 𝔠
  rw [mk_option, mk_ord_toType, add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)]

private theorem weight : ¬WeightAtMostContinuum (X K) :=
  lower (by rw [mk_ord_toType]; exact cantor _)

private abbrev Co := CofiniteTopology J
private abbrev Cc := CocountableTopology J

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private instance : InjectivelyPathConnectedSpace Co :=
  ArcExampleCoverage.cofinite_arc ((cantor _).le.trans large.le)
private instance : HereditarilyLindelofSpace Co := hereditarilyLindelofSpace_of_noetherian
private instance : HereditarilyLindelofSpace Cc := CoverMore.cocountable J
private instance : SequentiallyDiscreteSpace Cc := AnticompactSpace.sequentiallyDiscreteSpace

private theorem no_co : ¬WeightAtMostContinuum Co := fun _ ↦
  large.not_ge ((mk_congr (CofiniteTopology.of (X := J))).le.trans
    weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)

private theorem no_cc : ¬WeightAtMostContinuum Cc := fun _ ↦
  large.not_ge ((mk_congr (WithTopology.equiv J (cocountableTopology J))).symm.le.trans
    weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)


/-- TBE-OP-8138. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op8138 : Curated100Frontier8138 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-9972. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op9972 : Curated100Frontier9972 :=
  ⟨X K,inferInstance,complete_normal,hyper,weight⟩

/-- TBE-OP-10031. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10031 : Curated100Frontier10031 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-10109. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10109 : Curated100Frontier10109 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-10426. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10426 : Curated100Frontier10426 :=
  ⟨X K,inferInstance,upper,inferInstance,weight⟩

/-- TBE-OP-10740. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10740 : Curated100Frontier10740 :=
  ⟨X K,inferInstance,complete_normal,inferInstance,weight⟩

/-- TBE-OP-10827. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10827 : Curated100Frontier10827 :=
  ⟨X K,inferInstance,upper,inferInstance,weight⟩

/-- TBE-OP-10943. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10943 : Curated100Frontier10943 :=
  ⟨X K,inferInstance,upper,rigid,weight⟩

/-- TBE-OP-8848. The upper topology on a very long well-order with a top. -/
public theorem op8848 : Curated100Frontier8848 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9878. The upper topology on a very long well-order with a top. -/
public theorem op9878 : Curated100Frontier9878 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8720. A cofinite space admits injective paths. -/
public theorem op8720 : Curated100Frontier8720 :=
  ⟨Co,inferInstance,inferInstance,inferInstance,no_co⟩

/-- TBE-OP-10654. A cofinite space admits injective paths. -/
public theorem op10654 : Curated100Frontier10654 :=
  ⟨Co,inferInstance,inferInstance,inferInstance,no_co⟩

/-- TBE-OP-9243. The cocountable topology on a large index set. -/
public theorem op9243 : Curated100Frontier9243 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

/-- TBE-OP-10094. The cocountable topology on a large index set. -/
public theorem op10094 : Curated100Frontier10094 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

/-- TBE-OP-10258. The cocountable topology on a large index set. -/
public theorem op10258 : Curated100Frontier10258 :=
  ⟨Cc,inferInstance,inferInstance,sequentiallyDiscrete_not_hasNontrivialConvergentSequence,no_cc⟩

/-- TBE-OP-10279. The cocountable topology on a large index set. -/
public theorem op10279 : Curated100Frontier10279 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

end TopologyByExample.OpenProblems.Solutions.OrdinalWeight

end _Consolidated_004

-- Source: Rectangles.lean
section _Consolidated_005

/-!
# Labelled rectangles in the integer lattice

A point has a corner in the integer lattice and a real labelling, zero
sufficiently far to the southwest. Regard it as specifying only the labels
weakly southwest of its corner. Give the preorder of extension its upper
set topology. A spare real coordinate permits injective paths.

Any two points have a common restriction. Every principal open is regular
open, since a missing corner can always be assigned a conflicting label.
On the other hand, imposing two incomparable corners leaves a new corner
free to take infinitely many different labels. This obstructs coherence.

The space is homogeneous under translations of the lattice and of the
labels. It is locally compact and meagre. Its countable power retains
semiregularity and ultraconnectedness but has no compact neighbourhoods.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Rectangles

open FrontierMined Topology.IsUpperSet

private abbrev Grid := ℤ × ℤ

@[ext] private structure X where
  h : Grid
  f : Grid → ℝ
  r : ℝ
  small : ∃ a, ∀ i ≤ a, f i = 0

private instance : Preorder X where
  le x y := x.h ≤ y.h ∧ ∀ i ≤ x.h, x.f i = y.f i
  le_refl x := ⟨le_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k :=
    ⟨h.1.trans k.1, fun i hi ↦ (h.2 i hi).trans (k.2 i (hi.trans h.1))⟩

private instance : TopologicalSpace X := Topology.upperSet _
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private def blank (a : Grid) : X := ⟨a, 0, 0, 0, fun _ _ ↦ rfl⟩

private theorem low (x : X) : ∃ a, blank a ≤ x := by
  obtain ⟨a, ha⟩ := x.small
  exact ⟨a ⊓ x.h, inf_le_right, fun i hi ↦ (ha i (hi.trans inf_le_left)).symm⟩

private theorem down {a b : Grid} (h : a ≤ b) : blank a ≤ blank b :=
  ⟨h, fun _ _ ↦ rfl⟩

private theorem common (x y : X) : ∃ z, z ≤ x ∧ z ≤ y := by
  obtain ⟨a, ha⟩ := low x
  obtain ⟨b, hb⟩ := low y
  exact ⟨blank (a ⊓ b), (down inf_le_left).trans ha, (down inf_le_right).trans hb⟩

private instance : UltraconnectedSpace X := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  obtain ⟨z, hx, hy⟩ := common x y
  exact ⟨z, specializes_iff_le.mpr hx, specializes_iff_le.mpr hy⟩

private theorem cone_open (x : X) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_compact (x : X) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds x U hu := by
    obtain ⟨V, h, hv, hx⟩ := mem_nhds_iff.mp hu
    exact ⟨_, (cone_open x).mem_nhds self_mem_Ici,
      fun _ hy ↦ h (isOpen_iff_isUpperSet.mp hv hy hx), cone_compact x⟩

private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace

private theorem change_label (x : X) (a : Grid) (r : ℝ) :
    ∃ y : X, y.h = x.h ⊔ a ∧ y.f = Function.update x.f a r := by
  refine ⟨⟨_, _, 0, ?_⟩, rfl, rfl⟩
  obtain ⟨b, hb⟩ := x.small
  refine ⟨b ⊓ (a.1 - 1, a.2), fun i hi ↦ ?_⟩
  have hne : i ≠ a := by
    rintro rfl
    exact (sub_one_lt _).not_ge (hi.trans inf_le_right).1
  change Function.update x.f a r i = 0
  rw [Function.update_of_ne hne]
  exact hb i (hi.trans inf_le_left)

private theorem cone_regular (x : X) : IsRegularOpen (Ici x) := by
  refine Subset.antisymm ?_ ((cone_open x).subset_interior_iff.mpr subset_closure)
  intro y hy
  have hup (z : X) (hz : y ≤ z) : ∃ w, z ≤ w ∧ x ≤ w := by
    have hc : z ∈ closure (Ici x) := interior_subset
      (isOpen_iff_isUpperSet.mp isOpen_interior hz hy)
    exact mem_closure_iff.mp hc _ (cone_open z) self_mem_Ici
  have hxy : x.h ≤ y.h := by
    by_contra h
    obtain ⟨z, he, hf⟩ := change_label y x.h (x.f x.h + 1)
    have hyz : y ≤ z := by
      refine ⟨he.symm ▸ le_sup_left, fun i hi ↦ ?_⟩
      rw [hf, Function.update_of_ne (show i ≠ x.h from fun e ↦ h (e ▸ hi))]
    obtain ⟨w, hz, hx⟩ := hup z hyz
    have hd := (hz.2 x.h (he.symm ▸ le_sup_right)).trans (hx.2 x.h le_rfl).symm
    rw [hf, Function.update_self] at hd
    exact (lt_add_one _).ne' hd
  obtain ⟨w, h₁, h₂⟩ := hup y le_rfl
  exact ⟨hxy, fun i hi ↦ (h₂.2 i hi).trans (h₁.2 i (hi.trans hxy)).symm⟩

private instance : SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  exact fun x U hx hu ↦ ⟨_, cone_regular x, self_mem_Ici,
    fun _ hy ↦ isOpen_iff_isUpperSet.mp hu hy hx⟩


private theorem height {x y : X} (h : x ≤ y) : x.h ≤ y.h := h.1

private theorem agree {x y : X} (h : x ≤ y) (i : Grid) (hi : i ≤ x.h) :
    x.f i = y.f i := h.2 i hi

private theorem grid_sub {a b c : Grid} (h : a ≤ b + c) : a - c ≤ b :=
  ⟨sub_le_iff_le_add.mpr h.1, sub_le_iff_le_add.mpr h.2⟩

private def shift (x y z : X) : X where
  h := z.h + (y.h - x.h)
  f i := z.f (i - (y.h - x.h)) - x.f (i - (y.h - x.h)) + y.f i
  r := z.r - x.r + y.r
  small := by
    obtain ⟨a, ha⟩ := x.small
    obtain ⟨b, hb⟩ := y.small
    obtain ⟨c, hc⟩ := z.small
    refine ⟨b ⊓ ((a ⊓ c) + (y.h - x.h)), fun i hi ↦ ?_⟩
    have hs := grid_sub (hi.trans inf_le_right)
    rw [ha _ (hs.trans inf_le_left), hb _ (hi.trans inf_le_left), hc _ (hs.trans inf_le_right)]
    simp only [sub_self, add_zero]

private theorem shift_cont (x y : X) : Continuous (shift x y) := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_isUpperSet.mpr
  intro z w h hz
  refine isOpen_iff_isUpperSet.mp hu (show shift x y z ≤ shift x y w from ?_) hz
  refine ⟨⟨add_le_add_left (height h).1 _, add_le_add_left (height h).2 _⟩, fun i hi ↦ ?_⟩
  have he := agree h _ (grid_sub (show i ≤ z.h + (y.h - x.h) from hi))
  simp only [shift, he]

private theorem shift_inv (x y : X) : Function.LeftInverse (shift y x) (shift x y) := by
  intro z
  have h (i : Grid) : i - (x.h - y.h) - (y.h - x.h) = i := by abel
  apply X.ext
  · dsimp [shift]; abel
  · funext i
    simp only [shift, h, add_sub_cancel_right, sub_add_cancel]
  · simp only [shift, add_sub_cancel_right, sub_add_cancel]

private instance : HomogeneousSpace X where
  out x y := by
    refine ⟨{
      toFun := shift x y
      invFun := shift y x
      left_inv := shift_inv x y
      right_inv := shift_inv y x
      continuous_toFun := shift_cont x y
      continuous_invFun := shift_cont y x }, ?_⟩
    change shift x y x = y
    apply X.ext
    · dsimp [shift]; abel
    · funext i; simp only [shift, add_sub_cancel, sub_self, zero_add]
    · simp only [shift, add_sub_cancel, sub_self, zero_add]

private def slice (a : Grid) (r : ℝ) : Set X := {x | a ≤ x.h ∧ x.f a = r}

private theorem slice_open (a : Grid) (r : ℝ) : IsOpen (slice a r) :=
  isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ ⟨k.1.trans (height h), (agree h a k.1).symm.trans k.2⟩

private theorem marked (a : Grid) (r : ℝ) :
    ∃ y ∈ slice a r, ∀ b ≤ a, b ≠ a → blank b ≤ y := by
  obtain ⟨y, hy, hf⟩ := change_label (blank a) a r
  have he : y.h = a := hy.trans (sup_idem _)
  refine ⟨y, ⟨he.ge, by rw [hf, Function.update_self]⟩, fun b hb hn ↦
    ⟨hb.trans he.ge, fun i hi ↦ ?_⟩⟩
  have hne : i ≠ a := fun h ↦ hn (le_antisymm hb (h ▸ hi))
  rw [hf, Function.update_of_ne hne]
  rfl

private theorem not_ccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hn (r) : (slice 0 r).Nonempty := (marked 0 r).imp fun _ h ↦ h.1
  have hs : (range (slice 0)).Countable := by
    apply h
    · rintro _ ⟨r, rfl⟩
      exact ⟨slice_open _ _, hn r⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hrs
      exact disjoint_left.mpr fun _ hr ht ↦ hrs (congrArg (slice 0) (hr.2.symm.trans ht.2))
  have hi : Function.Injective (slice 0) := by
    intro r s he
    obtain ⟨x, hx⟩ := hn r
    exact hx.2.symm.trans (show x ∈ slice 0 s from he ▸ hx).2
  exact not_countable_univ (by simpa using hs.preimage hi)

private theorem not_irred : ¬PreirreducibleSpace X :=
  fun _ ↦ not_ccc countableChainCondition_of_preirreducibleSpace

private theorem not_extreme : ¬ExtremallyDisconnected X :=
  fun _ ↦ not_irred preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

private theorem not_regular : ¬RegularSpace X := by
  intro h
  have : IndiscreteTopology X := indiscreteTopology_of_ultraconnectedSpace_of_r0Space
  exact not_irred inferInstance

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  let a : Grid := (1, 0)
  let b : Grid := (0, 1)
  let c := a ⊔ b
  have hk := h.isCompact_inter _ _ (cone_compact (blank a)) (IsOpen.isSaturated (cone_open _))
    (cone_compact (blank b)) (IsOpen.isSaturated (cone_open _))
  have hc : Ici (blank a) ∩ Ici (blank b) ⊆ ⋃ r, slice c r :=
    fun x hx ↦ mem_iUnion.mpr ⟨x.f c, sup_le hx.1.1 hx.2.1, rfl⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (slice_open c) hc
  obtain ⟨r, hr⟩ := Infinite.exists_notMem_finset s
  obtain ⟨y, hy, hY⟩ := marked c r
  obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (hs (show y ∈ Ici (blank a) ∩ Ici (blank b) from
    ⟨hY a le_sup_left (by decide), hY b le_sup_right (by decide)⟩))
  exact hr ((ht'.2.symm.trans hy.2) ▸ ht)


private instance : SigmaCompactSpace X where
  isSigmaCompact_univ := by
    have he : (⋃ a, Ici (blank a)) = Set.univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr (low x)
    rw [← he]
    exact isSigmaCompact_iUnion_of_isCompact _ fun a ↦ cone_compact (blank a)

private theorem not_closed_compact {K : Set X} (hk : IsCompact K) (hc : IsClosed K)
    (hn : K.Nonempty) : False := by
  obtain ⟨x, hx⟩ := hn
  let U (n : ℤ) := {y : X | n ≤ y.h.1}
  have ho (n) : IsOpen (U n) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ le_trans k (height h).1
  have hcov : K ⊆ ⋃ n, U n := fun y _ ↦ mem_iUnion.mpr ⟨y.h.1, le_refl y.h.1⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ ho hcov
  obtain ⟨m, hm⟩ := s.finite_toSet.bddBelow
  obtain ⟨y, hy, hk'⟩ := common x (blank (m-1, 0))
  have hys : x ⤳ y := specializes_iff_le.mpr hy
  obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp (hs (hys.mem_closed hc hx))
  exact (sub_one_lt m).not_ge ((hm hn).trans (le_trans hny hk'.1.1))

private theorem not_relative : ¬LocallyRelativelyCompactSpace X := by
  intro h
  obtain ⟨U, _, hx, hu⟩ := h.exists_isOpen_isCompact_closure (blank 0)
  exact not_closed_compact hu isClosed_closure ⟨_, subset_closure hx⟩

private theorem not_baire : ¬BaireSpace X := by
  intro h
  let U (n : ℤ) := {x : X | n < x.h.1}
  have ho (n) : IsOpen (U n) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ lt_of_lt_of_le k (height h).1
  have hd (n) : Dense (U n) := by
    refine dense_iff_inter_open.mpr ?_
    rintro V hv ⟨x, hx⟩
    let y := { x with h := x.h ⊔ (n + 1, 0) }
    have hy : x ≤ y := ⟨le_sup_left, fun _ _ ↦ rfl⟩
    exact ⟨y, isOpen_iff_isUpperSet.mp hv hy hx,
      lt_of_lt_of_le (lt_add_one n) (show (n+1, 0) ≤ y.h from le_sup_right).1⟩
  have : Nonempty X := ⟨blank 0⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact (lt_irrefl x.h.1) (mem_iInter.mp hx x.h.1)

private abbrev Y := ℕ → X

private instance : UltraconnectedSpace Y := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  choose z hx hy using fun n ↦ common (x n) (y n)
  exact ⟨z, specializes_pi.mpr fun n ↦ specializes_iff_le.mpr (hx n),
    specializes_pi.mpr fun n ↦ specializes_iff_le.mpr (hy n)⟩

private instance : SemiregularSpace Y := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro x U hx hu
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp hu x hx
  let W (i : ℕ) := Ici (x i)
  refine ⟨Set.pi (s : Set ℕ) W, IsRegularOpen.pi s.finite_toSet (fun _ _ ↦ cone_regular _),
    fun _ _ ↦ self_mem_Ici, fun y hy ↦ hs ?_⟩
  exact fun i hi ↦ isOpen_iff_isUpperSet.mp (hv i hi).1 (hy i hi) (hv i hi).2

private theorem not_weak : ¬WeaklyLocallyCompactSpace Y := by
  classical
  intro h
  let x : Y := fun _ ↦ blank 0
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hx
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho _ hx
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  have he : (fun y : Y ↦ y i) '' K = univ := by
    refine eq_univ_of_forall fun a ↦ ⟨Function.update x i a, hU (hs ?_), Function.update_self ..⟩
    intro k hk
    rw [Function.update_of_ne (show k ≠ i from fun e ↦ hi (e ▸ hk))]
    exact (hu k hk).2
  have hk' := hk.image (continuous_apply i)
  rw [he] at hk'
  exact not_closed_compact hk' isClosed_univ ⟨blank 0, trivial⟩


private theorem arcs {Z : Type} [TopologicalSpace Z] [UltraconnectedSpace Z]
    (tag : Z → ℝ) (change : Z → ℝ → Z) (he : ∀ z r, tag (change z r) = r)
    (hs : ∀ z r, change z r ⤳ z ∧ z ⤳ change z r) : InjectivelyPathConnectedSpace Z where
  exists_injective_path x y hxy := by
    classical
    obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
    let r (t : I) := (max (tag x) (tag y) + 1) + t.val
    let f (t : I) := change (p t) (r t)
    have hi : Function.Injective f := by
      intro s t h
      have h' := congrArg tag h
      simp only [f, he, r, add_right_inj] at h'
      exact Subtype.ext h'
    have h₁ (t : I) : f t ≠ x := by
      intro h
      have h' := congrArg tag h
      simp only [f, he, r] at h'
      linarith [le_max_left (tag x) (tag y), t.property.1]
    have h₂ (t : I) : f t ≠ y := by
      intro h
      have h' := congrArg tag h
      simp only [f, he, r] at h'
      linarith [le_max_right (tag x) (tag y), t.property.1]
    let g (t : I) := if t = 0 then x else if t = 1 then y else f t
    have hg : Continuous g := by
      refine continuous_def.mpr fun U hu ↦ ?_
      convert hu.preimage p.continuous using 1
      ext t
      by_cases ht : t = 0
      · simp only [ht, mem_preimage, ↓reduceIte, Path.source, g]
      by_cases ht' : t = 1
      · simp only [ht', mem_preimage, one_ne_zero, ↓reduceIte, Path.target, g]
      simp only [mem_preimage, g, ite_eq_right ht, ite_eq_right ht']
      exact ⟨(hs _ _).2.mem_open hu, (hs _ _).1.mem_open hu⟩
    refine ⟨⟨⟨g, hg⟩, by simp [g], by simp [g]⟩, ?_⟩
    intro t u e
    change g t = g u at e
    unfold g at e
    split at e <;> split at e
    all_goals grind only

private def retag (x : X) (r : ℝ) := { x with r }

private theorem below (x : X) (r : ℝ) : x ≤ retag x r :=
  ⟨le_rfl, fun _ _ ↦ rfl⟩

private theorem above (x : X) (r : ℝ) : retag x r ≤ x :=
  ⟨le_rfl, fun _ _ ↦ rfl⟩

private instance : InjectivelyPathConnectedSpace X :=
  arcs X.r retag (fun _ _ ↦ rfl) fun x r ↦
    ⟨specializes_iff_le.mpr (below x r), specializes_iff_le.mpr (above _ r)⟩

private instance : LocallyInjectivelyPathConnectedSpace X where
  exists_open x U hu hx := by
    refine ⟨Ici x, cone_open x, self_mem_Ici, fun _ h ↦ isOpen_iff_isUpperSet.mp hu h hx, ?_⟩
    have : UltraconnectedSpace (Ici x) := by
      refine ultraconnectedSpace_iff_exists_specializes.mpr fun y z ↦
        ⟨⟨x, self_mem_Ici⟩, (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr y.property),
          (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr z.property)⟩
    exact arcs (fun z ↦ z.val.r)
      (fun z r ↦ ⟨retag z.val r, le_trans z.property (below z.val r)⟩)
      (fun _ _ ↦ rfl) fun z r ↦
        ⟨(subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr (below z.val r)),
          (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr (above _ r))⟩

public section

/-- TBE-OP-7208. Semiregular, ultraconnected, not weakly locally compact. -/
theorem op7208 : Curated100Frontier7208 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-8960. Arc-connected, semiregular, not coherent. -/
theorem op8960 : Curated100Frontier8960 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9744. Locally arc-connected, semiregular, not coherent. -/
theorem op9744 : Curated100Frontier9744 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9763. Homogeneous, ultraconnected, not CCC. -/
theorem op9763 : Curated100Frontier9763 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_ccc⟩

/-- TBE-OP-10331. Homogeneous, ultraconnected, not hyperconnected. -/
theorem op10331 : Curated100Frontier10331 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_irred⟩

/-- TBE-OP-10353. Core compact, semiregular, not Baire. -/
theorem op10353 : Curated100Frontier10353 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10493. Locally compact, semiregular, not Baire. -/
theorem op10493 : Curated100Frontier10493 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10535. Semiregular, $σ$-compact, not locally relatively compact. -/
theorem op10535 : Curated100Frontier10535 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_relative⟩

/-- TBE-OP-10543. Alexandrov, semiregular, not Baire. -/
theorem op10543 : Curated100Frontier10543 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10629. Homogeneous, semiregular, not completely regular. -/
theorem op10629 : Curated100Frontier10629 :=
  ⟨X, inferInstance, inferInstance, inferInstance, (fun _ ↦ not_regular inferInstance)⟩

/-- TBE-OP-10700. Homogeneous, strongly connected, not CCC. -/
theorem op10700 : Curated100Frontier10700 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_ccc⟩

/-- TBE-OP-10783. Homogeneous, semiregular, not coherent. -/
theorem op10783 : Curated100Frontier10783 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10855. Homogeneous, semiregular, not regular. -/
theorem op10855 : Curated100Frontier10855 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_regular⟩

/-- TBE-OP-10921. Alexandrov, homogeneous, not extremally disconnected. -/
theorem op10921 : Curated100Frontier10921 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_extreme⟩

end

end TopologyByExample.OpenProblems.Solutions.Rectangles

end _Consolidated_005

-- Source: SequentiallyDiscretePSpace.lean
section _Consolidated_006

/-!
# Sequentially discrete radial and linearly ordered spaces

A sequentially discrete space that is radial or linearly ordered is a P-space. In the linearly
ordered case it is therefore zero-dimensional, totally separated and totally disconnected. This
answers the following questions of the catalogue negatively, with no set-theoretic hypothesis.

* Not a P-space: TBE-OP-7950 (radial), 8168 (linearly ordered).
* Linearly ordered spaces: TBE-OP-8444 (not zero-dimensional), 8469 (not totally separated),
  8231 (not totally disconnected).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace

open FrontierMined

/-! ### P-spaces -/

/-- TBE-OP-7950. A radial sequentially discrete space is a P-space. -/
theorem disproved7950 : ¬ Curated100Frontier7950 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.pSpace_of_radialSpace

/-- TBE-OP-8168. A sequentially discrete linearly ordered space is a P-space. -/
theorem disproved8168 : ¬ Curated100Frontier8168 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-! ### Disconnectedness of linearly ordered spaces -/

/-- TBE-OP-8444. A sequentially discrete linearly ordered space is zero-dimensional. -/
theorem disproved8444 : ¬ Curated100Frontier8444 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology

/-- TBE-OP-8469. A sequentially discrete linearly ordered space is totally separated. -/
theorem disproved8469 : ¬ Curated100Frontier8469 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology

/-- TBE-OP-8231. A sequentially discrete linearly ordered space is totally disconnected. -/
theorem disproved8231 : ¬ Curated100Frontier8231 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace

end

end _Consolidated_006

-- Source: SplitFan.lean
section _Consolidated_007

/-!
# A sequentially discrete space with a dispersion point and the fixed point property

Place a copy of the split ultrafilter space at each point of the product of
the rationals and Baire space. Allow countably many other copies to be
deleted from each ordinary product neighbourhood. Finally add a point whose
neighbourhoods contain all but countably many copies.

Every neighbourhood of the new point is dense. A continuous map moving
this point has finite image, since the ordinary points admit a continuous
finite-to-one projection to a Hausdorff space. The same projection gives
total disconnectedness away from the new point. The rational coordinate
makes the whole space meagre, while each copy retains its compact subsets
with noncompact intersection.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SplitFan

open FrontierMined

private abbrev B := DoubleUltrafilter.Space
private abbrev P := ℕ → ℕ
private abbrev L := ℚ × P
private abbrev Row := L × B

private inductive X
  | old (z : Row)
  | tip

open X

private instance : TopologicalSpace X where
  IsOpen U :=
    (∀ z, old z ∈ U → ∃ W : Set Row, IsOpen W ∧ z ∈ W ∧
      ∃ E : Set L, E.Countable ∧ z.1 ∉ E ∧ ∀ y ∈ W, y.1 ∉ E → old y ∈ U) ∧
    (tip ∈ U → ∃ E : Set L, E.Countable ∧ ∀ y : Row, y.1 ∉ E → old y ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨_, isOpen_univ, trivial, _, countable_empty, id,
    fun _ _ _ ↦ trivial⟩, fun _ ↦ ⟨_, countable_empty, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro z hz
      obtain ⟨W, hw, hzW, E, he, hze, hE⟩ := hu.1 z hz.1
      obtain ⟨A, ha, hzA, F, hf, hzf, hF⟩ := hv.1 z hz.2
      exact ⟨_, hw.inter ha, ⟨hzW, hzA⟩, _, he.union hf, fun h ↦ h.elim hze hzf,
        fun y h k ↦ ⟨hE y h.1 (fun e ↦ k (.inl e)), hF y h.2 (fun e ↦ k (.inr e))⟩⟩
    · intro h
      obtain ⟨E, he, hE⟩ := hu.2 h.1
      obtain ⟨F, hf, hF⟩ := hv.2 h.2
      exact ⟨_, he.union hf, fun y k ↦ ⟨hE y (fun e ↦ k (.inl e)), hF y (fun e ↦ k (.inr e))⟩⟩
  isOpen_sUnion A ha := by
    constructor
    · rintro z ⟨U, hu, hz⟩
      obtain ⟨W, hw, hzW, E, he, hze, hE⟩ := (ha U hu).1 z hz
      exact ⟨_, hw, hzW, _, he, hze, fun y h k ↦ mem_sUnion.mpr ⟨_, hu, hE y h k⟩⟩
    · rintro ⟨U, hu, hz⟩
      obtain ⟨E, he, hE⟩ := (ha U hu).2 hz
      exact ⟨_, he, fun y k ↦ mem_sUnion.mpr ⟨_, hu, hE y k⟩⟩

private theorem old_open {W : Set Row} (hw : IsOpen W) : IsOpen (old '' W) := by
  constructor
  · rintro z ⟨y, h, he⟩
    cases he
    exact ⟨_, hw, h, _, countable_empty, id, fun _ k _ ↦ mem_image_of_mem old k⟩
  · rintro ⟨y, _, h⟩
    cases h

private theorem old_closed {W : Set Row} (hw : IsClosed W) {l : L}
    (hl : ∀ z ∈ W, z.1 = l) : IsClosed (old '' W) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro z hz
    refine ⟨_, hw.isOpen_compl, fun h ↦ hz (mem_image_of_mem _ h), _, countable_empty,
      id, ?_⟩
    rintro y h _ ⟨w, hw, he⟩
    cases he
    exact h hw
  · refine fun _ ↦ ⟨_, countable_singleton l, ?_⟩
    rintro y h ⟨w, hw, he⟩
    cases he
    exact h (hl _ hw)

private instance : T1Space X where
  t1 x := by
    cases x with
    | old z =>
      rw [← image_singleton]
      exact old_closed isClosed_singleton (l := z.1) (by rintro y rfl; rfl)
    | tip =>
      apply isOpen_compl_iff.mp
      convert old_open (isOpen_univ (X := Row)) using 1
      ext x
      cases x <;> simp

private noncomputable def forget : X → Row
  | old z => z
  | tip => (0, WithOrigins.mk DoubleUltrafilter.point true)

private theorem cont_forget (z : Row) : ContinuousAt forget (old z) := by
  intro V hv
  change (forget ⁻¹' V) ∈ 𝓝 (old z)
  obtain ⟨W, hw, ho, hz⟩ := mem_nhds_iff.mp hv
  exact mem_of_superset ((old_open ho).mem_nhds (mem_image_of_mem old (show z ∈ W from hz)))
    (by rintro _ ⟨y, h, rfl⟩; exact hw h)

private theorem labels_size : #P = 𝔠 := by
  rw [show #P = #(ℕ → ℕ) from rfl, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

private theorem open_labels {U : Set P} (ho : IsOpen U) {p : P} (hp : p ∈ U) :
    𝔠 ≤ #U := by
  classical
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho p hp
  obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
  let f (q : P) (i : ℕ) := if i ≤ m then p i else q (i - (m+1))
  have hf (q : P) : f q ∈ U := by
    apply hs
    intro i hi
    simpa [f, hm hi] using (hu i hi).2
  have hi : Injective (fun q ↦ (⟨f q, hf q⟩ : U)) := by
    intro q r h
    funext i
    have he : f q (i + (m+1)) = f r (i + (m+1)) := congrFun (congrArg Subtype.val h) _
    simpa [f, show ¬i + (m+1) ≤ m by omega] using he
  exact labels_size ▸ mk_le_of_injective hi

private theorem fresh {W : Set Row} (hw : IsOpen W) (hn : W.Nonempty)
    {E : Set L} (he : E.Countable) (q : ℚ) : ∃ z ∈ W, z.1 ∉ E ∧ z.1.1 ≠ q := by
  obtain ⟨⟨⟨a, p⟩, b⟩, h⟩ := hn
  have hc : Continuous (fun r : ℚ ↦ ((r, p), b)) :=
    (continuous_id.prodMk continuous_const).prodMk continuous_const
  obtain ⟨r, hr, hrq⟩ := (dense_compl_singleton q).inter_open_nonempty _
    (hw.preimage hc) ⟨a, h⟩
  have hd : Continuous (fun t : P ↦ ((r, t), b)) :=
    (continuous_const.prodMk continuous_id).prodMk continuous_const
  by_contra! h
  have hsub : (fun t : P ↦ ((r, t), b)) ⁻¹' W ⊆ Prod.snd '' E := by
    intro t ht
    exact ⟨(r, t), by_contra fun he ↦ hrq (h _ ht he), rfl⟩
  have := (he.image Prod.snd).mono hsub
  exact aleph0_lt_continuum.not_ge ((open_labels (hw.preimage hd) (p := p) hr).trans
    (mk_le_aleph0_iff.mpr this))

private theorem large {U : Set X} (hu : IsOpen U) (hn : U.Nonempty)
    {E : Set L} (he : E.Countable) (q : ℚ) :
    ∃ z : Row, old z ∈ U ∧ z.1 ∉ E ∧ z.1.1 ≠ q := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | old z =>
    obtain ⟨W, hw, hz, F, hf, _, hF⟩ := hu.1 z hx
    obtain ⟨y, hy, hyf, hyq⟩ := fresh hw ⟨_, hz⟩ (hf.union he) q
    exact ⟨_, hF y hy (fun h ↦ hyf (.inl h)), fun h ↦ hyf (.inr h), hyq⟩
  | tip =>
    obtain ⟨F, hf, hF⟩ := hu.2 hx
    obtain ⟨y, _, hyf, hyq⟩ := fresh isOpen_univ ⟨forget tip, trivial⟩ (hf.union he) q
    exact ⟨_, hF y (fun h ↦ hyf (.inl h)), fun h ↦ hyf (.inr h), hyq⟩

private theorem same {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} {x : X} (ht : ContinuousAt f tip) (hx : ContinuousAt f x) : f tip = f x := by
  by_contra h
  obtain ⟨U, V, hu, hv, htu, hxv, hd⟩ := t2_separation h
  obtain ⟨A, ha, hao, hat⟩ := mem_nhds_iff.mp (ht.preimage_mem_nhds (hu.mem_nhds htu))
  obtain ⟨D, hdv, hdo, hdx⟩ := mem_nhds_iff.mp (hx.preimage_mem_nhds (hv.mem_nhds hxv))
  obtain ⟨E, he, hE⟩ := hao.2 hat
  obtain ⟨z, hz, hze, _⟩ := large hdo ⟨_, hdx⟩ he 0
  exact disjoint_left.mp hd (ha (hE z hze)) (hdv hz)

private instance : StronglyConnectedSpace X where
  apply_eq_apply f x y :=
    (same f.continuous.continuousAt (x := x) f.continuous.continuousAt).symm.trans
      (same f.continuous.continuousAt (x := y) f.continuous.continuousAt)

private theorem meagre : IsMeagre (Set.univ : Set X) := by
  let U (q : ℚ) := old '' {z : Row | z.1.1 ≠ q}
  have hu (q) : IsOpen (U q) := old_open (isOpen_ne_fun continuous_fst.fst continuous_const)
  have hm (q) : IsNowhereDense (U q)ᶜ := by
    rw [IsNowhereDense, (hu q).isClosed_compl.closure_eq, interior_eq_empty_iff_dense_compl,
      compl_compl]
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨z, hz, _, hq⟩ := large hv hn countable_empty q
    exact ⟨_, hz, z, hq, rfl⟩
  refine (isMeagre_iUnion fun q ↦ (hm q).isMeagre).mono ?_
  rintro (z | _) _
  · exact mem_iUnion.mpr ⟨z.1.1, by rintro ⟨y, h, he⟩; cases he; exact h rfl⟩
  · exact mem_iUnion.mpr ⟨0, by rintro ⟨y, _, he⟩; cases he⟩

private noncomputable def project (x : X) : L × Ultrafilter ℕ :=
  ((forget x).1, WithOrigins.proj (forget x).2)

private theorem cont_project (x : X) (hx : x ≠ tip) : ContinuousAt project x := by
  cases x with
  | tip => contradiction
  | old z =>
    exact (cont_forget z).fst.prodMk
      (WithOrigins.continuous_proj.continuousAt.comp (cont_forget z).snd)

private theorem finite_fiber (a : L × Ultrafilter ℕ) : (insert tip (project ⁻¹' {a})).Finite := by
  let f (b : Bool) := old (a.1, WithOrigins.mk a.2 b)
  refine ((finite_range f).insert tip).subset ?_
  rintro x (h | h)
  · exact Or.inl h
  cases x with
  | tip => exact Or.inl rfl
  | old z =>
    obtain ⟨l, u⟩ := z
    obtain ⟨p, b, rfl⟩ := WithOrigins.exists_mk u
    change (l, p) = a at h
    subst a
    exact Or.inr ⟨b, rfl⟩

private theorem trivial_of_finite {S : Set X} (hc : IsPreconnected S) (hf : S.Finite) :
    S.Subsingleton :=
  not_nontrivial_iff.mp fun hn ↦ hc.infinite_of_nontrivial hn hf

private instance : HasDispersionPoint X where
  exists_point := by
    refine ⟨tip, fun S hs hc ↦ ?_⟩
    have hp : ContinuousOn project S :=
      fun x hx ↦ (cont_project x (hs hx)).continuousWithinAt
    have hd := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hc.image project hp)
    intro x hx y hy
    have hf : S.Finite := (finite_fiber (project x)).subset fun z hz ↦
      Or.inr (hd (mem_image_of_mem _ hz) (mem_image_of_mem _ hx))
    exact trivial_of_finite hc hf hx hy

private instance : FixedPointProperty X where
  out f hf := by
    by_cases h : f tip = tip
    · exact ⟨_, h⟩
    have hfin : (range f).Finite := by
      refine (finite_fiber (project (f tip))).subset ?_
      rintro _ ⟨x, rfl⟩
      by_cases hx : f x = tip
      · exact Or.inl hx
      exact Or.inr (same (f := project ∘ f) (x := x)
        ((cont_project _ h).comp hf.continuousAt)
        ((cont_project _ hx).comp hf.continuousAt)).symm
    exact ⟨f tip, trivial_of_finite (isPreconnected_range hf) hfin
      (mem_range_self _) (mem_range_self _)⟩

private def label : X → Option L
  | tip => none
  | old z => some z.1

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x h := by
    let E := range (label ∘ u) \ {label x}
    let A := label ⁻¹' Eᶜ
    have he : (some ⁻¹' E).Countable :=
      ((countable_range _).mono sdiff_subset).preimage (Option.some_injective L)
    have ho : IsOpen A := by
      constructor
      · exact fun _ hz ↦ ⟨_, isOpen_univ, trivial, _, he, hz, fun _ _ k ↦ k⟩
      · exact fun _ ↦ ⟨_, he, fun _ k ↦ k⟩
    have hu : ∀ᶠ n in atTop, label (u n) = label x := by
      filter_upwards [h (ho.mem_nhds (show x ∈ A from fun hh ↦ hh.2 rfl))] with n hn
      exact by_contra fun hc ↦ hn ⟨⟨n, rfl⟩, hc⟩
    cases x with
    | tip =>
      filter_upwards [hu] with n hn
      cases hu : u n <;> simp [hu, label] at hn ⊢
    | old z =>
      have hb : Tendsto (fun n ↦ (forget (u n)).2) atTop (𝓝 z.2) :=
        (cont_forget z).snd.tendsto.comp h
      filter_upwards [hu, DoubleUltrafilter.sequentiallyDiscreteSpace.eventually_eq_of_tendsto
        _ _ hb] with n hn hm
      cases hu : u n with
      | tip => simp only [label, hu, reduceCtorEq] at hn
      | old y =>
        rw [hu] at hn hm
        exact congrArg old (Prod.ext (Option.some.inj hn) hm)

private instance : UniqueSequentialLimitsSpace X where
  eq_of_tendsto ha hb := by
    obtain ⟨_, h, k⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ha).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hb)).exists
    exact h.symm.trans k

private def copyB (b : B) := old (0, b)

private theorem copy_closed : IsClosedEmbedding copyB := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun b hb ↦ ?_
    obtain ⟨W, hw, hz, _, _, hE, h⟩ := hu.1 (0, b) hb
    have hc : Continuous (fun y : B ↦ ((0 : L), y)) := continuous_const.prodMk continuous_id
    exact mem_of_superset ((hw.preimage hc).mem_nhds hz) fun y hy ↦ h (0, y) hy hE
  · intro x y h
    exact congrArg Prod.snd (old.inj h)
  · intro S hs
    have he : copyB '' S = old '' (({0} : Set L) ×ˢ S) := by
      ext x
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact ⟨(0, b), ⟨rfl, hb⟩, rfl⟩
      · rintro ⟨⟨l, b⟩, ⟨hl, hb⟩, rfl⟩
        exact ⟨b, hb, by rw [show l = 0 from hl]; rfl⟩
    exact he.symm ▸ old_closed (isClosed_singleton.prod hs) (l := 0) fun _ h ↦ h.1

private instance : ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨copyB ∘ f, copy_closed.isEmbedding.comp hf⟩

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  have hs (S : Set X) : IsSaturated S := by
    refine isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_
    have he : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hab
    exact he ▸ ha
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun A D ha _ hd _ ↦ ?_⟩
  have hi := h.isCompact_inter _ _ (ha.image copy_closed.continuous) (hs _)
    (hd.image copy_closed.continuous) (hs _)
  rw [← image_inter copy_closed.injective] at hi
  exact copy_closed.isInducing.isCompact_iff.mpr hi

private theorem not_kc : ¬KCSpace X :=
  fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_square : ¬KCSquare X :=
  fun _ ↦ not_kc kcSpace_of_kcSquare

private theorem not_anti : ¬AnticompactSpace X :=
  fun h ↦ not_kc ⟨fun K hk ↦ (h.finite_of_isCompact K hk).isClosed⟩

public section

/-- TBE-OP-6816. Sequentially discrete, not KC, meagre. -/
theorem op6816 : Curated100Frontier6816 :=
  ⟨X, inferInstance, inferInstance, not_kc, (not_not.mpr meagre)⟩

/-- TBE-OP-6870. Sequentially discrete, not KC square, meagre. -/
theorem op6870 : Curated100Frontier6870 :=
  ⟨X, inferInstance, inferInstance, not_square, (not_not.mpr meagre)⟩

/-- TBE-OP-6975. Dispersion point, sequentially discrete, not KC. -/
theorem op6975 : Curated100Frontier6975 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-6983. Dispersion point, sequentially discrete, not KC square. -/
theorem op6983 : Curated100Frontier6983 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-6992. Dispersion point, sequentially discrete, not anticompact. -/
theorem op6992 : Curated100Frontier6992 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_anti⟩

/-- TBE-OP-7044. Dispersion point, sequentially discrete, not coherent. -/
theorem op7044 : Curated100Frontier7044 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-7597. Contains $βℕ$, dispersion point, sequentially discrete. -/
theorem op7597 : Curated100Frontier7597 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-8629. Biconnected, sequentially discrete, not anticompact. -/
theorem op8629 : Curated100Frontier8629 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_anti⟩

/-- TBE-OP-8678. Biconnected, sequentially discrete, not KC square. -/
theorem op8678 : Curated100Frontier8678 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-8687. Biconnected, sequentially discrete, not KC. -/
theorem op8687 : Curated100Frontier8687 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9007. Fixed-point property, sequentially discrete, not coherent. -/
theorem op9007 : Curated100Frontier9007 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9299. Fixed-point property, sequentially discrete, not KC. -/
theorem op9299 : Curated100Frontier9299 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9400. Fixed-point property, sequentially discrete, not KC square. -/
theorem op9400 : Curated100Frontier9400 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-9429. Fixed-point property, sequentially discrete, not anticompact. -/
theorem op9429 : Curated100Frontier9429 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_anti⟩

/-- TBE-OP-9487. Contains $βℕ$, fixed-point property, sequentially discrete. -/
theorem op9487 : Curated100Frontier9487 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9956. Dispersion point, unique sequential limits, not coherent. -/
theorem op9956 : Curated100Frontier9956 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10006. Biconnected, contains $βℕ$, sequentially discrete. -/
theorem op10006 : Curated100Frontier10006 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10304. Contains $βℕ$, sequentially discrete, strongly connected. -/
theorem op10304 : Curated100Frontier10304 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10623. Fixed-point property, $T_1$, not coherent. -/
theorem op10623 : Curated100Frontier10623 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10883. Fixed-point property, unique sequential limits, not coherent. -/
theorem op10883 : Curated100Frontier10883 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.SplitFan

end _Consolidated_007

-- Source: UltrafilterDoubleNotSober.lean
section _Consolidated_008

/-!
# Ultrafilter-doubled spaces are not sober

`UltrafilterDoubleSpace U` contains an open copy of `ℕ` on which a nonempty set is open exactly
when it belongs to a fixed free ultrafilter. Every open set meeting this copy therefore meets it
in a member of the ultrafilter, so any two such open sets meet inside it: the copy of `ℕ` is
preirreducible, and its closure is an irreducible closed set. That closed set has more than one
point, while in a `T₁` space the closure of a point is the point itself; so it has no generic
point, and a `T₁` ultrafilter-doubled space is not sober.

Such a space is also not extremally disconnected when it is connected and its base space `U` has
two points with disjoint neighbourhoods: an extremally disconnected connected space is
preirreducible, but the copies in the base sheet of two disjoint nonempty open sets of `U` are
disjoint nonempty open sets.

Applied to the ultrafilter-doubled product of Rudin's Dowker space with the rationals, which is
`T₁`, biconnected and fails the countable chain condition, this settles `TBE-OP-10201` (biconnected,
not ccc, not sober) and `TBE-OP-9057` (biconnected, not extremally disconnected, not sober).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

open TopologyByExample
open TopologyByExample.T1NonLocallyConnectedBiconnected
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterDoubleNotSober

variable {U : Type*} [TopologicalSpace U]

/-- The copy of `ℕ` in an ultrafilter-doubled space is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubleSpace U)) := by
  rintro u v hu hv ⟨_, ⟨m, rfl⟩, hmu⟩ ⟨_, ⟨k, rfl⟩, hkv⟩
  obtain ⟨n, hnu, hnv⟩ := Filter.nonempty_of_mem (Filter.inter_mem
    (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hu hmu)
    (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hv hkv))
  exact ⟨UltrafilterDoubleSpace.nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- A `T₁` ultrafilter-doubled space is not quasi-sober. -/
theorem not_quasiSober [T1Space (UltrafilterDoubleSpace U)] :
    ¬QuasiSober (UltrafilterDoubleSpace U) := by
  intro _
  have hirr : IsIrreducible (closure (range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubleSpace U))) :=
    ⟨⟨_, subset_closure ⟨0, rfl⟩⟩, isPreirreducible_range_nat.closure⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  rw [IsGenericPoint, closure_singleton] at hx
  have h0 : UltrafilterDoubleSpace.nat 0 ∈ ({x} : Set (UltrafilterDoubleSpace U)) :=
    hx ▸ subset_closure ⟨0, rfl⟩
  have h1 : UltrafilterDoubleSpace.nat 1 ∈ ({x} : Set (UltrafilterDoubleSpace U)) :=
    hx ▸ subset_closure ⟨1, rfl⟩
  have h01 : (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubleSpace U) =
      UltrafilterDoubleSpace.nat 1 := h0.trans h1.symm
  cases h01

/-- A preconnected ultrafilter-doubled space over a space with two points having disjoint
neighbourhoods is not extremally disconnected. -/
theorem not_extremallyDisconnected [PreconnectedSpace (UltrafilterDoubleSpace U)] {a b : U}
    {V W : Set U} (hV : IsOpen V) (hW : IsOpen W) (ha : a ∈ V) (hb : b ∈ W)
    (hVW : Disjoint V W) : ¬ExtremallyDisconnected (UltrafilterDoubleSpace U) := by
  intro _
  have := preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
    (X := UltrafilterDoubleSpace U)
  have hb' := UltrafilterDoubleSpace.isOpenEmbedding_base (U := U)
  obtain ⟨_, -, ⟨v, hvV, rfl⟩, ⟨w, hwW, hvw⟩⟩ :=
    PreirreducibleSpace.isPreirreducible_univ (X := UltrafilterDoubleSpace U) _ _
      (hb'.isOpenMap V hV) (hb'.isOpenMap W hW) ⟨_, trivial, a, ha, rfl⟩
      ⟨_, trivial, b, hb, rfl⟩
  cases hb'.injective hvw
  exact hVW.notMem_of_mem_left hvV hwW

open TopologyByExample.Theorems in
/-- TBE-OP-10201: a biconnected space that fails the countable chain condition and is not
sober. -/
theorem op10201 : Curated100Frontier10201 := by
  have := UltrafilterDoubledRudinRationals.t1Space
  have hccc :=
    T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_countableChainCondition
  exact ⟨UltrafilterDoubledRudinRationals, inferInstance,
    UltrafilterDoubledRudinRationals.biconnectedSpace, hccc,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

/-- TBE-OP-9057: a biconnected space that is neither extremally disconnected nor sober. -/
theorem op9057 : Curated100Frontier9057 := by
  have := UltrafilterDoubledRudinRationals.t1Space
  have := UltrafilterDoubledRudinRationals.biconnectedSpace
  obtain ⟨V, W, hV, hW, hpV, hqW, hVW⟩ :=
    t2_separation (X := RudinDowker.Space × ℚ)
      (x := (Classical.arbitrary RudinDowker.Space, 0))
      (y := (Classical.arbitrary RudinDowker.Space, 1)) (by simp)
  exact ⟨UltrafilterDoubledRudinRationals, inferInstance, this,
    not_extremallyDisconnected hV hW hpV hqW hVW,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterDoubleNotSober

end

end _Consolidated_008
