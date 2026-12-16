/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Card
public import Mathlib.Order.Int.LeastGreatest
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Order.SuccPred
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness.Bundle03
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness

/-!
# `TopologyByExample.Spaces.General.Bundle19`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BoxComposition
section _Consolidated_001

/-!
# Composition on the homeomorphism group of the real box power

A compact subset meets only finitely many eventual-equality classes. An arbitrarily small
translation can therefore move zero to a class missed by the compact set. A second
homeomorphism fixes the compact set and changes the zeroth coordinate on a clopen
neighbourhood of that class. Their composition witnesses discontinuity at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.BoxRealPower

/-- A compact set of box sequences meets only finitely many eventual-equality classes. -/
theorem finite_image_toNabla {K : Set Space} (hK : IsCompact K) : (toNabla '' K).Finite := by
  have : PSpace Nabla := by
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hU, rfl⟩ := hs.eq_iInter_nat
    exact nabla_isOpen_iInter _ hU
  exact anticompactSpace_of_pSpace_of_t1Space.finite_of_isCompact _
    (hK.image isQuotientMap_toNabla.continuous)

private theorem escape {K W : Set Space} (hK : IsCompact K) (hW : IsOpen W) (hw : W.Nonempty) :
    ∃ y ∈ W, toNabla y ∉ toNabla '' K := by
  obtain ⟨b, hb⟩ := exists_block hW hw
  choose rep hrep using isQuotientMap_toNabla.surjective
  have hf := finite_image_toNabla hK
  choose v hv havoid using fun n ↦ (Ioo_infinite (b.lt n)).exists_notMem_finite
    (hf.image fun q ↦ (rep q).coord n)
  let y : Space := ⟨v⟩
  refine ⟨y, hb (b.open_subset_closed hv), fun hy ↦ ?_⟩
  have he : EventuallyEqual (rep (toNabla y)) y := Quotient.exact (hrep (toNabla y))
  obtain ⟨n, hn⟩ := he
  exact havoid n ⟨_, hy, hn n le_rfl⟩

private theorem shift {K : Set Space} (hK : IsCompact K) {y : Space}
    (hy : toNabla y ∉ toNabla '' K) :
    ∃ g : Space ≃ₜ Space, (∀ x ∈ K, g x = x) ∧ (g y).coord 0 = 2 := by
  obtain ⟨C, hc, hyC, sub⟩ := nabla_exists_isClopen_mem
    (finite_image_toNabla hK).isClosed.isOpen_compl hy
  let d := coordinateLine 0 0 (2 - y.coord 0)
  let v := C.indicator (fun _ ↦ d)
  have hv : Continuous v := hc.continuous_indicator continuous_const
  have hzero (q : Nabla) (n : ℕ) (hn : 1 ≤ n) : (v q).coord n = 0 := by
    by_cases h : q ∈ C
    · simp [v, h, d, coordinateLine, Function.update_of_ne (Nat.ne_of_gt hn)]
      rfl
    · rw [show v q = 0 from indicator_of_notMem h _]
      rfl
  have hadd (x : Space) : toNabla (x + v (toNabla x)) = toNabla x := by
    apply Quotient.sound
    refine ⟨1, fun n hn ↦ ?_⟩
    change x.coord n + (v (toNabla x)).coord n = x.coord n
    rw [hzero _ n hn, add_zero]
  have hsub (x : Space) : toNabla (x + -v (toNabla x)) = toNabla x := by
    apply Quotient.sound
    refine ⟨1, fun n hn ↦ ?_⟩
    change x.coord n + -(v (toNabla x)).coord n = x.coord n
    rw [hzero _ n hn, neg_zero, add_zero]
  let g : Space ≃ₜ Space :=
    { toFun := fun x ↦ x + v (toNabla x)
      invFun := fun x ↦ x + -v (toNabla x)
      left_inv := fun x ↦ by dsimp; rw [hadd, add_neg_cancel_right]
      right_inv := fun x ↦ by dsimp; rw [hsub, neg_add_cancel_right]
      continuous_toFun := continuous_id.add (hv.comp isQuotientMap_toNabla.continuous)
      continuous_invFun := continuous_id.add (hv.comp isQuotientMap_toNabla.continuous).neg }
  refine ⟨g, fun x hx ↦ ?_, ?_⟩
  · have h : toNabla x ∉ C := fun hc ↦ sub hc ⟨x, hx, rfl⟩
    change x + v (toNabla x) = x
    rw [show v (toNabla x) = 0 from indicator_of_notMem h _, add_zero]
  · change y.coord 0 + (v (toNabla y)).coord 0 = 2
    simp [v, hyC, d, coordinateLine]

/-- The compact-open homeomorphism group of the countable box power of the real line
does not have continuous composition. -/
theorem not_continuous_comp :
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    ¬Continuous (fun p : (Space ≃ₜ Space) × (Space ≃ₜ Space) ↦ p.1.trans p.2) := by
  intro t h
  have : T2Space Space := T2Space.of_injective_continuous
    (fun _ _ he ↦ Space.ext he) continuous_toProduct
  let U := (fun x : Space ↦ x.coord 0) ⁻¹' Iio (1 : ℝ)
  have hu : IsOpen U := isOpen_Iio.preimage (continuous_coord 0)
  have hz : (0 : Space) ∈ U := show (0 : ℝ) < 1 from zero_lt_one
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(Space, Space) | MapsTo f {0} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hu).preimage continuous_induced_dom
  have hc := ho.preimage h
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd, sub⟩ :=
    hc (Homeomorph.refl Space) (Homeomorph.refl Space) (by simp [B, MapsTo, hz])
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp hD
  rw [← he] at hd
  obtain ⟨K, V, hK, _, _, test⟩ := HomeoGroups.compactOpenControl 0 hs hd
  have ht : Continuous (fun y : Space ↦ Homeomorph.addLeft y) := by
    rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ continuous_box_add
  have hi : Homeomorph.addLeft (0 : Space) = Homeomorph.refl Space := by ext; simp
  have hmem : Homeomorph.addLeft (0 : Space) ∈ A := hi.symm ▸ ha
  obtain ⟨y, hy, hyK⟩ := escape hK (hA.preimage ht) ⟨0, hmem⟩
  obtain ⟨g, hg, hgy⟩ := shift hK hyK
  have hgD : g ∈ D := by
    rw [← he]
    exact test g fun x hx ↦ .inl (hg x hx)
  have hfg : ((Homeomorph.addLeft y).trans g).toContinuousMap ∈
      {f : C(Space, Space) | MapsTo f {0} U} :=
    sub (show (Homeomorph.addLeft y, g) ∈ A ×ˢ D from ⟨hy, hgD⟩)
  have hlt : (g (y + 0)).coord 0 < 1 := hfg (mem_singleton _)
  rw [add_zero, hgy] at hlt
  norm_num at hlt

/-- The box power fails the compact-open group property. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Space :=
  fun h ↦ not_continuous_comp h.continuous_comp

end TopologyByExample.BoxRealPower

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ClosureComplementComplement
section _Consolidated_002

/-!
# Failure of local connectedness in the complementary fourteen-set example

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter TopologicalSpace
namespace TopologyByExample.ClosureComplementSubsets
open ReciprocalSubsets ComplementClosureIntervals

/-- Zero belongs to the complement of the original subset. -/
def zeroComplement : ComplementSpace :=
  ⟨0, fun h ↦ lt_irrefl _ (positive_of_mem_original h)⟩

/-- The complementary set is nonempty. -/
theorem nonempty_complement : Nonempty ComplementSpace := ⟨zeroComplement⟩

/-- A positive midpoint in each reciprocal gap, regarded as a point of the complement. -/
def gapMidpoint (n : ℕ) : ComplementSpace :=
  ⟨(reciprocal (n + 1) + reciprocal n) / 2, by
    have hlt := reciprocal_strictAnti (Nat.lt_succ_self n)
    have hg : (reciprocal (n + 1) + reciprocal n) / 2 ∈ gap n := by
      constructor <;> linarith
    exact fun h ↦ gap_subset_complement n hg (subset_closure h)⟩

/-- The positive complementary points converge to zero. -/
theorem tendsto_gapMidpoint : Tendsto gapMidpoint atTop (𝓝 zeroComplement) := by
  apply tendsto_subtype_rng.mpr
  have ht : Tendsto reciprocal atTop (𝓝 (0 : ℝ)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  simpa only [gapMidpoint, zeroComplement, Function.comp_def, zero_add, zero_div] using
    ((ht.comp (tendsto_add_atTop_nat 1)).add ht).div_const 2

/-- No positive point is in the connected component of zero in the complement. -/
theorem component_zero_nonpos {x : ComplementSpace} (hx : x ∈ connectedComponent zeroComplement) :
    x.val ≤ 0 := by
  by_contra hn
  have hp : 0 < x.val := lt_of_not_ge hn
  have ht : Tendsto reciprocal atTop (𝓝 (0 : ℝ)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨n, hlt⟩ := ((tendsto_order.mp ht).2 x.val hp).exists
  have hc : IsPreconnected (Subtype.val '' connectedComponent zeroComplement : Set ℝ) :=
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
  have hz : (0 : ℝ) ∈ Subtype.val '' connectedComponent zeroComplement :=
    ⟨zeroComplement, mem_connectedComponent, rfl⟩
  have hx' : x.val ∈ Subtype.val '' connectedComponent zeroComplement := ⟨x, hx, rfl⟩
  have hpos : 0 < reciprocal n := by unfold reciprocal; positivity
  obtain ⟨y, _, hy⟩ := hc.ordConnected.out hz hx' ⟨hpos.le, hlt.le⟩
  apply y.property
  rw [hy]
  exact Or.inl (Or.inl (Or.inl ⟨n, rfl⟩))

/-- The connected component of zero is not open, so the complement is not locally connected. -/
theorem not_locallyConnected_complement : ¬LocallyConnectedSpace ComplementSpace := by
  intro h
  have he : ∀ᶠ n in atTop, gapMidpoint n ∈ connectedComponent zeroComplement :=
    tendsto_gapMidpoint.eventually (isOpen_connectedComponent.mem_nhds mem_connectedComponent)
  obtain ⟨n, hn⟩ := he.exists
  have hle := component_zero_nonpos hn
  change (reciprocal (n + 1) + reciprocal n) / 2 ≤ 0 at hle
  have hpos : 0 < (reciprocal (n + 1) + reciprocal n) / 2 := by
    unfold reciprocal
    positivity
  exact (not_lt_of_ge hle) hpos

end TopologyByExample.ClosureComplementSubsets

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ContinuumCubeProducts
section _Consolidated_003

/-!
# Products of ordinal and long rays with the continuum cube

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology Cardinal Prod.Lex
namespace TopologyByExample.ContinuumCubeProducts

/-- The closed first uncountable ordinal embeds as a closed subspace of the continuum cube. -/
theorem exists_isClosedEmbedding_ordinal :
    ∃ f : WithTop OmegaOne → ContinuumCube, IsClosedEmbedding f := by
  classical
  have hcard : #(WithTop OmegaOne) ≤ #unitInterval := by
    change #(Option OmegaOne) ≤ #unitInterval
    rw [mk_option, OrdinalCardinalities.omegaOne, mk_unitInterval]
    rw [add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  let r : unitInterval → WithTop OmegaOne := Function.invFun e
  have hr : Function.Surjective r := Function.invFun_surjective e.injective
  let f : WithTop OmegaOne → ContinuumCube := fun x i ↦ if x ≤ r i then 1 else 0
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    have hc : Continuous ((Iic (r i)).indicator
        (fun _ : WithTop OmegaOne ↦ (1 : unitInterval))) :=
      (show IsClopen (Iic (r i)) from ⟨isClosed_Iic, SuccOrder.isOpen_Iic⟩).continuous_indicator
        continuous_const
    convert hc using 1
    funext x
    simp only [f, Set.indicator_apply, mem_Iic]
  have hi : Function.Injective f := by
    intro x y h
    obtain ⟨i, hi⟩ := hr x
    obtain ⟨j, hj⟩ := hr y
    have hx := congrFun h i
    have hy := congrFun h j
    simp only [f, hi, le_refl, ite_true] at hx
    simp only [f, hj, le_refl, ite_true] at hy
    have hyx : y ≤ x := by by_contra hn; simp [hn] at hx
    have hxy : x ≤ y := by by_contra hn; simp [hn] at hy
    exact le_antisymm hxy hyx
  let : CompactSpace (WithTop OmegaOne) := OmegaOnePlusOne.homeomorphWithTop.compactSpace
  exact ⟨f, hf.isClosedEmbedding hi⟩

/-- The product of omega one with the continuum cube is not normal. -/
theorem not_normalSpace_omegaOne : ¬NormalSpace (OmegaOne × ContinuumCube) := by
  intro h
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_ordinal
  exact OmegaOne.not_normalSpace_prod_withTop (IsClosedEmbedding.id.prodMap hf).normalSpace

/-- The zero-height ordinal copy is closed in the long ray. -/
theorem isClosed_range_ofOmegaOne : IsClosed (range LongRay.ofOmegaOne) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨⟨α, t⟩, rfl⟩ := toLex.surjective x
  have ht : icoZero < t := by
    apply lt_of_le_of_ne (icoZero_le t)
    intro he
    exact hx ⟨α, by simp only [LongRay.ofOmegaOne, he]⟩
  let U : Set LongRay := Ioo (LongRay.ofOmegaOne α) (LongRay.ofOmegaOne (Order.succ α))
  have hxU : toLex (α, t) ∈ U := by
    constructor
    · exact toLex_lt_toLex.2 (Or.inr ⟨rfl, ht⟩)
    · exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ α))
  apply mem_of_superset (isOpen_Ioo.mem_nhds hxU)
  rintro y hy ⟨β, rfl⟩
  have hαβ := LongRay.strictMono_ofOmegaOne.lt_iff_lt.mp hy.1
  have hβα := LongRay.strictMono_ofOmegaOne.lt_iff_lt.mp hy.2
  exact (Order.succ_le_of_lt hαβ).not_gt hβα

/-- The ordinal copy embeds as a closed subspace of the long ray. -/
theorem isClosedEmbedding_ofOmegaOne : IsClosedEmbedding LongRay.ofOmegaOne :=
  ⟨⟨LongRay.isInducing_ofOmegaOne, LongRay.strictMono_ofOmegaOne.injective⟩,
    isClosed_range_ofOmegaOne⟩

/-- The product of the long ray with the continuum cube is not normal. -/
theorem not_normalSpace_longRay : ¬NormalSpace (LongRay × ContinuumCube) := by
  intro h
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_ordinal
  exact OmegaOne.not_normalSpace_prod_withTop
    (isClosedEmbedding_ofOmegaOne.prodMap hf).normalSpace

/-- A product is countably compact if each countable subset of its first factor
lies in a compact set and its second factor is compact. -/
theorem countablyCompactSpace_prod_of_compact_containers {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
    (hX : ∀ s : Set X, s.Countable → ∃ K : Set X, IsCompact K ∧ s ⊆ K) :
    CountablyCompactSpace (X × Y) := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt ?_⟩
  intro u _
  obtain ⟨K, hK, hsub⟩ := hX (range fun n ↦ (u n).1) (countable_range _)
  obtain ⟨x, _, hx⟩ := (hK.prod isCompact_univ).isCountablyCompact.seq_clusterPt u
    (Filter.Eventually.of_forall fun n ↦ ⟨hsub (mem_range_self n), mem_univ _⟩)
  exact ⟨x, mem_univ _, hx⟩

/-- The ordinal product with the continuum cube is countably compact. -/
theorem countablyCompactSpace_omegaOne : CountablyCompactSpace (OmegaOne × ContinuumCube) := by
  apply countablyCompactSpace_prod_of_compact_containers
  intro s hs
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  exact ⟨Iic b, OmegaOne.isCompact_Iic b, hb⟩

/-- The long-ray product with the continuum cube is countably compact. -/
theorem countablyCompactSpace_longRay : CountablyCompactSpace (LongRay × ContinuumCube) := by
  apply countablyCompactSpace_prod_of_compact_containers
  intro s hs
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable hs
  exact ⟨Icc ⊥ b, isCompact_Icc, fun x hx ↦ ⟨bot_le, hb hx⟩⟩

/-- Any nonempty product with the continuum cube has cardinality greater than continuum. -/
theorem continuum_lt_cardinal_prod (X : Type) [Nonempty X] : 𝔠 < #(X × ContinuumCube) := by
  have h := mk_le_of_injective (f := fun y : ContinuumCube ↦ ((Classical.choice ‹Nonempty X›), y))
    (fun a b h ↦ congrArg Prod.snd h)
  rw [ContinuumCube.cardinality] at h
  exact (cantor 𝔠).trans_le h

/-- Any nonempty product with the continuum cube fails continuum cardinality. -/
theorem not_cardinalityContinuum_prod (X : Type) [Nonempty X] :
    ¬CardinalityContinuum (X × ContinuumCube) := (continuum_lt_cardinal_prod X).ne'

/-- Any nonempty product with the continuum cube is not smaller than continuum. -/
theorem not_cardinalityLessThanContinuum_prod (X : Type) [Nonempty X] :
    ¬CardinalityLessThanContinuum (X × ContinuumCube) :=
  not_lt.mpr (continuum_lt_cardinal_prod X).le

/-- Any nonempty product with the continuum cube is not sequentially compact. -/
theorem not_seqCompactSpace_prod (X : Type*) [TopologicalSpace X] [Nonempty X] :
    ¬SeqCompactSpace (X × ContinuumCube) := by
  intro h
  apply ContinuumCube.not_seqCompactSpace
  rw [← isSeqCompact_univ_iff]
  have hc := (isSeqCompact_univ : IsSeqCompact (univ : Set (X × ContinuumCube))).image
    continuous_snd.seqContinuous
  simpa only [image_univ, Prod.snd_surjective.range_eq] using hc

end TopologyByExample.ContinuumCubeProducts

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ForkTools
section _Consolidated_004

/-!
# Anticompactness and contractions from specialisation

A P-space with only finitely many points specialising to each point is anticompact.
A continuous choice of a common specialisation with a fixed point contracts the space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space the intersection of the neighbourhoods of each point need only be
finite for every compact set to be finite. -/
theorem anticompactSpace_of_finite_specializations [PSpace X]
    (h : ∀ x : X, {y | y ⤳ x}.Finite) : AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hi
  let f : ℕ ↪ K := Set.Infinite.natEmbedding K hi
  let u (n : ℕ) := (f n : X)
  have aux (x : X) (n : ℕ) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (u n ∈ V → u n ⤳ x) := by
    by_cases hn : u n ⤳ x
    · exact ⟨univ, isOpen_univ, trivial, fun _ ↦ hn⟩
    rw [specializes_iff_forall_open] at hn
    push Not at hn
    obtain ⟨V, ho, hx, hn⟩ := hn
    exact ⟨V, ho, hx, fun h' ↦ (hn h').elim⟩
  choose V hVo hxV hV using aux
  let U (x : X) := ⋂ n, V x n
  have hU (x : X) : IsOpen (U x) := PSpace.isOpen_iInter _ (hVo x)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hU fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_iInter.mpr (hxV x)⟩
  apply infinite_range_of_injective (show Function.Injective u from
    Subtype.val_injective.comp f.injective)
  refine (s.finite_toSet.biUnion fun x _ ↦ h x).subset ?_
  rintro _ ⟨n, rfl⟩
  obtain ⟨x, hx, hn⟩ := mem_iUnion₂.mp (hs (f n).property)
  exact mem_iUnion₂.mpr ⟨x, hx, hV x n (mem_iInter.mp hn n)⟩

/-- A continuous common specialisation of each point and a fixed point contracts a space. -/
theorem contractibleSpace_of_common_specialization (z : X) (r : X → X) (hr : Continuous r)
    (hx : ∀ x, x ⤳ r x) (hz : ∀ x, z ⤳ r x) : ContractibleSpace X := by
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨z, ?_⟩
  let g : C(X, X) := ⟨r, hr⟩
  exact (SpecializationContractions.homotopic_of_specializes (g := g) hx).trans
    (SpecializationContractions.homotopic_of_specializes (f := ContinuousMap.const X z)
      (g := g) hz).symm

/-- An uncountable family of pairwise disjoint nonempty opens violates ccc. -/
theorem not_ccc_of_disjoint_opens {ι : Type*} [Uncountable ι] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hi : Function.Injective U := by
    intro i j he
    by_contra hij
    obtain ⟨x, hx⟩ := hne i
    exact disjoint_left.mp (hd hij) hx (he ▸ hx)
  refine not_countable_univ (α := ι)
    (countable_of_injective_of_countable_image hi.injOn ?_)
  rw [image_univ]
  refine h _ ?_ ?_
  · rintro _ ⟨i, rfl⟩
    exact ⟨ho i, hne i⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
  exact hd (fun he ↦ hij (congrArg U he))

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ForkPower
section _Consolidated_005

/-!
# A meagre contractible P-space with finite compact subsets

The three-point space has two isolated tips and a common specialisation. Its points
are encoded by `some false`, `some true` and `none` respectively. Take finitely supported
functions on the countable ordinals, based at the first tip. Neighbourhoods require
agreement on countably many coordinates where the function takes a tip value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- Finite deviations from the first tip, with countable coordinate restrictions. -/
@[ext]
structure ForkPower where
  /-- The function assigning a point of the three-point space to each ordinal. -/
  val : OmegaOne → Option Bool
  /-- Only finitely many coordinates differ from the first tip. -/
  finite_support : {i | val i ≠ some false}.Finite

namespace ForkPower

/-- The point taking the first tip at every coordinate. -/
def origin : ForkPower := ⟨fun _ ↦ some false, by simp⟩

instance : Nonempty ForkPower := ⟨origin⟩

/-- A cylinder about `x` requires agreement at the tip coordinates of `x` in `D`. -/
def cylinder (x : ForkPower) (D : Set OmegaOne) : Set ForkPower :=
  {y | ∀ i ∈ D, x.val i ≠ none → y.val i = x.val i}

variable {x y : ForkPower} {D : Set OmegaOne}

private theorem self_mem (x : ForkPower) (D : Set OmegaOne) : x ∈ cylinder x D :=
  fun _ _ _ ↦ rfl

private theorem cylinder_anti {E : Set OmegaOne} (h : D ⊆ E) :
    cylinder x E ⊆ cylinder x D := fun _ hy i hi ↦ hy i (h hi)

instance : TopologicalSpace ForkPower where
  IsOpen U := ∀ x ∈ U, ∃ D : Set OmegaOne, D.Countable ∧ cylinder x D ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter _ _ hU hV := by
    intro x hx
    obtain ⟨D, hD, hDU⟩ := hU x hx.1
    obtain ⟨E, hE, hEV⟩ := hV x hx.2
    exact ⟨D ∪ E, hD.union hE, subset_inter
      (cylinder_anti subset_union_left |>.trans hDU)
      (cylinder_anti subset_union_right |>.trans hEV)⟩
  isOpen_sUnion S hS := by
    rintro x ⟨U, hU, hx⟩
    obtain ⟨D, hD, h⟩ := hS U hU x hx
    exact ⟨D, hD, h.trans (subset_sUnion_of_mem hU)⟩

/-- The countably restricted cylinders form a neighbourhood basis. -/
theorem isOpen_iff {U : Set ForkPower} :
    IsOpen U ↔ ∀ x ∈ U, ∃ D : Set OmegaOne, D.Countable ∧ cylinder x D ⊆ U := Iff.rfl

/-- Every countably restricted cylinder is open. -/
theorem isOpen_cylinder (x : ForkPower) (hD : D.Countable) : IsOpen (cylinder x D) := by
  refine isOpen_iff.mpr fun y hy ↦ ⟨D, hD, fun z hz i hi h ↦ ?_⟩
  have he := hy i hi h
  exact (hz i hi (he.symm ▸ h)).trans he

instance : PSpace ForkPower where
  isOpen_of_isGδ U hU := by
    obtain ⟨V, ho, rfl⟩ := hU.eq_iInter_nat
    refine isOpen_iff.mpr fun x hx ↦ ?_
    choose D hD hV using fun n ↦ (isOpen_iff.mp (ho n)) x (mem_iInter.mp hx n)
    exact ⟨⋃ n, D n, countable_iUnion hD, subset_iInter fun n ↦
      (cylinder_anti (subset_iUnion D n)).trans (hV n)⟩

/-- A point specialises to another if the latter has only replaced tips by common
specialisations. -/
theorem specializes_iff :
    y ⤳ x ↔ ∀ i, x.val i ≠ none → y.val i = x.val i := by
  constructor
  · intro h i
    exact h.mem_open (isOpen_cylinder x (countable_singleton i)) (self_mem _ _) i rfl
  intro h
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨D, _, hD⟩ := isOpen_iff.mp ho x hx
  exact hD fun i _ ↦ h i

instance : AnticompactSpace ForkPower := by
  refine anticompactSpace_of_finite_specializations fun x ↦ ?_
  let S := {i | x.val i ≠ some false}
  have : Finite S := x.finite_support.to_subtype
  let f (y : ForkPower) (i : S) := y.val i
  refine Set.Finite.of_injOn (f := f) (mapsTo_univ _ _) ?_ (finite_univ)
  intro y hy z hz he
  apply ForkPower.ext
  funext i
  by_cases hi : i ∈ S
  · exact congrFun he ⟨i, hi⟩
  have hx : x.val i = some false := not_not.mp hi
  have hn : x.val i ≠ none := by rw [hx]; simp
  exact (specializes_iff.mp hy i hn).trans (specializes_iff.mp hz i hn).symm

/-- Keep each common value, using the common specialisation on all disagreements. -/
def meet (x y : ForkPower) : ForkPower where
  val i := if x.val i = y.val i then x.val i else none
  finite_support := by
    refine (x.finite_support.union y.finite_support).subset ?_
    intro i hi
    by_contra he
    obtain ⟨hx, hy⟩ := not_or.mp he
    have hx' : x.val i = some false := not_not.mp hx
    have hy' : y.val i = some false := not_not.mp hy
    exact hi (by simp [hx', hy'])

private theorem meet_left (x y : ForkPower) : x ⤳ meet x y := by
  refine specializes_iff.mpr fun i hi ↦ ?_
  simp only [meet] at hi ⊢
  split <;> simp_all

private theorem meet_right (x y : ForkPower) : y ⤳ meet x y := by
  refine specializes_iff.mpr fun i hi ↦ ?_
  simp only [meet] at hi ⊢
  split <;> simp_all

/-- Meeting with a fixed point continuously selects a common specialisation. -/
theorem continuous_meet (x : ForkPower) : Continuous (meet x) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff.mpr fun y hy ↦ ?_
  obtain ⟨D, hD, hDU⟩ := isOpen_iff.mp ho (meet x y) hy
  refine ⟨D, hD, fun z hz ↦ hDU ?_⟩
  intro i hi he
  have h := specializes_iff.mp (meet_right x y) i he
  have h' := hz i hi (h.symm ▸ he)
  simp only [meet, h']

instance : ContractibleSpace ForkPower :=
  contractibleSpace_of_common_specialization origin (meet origin) (continuous_meet origin)
    (meet_right origin) (meet_left origin)

/-- Each point of a cylinder joins its centre through their common specialisation. -/
theorem isPathConnected_cylinder (x : ForkPower) (D : Set OmegaOne) :
    IsPathConnected (cylinder x D) := by
  refine ⟨x, self_mem _ _, fun y hy ↦ ?_⟩
  have hm : meet x y ∈ cylinder x D := by
    intro i hi h
    simp [meet, hy i hi h]
  exact ((meet_left x y).joinedIn (self_mem _ _) hm).trans
    ((meet_right x y).joinedIn hy hm).symm

instance : LocallyPathConnectedSpace ForkPower where
  path_connected_basis x := by
    rw [hasBasis_self]
    intro U hU
    obtain ⟨V, hVU, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨D, hD, hDV⟩ := isOpen_iff.mp ho x hx
    exact ⟨cylinder x D, (isOpen_cylinder x hD).mem_nhds (self_mem _ _),
      isPathConnected_cylinder x D, hDV.trans hVU⟩

private noncomputable def mark (x : ForkPower) (D : Set OmegaOne) (hD : D.Finite) : ForkPower := by
  classical
  refine ⟨fun i ↦ if i ∈ D then some true else x.val i, (hD.union x.finite_support).subset ?_⟩
  intro i hi
  by_cases h : i ∈ D
  · exact Or.inl h
  exact Or.inr (fun he ↦ hi ((ite_eq_right h).trans he))

private theorem mark_mem (x : ForkPower) (hD : D.Finite) {i : OmegaOne} (hi : i ∈ D) :
    (mark x D hD).val i = some true := by
  simp [mark, hi]

private theorem mark_notMem (x : ForkPower) (hD : D.Finite) {i : OmegaOne} (hi : i ∉ D) :
    (mark x D hD).val i = x.val i := by
  simp [mark, hi]

private noncomputable def initial (a : OmegaOne) :=
  cylinder (mark origin {a} (finite_singleton a)) (Iic a)

private theorem initial_disjoint {a b : OmegaOne} (h : a < b) :
    Disjoint (initial a) (initial b) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  have ha : (mark origin {a} (finite_singleton a)).val a = some true :=
    mark_mem _ _ rfl
  have hb : (mark origin {b} (finite_singleton b)).val a = some false :=
    mark_notMem _ _ (show a ∉ ({b} : Set OmegaOne) from h.ne)
  have he := hx a (mem_Iic.mpr le_rfl) (by rw [ha]; simp)
  have he' := hy a (mem_Iic.mpr h.le) (by rw [hb]; simp)
  cases (he.trans ha).symm.trans (he'.trans hb)

/-- Prescribe the first appearance of the second tip at each countable ordinal. -/
theorem not_ccc :
    ¬∀ S : Set (Set ForkPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  refine not_ccc_of_disjoint_opens initial (fun a ↦ isOpen_cylinder _ (OmegaOne.countable_Iic a))
    (fun _ ↦ ⟨_, self_mem _ _⟩) ?_
  intro a b h
  exact h.lt_or_gt.elim initial_disjoint fun h' ↦ (initial_disjoint h').symm

/-- The space is nonseparable. -/
theorem not_separable : ¬ TopologicalSpace.SeparableSpace ForkPower :=
  fun _ ↦ not_ccc countableChainCondition_of_separableSpace

private def level (n : ℕ) : Set ForkPower :=
  {x | ∃ s : Set OmegaOne, s.Finite ∧ s.ncard = n ∧ ∀ i ∈ s, x.val i = some true}

private theorem isOpen_level (n : ℕ) : IsOpen (level n) := by
  refine isOpen_iff.mpr ?_
  rintro x ⟨s, hs, hn, hx⟩
  refine ⟨s, hs.countable, fun y hy ↦ ⟨s, hs, hn, fun i hi ↦ ?_⟩⟩
  exact (hy i hi (by rw [hx i hi]; simp)).trans (hx i hi)

private theorem dense_level (n : ℕ) : Dense (level n) := by
  intro x
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨D, hD, hU⟩ := isOpen_iff.mp ho x hx
  have hi : Dᶜ.Infinite := by
    intro h
    exact not_countable_univ (α := OmegaOne) (by simpa using hD.union h.countable)
  obtain ⟨s, hs, hf, hn⟩ := hi.exists_subset_ncard_eq n
  refine ⟨mark x s hf, hU ?_, s, hf, hn, fun _ h ↦ mark_mem _ _ h⟩
  exact fun _ h _ ↦ mark_notMem _ _ (fun he ↦ hs he h)

/-- Prescribing at least `n` second tips gives open dense sets with empty intersection. -/
theorem meagre : IsMeagre (univ : Set ForkPower) := by
  refine (isMeagre_iUnion (f := fun n ↦ (level n)ᶜ) fun n ↦
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_level n, dense_level n⟩).2.isMeagre).mono
    ?_
  intro x _
  let S := {i | x.val i ≠ some false}
  refine mem_iUnion.mpr ⟨S.ncard + 1, ?_⟩
  rintro ⟨s, _, hn, hs⟩
  have hsub : s ⊆ S := fun i hi ↦ by
    change x.val i ≠ some false
    rw [hs i hi]
    simp
  exact Nat.not_succ_le_self S.ncard (hn.ge.trans (ncard_le_ncard hsub x.finite_support))

/-- A nonempty space meagre in itself cannot be Baire. -/
theorem not_baire : ¬ BaireSpace ForkPower :=
  fun _ ↦ not_isMeagre_univ_of_baireSpace meagre

end ForkPower

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.Gao
section _Consolidated_006

/-!
# Gao's space of binary functions on integer initial segments

A point is encoded by the endpoint of its domain and the finite set where it takes
the value one. The closed subbasis consists of the truncations of a fixed point,
and the sets of points of bounded length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.Gao

/-- An admissible binary word on an integer initial segment. A negative support index
witnesses the length bound exactly when the least support index witnesses it. -/
def Space := {p : ℤ × Finset ℤ // (∀ i ∈ p.2, i ≤ p.1) ∧
  ((p.2 = ∅ ∧ p.1 ≤ 0) ∨ ∃ i ∈ p.2, i < 0 ∧ p.1 ≤ -i)}

/-- The length bound on a nonempty support is equivalent to the bound from its least entry. -/
theorem admissible_bound_iff_min {F : Finset ℤ} (hF : F.Nonempty) (n : ℤ) :
    (∃ i ∈ F, i < 0 ∧ n ≤ -i) ↔ F.min' hF < 0 ∧ n ≤ -(F.min' hF) := by
  constructor
  · rintro ⟨i, hi, hneg, hn⟩
    have h := F.min'_le i hi
    exact ⟨h.trans_lt hneg, hn.trans (neg_le_neg h)⟩
  · rintro ⟨hneg, hn⟩
    exact ⟨F.min' hF, F.min'_mem hF, hneg, hn⟩

/-- The last index on which the partial function is defined. -/
def length (x : Space) : ℤ := x.val.1

/-- The finite set of indices at which the word takes value one. -/
def ones (x : Space) : Finset ℤ := x.val.2

instance : Countable Space := inferInstanceAs (Countable (Subtype _))

/-- The endpoint and support determine the word. -/
@[ext] theorem ext {x y : Space} (hl : length x = length y) (ho : ones x = ones y) : x = y :=
  Subtype.ext (Prod.ext hl ho)

/-- The zero word of a prescribed nonpositive length. -/
def zero (n : ℤ) (hn : n ≤ 0) : Space := ⟨(n, ∅), by simp [hn]⟩

/-- Words with a single early nonzero entry attain arbitrarily large lengths. -/
def tall (n : ℕ) : Space := ⟨(n, {-(n : ℤ) - 1}), by
  simp only [Finset.mem_singleton, forall_eq, exists_eq_left, neg_sub]
  omega⟩

instance : Nontrivial Space := ⟨zero 0 le_rfl, tall 1, by
  intro h
  have := congrArg length h
  contradiction⟩

/-- One word is a truncation of another when it agrees up to its shorter endpoint. -/
def Prefix (x y : Space) : Prop :=
  length x ≤ length y ∧ ∀ i ≤ length x, i ∈ ones x ↔ i ∈ ones y

/-- A word is its own truncation. -/
theorem Prefix.refl (x : Space) : Prefix x x := ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩

/-- Truncating twice gives a truncation of the original word. -/
theorem Prefix.trans {x y z : Space} (h : Prefix x y) (k : Prefix y z) : Prefix x z :=
  ⟨h.1.trans k.1, fun i hi ↦ (h.2 i hi).trans (k.2 i (hi.trans h.1))⟩

/-- Words extending one another are equal. -/
theorem Prefix.antisymm {x y : Space} (h : Prefix x y) (k : Prefix y x) : x = y := by
  have he := le_antisymm h.1 k.1
  apply ext he
  ext i
  exact ⟨fun hi ↦ (h.2 i (x.property.1 i hi)).mp hi,
    fun hi ↦ (k.2 i (y.property.1 i hi)).mp hi⟩

/-- The closed ray of all truncations of a fixed word. -/
def tree (x : Space) := {y | Prefix y x}

/-- The open set of words of length strictly greater than the given integer. -/
def tail (n : ℤ) : Set Space := {x : Space | n < length x}

/-- The open subbasis complementary to Gao's two kinds of closed sets. -/
def subbasis : Set (Set Space) := range (fun x ↦ (tree x)ᶜ) ∪ range tail

instance : TopologicalSpace Space := generateFrom subbasis

/-- A prefix ray is subbasic closed. -/
theorem isClosed_tree (x : Space) : IsClosed (tree x) :=
  isOpen_compl_iff.mp (.basic _ (Or.inl ⟨x, rfl⟩) : GenerateOpen subbasis _)

/-- A strict length tail is subbasic open. -/
theorem isOpen_tail (n : ℤ) : IsOpen (tail n) :=
  GenerateOpen.basic _ (Or.inr ⟨n, rfl⟩)

instance : SecondCountableTopology Space :=
  ⟨subbasis, (countable_range _).union (countable_range _), rfl⟩

/-- Open sets are upward closed for truncation. -/
theorem mem_of_prefix {x y : Space} (h : Prefix x y) {U : Set Space} (hU : IsOpen U)
    (hx : x ∈ U) : y ∈ U := by
  change GenerateOpen subbasis U at hU
  induction hU with
  | basic s hs =>
    rcases hs with ⟨z, rfl⟩ | ⟨n, rfl⟩
    · exact fun k ↦ hx (h.trans k)
    · exact (show n < length x from hx).trans_le h.1
  | univ => trivial
  | inter _ _ _ _ ih ik => exact ⟨ih hx.1, ik hx.2⟩
  | sUnion _ _ ih =>
    obtain ⟨s, hs, hxs⟩ := hx
    exact mem_sUnion_of_mem (ih s hs hxs) hs

/-- The closure of a word is precisely the set of all its truncations. -/
theorem closure_singleton (x : Space) : closure ({x} : Set Space) = tree x := by
  apply le_antisymm (closure_minimal (singleton_subset_iff.mpr (Prefix.refl x)) (isClosed_tree x))
  intro y hy
  exact specializes_iff_mem_closure.mp (specializes_iff_forall_open.mpr fun _ hU hyU ↦
    mem_of_prefix hy hU hyU)

/-- The specialization relation is extension of words. -/
theorem specializes_iff_prefix {x y : Space} : x ⤳ y ↔ Prefix y x := by
  rw [specializes_iff_mem_closure, closure_singleton]
  rfl

instance : T0Space Space := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  (specializes_iff_prefix.mp h.symm.specializes).antisymm
    (specializes_iff_prefix.mp h.specializes)

private theorem exists_zero_prefix (x : Space) : ∃ n : ℤ, ∀ m ≤ n, ∀ hm : m ≤ 0,
    Prefix (zero m hm) x := by
  obtain ⟨k, hk⟩ := (ones x).finite_toSet.bddBelow
  refine ⟨min (length x) (k - 1), fun m hm _ ↦ ⟨hm.trans (min_le_left _ _), ?_⟩⟩
  intro i hi
  change i ≤ m at hi
  change i ∈ (∅ : Finset ℤ) ↔ i ∈ ones x
  simp only [Finset.notMem_empty, false_iff]
  intro h
  have := hk (show i ∈ (↑(ones x) : Set ℤ) from h)
  omega

instance : UltraconnectedSpace Space := by
  constructor
  intro x y
  obtain ⟨a, ha⟩ := exists_zero_prefix x
  obtain ⟨b, hb⟩ := exists_zero_prefix y
  let n := min (min a b) 0
  have hn : n ≤ 0 := min_le_right _ _
  rw [closure_singleton, closure_singleton]
  exact ⟨zero n hn, ha n ((min_le_left _ _).trans (min_le_left _ _)) hn,
    hb n ((min_le_left _ _).trans (min_le_right _ _)) hn⟩

/-- Every nonempty open set contains all words of sufficiently large length. -/
theorem exists_tail_subset {U : Set Space} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ n, tail n ⊆ U := by
  change GenerateOpen subbasis U at hU
  induction hU with
  | basic s hs =>
    rcases hs with ⟨x, rfl⟩ | ⟨n, rfl⟩
    · exact ⟨length x, fun _ hi h ↦ hi.not_ge h.1⟩
    · exact ⟨n, Subset.rfl⟩
  | univ => exact ⟨0, subset_univ _⟩
  | inter _ _ _ _ ih ik =>
    obtain ⟨a, ha⟩ := ih hne.left
    obtain ⟨b, hb⟩ := ik hne.right
    refine ⟨max a b, fun x h ↦ ?_⟩
    change max a b < length x at h
    exact ⟨ha (show a < length x from (le_max_left _ _).trans_lt h),
      hb (show b < length x from (le_max_right _ _).trans_lt h)⟩
  | sUnion _ _ ih =>
    obtain ⟨x, s, hs, hxs⟩ := hne
    obtain ⟨n, hn⟩ := ih s hs ⟨x, hxs⟩
    exact ⟨n, hn.trans (subset_sUnion_of_mem hs)⟩

/-- The lengths of admissible words are unbounded above. -/
theorem tail_nonempty (n : ℤ) : (tail n).Nonempty := by
  refine ⟨tall (n.natAbs + 1), ?_⟩
  change n < ((n.natAbs + 1 : ℕ) : ℤ)
  have : n ≤ (n.natAbs : ℤ) := Int.le_natAbs
  omega

instance : PreirreducibleSpace Space := by
  rw [preirreducibleSpace_iff_open_dense]
  intro U hU hne
  rw [dense_iff_inter_open]
  intro V hV hVe
  obtain ⟨n, hn⟩ := exists_tail_subset hU hne
  obtain ⟨m, hm⟩ := exists_tail_subset hV hVe
  obtain ⟨x, hx⟩ := tail_nonempty (max n m)
  change max n m < length x at hx
  exact ⟨x, hm (show m < length x from (le_max_right _ _).trans_lt hx),
    hn (show n < length x from (le_max_left _ _).trans_lt hx)⟩

/-- The finite-length cutoffs exhibit the space as a countable union of nowhere dense sets. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have hn (n : ℤ) : IsNowhereDense (tail n)ᶜ := by
    rw [IsNowhereDense, (isOpen_tail n).isClosed_compl.closure_eq, interior_compl,
      ((preirreducibleSpace_iff_open_dense Space).mp inferInstance (isOpen_tail n)
        (tail_nonempty n)).closure_eq, compl_univ]
  apply (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono
  intro x _
  exact mem_iUnion.mpr ⟨length x, lt_irrefl (length x)⟩

private theorem prefix_eq_of_length {x y z : Space} (hx : Prefix x z) (hy : Prefix y z)
    (he : length x = length y) : x = y := by
  apply ext he
  ext i
  by_cases hi : i ≤ length x
  · exact (hx.2 i hi).trans (hy.2 i (he ▸ hi)).symm
  · exact iff_of_false (fun h ↦ hi (x.property.1 i h))
      (fun h ↦ hi (he ▸ y.property.1 i h))

private theorem finite_bounded_tree (x : Space) (b : ℤ) :
    (tree x ∩ {y | b ≤ length y}).Finite := by
  apply Finite.of_finite_image (f := length)
  · apply (finite_Icc b (length x)).subset
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨hy.2, hy.1.1⟩
  · intro y hy z hz he
    exact prefix_eq_of_length hy.1 hz.1 he

private theorem finite_diff_of_shortest {S : Set Space} {x : Space}
    (hm : ∀ y ∈ S, length x ≤ length y) {U : Set Space} (hU : IsOpen U)
    (hx : x ∈ U) : (S \ U).Finite := by
  change GenerateOpen subbasis U at hU
  induction hU with
  | basic u hu =>
    rcases hu with ⟨z, rfl⟩ | ⟨n, rfl⟩
    · exact (finite_bounded_tree z (length x)).subset fun y hy ↦ ⟨of_not_not hy.2, hm y hy.1⟩
    · apply finite_empty.subset
      exact fun y hy ↦ hy.2 ((show n < length x from hx).trans_le (hm y hy.1))
  | univ => simp
  | inter u v _ _ ih ik =>
    exact ((ih hx.1).union (ik hx.2)).subset (by tauto_set)
  | sUnion t _ ih =>
    obtain ⟨u, hu, hxu⟩ := hx
    exact (ih u hu hxu).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Every set with lengths bounded below is compact. -/
theorem isCompact_of_bounded_length {S : Set Space} (b : ℤ) (hb : ∀ y ∈ S, b ≤ length y) :
    IsCompact S := by
  classical
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact isCompact_empty
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := Int.exists_least_of_bdd
    (P := fun n ↦ n ∈ length '' S) ⟨b, fun _ ⟨y, hy, he⟩ ↦ he ▸ hb y hy⟩ (hne.image _)
  refine isCompact_of_finite_subcover fun U hU hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hf := finite_diff_of_shortest (fun y hy ↦ hm _ (mem_image_of_mem _ hy)) (hU i) hi
  obtain ⟨t, ht⟩ := hf.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hc)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, h⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

instance : LocallyCompactSpace Space := by
  refine ⟨fun x N hN ↦ ?_⟩
  let n := length x - 1
  have hx : x ∈ tail n := by change length x - 1 < length x; omega
  refine ⟨N ∩ tail n, inter_mem hN ((isOpen_tail n).mem_nhds hx), inter_subset_left, ?_⟩
  exact isCompact_of_bounded_length n (fun _ hy ↦ le_of_lt hy.2)

private theorem zero_prefix_zero {m n : ℤ} (hm : m ≤ 0) (hn : n ≤ 0) (hle : m ≤ n) :
    Prefix (zero m hm) (zero n hn) := ⟨hle, fun _ _ ↦ Iff.rfl⟩

private theorem tails_cover : ⋃₀ range tail = univ := by
  rw [sUnion_range]
  apply eq_univ_of_forall
  intro x
  exact mem_iUnion.mpr ⟨length x - 1, by change length x - 1 < length x; omega⟩

/-- A subset is compact exactly when the lengths of its words are bounded below. -/
theorem isCompact_iff_bddBelow (S : Set Space) : IsCompact S ↔ BddBelow (length '' S) := by
  constructor
  · intro hs
    have hcov : S ⊆ ⋃ n, tail n := by rw [← sUnion_range, tails_cover]; exact subset_univ _
    obtain ⟨I, hI⟩ := hs.elim_finite_subcover tail isOpen_tail hcov
    obtain ⟨b, hb⟩ := I.finite_toSet.bddBelow
    refine ⟨b, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hI hx)
    exact (hb hi).trans (le_of_lt hxi)
  · rintro ⟨b, hb⟩
    exact isCompact_of_bounded_length b fun _ hx ↦ hb (mem_image_of_mem _ hx)

/-- An open cover by length tails admits no open point-star refinement. -/
theorem not_fullyT4Space : ¬ FullyT4Space Space := by
  intro _
  obtain ⟨V, hVo, hV, hs⟩ := FullyT4Space.pointStar_refinement (range tail)
    (forall_mem_range.mpr isOpen_tail) tails_cover
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hs (zero 0 le_rfl)
  let m := min n 0
  have hm : m ≤ 0 := min_le_right _ _
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hV ▸ mem_univ (zero m hm))
  have hz := mem_of_prefix (zero_prefix_zero hm le_rfl hm) (hVo v hv) hx
  exact (show n < m from hn v hv hz hx).not_ge (min_le_left _ _)

/-- The tail cover admits no point-finite open refinement. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace Space := by
  classical
  intro _
  obtain ⟨V, hVo, hV, hpf, href⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range tail) (countable_range _) (forall_mem_range.mpr isOpen_tail) tails_cover
  have he (v : V) : ∃ n, (v : Set Space) ⊆ tail n := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := href v v.property
    exact ⟨n, hn⟩
  choose f hf using he
  obtain ⟨b, hb⟩ := ((hpf (zero 0 le_rfl)).image f).bddBelow
  let m := min b 0
  have hm : m ≤ 0 := min_le_right _ _
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hV ▸ mem_univ (zero m hm))
  have hz := mem_of_prefix (zero_prefix_zero hm le_rfl hm) (hVo v hv) hx
  have hmem : (⟨v, hv⟩ : V) ∈ {v : V | zero 0 le_rfl ∈ (v : Set Space)} := hz
  have hlow : b ≤ f ⟨v, hv⟩ := hb (mem_image_of_mem _ hmem)
  exact (show f ⟨v, hv⟩ < m from hf ⟨v, hv⟩ hx).not_ge ((min_le_left _ _).trans hlow)

/-- Four successive zero words give two disjoint connected pairs. -/
theorem not_biconnected : ¬ BiconnectedSpace Space := by
  apply not_biconnected_of_specialization_pairs
    (specializes_iff_prefix.mpr (zero_prefix_zero (m := -1) (n := 0) (by decide)
      (by decide) (by decide)))
    (specializes_iff_prefix.mpr (zero_prefix_zero (m := -3) (n := -2) (by decide)
      (by decide) (by decide)))
  apply List.Nodup.of_map length
  decide

/-- The support strictly below a fixed coordinate. -/
def label (k : ℤ) (x : Space) := (ones x).filter (· < k)

private theorem label_eq_of_prefix {k : ℤ} {x y : Space} (hx : k ≤ length x) (h : Prefix x y) :
    label k x = label k y := by
  ext i
  by_cases hi : i < k
  · simpa [label, hi] using h.2 i (hi.le.trans hx)
  · simp [label, hi]

private def fibre (k : ℤ) (F : Finset ℤ) := {x : Space | k ≤ length x ∧ label k x = F}

private theorem finite_fibre (k : ℤ) (F : Finset ℤ) : (fibre k F).Finite := by
  obtain ⟨b, hb⟩ := F.finite_toSet.bddBelow
  let a := min b k
  let B := max 0 (-a)
  have hlow {x : Space} (hx : x ∈ fibre k F) {i : ℤ} (hi : i ∈ ones x) : a ≤ i := by
    by_cases h : i < k
    · have hm : i ∈ F := hx.2 ▸ (Finset.mem_filter.mpr ⟨hi, h⟩ : i ∈ label k x)
      exact (min_le_left _ _).trans (hb hm)
    · exact (min_le_right _ _).trans (le_of_not_gt h)
  have hlen {x : Space} (hx : x ∈ fibre k F) : length x ≤ B := by
    rcases x.property.2 with ⟨_, hl⟩ | ⟨i, hi, _, hl⟩
    · exact hl.trans (le_max_left _ _)
    · exact (hl.trans (neg_le_neg (hlow hx hi))).trans (le_max_right _ _)
  let D := Finset.Icc a B
  apply Finite.of_finite_image (f := fun x : Space ↦ x.val) _ Subtype.val_injective.injOn
  apply ((finite_Icc k B).prod D.powerset.finite_toSet).subset
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨⟨hx.1, hlen hx⟩, Finset.mem_powerset.mpr fun i hi ↦
    Finset.mem_Icc.mpr ⟨hlow hx hi, (x.property.1 i hi).trans (hlen hx)⟩⟩

/-- A path staying above a fixed length cannot alter the support below that cutoff. -/
theorem label_eq_endpoints {k : ℤ} {x y : Space} (f : Path x y)
    (hf : ∀ t, k ≤ length (f t)) : label k x = label k y := by
  let A (F : Finset ℤ) := {t : unitInterval | label k (f t) = F}
  have hC (F : Finset ℤ) : IsClosed (A F) := by
    have eq : A F = f ⁻¹' (⋃ z ∈ fibre k F, tree z) := by
      ext t
      constructor
      · intro ht
        exact mem_iUnion₂.mpr ⟨f t, ⟨hf t, ht⟩, Prefix.refl _⟩
      · intro ht
        obtain ⟨z, hz, hp⟩ := mem_iUnion₂.mp ht
        exact (label_eq_of_prefix (hf t) hp).trans hz.2
    rw [eq]
    exact ((finite_fibre k F).isClosed_biUnion fun z _ ↦ isClosed_tree z).preimage f.continuous
  have hd : Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
    intro i j hne
    exact disjoint_left.mpr fun t hi hj ↦ hne (hi.symm.trans hj)
  have hcov : ⋃ i, A i = univ := eq_univ_of_forall fun t ↦ mem_iUnion.mpr ⟨_, rfl⟩
  apply PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ hC hd hcov
  · exact ⟨0, congrArg (label k) f.source⟩
  · exact ⟨1, congrArg (label k) f.target⟩

/-- Near the zero word of length zero, paths confined to nonnegative lengths preserve the
negative-index support. Every neighbourhood meets words of arbitrarily large length. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace Space := by
  intro _
  let x := zero 0 le_rfl
  have hx : x ∈ tail (-1) := by change (-1 : ℤ) < 0; decide
  obtain ⟨V, ⟨hV, hp⟩, hsub⟩ := (path_connected_basis x).mem_iff.mp
    ((isOpen_tail (-1)).mem_nhds hx)
  obtain ⟨W, hWV, hWo, hxW⟩ := mem_nhds_iff.mp hV
  obtain ⟨n, hn⟩ := exists_tail_subset hWo ⟨x, hxW⟩
  let m := n.natAbs + 1
  have ht : tall m ∈ tail n := by
    change n < (n.natAbs + 1 : ℕ)
    have : n ≤ (n.natAbs : ℤ) := Int.le_natAbs
    omega
  obtain ⟨f, hf⟩ := hp.joinedIn _ (mem_of_mem_nhds hV) _ (hWV (hn ht))
  have he := label_eq_endpoints (k := 0) f (fun t ↦ by
    have : (-1 : ℤ) < length (f t) := hsub (hf t)
    omega)
  have hmem : -(m : ℤ) - 1 ∈ label 0 (tall m) := by simp [label, ones, tall]; omega
  rw [← he] at hmem
  exact Finset.notMem_empty _ hmem

/-- A lower-bounded length tail is an infinite compact set. -/
theorem not_anticompactSpace : ¬ AnticompactSpace Space := by
  intro h
  have hc := isCompact_of_bounded_length (S := tail 0) 0 fun _ hy ↦ le_of_lt hy
  obtain ⟨b, hb⟩ := ((h.finite_of_isCompact _ hc).image length).bddAbove
  obtain ⟨x, hx⟩ := tail_nonempty (max 0 b)
  change max 0 b < length x at hx
  have hpos : x ∈ tail 0 := (le_max_left _ _).trans_lt hx
  exact ((le_max_right _ _).trans_lt hx).not_ge (hb (mem_image_of_mem _ hpos))

/-- A contraction would make all sufficiently long words agree with its endpoint below one cut. -/
theorem not_contractibleSpace : ¬ ContractibleSpace Space := by
  intro _
  obtain ⟨p, ⟨H⟩⟩ := id_nullhomotopic Space
  let x := zero 0 le_rfl
  let g (t : unitInterval) := H (t, x)
  have hg : Continuous g := H.continuous.comp (continuous_id.prodMk continuous_const)
  obtain ⟨k, hk⟩ := (isCompact_iff_bddBelow _).mp (isCompact_range hg)
  have hU := (isOpen_tail (k - 1)).preimage H.continuous
  have hslice : (univ : Set unitInterval) ×ˢ {x} ⊆ H ⁻¹' tail (k - 1) := by
    rintro ⟨t, y⟩ ⟨_, rfl : y = x⟩
    have := hk (mem_image_of_mem length (mem_range_self (f := g) t))
    change k - 1 < length (g t)
    omega
  obtain ⟨U, V, _, hV, hUall, hxV, hprod⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton hU hslice
  obtain ⟨n, hn⟩ := exists_tail_subset hV ⟨x, hxV rfl⟩
  obtain ⟨b, hb⟩ := (ones p).finite_toSet.bddBelow
  let m := n.natAbs + k.natAbs + b.natAbs + 1
  have hn' : n ≤ (n.natAbs : ℤ) := Int.le_natAbs
  have hk' : -k ≤ (k.natAbs : ℤ) := by
    simpa only [Int.natAbs_neg] using (show -k ≤ ((-k).natAbs : ℤ) from Int.le_natAbs)
  have hb' : -b ≤ (b.natAbs : ℤ) := by
    simpa only [Int.natAbs_neg] using (show -b ≤ ((-b).natAbs : ℤ) from Int.le_natAbs)
  have hyV : tall m ∈ V := hn (show n < (m : ℤ) by dsimp [m]; omega)
  let f : Path (tall m) p :=
    ⟨⟨fun t ↦ H (t, tall m), H.continuous.comp (continuous_id.prodMk continuous_const)⟩,
      H.apply_zero _, H.apply_one _⟩
  have he := label_eq_endpoints (k := k) f fun t ↦ by
    have ht : k - 1 < length (f t) := hprod ⟨hUall (mem_univ t), hyV⟩
    omega
  have hi : -(m : ℤ) - 1 < k := by dsimp [m]; omega
  have hmem : -(m : ℤ) - 1 ∈ label k (tall m) := by simp [label, ones, tall, hi]
  rw [he] at hmem
  have hl := hb (show -(m : ℤ) - 1 ∈ (↑(ones p) : Set ℤ) from (Finset.mem_filter.mp hmem).1)
  dsimp [m] at hl
  omega

end TopologyByExample.Gao

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.HilbertSpaceCountableComplement
section _Consolidated_007

/-!
# The Hilbert space `ℓ²` with the countable complement topology

`TopologyByExample.HilbertCountableComplement` is the Hilbert space `ℓ²` of square summable real
sequences, whose open sets are the empty set and the norm open sets with countable complement.

Since the topology is coarser than the norm topology, norm continuous paths are continuous. For a
countable set `C` and points `p ≠ q` outside `C`, a one parameter family of parabolic arcs from `p`
to `q` has pairwise disjoint members off the endpoints, so one of them misses `C`; this makes the
space arc connected and locally arc connected. The compact sets have nowhere dense norm closure
(an infinite uniformly discrete set in a compact set would give an open cover with no finite
subcover), so the space is neither `σ`-compact (Baire) nor weakly locally compact. A designated
point with cocountable neighbourhoods gives a winning strategy in the Rothberger game.

## Main results

* `HilbertCountableComplement.arcConnectedSpace`, `.locallyArcConnectedSpace`
* `HilbertCountableComplement.not_embeddedArcConnected`
* `HilbertCountableComplement.preirreducibleSpace`, `.t1Space`, `.wins_history`
* `HilbertCountableComplement.not_sigmaCompactSpace`, `.not_weaklyLocallyCompactSpace`

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model) working
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- The Hilbert space `ℓ²` of square summable real sequences. -/
abbrev Ell2 : Type := lp (fun _ : ℕ => ℝ) 2

/-- The topology on `ℓ²` whose nonempty open sets are the norm open sets with countable
complement. -/
@[instance_reducible]
def countableComplementNorm : TopologicalSpace Ell2 where
  IsOpen s := _root_.IsOpen s ∧ (s.Nonempty → sᶜ.Countable)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter s t hs ht :=
    ⟨hs.1.inter ht.1, by
      rintro ⟨x, hxs, hxt⟩
      rw [compl_inter]
      exact (hs.2 ⟨x, hxs⟩).union (ht.2 ⟨x, hxt⟩)⟩
  isOpen_sUnion S h :=
    ⟨isOpen_sUnion fun s hs ↦ (h s hs).1, by
      rintro ⟨x, t, hts, hxt⟩
      rw [compl_sUnion]
      exact ((h t hts).2 ⟨x, hxt⟩).mono (sInter_subset_of_mem (mem_image_of_mem _ hts))⟩

/-- The Hilbert space `ℓ²` whose open sets are the empty set and the norm open sets with countable
complement. -/
abbrev HilbertCountableComplement : Type :=
  WithTopology Ell2 countableComplementNorm

namespace HilbertCountableComplement

/-- The identity map from `ℓ²` to the space. -/
abbrev toX : Ell2 → HilbertCountableComplement := WithTopology.toTopology _

/-- The identity map from the space to `ℓ²`. -/
abbrev ofX : HilbertCountableComplement → Ell2 := WithTopology.ofTopology

theorem toX_injective : Function.Injective toX := WithTopology.toTopology_injective _

theorem ofX_injective : Function.Injective ofX := WithTopology.ofTopology_injective _

/-- The open sets of the space. -/
theorem isOpen_iff {s : Set HilbertCountableComplement} :
    IsOpen s ↔ IsOpen (toX ⁻¹' s) ∧ ((toX ⁻¹' s).Nonempty → (toX ⁻¹' s)ᶜ.Countable) :=
  Iff.rfl

/-- The identity from the norm topology is continuous. -/
theorem continuous_toX : Continuous toX :=
  continuous_def.2 fun _ hs ↦ (isOpen_iff.1 hs).1

/-- Complements of preimages are countable if the complement is. -/
theorem countable_compl {u : Set HilbertCountableComplement} (h : (toX ⁻¹' u)ᶜ.Countable) :
    uᶜ.Countable :=
  h.preimage ofX_injective

/-- `ℓ²` is uncountable. -/
instance : Uncountable Ell2 :=
  Function.Injective.uncountable (f := fun a : ℝ ↦ lp.single 2 0 a) fun a b h ↦ by
    simpa using congrArg (fun f : Ell2 ↦ f 0) h

/-- The space is nonempty and uncountable. -/
instance : Uncountable HilbertCountableComplement :=
  toX_injective.uncountable

/-- The space is T₁. -/
instance t1Space : T1Space HilbertCountableComplement where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hc : (toX ⁻¹' ({x} : Set HilbertCountableComplement))ᶜᶜ.Countable := by
      rw [compl_compl]
      exact ((Set.subsingleton_singleton.preimage toX_injective).finite).countable
    refine ⟨?_, fun _ ↦ hc⟩
    rw [← isClosed_compl_iff, preimage_compl, compl_compl]
    exact (Set.subsingleton_singleton.preimage toX_injective).isClosed

/-- Any two nonempty open sets meet: the space is hyperconnected. -/
instance preirreducibleSpace : PreirreducibleSpace HilbertCountableComplement := by
  refine ⟨fun u v hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦ ?_⟩
  by_contra hne
  have h1 := (isOpen_iff.1 hu).2 ⟨ofX x, hxu⟩
  have h2 := (isOpen_iff.1 hv).2 ⟨ofX y, hyv⟩
  apply not_countable_univ (α := Ell2)
  refine (h1.union h2).mono fun z _ ↦ ?_
  by_contra hz
  simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
  exact hne ⟨toX z, mem_univ _, hz.1, hz.2⟩

/-- The space is nontrivial. -/
instance : Nontrivial HilbertCountableComplement :=
  ⟨⟨toX 0, toX (lp.single 2 0 1), fun h ↦ by
    simpa using congrArg (fun f : Ell2 ↦ f 0) (toX_injective h)⟩⟩

/-- The second player wins the Rothberger game with full history. -/
theorem wins_history : CoverGames.Wins .point .one .history HilbertCountableComplement :=
  CoverGames.strategic_of_cocountable (toX 0) fun _ hu hx ↦
    countable_compl ((isOpen_iff.1 hu).2 ⟨0, hx⟩)

/-- The second player wins the Rothberger selection game. -/
theorem wins_sequence : CoverGames.Wins .point .one .sequence HilbertCountableComplement :=
  wins_history.selection

section Arcs

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Coordinates with respect to two orthogonal nonzero vectors are unique. -/
theorem coord_unique {d u : E} (hd : d ≠ 0) (hu : u ≠ 0) (hdu : inner ℝ d u = 0) {t t' s s' : ℝ}
    (h : t • d + s • u = t' • d + s' • u) : t = t' ∧ s = s' := by
  have h1 := congrArg (fun z ↦ inner ℝ z d) h
  have h2 := congrArg (fun z ↦ inner ℝ z u) h
  have hud : inner ℝ u d = 0 := by rw [real_inner_comm]; exact hdu
  simp only [inner_add_left, inner_smul_left, hdu, hud, real_inner_self_eq_norm_sq] at h1 h2
  have hd2 : ‖d‖ ^ 2 ≠ 0 := by positivity
  have hu2 : ‖u‖ ^ 2 ≠ 0 := by positivity
  constructor
  · simpa [hd2] using h1
  · simpa [hu2] using h2

/-- A nonzero vector orthogonal to a given vector, in the presence of two orthonormal vectors. -/
theorem exists_orthogonal {e : ℕ → E} (he : Orthonormal ℝ e) (d : E) :
    ∃ u : E, u ≠ 0 ∧ inner ℝ d u = 0 := by
  by_cases h0 : inner ℝ d (e 0) = 0
  · exact ⟨e 0, he.ne_zero 0, h0⟩
  · refine ⟨inner ℝ d (e 1) • e 0 - inner ℝ d (e 0) • e 1, ?_, ?_⟩
    · intro hu
      have := congrArg (fun z ↦ inner ℝ (e 1) z) hu
      have h10 : inner ℝ (e 1) (e 0) = 0 := he.inner_eq_zero (by norm_num)
      have h11 : inner ℝ (e 1) (e 1) = 1 := by simp [he.norm_eq_one]
      have h' : inner ℝ d (e 0) = 0 ∨ e 1 = 0 := by
        simpa [inner_sub_right, inner_smul_right, h10, h11] using this
      exact h'.elim h0 (he.ne_zero 1)
    · rw [inner_sub_right, inner_smul_right, inner_smul_right, mul_comm, sub_self]

/-- The arc `γ a`, joining `p` to `p + d`, bulging in direction `u` with height proportional to
`a`. -/
def arc (p d u : E) (a : ℝ) (t : unitInterval) : E :=
  p + (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u

theorem continuous_arc (p d u : E) (a : ℝ) : Continuous (arc p d u a) := by
  unfold arc
  fun_prop

/-- Two arcs through the same point other than the endpoints have the same parameter. -/
theorem arc_eq_arc {p d u : E} (hd : d ≠ 0) (hu : u ≠ 0) (hdu : inner ℝ d u = 0) {a a' : ℝ}
    {t t' : unitInterval} (h : arc p d u a t = arc p d u a' t')
    (hne : (t : ℝ) * (1 - t) ≠ 0) : a = a' := by
  unfold arc at h
  have h' : (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u
      = (t' : ℝ) • d + (a' * ((t' : ℝ) * (1 - t'))) • u := by
    simp only [add_assoc] at h
    exact add_left_cancel h
  obtain ⟨ht, hs⟩ := coord_unique hd hu hdu h'
  have ht' : t = t' := Subtype.ext ht
  subst ht'
  exact mul_right_cancel₀ hne hs

end Arcs

/-- Between two points outside a countable set there is an injective norm continuous path
avoiding the set. -/
theorem exists_injective_path_avoiding {C : Set Ell2} (hC : C.Countable) {p q : Ell2}
    (hpq : p ≠ q) (hp : p ∉ C) (hq : q ∉ C) :
    ∃ γ : unitInterval → Ell2, Continuous γ ∧ Function.Injective γ ∧ γ 0 = p ∧ γ 1 = q ∧
      ∀ t, γ t ∉ C := by
  classical
  have he : Orthonormal ℝ (fun n : ℕ ↦ (lp.single 2 n (1 : ℝ) : Ell2)) := by
    rw [orthonormal_iff_ite]
    intro i j
    simp [lp.inner_single_left, lp.single_apply, Pi.single_apply]
  set d : Ell2 := q - p with hd_def
  have hd : d ≠ 0 := sub_ne_zero.2 (Ne.symm hpq)
  obtain ⟨u, hu, hdu⟩ := exists_orthogonal he d
  have hne : ∀ (a : ℝ) (t : unitInterval), arc p d u a t ∈ C → (t : ℝ) * (1 - t) ≠ 0 := by
    intro a t hc h0
    have : (t : ℝ) = 0 ∨ (t : ℝ) = 1 := by
      rcases mul_eq_zero.1 h0 with h | h
      · exact Or.inl h
      · exact Or.inr (by linarith)
    unfold arc at hc
    rcases this with h | h
    · exact hp (by simpa [h] using hc)
    · exact hq (by simpa [h, hd_def] using hc)
  -- the parameters `a` for which the arc `a` meets `C`
  let bad : Set ℝ := ⋃ c ∈ C, {a | ∃ t : unitInterval, arc p d u a t = c}
  have hbad : bad.Countable := by
    refine hC.biUnion fun c hc ↦ ?_
    refine (Set.Subsingleton.finite ?_).countable
    rintro a ⟨t, ht⟩ a' ⟨t', ht'⟩
    have hc1 : arc p d u a t ∈ C := ht ▸ hc
    exact arc_eq_arc hd hu hdu (ht.trans ht'.symm) (hne a t hc1)
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a ∉ bad := by
    by_contra h
    exact not_countable_univ (α := ℝ) (hbad.mono fun a _ ↦ not_not.1 fun ha ↦ h ⟨a, ha⟩)
  refine ⟨arc p d u a, continuous_arc p d u a, ?_, ?_, ?_, ?_⟩
  · intro t t' h
    unfold arc at h
    have h' : (t : ℝ) • d + (a * ((t : ℝ) * (1 - t))) • u
        = (t' : ℝ) • d + (a * ((t' : ℝ) * (1 - t'))) • u := by
      simp only [add_assoc] at h
      exact add_left_cancel h
    exact Subtype.ext (coord_unique hd hu hdu h').1
  · simp [arc]
  · simp [arc, hd_def]
  · intro t ht
    exact ha (mem_iUnion₂.2 ⟨_, ht, t, rfl⟩)

/-- Every open subset of `HilbertCountableComplement` is injectively path connected. -/
theorem arcConnectedSpace_of_isOpen {U : Set HilbertCountableComplement} (hU : IsOpen U) :
    InjectivelyPathConnectedSpace U := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hC : (toX ⁻¹' U)ᶜ.Countable := (isOpen_iff.1 hU).2 ⟨ofX x.val, x.property⟩
  have hpq : ofX x.val ≠ ofX y.val := fun h ↦ hxy (Subtype.ext (ofX_injective h))
  obtain ⟨γ, hγc, hγi, hγ0, hγ1, hγU⟩ :=
    exists_injective_path_avoiding hC hpq (not_not.2 x.property) (not_not.2 y.property)
  refine ⟨⟨⟨fun t ↦ ⟨toX (γ t), not_not.1 (hγU t)⟩,
      (continuous_toX.comp hγc).subtype_mk _⟩,
      Subtype.ext (by simpa using congrArg toX hγ0),
      Subtype.ext (by simpa using congrArg toX hγ1)⟩,
    fun t t' h ↦ hγi (toX_injective (congrArg Subtype.val h))⟩

/-- The space is injectively path connected. -/
instance arcConnectedSpace : InjectivelyPathConnectedSpace HilbertCountableComplement := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγc, hγi, hγ0, hγ1, _⟩ :=
    exists_injective_path_avoiding countable_empty (ofX_injective.ne hxy)
      (notMem_empty _) (notMem_empty _)
  exact ⟨⟨⟨fun t ↦ toX (γ t), continuous_toX.comp hγc⟩,
      by simpa using congrArg toX hγ0, by simpa using congrArg toX hγ1⟩,
    toX_injective.comp hγi⟩

/-- The space is locally injectively path connected: every open set is injectively path
connected. -/
instance locallyArcConnectedSpace :
    LocallyInjectivelyPathConnectedSpace HilbertCountableComplement :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, Subset.rfl, arcConnectedSpace_of_isOpen hU⟩⟩

/-- The space is not connected by embedded arcs: any two nonempty open sets have countable
complements, so their traces on an uncountable set meet. -/
theorem not_embeddedArcConnected : ¬ ArcConnectedSpace HilbertCountableComplement := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne HilbertCountableComplement
  obtain ⟨p, hp⟩ := h.exists_arc x y hxy
  obtain ⟨u, v, hu, hv, h0u, h1v, huv⟩ := t2_separation (show (0 : unitInterval) ≠ 1 by simp)
  obtain ⟨U, hU, rfl⟩ := hp.isInducing.isOpen_iff.1 hu
  obtain ⟨V, hV, rfl⟩ := hp.isInducing.isOpen_iff.1 hv
  have hUc : Uᶜ.Countable := countable_compl ((isOpen_iff.1 hU).2 ⟨ofX (p 0), h0u⟩)
  have hVc : Vᶜ.Countable := countable_compl ((isOpen_iff.1 hV).2 ⟨ofX (p 1), h1v⟩)
  have hrange : (range p).Countable := by
    refine (hUc.union hVc).mono ?_
    rintro _ ⟨t, rfl⟩
    by_contra hz
    simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
    exact Set.disjoint_left.1 huv hz.1 hz.2
  have huniv : (univ : Set unitInterval).Countable :=
    (hrange.preimage hp.injective).mono (fun t _ ↦ show p t ∈ range p from ⟨t, rfl⟩)
  have : Uncountable unitInterval :=
    Cardinal.aleph0_lt_mk_iff.1 (by
      change Cardinal.aleph0 < Cardinal.mk (Icc (0 : ℝ) 1)
      rw [Cardinal.mk_Icc_real zero_lt_one]
      exact Cardinal.aleph0_lt_continuum)
  exact not_countable_univ (α := unitInterval) huniv

/-- A uniformly separated subset of `ℓ²` is closed in the norm topology. -/
private theorem isClosed_of_uniformly_separated {S : Set Ell2} {ε : ℝ} (hε : 0 < ε)
    (hsep : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ε ≤ dist x y) : IsClosed S := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  intro z hz
  by_cases hball : ∃ y ∈ S, dist z y < ε / 2
  · obtain ⟨y, hyS, hzy⟩ := hball
    have hpos : 0 < dist z y := dist_pos.2 fun h ↦ hz (h ▸ hyS)
    refine ⟨min (ε / 2) (dist z y), lt_min (half_pos hε) hpos, fun w hw hwS ↦ ?_⟩
    rw [Metric.mem_ball, lt_min_iff] at hw
    by_cases hwy : w = y
    · rw [hwy, dist_comm] at hw
      exact lt_irrefl _ hw.2
    · have h1 := hsep w hwS y hyS hwy
      have h2 : dist w y ≤ dist z w + dist z y := dist_triangle_left w y z
      rw [dist_comm z w] at h2
      linarith
  · push Not at hball
    refine ⟨ε / 2, half_pos hε, fun w hw hwS ↦ ?_⟩
    have h1 := hball w hwS
    have h2 : dist w z < ε / 2 := Metric.mem_ball.1 hw
    rw [dist_comm] at h2
    linarith

/-- Every compact subset of `HilbertCountableComplement` is totally bounded in `ℓ²`. -/
theorem totallyBounded_of_isCompact {K : Set HilbertCountableComplement} (hK : IsCompact K) :
    TotallyBounded (toX ⁻¹' K) := by
  classical
  by_contra hntb
  rw [Metric.totallyBounded_iff] at hntb
  push Not at hntb
  obtain ⟨ε, hε, hstep⟩ := hntb
  -- Build a sequence in `toX ⁻¹' K` with pairwise distances `≥ ε`.
  have hnext : ∀ (n : ℕ) (f : Fin n → Ell2),
      ∃ x ∈ toX ⁻¹' K, ∀ i : Fin n, ε ≤ dist x (f i) := by
    intro n f
    have h := hstep (range f) (finite_range f)
    rw [not_subset] at h
    obtain ⟨x, hxK, hxcov⟩ := h
    refine ⟨x, hxK, fun i ↦ ?_⟩
    by_contra hlt
    exact hxcov (mem_iUnion₂.2 ⟨f i, mem_range_self i, Metric.mem_ball.2 (not_le.1 hlt)⟩)
  let seq : ℕ → Ell2 := WellFounded.fix Nat.lt_wfRel.wf fun n ih ↦
    (hnext n (fun i : Fin n ↦ ih i.val i.isLt)).choose
  have hseq_spec : ∀ n : ℕ, seq n ∈ toX ⁻¹' K ∧ ∀ i < n, ε ≤ dist (seq n) (seq i) := by
    intro n
    have hdef : seq n = (hnext n (fun i : Fin n ↦ seq i.val)).choose :=
      WellFounded.fix_eq Nat.lt_wfRel.wf _ n
    have hspec := (hnext n (fun i : Fin n ↦ seq i.val)).choose_spec
    rw [← hdef] at hspec
    exact ⟨hspec.1, fun i hi ↦ hspec.2 ⟨i, hi⟩⟩
  have hsep : ∀ x ∈ range seq, ∀ y ∈ range seq, x ≠ y → ε ≤ dist x y := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · rw [dist_comm]; exact (hseq_spec n).2 m hlt
    · exact (hne rfl).elim
    · exact (hseq_spec m).2 n hgt
  set R : Set Ell2 := range seq
  have hR_closed : IsClosed R := isClosed_of_uniformly_separated hε hsep
  have hR_count : R.Countable := countable_range seq
  -- Open cover: `U 0 = ofX ⁻¹' Rᶜ`, `U (n + 1) = ofX ⁻¹' (R \ {seq n})ᶜ`.
  let U : ℕ → Set HilbertCountableComplement
    | 0 => ofX ⁻¹' Rᶜ
    | n + 1 => ofX ⁻¹' (R \ {seq n})ᶜ
  have hU_open : ∀ n, IsOpen (U n) := by
    intro n
    cases n with
    | zero =>
      rw [isOpen_iff]
      refine ⟨hR_closed.isOpen_compl, fun _ ↦ ?_⟩
      change Rᶜᶜ.Countable
      rw [compl_compl]
      exact hR_count
    | succ n =>
      rw [isOpen_iff]
      have hsub : IsClosed (R \ {seq n}) :=
        isClosed_of_uniformly_separated hε fun x hx y hy ↦ hsep x hx.1 y hy.1
      refine ⟨hsub.isOpen_compl, fun _ ↦ ?_⟩
      change (R \ {seq n})ᶜᶜ.Countable
      rw [compl_compl]
      exact hR_count.mono sdiff_subset
  have hU_cov : K ⊆ ⋃ n, U n := by
    intro z _
    by_cases hz : ofX z ∈ R
    · obtain ⟨n, hn⟩ := hz
      exact mem_iUnion.2 ⟨n + 1, by simp [U, hn]⟩
    · exact mem_iUnion.2 ⟨0, hz⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU_open hU_cov
  -- Pick `m` larger than all indices in `t`.
  let m : ℕ := t.sup id + 1
  have hmK : toX (seq m) ∈ K := (hseq_spec m).1
  obtain ⟨j, hjt, hmj⟩ := mem_iUnion₂.1 (ht hmK)
  cases j with
  | zero =>
    exact hmj (mem_range_self m)
  | succ k =>
    have hkm : k < m := Nat.lt_of_le_of_lt (Nat.le_succ k)
      (Nat.lt_succ_of_le (Finset.le_sup (f := id) hjt))
    have hneq : seq m ≠ seq k := fun h ↦ by
      have := (hseq_spec m).2 k hkm
      rw [h, dist_self] at this
      linarith
    exact hmj ⟨mem_range_self m, hneq⟩

/-- Every compact subset of `HilbertCountableComplement` has nowhere dense norm closure in `ℓ²`. -/
theorem interior_closure_eq_empty_of_isCompact {K : Set HilbertCountableComplement}
    (hK : IsCompact K) : interior (closure (toX ⁻¹' K)) = ∅ := by
  by_contra hne
  obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.1 hne
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 isOpen_interior z hz
  have hball_cl : Metric.ball z r ⊆ closure (toX ⁻¹' K) := hball.trans interior_subset
  let e : ℕ → Ell2 := fun n ↦ lp.single 2 n (1 : ℝ)
  have he_norm : ∀ n, ‖e n‖ = 1 := fun n ↦ by simp [e, lp.norm_single]
  have he_dist : ∀ m n, m ≠ n → 1 ≤ dist (e m) (e n) := by
    intro m n hmn
    rw [dist_eq_norm]
    have h1 : ‖(e m - e n) m‖ ≤ ‖e m - e n‖ := lp.norm_apply_le_norm (by norm_num) (e m - e n) m
    have hval : (e m - e n) m = 1 := by
      simp [e, lp.single_apply, hmn]
    simpa [hval] using h1
  -- For each `n`, pick `s n ∈ toX ⁻¹' K` within `r / 8` of `z + (r / 2) • e n`.
  have hex : ∀ n : ℕ, ∃ s ∈ toX ⁻¹' K, dist s (z + (r / 2) • e n) < r / 8 := by
    intro n
    have hy : z + (r / 2) • e n ∈ closure (toX ⁻¹' K) := by
      apply hball_cl
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul,
        Real.norm_of_nonneg (by positivity), he_norm n, mul_one]
      linarith
    rw [Metric.mem_closure_iff] at hy
    obtain ⟨s, hsK, hs⟩ := hy (r / 8) (by positivity)
    exact ⟨s, hsK, by rwa [dist_comm]⟩
  choose s hsK hsdist using hex
  have hs_sep : ∀ m n, m ≠ n → r / 4 ≤ dist (s m) (s n) := by
    intro m n hmn
    have h1 : r / 2 ≤ dist (z + (r / 2) • e m) (z + (r / 2) • e n) := by
      rw [dist_add_left, dist_eq_norm, ← smul_sub, norm_smul,
        Real.norm_of_nonneg (by positivity), ← dist_eq_norm]
      have := he_dist m n hmn
      nlinarith
    have h2 : dist (z + (r / 2) • e m) (z + (r / 2) • e n) ≤
        dist (z + (r / 2) • e m) (s m) + dist (s m) (s n) + dist (s n) (z + (r / 2) • e n) :=
      dist_triangle4 _ _ _ _
    have h3 : dist (z + (r / 2) • e m) (s m) < r / 8 := by rw [dist_comm]; exact hsdist m
    have h4 : dist (s n) (z + (r / 2) • e n) < r / 8 := hsdist n
    linarith
  have htb := totallyBounded_of_isCompact hK
  rw [Metric.totallyBounded_iff] at htb
  obtain ⟨t, htfin, htcov⟩ := htb (r / 8) (by positivity)
  have hmap : ∀ n : ℕ, ∃ y ∈ t, dist (s n) y < r / 8 := fun n ↦ by
    obtain ⟨y, hyt, hy⟩ := mem_iUnion₂.1 (htcov (hsK n))
    exact ⟨y, hyt, Metric.mem_ball.1 hy⟩
  choose g hg_mem hg_dist using hmap
  have hne_inj : ¬ Function.Injective g := fun hinj ↦
    infinite_univ (α := ℕ) ((htfin.preimage hinj.injOn).subset (fun n _ ↦ hg_mem n))
  rw [Function.Injective] at hne_inj
  push Not at hne_inj
  obtain ⟨m, n, hgeq, hmn⟩ := hne_inj
  have h1 := hs_sep m n hmn
  have h2 : dist (s m) (s n) ≤ dist (s m) (g m) + dist (g n) (s n) := by
    rw [hgeq]; exact dist_triangle _ _ _
  have h3 := hg_dist m
  have h4 : dist (g n) (s n) < r / 8 := by rw [dist_comm]; exact hg_dist n
  linarith

/-- The space is not `σ`-compact, by the Baire category theorem in `ℓ²`. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace HilbertCountableComplement := by
  intro h
  have hdense :
      Dense (⋂ n : ℕ, (closure (toX ⁻¹' compactCovering HilbertCountableComplement n))ᶜ) :=
    dense_iInter_of_isOpen
      (fun n ↦ isClosed_closure.isOpen_compl)
      (fun n ↦ by
        rw [dense_iff_closure_eq, closure_compl,
          interior_closure_eq_empty_of_isCompact (isCompact_compactCovering _ n), compl_empty])
  obtain ⟨z, hz⟩ := hdense.nonempty
  have hmem : toX z ∈ ⋃ n, compactCovering HilbertCountableComplement n := by
    rw [iUnion_compactCovering]; exact mem_univ _
  obtain ⟨n, hn⟩ := mem_iUnion.1 hmem
  exact (mem_iInter.1 hz n) (subset_closure hn)

/-- A set in `ℓ²` with countable complement is dense in `ℓ²`. -/
private theorem dense_of_countable_compl {S : Set Ell2} (hS : Sᶜ.Countable) : Dense S := by
  rw [Metric.dense_iff]
  intro z r hr
  let f : Ioo (0 : ℝ) r → Ell2 := fun t ↦ z + t.val • lp.single 2 0 (1 : ℝ)
  have hf_inj : Function.Injective f := by
    intro a b hab
    dsimp only [f] at hab
    have hab' := add_left_cancel hab
    have h0 := congrArg (fun x : Ell2 ↦ x 0) hab'
    exact Subtype.ext (by simpa [lp.single_apply] using h0)
  have : Uncountable (Ioo (0 : ℝ) r) :=
    Cardinal.aleph0_lt_mk_iff.1 (by
      rw [Cardinal.mk_Ioo_real hr]
      exact Cardinal.aleph0_lt_continuum)
  by_contra hdisj
  have hsub : range f ⊆ Sᶜ := by
    rintro _ ⟨t, rfl⟩ hmem
    apply hdisj
    refine ⟨f t, ?_, hmem⟩
    have hdist : dist (f t) z = t.val := by
      simp [f, dist_eq_norm, norm_smul, Real.norm_of_nonneg (le_of_lt t.property.1),
        lp.norm_single]
    rw [Metric.mem_ball, hdist]
    exact t.property.2
  have hcount : (univ : Set (Ioo (0 : ℝ) r)).Countable :=
    ((hS.mono hsub).preimage hf_inj).mono (fun t _ ↦ show f t ∈ range f from ⟨t, rfl⟩)
  exact not_countable_univ (α := Ioo (0 : ℝ) r) hcount

/-- The space is not weakly locally compact: any compact neighbourhood contains a nonempty open
set, whose norm closure is all of `ℓ²`. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace HilbertCountableComplement := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds (toX 0)
  obtain ⟨U, hUK, hUopen, h0U⟩ := mem_nhds_iff.1 hKnhds
  have hUc : (toX ⁻¹' U)ᶜ.Countable := (isOpen_iff.1 hUopen).2 ⟨0, h0U⟩
  have hdense : Dense (toX ⁻¹' K) :=
    (dense_of_countable_compl hUc).mono (preimage_mono hUK)
  have hempty := interior_closure_eq_empty_of_isCompact hKcomp
  rw [hdense.closure_eq, interior_univ] at hempty
  exact Set.univ_nonempty.ne_empty hempty

end HilbertCountableComplement

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.MisraPart02
section _Consolidated_008

/-!
# Misra's spaces and related constructions (part 2)

Consolidated module combining the following components:
- `MisraSparseLimit`: A nonconstant function on the iterated sparse attachment limit
- `MisraInvariantNeighbourhoods`: Invariant clopen neighbourhoods of non-apex points
- `MisraLimitEnumeration`: The increasing enumeration of nonzero countable limit ordinals
- `MisraSparseMaps`: Continuous maps on the sparse Misra limit
- `MisraSparseUnbounded`: An unbounded real function on the sparse Misra limit
- `MisraSubspace`: Misra's deleted-sheet subspace
- `MisraCardinality`: Cardinalities of Misra's spaces
- `MisraCountableParacompactness`: Countable paracompactness obstructions for Misra's spaces
- `MisraLimitCardinality`: Cardinality of the all-pairs Misra limit
- `MisraLimitProperties`: Initial property analysis of the all-pairs Misra limit
- `MisraLimitClosedStages`: Closed stages in the all-pairs Misra limit

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## A nonconstant function on the iterated sparse attachment limit -/

section
open Set Topology

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- A strand, an edge type, and its ordinal index. -/
abbrev Edge := Option (Bool × OmegaOne) × Bool × OmegaOne

/-- Restore the printed orientation of enumeration edges; successor edges keep their order. -/
noncomputable def printedTargets (e : OmegaOne → OmegaOne) (i : Edge) (s : Bool) : MisraE0 :=
  targets e i (if i.2.1 then s else !s)

/-- The first successor endpoint is the indexed strand point. -/
@[simp] theorem printedTargets_successor_false (e : OmegaOne → OmegaOne)
    (d : Option (Bool × OmegaOne)) (β : OmegaOne) :
    printedTargets e (d, true, β) false = strand d β := rfl

/-- The second successor endpoint is the next strand point. -/
@[simp] theorem printedTargets_successor_true (e : OmegaOne → OmegaOne)
    (d : Option (Bool × OmegaOne)) (β : OmegaOne) :
    printedTargets e (d, true, β) true = strand d (Order.succ β) := rfl

/-- The first enumeration endpoint is indexed by the enumeration value. -/
@[simp] theorem printedTargets_enumeration_false (e : OmegaOne → OmegaOne)
    (d : Option (Bool × OmegaOne)) (β : OmegaOne) :
    printedTargets e (d, false, β) false = strand d (e β) := rfl

/-- The second enumeration endpoint is indexed by the enumeration argument. -/
@[simp] theorem printedTargets_enumeration_true (e : OmegaOne → OmegaOne)
    (d : Option (Bool × OmegaOne)) (β : OmegaOne) :
    printedTargets e (d, false, β) true = strand d β := rfl

/-- A finite attachment layer together with the copies whose strands are used next. -/
structure Layer where
  /-- The old space at this step. -/
  Carrier : Type
  /-- Its topology. -/
  topology : TopologicalSpace Carrier
  /-- Indices of the copies added at this step, or the initial copy. -/
  Copies : Type
  /-- The canonical maps of those copies into the layer. -/
  copyMap : Copies → MisraE0 → Carrier

instance (L : Layer) : TopologicalSpace L.Carrier := L.topology

/-- The initial layer consists of one E₀. -/
def initial : Layer where
  Carrier := MisraE0
  topology := inferInstance
  Copies := Unit
  copyMap _ := id

/-- Attach only along strands in the designated copies of the preceding layer. -/
noncomputable def attachment (e : OmegaOne → OmegaOne) (L : Layer)
    (i : L.Copies × Edge) (s : Bool) : L.Carrier := L.copyMap i.1 (printedTargets e i.2 s)

/-- A successor layer remembers exactly its newly attached copies. -/
noncomputable def next (e : OmegaOne → OmegaOne) (L : Layer) : Layer where
  Carrier := Space (attachment e L)
  topology := inferInstance
  Copies := L.Copies × Edge
  copyMap := copy (attachment e L)

/-- The finite sparse attachment stages. -/
noncomputable def layer (e : OmegaOne → OmegaOne) : ℕ → Layer
  | 0 => initial
  | n + 1 => next e (layer e n)

/-- The canonical bonding map. -/
noncomputable def step (e : OmegaOne → OmegaOne) (n : ℕ) :
    (layer e n).Carrier → (layer e (n + 1)).Carrier := base (attachment e (layer e n))

/-- Continuous functions agreeing on every pair selected for the next attachment. -/
structure Section (e : OmegaOne → OmegaOne) (L : Layer) where
  /-- The function on this layer. -/
  value : L.Carrier → Bool
  /-- Continuity in the layer topology. -/
  continuous_value : Continuous value
  /-- Agreement at the prescribed attachment endpoints. -/
  agrees : ∀ i, value (attachment e L i false) = value (attachment e L i true)

/-- Extend a section constantly over every fresh copy. -/
noncomputable def Section.next {e : OmegaOne → OmegaOne} {L : Layer} (f : Section e L) :
    Section e (next e L) where
  value := extend f.value f.agrees
  continuous_value := continuous_extend f.continuous_value f.agrees
  agrees i := by
    change extend f.value f.agrees (copy (attachment e L) i.1 _) =
      extend f.value f.agrees (copy (attachment e L) i.1 _)
    rfl

/-- Iterate compatible continuous sections. -/
noncomputable def sections {e : OmegaOne → OmegaOne} (f : Section e initial) :
    (n : ℕ) → Section e (layer e n)
  | 0 => f
  | n + 1 => (sections f n).next

/-- Values are retained on the old part at each extension. -/
theorem sections_step {e : OmegaOne → OmegaOne} (f : Section e initial)
    (n : ℕ) (x : (layer e n).Carrier) :
    (sections f (n + 1)).value (step e n x) = (sections f n).value x := rfl

/-- Successive-stage identifications defining the sparse limit. -/
inductive Rel (e : OmegaOne → OmegaOne) :
    (Σ n, (layer e n).Carrier) → (Σ n, (layer e n).Carrier) → Prop
  | step (n : ℕ) (x : (layer e n).Carrier) : Rel e ⟨n, x⟩ ⟨n + 1, MisraSparse.step e n x⟩

/-- The final-topology quotient limit of the sparse stages. -/
def Limit (e : OmegaOne → OmegaOne) := Quot (Rel e)

instance (e : OmegaOne → OmegaOne) : TopologicalSpace (Limit e) :=
  inferInstanceAs (TopologicalSpace (Quot (Rel e)))

/-- A canonical finite-stage map into the sparse limit. -/
def toLimit (e : OmegaOne → OmegaOne) (n : ℕ) (x : (layer e n).Carrier) : Limit e :=
  Quot.mk _ ⟨n, x⟩

/-- Compatible sections descend to the sparse limit. -/
noncomputable def limitFunction {e : OmegaOne → OmegaOne} (f : Section e initial) :
    Limit e → Bool :=
  Quot.lift (fun p : Σ n, (layer e n).Carrier ↦ (sections f p.1).value p.2) (by
    intro a b h
    cases h
    rfl)

/-- The descended function is continuous in the quotient topology. -/
theorem continuous_limitFunction {e : OmegaOne → OmegaOne} (f : Section e initial) :
    Continuous (limitFunction f) := by
  apply continuous_quot_lift
  exact continuous_sigma (fun n ↦ (sections f n).continuous_value)

/-- The descended function retains its initial values. -/
theorem limitFunction_zero {e : OmegaOne → OmegaOne} (f : Section e initial) (x : MisraE0) :
    limitFunction f (toLimit e 0 x) = f.value x := rfl

/-- The sparse pattern admits an initial section separating a cell from an apex. -/
theorem exists_initial_section (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ∃ f : Section e initial,
      f.value (MisraE0.cell false ⊥ ⊥) = true ∧ f.value (MisraE0.apex false) = false := by
  classical
  obtain ⟨U, hU, hx, ha, hpair⟩ := exists_invariant_clopen e he
  have hp (i : Edge) : U.boolIndicator (targets e i false) =
      U.boolIndicator (targets e i true) := by
    simp only [Set.boolIndicator, ← hpair i]
  let f : Section e initial := {
    value := U.boolIndicator
    continuous_value := (continuous_boolIndicator_iff_isClopen U).2 hU
    agrees := by
      intro i
      change U.boolIndicator (printedTargets e i.2 false) =
        U.boolIndicator (printedTargets e i.2 true)
      cases h : i.2.2.1
      · simpa [printedTargets, h] using (hp i.2).symm
      · simpa [printedTargets, h] using hp i.2 }
  exact ⟨f, (U.mem_iff_boolIndicator _).1 hx, (U.notMem_iff_boolIndicator _).1 ha⟩

/-- The nonconstant Boolean function survives all sparse attachment stages and the limit. -/
theorem exists_nonconstant_map (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ∃ g : Limit e → Bool, Continuous g ∧
      g (toLimit e 0 (MisraE0.cell false ⊥ ⊥)) = true ∧
      g (toLimit e 0 (MisraE0.apex false)) = false := by
  obtain ⟨f, hx, ha⟩ := exists_initial_section e he
  exact ⟨limitFunction f, continuous_limitFunction f, hx, ha⟩

/-- The sparse limit is not preconnected for any injective enumeration parameter. -/
theorem not_preconnectedSpace (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ¬PreconnectedSpace (Limit e) := by
  intro h
  let := h
  obtain ⟨g, hg, hx, ha⟩ := exists_nonconstant_map e he
  have hconst := hg.isConst_of_preconnectedSpace
    (toLimit e 0 (MisraE0.cell false ⊥ ⊥)) (toLimit e 0 (MisraE0.apex false))
  rw [hx, ha] at hconst
  cases hconst

/-- In particular, the printed sparse attachment limit cannot be connected. -/
theorem not_connectedSpace (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ¬ConnectedSpace (Limit e) := by
  intro h
  exact not_preconnectedSpace e he h.toPreconnectedSpace

instance (e : OmegaOne → OmegaOne) (n : ℕ) : PSpace (layer e n).Carrier := by
  induction n with
  | zero => exact inferInstanceAs (PSpace MisraE0)
  | succ n ih =>
    let := ih
    exact inferInstanceAs (PSpace (Space (attachment e (layer e n))))

instance (e : OmegaOne → OmegaOne) (n : ℕ) : T2Space (layer e n).Carrier := by
  induction n with
  | zero => exact inferInstanceAs (T2Space MisraE0)
  | succ n ih =>
    let := ih
    exact inferInstanceAs (T2Space (Space (attachment e (layer e n))))

instance (e : OmegaOne → OmegaOne) : PSpace (Limit e) :=
  PSpace.of_isQuotientMap (isQuotientMap_quot_mk (r := Rel e))

end TopologyByExample.MisraSparse
end

/-! ## Invariant clopen neighbourhoods of non-apex points -/

section
open Set Topology
namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- Non-apex points have clopen neighbourhoods avoiding apices and invariant under all edges. -/
theorem exists_invariant_neighbourhood (e : OmegaOne → OmegaOne) (he : Function.Injective e)
    (x : MisraE0) (hx : ∀ s, x ≠ MisraE0.apex s) :
    ∃ U : Set MisraE0, IsClopen U ∧ x ∈ U ∧ (∀ s, MisraE0.apex s ∉ U) ∧
      ∀ i, printedTargets e i false ∈ U ↔ printedTargets e i true ∈ U := by
  classical
  let f : Bool → OmegaOne → OmegaOne := fun b ↦ if b then Order.succ else e
  have hf : ∀ b, Function.Injective (f b) := by
    intro b
    cases b
    · exact he
    · exact Order.succ_injective
  have hp {U : Set MisraE0}
      (h : ∀ i : Edge, targets e i false ∈ U ↔ targets e i true ∈ U) :
      ∀ i, printedTargets e i false ∈ U ↔ printedTargets e i true ∈ U := by
    intro i
    cases hi : i.2.1
    · simpa [printedTargets, hi] using (h i).symm
    · simpa [printedTargets, hi] using h i
  cases x with
  | apex s => exact False.elim (hx s rfl)
  | cell s α β =>
    obtain ⟨C, hC, hβ, hCf⟩ := exists_countable_invariant_of_injective f hf β
    let U : Set MisraE0 := MisraE0.cell s α '' C
    have hstrand (d : Option (Bool × OmegaOne)) (γ : OmegaOne) (b : Bool) :
        strand d γ ∈ U ↔ strand d (f b γ) ∈ U := by
      cases d with
      | none => simp [strand, U]
      | some p =>
        rcases p with ⟨t, δ⟩
        simp only [strand, U, mem_image, MisraE0.cell.injEq]
        constructor
        · rintro ⟨ε, hε, hs, hα, rfl⟩
          exact ⟨f b ε, (hCf b ε).2 hε, hs, hα, rfl⟩
        · rintro ⟨ε, hε, hs, hα, hεγ⟩
          exact ⟨γ, (hCf b γ).1 (hεγ ▸ hε), hs, hα, rfl⟩
    refine ⟨U, MisraE0.isClopen_cell_image s α hC, ⟨β, hβ, rfl⟩,
      fun t ↦ by simp [U], hp ?_⟩
    intro i
    simpa only [targets, Bool.false_eq_true, ite_false, ite_true, f, ite_apply] using
      hstrand i.1 i.2.2 i.2.1
  | row α =>
    obtain ⟨C, hC, hα, hCf⟩ := exists_countable_invariant_of_injective f hf α
    let : Countable C := hC.to_subtype
    let U : Set MisraE0 := ⋃ γ : C, MisraE0.rowNhd γ
    have hclosed : IsClosed U := by
      apply isOpen_compl_iff.1
      simpa only [U, compl_iUnion] using
        PSpace.isOpen_iInter (fun γ : C ↦ (MisraE0.rowNhd γ)ᶜ)
          (fun γ ↦ (MisraE0.isClosed_rowNhd γ).isOpen_compl)
    have hrow (γ : OmegaOne) : MisraE0.row γ ∈ U ↔ γ ∈ C := by
      simp [U, MisraE0.rowNhd]
    have hcell (s : Bool) (γ δ : OmegaOne) : MisraE0.cell s γ δ ∈ U ↔ γ ∈ C := by
      cases s <;> simp [U, MisraE0.rowNhd]
    refine ⟨U, ⟨hclosed, isOpen_iUnion (fun γ : C ↦ MisraE0.isOpen_rowNhd γ)⟩,
      (hrow α).2 hα, fun s ↦ by simp [U, MisraE0.rowNhd], hp ?_⟩
    rintro ⟨d, b, β⟩
    cases d with
    | none =>
      simpa [targets, strand, f, ite_apply] using
        (hrow β).trans ((hCf b β).symm.trans (hrow (f b β)).symm)
    | some p =>
      rcases p with ⟨s, γ⟩
      simp [targets, strand, hcell]

end TopologyByExample.MisraSparse
end

/-! ## The increasing enumeration of nonzero countable limit ordinals -/

section
open Set Order
open scoped Ordinal

namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- The ordinal formula for the increasing enumeration of nonzero limit ordinals. -/
noncomputable def limitOrdinal (α : Ordinal) : Ordinal := ω * (1 + α)

/-- The formula preserves countability. -/
theorem limitOrdinal_lt_omega_one {α : Ordinal} (hα : α < ω₁) : limitOrdinal α < ω₁ := by
  apply Ordinal.isPrincipal_mul_omega 1 Ordinal.omega0_lt_omega_one
  exact Ordinal.isPrincipal_add_omega 1
    (lt_trans Ordinal.one_lt_omega0 Ordinal.omega0_lt_omega_one) hα

/-- The formula is strictly increasing. -/
theorem strictMono_limitOrdinal : StrictMono limitOrdinal := by
  intro α β h
  exact mul_lt_mul_of_pos_left ((add_lt_add_iff_left 1).2 h) Ordinal.omega0_pos

/-- Each value is a nonzero limit ordinal. -/
theorem isSuccLimit_limitOrdinal (α : Ordinal) : IsSuccLimit (limitOrdinal α) := by
  apply Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0
  exact lt_of_lt_of_le (show (0 : Ordinal) < 1 from zero_lt_one) le_self_add

/-- Every nonzero limit ordinal occurs in the formula. -/
theorem exists_limitOrdinal_eq {γ : Ordinal} (hγ : IsSuccLimit γ) :
    ∃ α, limitOrdinal α = γ := by
  obtain ⟨δ, hδ⟩ := Ordinal.isSuccPrelimit_iff_omega0_dvd.1 hγ.isSuccPrelimit
  have hδpos : 0 < δ := by
    apply pos_iff_ne_zero.2
    intro h
    subst δ
    simp only [mul_zero] at hδ
    exact hγ.ne_bot hδ
  refine ⟨δ - 1, ?_⟩
  dsimp [limitOrdinal]
  rw [Ordinal.add_sub_cancel_of_le (one_le_iff_pos.2 hδpos)]
  exact hδ.symm

/-- The source enumeration, using the convention that limit ordinals are nonzero. -/
noncomputable def limitEnumeration (x : OmegaOne) : OmegaOne :=
  OmegaOne.mk ⟨limitOrdinal (OmegaOne.toOrd x),
    limitOrdinal_lt_omega_one (OmegaOne.toOrd_lt_omega_one x)⟩

/-- The small-type enumeration has the stated ordinal value. -/
theorem toOrd_limitEnumeration (x : OmegaOne) :
    OmegaOne.toOrd (limitEnumeration x) = limitOrdinal (OmegaOne.toOrd x) :=
  OmegaOne.toOrd_mk _

/-- The source enumeration is strictly increasing. -/
theorem strictMono_limitEnumeration : StrictMono limitEnumeration := by
  intro x y h
  apply OmegaOne.toOrd_lt_toOrd.1
  rw [toOrd_limitEnumeration, toOrd_limitEnumeration]
  exact strictMono_limitOrdinal (OmegaOne.toOrd_strictMono h)

/-- In particular the source enumeration is an admissible injective parameter. -/
theorem injective_limitEnumeration : Function.Injective limitEnumeration :=
  strictMono_limitEnumeration.injective

/-- The ordinal index does not exceed its enumerated limit ordinal. -/
theorem le_limitOrdinal (α : Ordinal) : α ≤ limitOrdinal α :=
  le_add_self.trans (Ordinal.le_mul_right (1 + α) Ordinal.omega0_pos)

/-- The range consists exactly of the nonzero countable limit ordinals. -/
theorem range_limitEnumeration :
    range limitEnumeration = {x | IsSuccLimit (OmegaOne.toOrd x)} := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    rw [mem_ofPred_eq, toOrd_limitEnumeration]
    exact isSuccLimit_limitOrdinal _
  · intro hx
    obtain ⟨α, hα⟩ := exists_limitOrdinal_eq hx
    have hcount : α < ω₁ :=
      (le_limitOrdinal α).trans_lt (hα ▸ OmegaOne.toOrd_lt_omega_one x)
    refine ⟨OmegaOne.mk ⟨α, hcount⟩, OmegaOne.toOrd_injective ?_⟩
    rw [toOrd_limitEnumeration, OmegaOne.toOrd_mk]
    exact hα

/-- The enumeration is increasing and covers exactly the nonzero countable limit ordinals. -/
theorem increasing_limitEnumeration :
    StrictMono limitEnumeration ∧
      range limitEnumeration = {x | IsSuccLimit (OmegaOne.toOrd x)} :=
  ⟨strictMono_limitEnumeration, range_limitEnumeration⟩

/-- The inverse enumeration assigns each nonzero countable limit its unique index. -/
noncomputable def limitIndex (x : {x : OmegaOne | IsSuccLimit (OmegaOne.toOrd x)}) : OmegaOne :=
  Function.invFun limitEnumeration x

/-- Evaluating the enumeration at its inverse index recovers the limit ordinal. -/
theorem limitEnumeration_limitIndex
    (x : {x : OmegaOne | IsSuccLimit (OmegaOne.toOrd x)}) :
    limitEnumeration (limitIndex x) = x := by
  have hx : (x : OmegaOne) ∈ range limitEnumeration := by
    rw [range_limitEnumeration]
    exact x.property
  obtain ⟨y, hy⟩ := hx
  change limitEnumeration (Function.invFun limitEnumeration (x : OmegaOne)) = x
  rw [← hy]
  exact Function.apply_invFun_apply

/-- Taking the inverse index recovers the original argument. -/
theorem limitIndex_limitEnumeration (x : OmegaOne) :
    limitIndex ⟨limitEnumeration x, by
      change IsSuccLimit (OmegaOne.toOrd (limitEnumeration x))
      rw [toOrd_limitEnumeration]
      exact isSuccLimit_limitOrdinal _⟩ = x :=
  Function.leftInverse_invFun injective_limitEnumeration x

/-- With the inverse index, an enumeration edge is exactly the source's ordered pair. -/
theorem printedTargets_limitIndex (d : Option (Bool × OmegaOne))
    (γ : {x : OmegaOne | IsSuccLimit (OmegaOne.toOrd x)}) :
    printedTargets limitEnumeration (d, false, limitIndex γ) false = strand d γ ∧
      printedTargets limitEnumeration (d, false, limitIndex γ) true = strand d (limitIndex γ) := by
  simp only [printedTargets_enumeration_false, printedTargets_enumeration_true,
    limitEnumeration_limitIndex, and_self]

/-- The sparse limit using the increasing enumeration of nonzero countable limit ordinals. -/
abbrev EnumeratedLimit := Limit limitEnumeration

/-- The concrete enumerated limit is disconnected. -/
theorem not_connectedSpace_enumerated : ¬ConnectedSpace EnumeratedLimit :=
  not_connectedSpace limitEnumeration injective_limitEnumeration

end TopologyByExample.MisraSparse
end

/-! ## Continuous maps on the sparse Misra limit -/

section
open Set Topology
namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- Continuous functions agreeing on every pair selected for the next attachment. -/
structure MapSection (Y : Type*) [TopologicalSpace Y]
    (e : OmegaOne → OmegaOne) (L : Layer) where
  /-- The function on this layer. -/
  value : L.Carrier → Y
  /-- Continuity in the layer topology. -/
  continuous_value : Continuous value
  /-- Agreement at the prescribed attachment endpoints. -/
  agrees : ∀ i, value (attachment e L i false) = value (attachment e L i true)

variable {Y : Type*} [TopologicalSpace Y]

/-- Extend a section constantly over every fresh copy. -/
noncomputable def MapSection.next {e : OmegaOne → OmegaOne} {L : Layer} (f : MapSection Y e L) :
    MapSection Y e (next e L) where
  value := extend f.value f.agrees
  continuous_value := continuous_extend f.continuous_value f.agrees
  agrees i := by
    change extend f.value f.agrees (copy (attachment e L) i.1 _) =
      extend f.value f.agrees (copy (attachment e L) i.1 _)
    rfl

/-- Iterate compatible continuous sections. -/
noncomputable def mapSections {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) :
    (n : ℕ) → MapSection Y e (layer e n)
  | 0 => f
  | n + 1 => (mapSections f n).next

/-- Values are retained on the old part at each extension. -/
theorem mapSections_step {e : OmegaOne → OmegaOne} (f : MapSection Y e initial)
    (n : ℕ) (x : (layer e n).Carrier) :
    (mapSections f (n + 1)).value (step e n x) = (mapSections f n).value x := rfl

/-- Compatible sections descend to the sparse limit. -/
noncomputable def limitMap {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) :
    Limit e → Y :=
  Quot.lift (fun p : Σ n, (layer e n).Carrier ↦ (mapSections f p.1).value p.2) (by
    intro a b h
    cases h
    rfl)

/-- The descended function is continuous in the quotient topology. -/
theorem continuous_limitMap {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) :
    Continuous (limitMap f) := by
  apply continuous_quot_lift
  exact continuous_sigma (fun n ↦ (mapSections f n).continuous_value)

/-- The descended function retains its initial values. -/
theorem limitMap_zero {e : OmegaOne → OmegaOne} (f : MapSection Y e initial) (x : MisraE0) :
    limitMap f (toLimit e 0 x) = f.value x := rfl

end TopologyByExample.MisraSparse
end

/-! ## An unbounded real function on the sparse Misra limit -/

section
open Set Topology
namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- Functions supported on countably many isolated cells of E₀ are continuous. -/
theorem continuous_of_countable_cell_support (g : MisraE0 → ℝ)
    {S : Set MisraE0} (hS : S.Countable)
    (hcell : ∀ x ∈ S, ∃ s α β, x = MisraE0.cell s α β)
    (hg : ∀ x ∉ S, g x = 0) : Continuous g := by
  apply continuous_iff_continuousAt.2
  intro x
  by_cases hx : x ∈ S
  · obtain ⟨s, α, β, rfl⟩ := hcell x hx
    apply Filter.EventuallyEq.continuousAt (y := g (MisraE0.cell s α β))
    filter_upwards [(MisraE0.isOpen_singleton_cell s α β).mem_nhds (mem_singleton _)] with y hy
    exact congrArg g (mem_singleton_iff.1 hy)
  · apply Filter.EventuallyEq.continuousAt (y := (0 : ℝ))
    filter_upwards [(PSpace.isClosed_of_countable hS).isOpen_compl.mem_nhds hx] with y hy
    exact hg y hy

/-- An initial continuous section takes arbitrarily large natural-number values. -/
theorem exists_unbounded_initial_section (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ∃ f : MapSection ℝ e initial, ∀ n : ℕ, ∃ x : MisraE0, f.value x = n := by
  classical
  let r := Infinite.natEmbedding OmegaOne
  let edges : Bool → OmegaOne → OmegaOne := fun b ↦ if b then Order.succ else e
  have hedges : ∀ b, Function.Injective (edges b) := by
    intro b
    cases b
    · exact he
    · exact Order.succ_injective
  obtain ⟨C, hC, h₀, hCf⟩ := exists_countable_invariant_of_injective edges hedges ⊥
  let S : Set MisraE0 := (fun p : OmegaOne × OmegaOne ↦ MisraE0.cell false p.1 p.2) ''
    (range r ×ˢ C)
  let g : MisraE0 → ℝ
    | .cell s α β => if s = false ∧ α ∈ range r ∧ β ∈ C then (Function.invFun r α : ℕ) else 0
    | _ => 0
  have hg : Continuous g := by
    apply continuous_of_countable_cell_support g
      (((countable_range r).prod hC).image _) (S := S)
    · rintro x ⟨⟨α, β⟩, _, rfl⟩
      exact ⟨false, α, β, rfl⟩
    · intro x hx
      cases x with
      | apex s => rfl
      | row α => rfl
      | cell s α β =>
        have hh : ¬(s = false ∧ α ∈ range r ∧ β ∈ C) := by
          rintro ⟨rfl, hα, hβ⟩
          exact hx ⟨(α, β), ⟨hα, hβ⟩, rfl⟩
        simp only [g, ite_eq_right hh]
  have hp (i : Edge) : g (targets e i false) = g (targets e i true) := by
    rcases i with ⟨d, b, β⟩
    have hc := hCf b β
    cases d with
    | none => rfl
    | some p =>
      rcases p with ⟨s, α⟩
      cases b <;> simp_all [targets, strand, g, edges]
  let f : MapSection ℝ e initial := {
    value := g
    continuous_value := hg
    agrees := by
      intro i
      change g (printedTargets e i.2 false) = g (printedTargets e i.2 true)
      cases h : i.2.2.1
      · simpa [printedTargets, h] using (hp i.2).symm
      · simpa [printedTargets, h] using hp i.2 }
  refine ⟨f, fun n ↦ ⟨MisraE0.cell false (r n) ⊥, ?_⟩⟩
  change g (MisraE0.cell false (r n) ⊥) = n
  simp [g, h₀, Function.leftInverse_invFun r.injective n]

/-- A continuous real function on the sparse limit takes every natural-number value. -/
theorem exists_unbounded_map (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ∃ g : Limit e → ℝ, Continuous g ∧ ∀ n : ℕ, ∃ x, g x = n := by
  obtain ⟨f, hf⟩ := exists_unbounded_initial_section e he
  refine ⟨limitMap f, continuous_limitMap f, fun n ↦ ?_⟩
  obtain ⟨x, hx⟩ := hf n
  exact ⟨toLimit e 0 x, hx⟩

/-- The sparse limit is not pseudocompact. -/
theorem not_pseudocompactSpace (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ¬PseudocompactSpace (Limit e) := by
  intro h
  let := h
  obtain ⟨g, hg, hvalues⟩ := exists_unbounded_map e he
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range ⟨g, hg⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  obtain ⟨x, hx⟩ := hvalues n
  exact hn.not_ge (hb ⟨x, hx⟩)

end TopologyByExample.MisraSparse
end

/-! ## Misra's deleted-sheet subspace -/

section
open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Keep one apex, its sheet of cells, and all row points. -/
def MisraE0.keep : MisraE0 → Prop
  | .apex s => s = false
  | .row _ => True
  | .cell s _ _ => s = false

/-- The retained points form a closed subset of E₀. -/
theorem MisraE0.isClosed_keep : IsClosed {x : MisraE0 | x.keep} := by
  have heq : {x : MisraE0 | x.keep}ᶜ = MisraE0.apexPart true univ := by
    ext x
    cases x with
    | apex s => cases s <;> simp [MisraE0.keep, MisraE0.apexPart]
    | row α => simp [MisraE0.keep, MisraE0.apexPart]
    | cell s α β => cases s <;> simp [MisraE0.keep, MisraE0.apexPart]
  apply isOpen_compl_iff.1
  rw [heq]
  exact MisraE0.isOpen_apexPart isOpen_univ (mem_univ _)

/-- The subspace obtained by deleting the second apex and its sheet of cells. -/
def MisraSubspace := {x : MisraE0 // x.keep}

namespace MisraSubspace

instance : TopologicalSpace MisraSubspace := inferInstanceAs (TopologicalSpace (Subtype _))
instance : T2Space MisraSubspace := inferInstanceAs (T2Space (Subtype _))
instance : PSpace MisraSubspace := PSpace.of_isInducing
  (f := (Subtype.val : MisraSubspace → MisraE0)) ⟨rfl⟩
instance : Nonempty MisraSubspace := ⟨⟨MisraE0.apex false, rfl⟩⟩

/-- At most one point of the subspace is an apex. -/
theorem ne_apex_of_ne {x y : MisraSubspace} (hxy : x ≠ y) :
    (∀ s, x.val ≠ MisraE0.apex s) ∨ (∀ s, y.val ≠ MisraE0.apex s) := by
  classical
  by_cases hx : ∀ s, x.val ≠ MisraE0.apex s
  · exact Or.inl hx
  · right
    push Not at hx
    obtain ⟨s, hs⟩ := hx
    have hsfalse : s = false := by simpa only [hs, MisraE0.keep] using x.property
    intro t ht
    have htfalse : t = false := by simpa only [ht, MisraE0.keep] using y.property
    exact hxy (Subtype.ext (hs.trans ((congrArg MisraE0.apex
      (hsfalse.trans htfalse.symm)).trans ht.symm)))

/-- A non-apex point can be separated from any distinct point by a clopen set. -/
theorem exists_clopen_separating {x y : MisraSubspace} (hxy : x ≠ y)
    (hx : ∀ s, x.val ≠ MisraE0.apex s) :
    ∃ V : Set MisraSubspace, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
  obtain ⟨U, hU, hxU, hsub⟩ := MisraE0.exists_isClopen_subset_of_ne_apex hx
    (isClosed_singleton.isOpen_compl : IsOpen ({y.val}ᶜ : Set MisraE0))
    (show x.val ∈ ({y.val}ᶜ : Set MisraE0) from fun h ↦ hxy (Subtype.ext h))
  exact ⟨Subtype.val ⁻¹' U, hU.preimage continuous_subtypeVal, hxU,
    fun hyU ↦ hsub hyU rfl⟩

instance : T25Space MisraSubspace where
  t2_5 x y hxy := by
    have hsep : ∃ V : Set MisraSubspace, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
      rcases ne_apex_of_ne hxy with hx | hy
      · exact exists_clopen_separating hxy hx
      · obtain ⟨V, hV, hyV, hxV⟩ := exists_clopen_separating hxy.symm hy
        exact ⟨Vᶜ, hV.compl, hxV, by simpa using hyV⟩
    obtain ⟨V, hV, hxV, hyV⟩ := hsep
    apply ((𝓝 x).basis_sets.lift'_closure.disjoint_iff (𝓝 y).basis_sets.lift'_closure).2
    refine ⟨V, hV.isOpen.mem_nhds hxV, Vᶜ, hV.isClosed.isOpen_compl.mem_nhds hyV, ?_⟩
    change Disjoint (closure V) (closure Vᶜ)
    rw [hV.isClosed.closure_eq, hV.isOpen.isClosed_compl.closure_eq]
    exact disjoint_compl_right

/-- Clopen sets separate every two distinct retained points. -/
instance : TotallySeparatedSpace MisraSubspace := by
  apply totallySeparatedSpace_iff_exists_isClopen.2
  intro x y hxy
  rcases ne_apex_of_ne hxy with hx | hy
  · exact exists_clopen_separating hxy hx
  · obtain ⟨V, hV, hyV, hxV⟩ := exists_clopen_separating hxy.symm hy
    exact ⟨Vᶜ, hV.compl, hxV, by simpa using hyV⟩

/-- The retained apex. -/
def apex : MisraSubspace := ⟨MisraE0.apex false, rfl⟩

/-- A retained row point. -/
def row (α : OmegaOne) : MisraSubspace := ⟨MisraE0.row α, trivial⟩

/-- A retained isolated cell. -/
def cell (α β : OmegaOne) : MisraSubspace := ⟨MisraE0.cell false α β, rfl⟩

/-- A row-large ambient set accumulates at the row point even after deleting the other sheet. -/
theorem row_mem_closure_preimage {U : Set MisraE0} {α : OmegaOne}
    (hU : MisraE0.RowLarge U false α) :
    row α ∈ closure ((Subtype.val : MisraSubspace → MisraE0) ⁻¹' U) := by
  apply mem_closure_iff.2
  intro V hV hαV
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
  have hrow : MisraE0.row α ∈ W := hαV
  obtain ⟨β, hβU, hβW⟩ := hU.exists_mem_inter (hW.1 α hrow false)
  exact ⟨cell α β, hβW, hβU⟩

/-- A row-large set has the corresponding row point in the interior of its relative closure. -/
theorem row_mem_interior_closure_preimage {U : Set MisraE0} {α : OmegaOne}
    (hU : MisraE0.RowLarge U false α) :
    row α ∈ interior (closure ((Subtype.val : MisraSubspace → MisraE0) ⁻¹' U)) := by
  let C : Set OmegaOne := {β | MisraE0.cell false α β ∉ U}
  let V : Set MisraSubspace := Subtype.val ⁻¹' MisraE0.rowTail α C
  have hV : IsOpen V := (MisraE0.isOpen_rowTail α hU).preimage continuous_subtypeVal
  apply mem_interior_iff_mem_nhds.2
  refine Filter.mem_of_superset (hV.mem_nhds ?_) ?_
  · change MisraE0.row α ∈ MisraE0.rowTail α C
    simp [MisraE0.rowTail]
  · intro x hx
    obtain ⟨x, hxkeep⟩ := x
    cases x with
    | apex s =>
      change MisraE0.apex s ∈ MisraE0.rowTail α C at hx
      simp [MisraE0.rowTail] at hx
    | row γ =>
      change MisraE0.row γ ∈ MisraE0.rowTail α C at hx
      have hγα : γ = α := by simpa [V, MisraE0.rowTail] using hx
      subst γ
      exact row_mem_closure_preimage hU
    | cell s γ β =>
      change MisraE0.cell s γ β ∈ MisraE0.rowTail α C at hx
      have hs : s = false := hxkeep
      subst s
      have hcell : γ = α ∧ β ∉ C := by
        simpa [V, MisraE0.rowTail, and_comm] using hx
      obtain ⟨rfl, hβ⟩ := hcell
      apply subset_closure
      change MisraE0.cell false γ β ∈ U
      simpa only [C, mem_ofPred_eq, not_not] using hβ

/-- Every apex neighbourhood has high row points in the interior of its closure. -/
theorem exists_tail_rows_interior_closure {V : Set MisraSubspace}
    (hV : IsOpen V) (haV : apex ∈ V) :
    ∃ δ : OmegaOne, ∀ α, δ < α → row α ∈ interior (closure V) := by
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hV
  have haU : MisraE0.apex false ∈ U := haV
  obtain ⟨δ, hδ⟩ := hU.2 false haU
  exact ⟨δ, fun α hα ↦ row_mem_interior_closure_preimage (hδ α hα)⟩

/-- The deleted-sheet subspace is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace MisraSubspace := by
  intro h
  let U : Set MisraSubspace := Subtype.val ⁻¹' MisraE0.apexPart false univ
  have hU : IsOpen U :=
    (MisraE0.isOpen_apexPart isOpen_univ (mem_univ _)).preimage continuous_subtypeVal
  have haU : apex ∈ U := rfl
  obtain ⟨V, hV, haV, hVU⟩ :=
    (semiregularSpace_iff_isRegularOpen.1 h).exists_subset_of_mem_open haU hU
  obtain ⟨δ, hδ⟩ := exists_tail_rows_interior_closure hV.isOpen haV
  obtain ⟨α, hα⟩ := exists_gt δ
  have hr : row α ∈ V := hV ▸ hδ α hα
  exact hVU hr

end MisraSubspace
end TopologyByExample
end

/-! ## Cardinalities of Misra's spaces -/

section
open Cardinal

namespace TopologyByExample

/-- Misra's two-sheet space has cardinality aleph one. -/
theorem MisraE0.cardinality : #MisraE0 = aleph 1 := by
  let f : MisraE0 → OmegaOne × OmegaOne × (Bool ⊕ Option Bool)
    | .apex s => (⊥, ⊥, Sum.inl s)
    | .row α => (α, ⊥, Sum.inr none)
    | .cell s α β => (α, β, Sum.inr (some s))
  have hf : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  apply le_antisymm
  · calc
      #MisraE0 ≤ #(OmegaOne × OmegaOne × (Bool ⊕ Option Bool)) := mk_le_of_injective hf
      _ ≤ aleph 1 * (aleph 1 * aleph0) := by
        simp only [mk_prod, lift_id, OrdinalCardinalities.omegaOne]
        exact mul_le_mul' le_rfl (mul_le_mul' le_rfl mk_le_aleph0)
      _ = aleph 1 := by
        rw [mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero]
        exact mul_eq_self (aleph0_le_aleph _)
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective (f := MisraE0.row) (by intro a b h; cases h; rfl)

/-- The deleted-sheet subspace still has cardinality aleph one. -/
theorem MisraSubspace.cardinality : #MisraSubspace = aleph 1 := by
  apply le_antisymm
  · exact (mk_le_of_injective (Subtype.val_injective (p := MisraE0.keep))).trans_eq
      MisraE0.cardinality
  · rw [← OrdinalCardinalities.omegaOne]
    apply mk_le_of_injective (f := MisraSubspace.row)
    intro a b h
    exact MisraE0.row.inj (congrArg Subtype.val h)

end TopologyByExample
end

/-! ## Countable paracompactness obstructions for Misra's spaces -/

section
open Set Cardinal Topology
namespace TopologyByExample

/-- An uncountable closed discrete row whose open enlargements accumulate at a fixed point
obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace_of_uncountable_rows
    {X : Type*} [TopologicalSpace X] (r : OmegaOne → X) (a : X)
    (hc : ∀ A : Set OmegaOne, IsClosed (r '' A))
    (ha : ∀ U : Set X, IsOpen U → ¬(r ⁻¹' U).Countable → a ∈ closure U)
    (hr : Function.Injective r) : ¬CountablyParacompactSpace X := by
  classical
  have he : #(ℕ × OmegaOne) = #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne, mul_comm]
    exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero
  let e : OmegaOne ≃ ℕ × OmegaOne := (Classical.choice (Cardinal.eq.mp he)).symm
  let F : ℕ → Set X := fun n ↦ r '' {α | n ≤ (e α).1}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ hc _
  have hFa : Antitone F := by
    intro n m hnm
    exact image_mono (fun α hα ↦ hnm.trans hα)
  have hFe : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    obtain ⟨α, _, rfl⟩ := mem_iInter.1 hx 0
    obtain ⟨β, hβ, heq⟩ := mem_iInter.1 hx ((e α).1 + 1)
    have : β = α := hr heq
    subst β
    exact Nat.not_succ_le_self _ hβ
  intro h
  let := h
  obtain ⟨G, hGo, hFG, _, hGe⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hFe
  have hag : a ∈ ⋂ n, closure (G n) := by
    apply mem_iInter.2
    intro n
    apply ha _ (hGo n)
    intro hcount
    have hi : Function.Injective (fun β : OmegaOne ↦ e.symm (n, β)) := by
      intro β γ hβγ
      exact (Prod.mk.inj (e.symm.injective hβγ)).2
    have hsub : range (fun β : OmegaOne ↦ e.symm (n, β)) ⊆ r ⁻¹' G n := by
      rintro _ ⟨β, rfl⟩
      apply hFG n
      exact ⟨e.symm (n, β), by simp, rfl⟩
    have hcr := hcount.mono hsub
    exact not_countable_univ (countable_of_injective_of_countable_image hi.injOn
      (by simpa using hcr))
  rw [hGe] at hag
  exact hag

namespace MisraE0

/-- Every subset consisting of row points is closed. -/
theorem isClosed_row_image (A : Set OmegaOne) : IsClosed (row '' A) := by
  apply isOpen_compl_iff.1
  constructor
  · intro α _ s
    have he : {β | cell s α β ∉ (row '' A)ᶜ} = ∅ := by
      ext β
      simp
    change {β | cell s α β ∉ (row '' A)ᶜ}.Countable
    rw [he]
    exact countable_empty
  · intro s _
    refine ⟨⊥, fun α _ ↦ ?_⟩
    have he : {β | cell s α β ∉ (row '' A)ᶜ} = ∅ := by
      ext β
      simp
    change {β | cell s α β ∉ (row '' A)ᶜ}.Countable
    rw [he]
    exact countable_empty

/-- An open set containing uncountably many row points accumulates at either apex. -/
theorem apex_mem_closure_of_uncountable_rows {U : Set MisraE0} (hU : IsOpen U)
    (hunc : ¬(row ⁻¹' U).Countable) (s : Bool) : apex s ∈ closure U := by
  apply mem_closure_iff.2
  intro V hV hs
  obtain ⟨δ, hδ⟩ := hV.2 s hs
  have hex : ∃ α, row α ∈ U ∧ δ < α := by
    by_contra! hn
    exact hunc ((OmegaOne.countable_Iic δ).mono (fun α hα ↦ hn α hα))
  obtain ⟨α, hα, hδα⟩ := hex
  obtain ⟨β, hβU, hβV⟩ := (hU.1 α hα s).exists_mem_inter (hδ α hδα)
  exact ⟨cell s α β, hβV, hβU⟩

/-- Misra's E₀ is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace MisraE0 :=
  not_countablyParacompactSpace_of_uncountable_rows row (apex false) isClosed_row_image
    (fun _ hU hunc ↦ apex_mem_closure_of_uncountable_rows hU hunc false)
    (fun _ _ h ↦ row.inj h)

end MisraE0

namespace MisraSubspace

/-- All subsets of the retained row points are closed. -/
theorem isClosed_row_image (A : Set OmegaOne) : IsClosed (row '' A) := by
  have he : row '' A = (Subtype.val : MisraSubspace → MisraE0) ⁻¹' (MisraE0.row '' A) := by
    ext x
    constructor
    · rintro ⟨α, hα, rfl⟩
      exact ⟨α, hα, rfl⟩
    · rintro ⟨α, hα, hx⟩
      exact ⟨α, hα, Subtype.ext hx⟩
  rw [he]
  exact (MisraE0.isClosed_row_image A).preimage continuous_subtypeVal

/-- An open set with uncountably many row points accumulates at the retained apex. -/
theorem apex_mem_closure_of_uncountable_rows {U : Set MisraSubspace} (hU : IsOpen U)
    (hunc : ¬(row ⁻¹' U).Countable) : apex ∈ closure U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  apply mem_closure_iff.2
  intro V hV ha
  obtain ⟨Z, hZ, rfl⟩ := isOpen_induced_iff.1 hV
  obtain ⟨δ, hδ⟩ := hZ.2 false ha
  have hex : ∃ α, row α ∈ (Subtype.val : MisraSubspace → MisraE0) ⁻¹' W ∧ δ < α := by
    by_contra! hn
    exact hunc ((OmegaOne.countable_Iic δ).mono (fun α hα ↦ hn α hα))
  obtain ⟨α, hα, hδα⟩ := hex
  obtain ⟨β, hβW, hβZ⟩ := (hW.1 α hα false).exists_mem_inter (hδ α hδα)
  exact ⟨cell α β, hβZ, hβW⟩

/-- The deleted-sheet subspace is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace MisraSubspace :=
  not_countablyParacompactSpace_of_uncountable_rows row apex isClosed_row_image
    (fun _ hU hunc ↦ apex_mem_closure_of_uncountable_rows hU hunc)
    (fun _ _ h ↦ MisraE0.row.inj (congrArg Subtype.val h))

end MisraSubspace
end TopologyByExample
end

/-! ## Cardinality of the all-pairs Misra limit -/

section
open Cardinal

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Every finite all-pairs stage has cardinality aleph one. -/
theorem cardinality_stage (n : ℕ) : #(Stage n) = aleph 1 := by
  induction n with
  | zero => exact MisraE0.cardinality
  | succ n ih =>
    apply le_antisymm
    · have hq := mk_le_of_surjective (Quot.exists_rep (r := MisraAttachment.Rel
        (allPairs (X := Stage n))))
      calc
        #(Stage (n + 1)) ≤ #(Stage n ⊕ (Σ _ : Stage n × Stage n, MisraE0)) := hq
        _ = aleph 1 := by
          rw [mk_sum, lift_id, lift_id,
            mk_congr (Equiv.sigmaEquivProd (Stage n × Stage n) MisraE0)]
          simp only [mk_prod, lift_id, ih, MisraE0.cardinality]
          rw [mul_eq_self (aleph0_le_aleph _), mul_eq_self (aleph0_le_aleph _),
            add_eq_self (aleph0_le_aleph _)]
    · rw [← ih]
      exact mk_le_of_injective (isClosedEmbedding_step n).injective

/-- The all-pairs direct limit has cardinality aleph one. -/
theorem cardinality_limit : #Limit = aleph 1 := by
  apply le_antisymm
  · calc
      #Limit ≤ #(Σ n, Stage n) := mk_le_of_surjective (Quot.exists_rep (r := Rel))
      _ = aleph 1 := by
        rw [mk_sigma]
        simp only [cardinality_stage]
        rw [sum_const, mk_nat, mul_comm]
        simp only [lift_id]
        exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero
  · rw [← MisraE0.cardinality]
    exact mk_le_of_injective toLimit_zero_injective

end TopologyByExample.MisraAllPairs
end

/-! ## Initial property analysis of the all-pairs Misra limit -/

section
open Set Cardinal Topology

namespace TopologyByExample.MisraAllPairs

/-- The embedded initial E₀ prevents Urysohn separation in the limit. -/
theorem not_t25Space : ¬T25Space Limit := by
  intro h
  let := h
  exact MisraE0.not_t25Space (isEmbedding_toLimit 0).t25Space

/-- A countably compact T₁ P-space is finite, whereas this limit has cardinality aleph one. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace Limit := by
  intro h
  let := h
  let := PSpace.finite_of_countablyCompactSpace (X := Limit)
  have hc : #Limit ≤ aleph0 := mk_le_aleph0
  rw [cardinality_limit] at hc
  exact aleph0_lt_aleph_one.not_ge hc

/-- The singletons of an initial row extend to an uncountable family of disjoint open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Limit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let U : OmegaOne → Set Limit := fun β ↦ limitSet 0 {MisraE0.cell false ⊥ β}
  have hinj : Function.Injective U := by
    intro β γ h
    have he := congrArg (fun V : Set Limit ↦ toLimit 0 ⁻¹' V) h
    have hc : ({MisraE0.cell false ⊥ β} : Set (Stage 0)) = {MisraE0.cell false ⊥ γ} := by
      simpa only [U, preimage_limitSet_self] using he
    exact (MisraE0.cell.inj (singleton_injective hc)).2.2
  have ho : ∀ β, IsOpen (U β) := fun β ↦
    isOpen_limitSet 0 (MisraE0.isOpen_singleton_cell false ⊥ β)
  have hn : ∀ β, (U β).Nonempty := by
    intro β
    refine ⟨toLimit 0 (MisraE0.cell false ⊥ β), ?_⟩
    change MisraE0.cell false ⊥ β ∈ toLimit 0 ⁻¹' U β
    rw [show U β = limitSet 0 {MisraE0.cell false ⊥ β} from rfl, preimage_limitSet_self]
    exact mem_singleton _
  intro h
  have hc : (range U).Countable := h _ (by
    rintro _ ⟨β, rfl⟩
    exact ⟨ho β, hn β⟩) (by
    rintro _ ⟨β, rfl⟩ _ ⟨γ, rfl⟩ hne
    apply disjoint_limitSet 0
    apply disjoint_singleton.2
    intro he
    exact hne (congrArg U (MisraE0.cell.inj he).2.2))
  exact not_countable_univ (countable_of_injective_of_countable_image hinj.injOn
    (by simpa using hc))

end TopologyByExample.MisraAllPairs
end

/-! ## Closed stages in the all-pairs Misra limit -/

section
open Set Topology

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Each composite of finite-stage bonding maps is a closed embedding. -/
theorem isClosedEmbedding_advance {n m : ℕ} (h : n ≤ m) :
    IsClosedEmbedding (advance h) := by
  induction m, h using Nat.le_induction with
  | base =>
    have he : advance (le_refl n) = (id : Stage n → Stage n) := funext (advance_self n)
    rw [he]
    exact IsClosedEmbedding.id
  | succ m h ih =>
    have he : advance (h.trans (Nat.le_succ m)) = step m ∘ advance h :=
      funext (advance_succ h)
    rw [he]
    exact (isClosedEmbedding_step m).comp ih

/-- A stage's image meets a later stage in exactly its finite bonding image. -/
theorem preimage_range_toLimit_of_le {n m : ℕ} (h : n ≤ m) :
    toLimit m ⁻¹' range (toLimit n) = range (advance h) := by
  ext x
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨y, (toLimit_injective m) ?_⟩
    exact (toLimit_advance h y).trans hy
  · rintro ⟨y, rfl⟩
    exact ⟨y, (toLimit_advance h y).symm⟩

/-- Every earlier stage lies in the image of a later stage. -/
theorem preimage_range_toLimit_of_ge {n m : ℕ} (h : m ≤ n) :
    toLimit m ⁻¹' range (toLimit n) = univ := by
  apply eq_univ_of_forall
  intro x
  exact ⟨advance h x, toLimit_advance h x⟩

/-- Every finite stage has closed image in the limit. -/
theorem isClosed_range_toLimit (n : ℕ) : IsClosed (range (toLimit n)) := by
  apply (isQuotientMap_quot_mk (r := Rel)).isClosed_preimage.mp
  apply isClosed_sigma_iff.2
  intro m
  change IsClosed (toLimit m ⁻¹' range (toLimit n))
  rcases le_total n m with h | h
  · rw [preimage_range_toLimit_of_le h]
    exact (isClosedEmbedding_advance h).isClosed_range
  · rw [preimage_range_toLimit_of_ge h]
    exact isClosed_univ

/-- Each finite stage is a closed subspace of the limit. -/
theorem isClosedEmbedding_toLimit (n : ℕ) : IsClosedEmbedding (toLimit n) :=
  ⟨isEmbedding_toLimit n, isClosed_range_toLimit n⟩

/-- The closed initial E₀ obstructs countable paracompactness of the limit. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Limit := by
  intro h
  let := h
  exact MisraE0.not_countablyParacompactSpace
    (isClosedEmbedding_toLimit 0).countablyParacompactSpace

/-- Every neighbourhood of an old point in an all-pairs attachment meets a fresh cell. -/
theorem exists_new_mem {X : Type*} [TopologicalSpace X] (x : X)
    {U : Set (Space (allPairs (X := X)))} (hU : IsOpen U) (hx : base allPairs x ∈ U) :
    ∃ z ∈ U, z ∉ range (base (allPairs (X := X))) := by
  have hV := hU.preimage (continuous_copy allPairs (x, x))
  have ha : MisraE0.apex false ∈ copy allPairs (x, x) ⁻¹' U := by
    change copy allPairs (x, x) (MisraE0.apex false) ∈ U
    simpa only [copy_apex, allPairs, Bool.false_eq_true, ite_false] using hx
  obtain ⟨δ, hδ⟩ := hV.2 false ha
  obtain ⟨α, hα⟩ := exists_gt δ
  obtain ⟨β, hβ, _⟩ := (hδ α hα).exists_mem_inter (hδ α hα)
  refine ⟨copy allPairs (x, x) (MisraE0.cell false α β), hβ, ?_⟩
  rintro ⟨a, ha⟩
  have he := congrArg (oldLabel allPairs) ha
  change (some a : Option X) = none at he
  contradiction

/-- Every finite stage has empty interior in the limit. -/
theorem interior_range_toLimit (n : ℕ) : interior (range (toLimit n)) = ∅ := by
  apply eq_empty_iff_forall_notMem.2
  intro z hz
  obtain ⟨x, rfl⟩ := interior_subset hz
  let U : Set (Stage (n + 1)) := toLimit (n + 1) ⁻¹' interior (range (toLimit n))
  have hU : IsOpen U := isOpen_interior.preimage (continuous_toLimit (n + 1))
  have hx : step n x ∈ U := by
    change toLimit (n + 1) (step n x) ∈ interior (range (toLimit n))
    rwa [← toLimit_step]
  obtain ⟨y, hy, hnew⟩ := exists_new_mem x hU hx
  apply hnew
  have hr : y ∈ toLimit (n + 1) ⁻¹' range (toLimit n) := by
    change toLimit (n + 1) y ∈ range (toLimit n)
    exact interior_subset (show toLimit (n + 1) y ∈ interior (range (toLimit n)) from hy)
  rw [preimage_range_toLimit_of_le (Nat.le_succ n)] at hr
  obtain ⟨a, ha⟩ := hr
  refine ⟨a, ?_⟩
  have he : advance (Nat.le_succ n) a = step n a := by
    rw [advance_succ (le_refl n), advance_self]
  exact he.symm.trans ha

/-- Each finite stage is nowhere dense in the limit. -/
theorem isNowhereDense_range_toLimit (n : ℕ) : IsNowhereDense (range (toLimit n)) := by
  change interior (closure (range (toLimit n))) = ∅
  rw [(isClosed_range_toLimit n).closure_eq]
  exact interior_range_toLimit n

/-- The finite-stage images cover the limit. -/
theorem iUnion_range_toLimit : ⋃ n, range (toLimit n) = (univ : Set Limit) := by
  apply eq_univ_of_forall
  intro z
  induction z using Quot.inductionOn with
  | h p => exact mem_iUnion.2 ⟨p.1, p.2, rfl⟩

/-- The all-pairs limit is meagre, being a countable union of closed nowhere dense stages. -/
theorem isMeagre_univ : IsMeagre (univ : Set Limit) := by
  rw [← iUnion_range_toLimit]
  exact isMeagre_iUnion (fun n ↦ (isNowhereDense_range_toLimit n).isMeagre)

end TopologyByExample.MisraAllPairs
end

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.MisraPart03
section _Consolidated_009

/-!
# Misra's spaces and related constructions (part 3)

Consolidated module combining the following components:
- `MisraLimitColour`: Compatible colourings of the all-pairs limit
- `MisraLimitRegularOpen`: Regular open extensions in the all-pairs limit
- `MisraLimitLocalConnectedness`: Failure of local connectedness in the all-pairs limit
- `MisraProperties`: Further properties of Misra's spaces
- `MisraPointFinite`: Point-finite families in Misra attachments
- `MisraLimitMetacompactness`: Metacompactness of the all-pairs limit

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Compatible colourings of the all-pairs limit -/

section
namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Colour a new copy by its first endpoint, except at the prescribed apices. -/
def copyColour {X : Type*} (c : X → Bool) (p : X × X) : MisraE0 → Bool
  | .apex s => c (allPairs p s)
  | .row _ => c p.1
  | .cell _ _ _ => c p.1

/-- Extend an arbitrary colouring across an all-pairs attachment. -/
def attachColour {X : Type*} (c : X → Bool) : Space (allPairs (X := X)) → Bool :=
  Quot.lift (Sum.elim c (fun p ↦ copyColour c p.1 p.2)) (by
    intro a b h
    cases h
    rfl)

/-- Old points retain their colours. -/
@[simp] theorem attachColour_base {X : Type*} (c : X → Bool) (x : X) :
    attachColour c (base allPairs x) = c x := rfl

/-- A copy whose endpoints have the same colour is monochromatic. -/
theorem attachColour_copy {X : Type*} (c : X → Bool) (x y : X) (h : c x = c y)
    (z : MisraE0) : attachColour c (copy allPairs (x, y) z) = c x := by
  cases z with
  | apex s => cases s <;> simp [attachColour, copy, copyColour, allPairs, h]
  | row _ => rfl
  | cell _ _ _ => rfl

/-- A compatible colouring of the finite stages, starting with the two sheets. -/
def stageColour : (n : ℕ) → Stage n → Bool
  | 0 => fun x ↦ match x with
    | .apex s => s
    | .row _ => false
    | .cell s _ _ => s
  | n + 1 => attachColour (stageColour n)

/-- Colours are preserved by each bonding map. -/
@[simp] theorem stageColour_step (n : ℕ) (x : Stage n) :
    stageColour (n + 1) (step n x) = stageColour n x := rfl

/-- The compatible colouring descends to the limit as a function of sets. -/
def colour : Limit → Bool :=
  Quot.lift (fun p : Σ n, Stage n ↦ stageColour p.1 p.2) (by
    intro a b h
    cases h
    rfl)

/-- The limit colouring has the prescribed trace on every stage. -/
@[simp] theorem colour_toLimit (n : ℕ) (x : Stage n) :
    colour (toLimit n x) = stageColour n x := rfl

/-- Advancing to a later stage preserves colours. -/
theorem stageColour_advance {n m : ℕ} (h : n ≤ m) (x : Stage n) :
    stageColour m (advance h x) = stageColour n x := by
  simpa only [colour_toLimit] using congrArg colour (toLimit_advance h x)

/-- Each colour class contains two distinct points already in the initial stage. -/
theorem colour_fibre_nontrivial (s : Bool) : Nontrivial {x : Limit // colour x = s} := by
  let a : {x : Limit // colour x = s} := ⟨toLimit 0 (MisraE0.apex s), rfl⟩
  let b : {x : Limit // colour x = s} := ⟨toLimit 0 (MisraE0.cell s ⊥ ⊥), rfl⟩
  refine ⟨⟨a, b, ?_⟩⟩
  intro h
  have he := toLimit_injective 0 (congrArg Subtype.val h)
  cases he

/-- Continuous maps on a colour class identify same-coloured points of each stage. -/
theorem fibre_apply_toLimit_eq {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] [T1Space Y] (s : Bool)
    {f : {z : Limit // colour z = s} → Y} (hf : Continuous f)
    (n : ℕ) (x y : Stage n) (hx : stageColour n x = s) (hy : stageColour n y = s) :
    f ⟨toLimit n x, hx⟩ = f ⟨toLimit n y, hy⟩ := by
  let g : MisraE0 → {z : Limit // colour z = s} := fun z ↦
    ⟨toLimit (n + 1) (copy allPairs (x, y) z),
      (attachColour_copy (stageColour n) x y (hx.trans hy.symm) z).trans hx⟩
  have hg : Continuous g :=
    ((continuous_toLimit (n + 1)).comp (continuous_copy allPairs (x, y))).subtype_mk _
  have he := MisraE0.apply_apex_eq (hf.comp hg)
  have hfalse : g (MisraE0.apex false) = ⟨toLimit n x, hx⟩ := by
    apply Subtype.ext
    change toLimit (n + 1) (copy allPairs (x, y) (MisraE0.apex false)) = _
    rw [copy_apex]
    exact (toLimit_step n x).symm
  have htrue : g (MisraE0.apex true) = ⟨toLimit n y, hy⟩ := by
    apply Subtype.ext
    change toLimit (n + 1) (copy allPairs (x, y) (MisraE0.apex true)) = _
    rw [copy_apex]
    exact (toLimit_step n y).symm
  change f (g (MisraE0.apex false)) = f (g (MisraE0.apex true)) at he
  rwa [hfalse, htrue] at he

/-- Every continuous map from one colour class to a first-countable T₁ space is constant. -/
theorem fibre_apply_eq {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] [T1Space Y] (s : Bool)
    {f : {z : Limit // colour z = s} → Y} (hf : Continuous f)
    (x y : {z : Limit // colour z = s}) : f x = f y := by
  obtain ⟨⟨n, a⟩, ha⟩ := Quot.exists_rep x.val
  obtain ⟨⟨m, b⟩, hb⟩ := Quot.exists_rep y.val
  change toLimit n a = x.val at ha
  change toLimit m b = y.val at hb
  let k := max n m
  let a' := advance (Nat.le_max_left n m) a
  let b' := advance (Nat.le_max_right n m) b
  have ha' : toLimit k a' = x.val := (toLimit_advance _ a).trans ha
  have hb' : toLimit k b' = y.val := (toLimit_advance _ b).trans hb
  have hca : stageColour k a' = s := (congrArg colour ha').trans x.property
  have hcb : stageColour k b' = s := (congrArg colour hb').trans y.property
  have he := fibre_apply_toLimit_eq s hf k a' b' hca hcb
  have hxa : (⟨toLimit k a', hca⟩ : {z : Limit // colour z = s}) = x :=
    Subtype.ext ha'
  have hyb : (⟨toLimit k b', hcb⟩ : {z : Limit // colour z = s}) = y :=
    Subtype.ext hb'
  rwa [hxa, hyb] at he

/-- Each colour class is strongly connected. -/
instance (s : Bool) : StronglyConnectedSpace {z : Limit // colour z = s} where
  apply_eq_apply f x y := fibre_apply_eq s f.continuous x y

/-- Both colour classes are connected and contain more than one point. -/
instance (s : Bool) : ConnectedSpace {z : Limit // colour z = s} := by
  let := colour_fibre_nontrivial s
  exact { toNonempty := inferInstance, toPreconnectedSpace := inferInstance }

/-- Each fibre of the colouring is connected as a subset of the limit. -/
theorem isConnected_colour_fibre (s : Bool) : IsConnected {z : Limit | colour z = s} :=
  isConnected_iff_connectedSpace.mpr
    (inferInstanceAs (ConnectedSpace {z : Limit // colour z = s}))

/-- The two colour classes give a partition into nondegenerate connected sets. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Limit := by
  let C : Bool → Set Limit := fun s ↦ {z | colour z = s}
  have hc (s : Bool) : IsPreconnected (C s) :=
    isPreconnected_iff_preconnectedSpace.mpr
      (inferInstanceAs (PreconnectedSpace {z : Limit // colour z = s}))
  have hn (s : Bool) : ¬(C s).Subsingleton := by
    intro h
    let := colour_fibre_nontrivial s
    obtain ⟨x, y, hxy⟩ := exists_pair_ne {z : Limit // colour z = s}
    exact hxy (Subtype.ext (h x.property y.property))
  apply not_biconnectedSpace_of_partition (hc false) (hc true) _ _ (hn false) (hn true)
  · exact Set.disjoint_left.mpr (fun z hz hz' ↦ Bool.false_ne_true (hz.symm.trans hz'))
  · apply Set.eq_univ_of_forall
    intro z
    cases h : colour z
    · exact Or.inl h
    · exact Or.inr h

/-- The all-pairs limit has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint Limit := by
  intro h
  let := h
  exact not_biconnectedSpace inferInstance

end TopologyByExample.MisraAllPairs
end

/-! ## Regular open extensions in the all-pairs limit -/

section
open Set Topology TopologicalSpace

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- A neighbourhood of an excluded old point meets an open set disjoint from its tail patch. -/
theorem exists_open_disjoint_tailPatch {X : Type*} [TopologicalSpace X]
    {U : Set X} {x : X} (hx : x ∉ U)
    {O : Set (Space (allPairs (X := X)))} (hO : IsOpen O) (hxo : base allPairs x ∈ O) :
    ∃ W : Set (Space (allPairs (X := X))), IsOpen W ∧ (O ∩ W).Nonempty ∧
      Disjoint W (tailPatch allPairs U ⊥).set := by
  classical
  have hV := hO.preimage (continuous_copy allPairs (x, x))
  have ha : MisraE0.apex false ∈ copy allPairs (x, x) ⁻¹' O := by
    simpa only [mem_preimage, copy_apex, allPairs, Bool.false_eq_true, ite_false] using hxo
  obtain ⟨δ, hδ⟩ := hV.2 false ha
  obtain ⟨α, hα⟩ := exists_gt δ
  obtain ⟨β, hβ, _⟩ := (hδ α hα).exists_mem_inter (hδ α hα)
  let z := MisraE0.cell false α β
  have hz : IsClopen ({z} : Set MisraE0) :=
    ⟨isClosed_singleton, MisraE0.isOpen_singleton_cell false α β⟩
  have hn : ∀ s, MisraE0.apex s ∉ ({z} : Set MisraE0) := by simp [z]
  let P := singlePatch (allPairs (X := X)) (x, x) {z} hn
  refine ⟨P.set, (isClopen_singlePatch allPairs (x, x) hz hn).isOpen,
    ⟨copy allPairs (x, x) z, hβ, ?_⟩, ?_⟩
  · simp [P, singlePatch]
  · apply Patch.disjoint
    · exact disjoint_bot_left
    · intro i
      by_cases hi : i = (x, x)
      · subst i
        simp [P, singlePatch, tailPatch, allPairs, hx]
      · simp [P, singlePatch, hi]

/-- Tail control after a fixed stage preserves disjointness from a later open extension. -/
theorem disjoint_limitSet_of_tail_bound (n : ℕ) {V : Set Limit}
    (hb : ∀ k, n ≤ k → toLimit (k + 1) ⁻¹' V ⊆
      (tailPatch allPairs (toLimit k ⁻¹' V) ⊥).set)
    {W : Set (Stage n)} (hd : Disjoint W (toLimit n ⁻¹' V)) :
    Disjoint (limitSet n W) V := by
  have hlate {k : ℕ} (h : n ≤ k) : Disjoint (forward h W) (toLimit k ⁻¹' V) := by
    induction k, h using Nat.le_induction with
    | base => simpa only [forward_self] using hd
    | succ k h ih =>
      rw [forward_succ h]
      exact (disjoint_tailPatch allPairs ih ⊥ ⊥).mono_right (hb k h)
  apply disjoint_left.2
  intro z hz hv
  obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit m x = z at hx
  let k := max n m
  let y := advance (Nat.le_max_right n m) x
  have hy : toLimit k y = z := (toLimit_advance _ x).trans hx
  have hyw : y ∈ forward (Nat.le_max_left n m) W := by
    have hmem : y ∈ toLimit k ⁻¹' limitSet n W := by simpa only [mem_preimage, hy] using hz
    simpa only [preimage_limitSet, thread, k, dite_eq_left (Nat.le_max_left n m)] using hmem
  exact disjoint_left.1 (hlate (Nat.le_max_left n m)) hyw (by
    change toLimit k y ∈ V
    rwa [hy])

/-- An open limit subset bounded by tail extensions eventually is regular open. -/
theorem isRegularOpen_of_tail_bound {V : Set Limit} (hV : IsOpen V) (n : ℕ)
    (hb : ∀ k, n ≤ k → toLimit (k + 1) ⁻¹' V ⊆
      (tailPatch allPairs (toLimit k ⁻¹' V) ⊥).set) : IsRegularOpen V := by
  apply le_antisymm
  · intro z hz
    by_contra hzV
    obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
    change toLimit m x = z at hx
    let k := max n m
    let y := advance (Nat.le_max_right n m) x
    have hy : toLimit k y = z := (toLimit_advance _ x).trans hx
    let O := toLimit (k + 1) ⁻¹' interior (closure V)
    have hO : IsOpen O := isOpen_interior.preimage (continuous_toLimit (k + 1))
    have hyo : base allPairs y ∈ O := by
      change toLimit (k + 1) (step k y) ∈ interior (closure V)
      rw [← toLimit_step, hy]
      exact hz
    have hyn : y ∉ toLimit k ⁻¹' V := by simpa only [mem_preimage, hy] using hzV
    obtain ⟨W, hW, ⟨a, haO, haW⟩, hd⟩ := exists_open_disjoint_tailPatch hyn hO hyo
    have hd' : Disjoint W (toLimit (k + 1) ⁻¹' V) :=
      hd.mono_right (hb k (Nat.le_max_left n m))
    have he := disjoint_limitSet_of_tail_bound (k + 1)
      (fun j hj ↦ hb j ((Nat.le_max_left n m).trans ((Nat.le_succ k).trans hj))) hd'
    have haL : toLimit (k + 1) a ∈ limitSet (k + 1) W := by
      change a ∈ toLimit (k + 1) ⁻¹' limitSet (k + 1) W
      exact (preimage_limitSet_self (k + 1) W).symm ▸ haW
    exact disjoint_left.1 (he.closure_right (isOpen_limitSet _ hW)) haL
      (interior_subset haO)
  · exact hV.subset_interior_closure

/-- Extend the trace of a prescribed limit subset, clipping each tail patch to that subset. -/
noncomputable def restrictedForward (O : Set Limit) {n m : ℕ} (h : n ≤ m) :
    Set (Stage m) :=
  Nat.leRecOn h (fun {k} V ↦
    (tailPatch (allPairs (X := Stage k)) V ⊥).set ∩ toLimit (k + 1) ⁻¹' O)
    (toLimit n ⁻¹' O)

@[simp] theorem restrictedForward_self (O : Set Limit) (n : ℕ) :
    restrictedForward O (le_refl n) = toLimit n ⁻¹' O :=
  Nat.leRecOn_self (motive := fun k ↦ Set (Stage k)) _

/-- Each clipped extension is the intersection of a tail patch and the prescribed trace. -/
theorem restrictedForward_succ (O : Set Limit) {n m : ℕ} (h : n ≤ m) :
    restrictedForward O (h.trans (Nat.le_succ m)) =
      (tailPatch allPairs (restrictedForward O h) ⊥).set ∩ toLimit (m + 1) ⁻¹' O :=
  Nat.leRecOn_succ (motive := fun k ↦ Set (Stage k)) h _

/-- Clipped extensions stay within the prescribed trace. -/
theorem restrictedForward_subset (O : Set Limit) {n m : ℕ} (h : n ≤ m) :
    restrictedForward O h ⊆ toLimit m ⁻¹' O := by
  induction m, h using Nat.le_induction with
  | base => simp only [restrictedForward_self, subset_refl]
  | succ m h _ => rw [restrictedForward_succ O h]; exact inter_subset_right

/-- Clipped extensions of an open subset are open at every stage. -/
theorem isOpen_restrictedForward {O : Set Limit} (hO : IsOpen O) {n m : ℕ} (h : n ≤ m) :
    IsOpen (restrictedForward O h) := by
  induction m, h using Nat.le_induction with
  | base => simpa only [restrictedForward_self] using hO.preimage (continuous_toLimit n)
  | succ m h ih =>
    rw [restrictedForward_succ O h]
    exact (isOpen_tailPatch allPairs ih ⊥).inter (hO.preimage (continuous_toLimit (m + 1)))

/-- Clipping retains exact traces on the preceding stage. -/
theorem preimage_restrictedForward_succ (O : Set Limit) {n m : ℕ} (h : n ≤ m) :
    step m ⁻¹' restrictedForward O (h.trans (Nat.le_succ m)) = restrictedForward O h := by
  rw [restrictedForward_succ O h]
  ext x
  change (x ∈ restrictedForward O h ∧ toLimit (m + 1) (step m x) ∈ O) ↔ _
  rw [← toLimit_step]
  exact ⟨And.left, fun hx ↦ ⟨hx, restrictedForward_subset O h hx⟩⟩

/-- The prescribed earlier traces and clipped later extensions form a compatible thread. -/
noncomputable def restrictedThread (O : Set Limit) (n k : ℕ) : Set (Stage k) :=
  if h : n ≤ k then restrictedForward O h else toLimit k ⁻¹' O

/-- Successive clipped-thread members have identical old-point traces. -/
theorem restrictedThread_compatible (O : Set Limit) (n k : ℕ) :
    step k ⁻¹' restrictedThread O n (k + 1) = restrictedThread O n k := by
  by_cases h : n ≤ k
  · rw [restrictedThread, dite_eq_left (h.trans (Nat.le_succ k)),
      restrictedThread, dite_eq_left h, preimage_restrictedForward_succ O h]
  · by_cases h' : n ≤ k + 1
    · have he : n = k + 1 := by omega
      subst n
      simp only [restrictedThread, dite_eq_left (le_refl (k + 1)),
        restrictedForward_self, dite_eq_right h]
      ext x
      exact Iff.of_eq (congrArg (fun z ↦ z ∈ O) (toLimit_step k x).symm)
    · simp only [restrictedThread, dite_eq_right h', dite_eq_right h]
      ext x
      exact Iff.of_eq (congrArg (fun z ↦ z ∈ O) (toLimit_step k x).symm)

/-- Descend the clipped thread to a subset of the limit. -/
noncomputable def restrictedSet (O : Set Limit) (n : ℕ) : Set Limit :=
  Set.ofPred <| Quot.lift (fun p : Σ k, Stage k ↦ p.2 ∈ restrictedThread O n p.1) (by
    intro a b h
    cases h with
    | next k x =>
      exact congrArg (fun V : Set (Stage k) ↦ x ∈ V)
        (restrictedThread_compatible O n k).symm)

/-- The trace of a clipped limit extension is its thread member. -/
@[simp] theorem preimage_restrictedSet (O : Set Limit) (n k : ℕ) :
    toLimit k ⁻¹' restrictedSet O n = restrictedThread O n k := rfl

/-- Clipped limit extensions are contained in the original subset. -/
theorem restrictedSet_subset (O : Set Limit) (n : ℕ) : restrictedSet O n ⊆ O := by
  intro z
  induction z using Quot.inductionOn with
  | h p =>
    change p.2 ∈ restrictedThread O n p.1 → toLimit p.1 p.2 ∈ O
    unfold restrictedThread
    split_ifs with h
    · intro hp
      exact restrictedForward_subset O h hp
    · exact id

/-- A clipped extension retains the complete prescribed trace at its starting stage. -/
theorem preimage_restrictedSet_self (O : Set Limit) (n : ℕ) :
    toLimit n ⁻¹' restrictedSet O n = toLimit n ⁻¹' O := by
  simp [restrictedThread]

/-- Clipping an open subset produces an open limit extension. -/
theorem isOpen_restrictedSet {O : Set Limit} (hO : IsOpen O) (n : ℕ) :
    IsOpen (restrictedSet O n) := by
  apply (isQuotientMap_quot_mk (r := Rel)).isOpen_preimage.mp
  apply isOpen_sigma_iff.2
  intro k
  change IsOpen (restrictedThread O n k)
  unfold restrictedThread
  split_ifs with h
  · exact isOpen_restrictedForward hO h
  · exact hO.preimage (continuous_toLimit k)

/-- Every clipped open extension is regular open. -/
theorem isRegularOpen_restrictedSet {O : Set Limit} (hO : IsOpen O) (n : ℕ) :
    IsRegularOpen (restrictedSet O n) := by
  apply isRegularOpen_of_tail_bound (isOpen_restrictedSet hO n) n
  intro k h
  simp only [preimage_restrictedSet, restrictedThread]
  rw [dite_eq_left (h.trans (Nat.le_succ k)), dite_eq_left h, restrictedForward_succ O h]
  exact inter_subset_left

/-- Every open neighbourhood contains a regular open one with the same trace at a chosen stage. -/
theorem exists_regularOpen_refinement {O : Set Limit} (hO : IsOpen O) (n : ℕ) :
    ∃ V : Set Limit, IsRegularOpen V ∧ V ⊆ O ∧ toLimit n ⁻¹' V = toLimit n ⁻¹' O :=
  ⟨restrictedSet O n, isRegularOpen_restrictedSet hO n, restrictedSet_subset O n,
    preimage_restrictedSet_self O n⟩

/-- The all-pairs limit has a base of regular open neighbourhoods. -/
instance : SemiregularSpace Limit := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_⟩
  intro z O hz hO
  obtain ⟨⟨n, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit n x = z at hx
  refine ⟨restrictedSet O n, isRegularOpen_restrictedSet hO n, ?_, restrictedSet_subset O n⟩
  rw [← hx] at hz ⊢
  change x ∈ toLimit n ⁻¹' restrictedSet O n
  rw [preimage_restrictedSet_self]
  exact hz

end TopologyByExample.MisraAllPairs
end

/-! ## Failure of local connectedness in the all-pairs limit -/

section
open Set Topology

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Tail patches commute with binary unions. -/
theorem tailPatch_union {X ι : Type*} (t : ι → Bool → X) (U V : Set X) (δ : OmegaOne) :
    (tailPatch t (U ∪ V) δ).set = (tailPatch t U δ).set ∪ (tailPatch t V δ).set := by
  ext z
  induction z using Quot.inductionOn with
  | h p =>
    cases p with
    | inl x => rfl
    | inr p =>
      change p.2 ∈ (tailPatch t (U ∪ V) δ).fresh p.1 ↔
        p.2 ∈ (tailPatch t U δ).fresh p.1 ∨ p.2 ∈ (tailPatch t V δ).fresh p.1
      simp only [tailPatch, mem_iUnion, mem_union]
      aesop

/-- Forward extension commutes with binary unions. -/
theorem forward_union {n m : ℕ} (h : n ≤ m) (U V : Set (Stage n)) :
    forward h (U ∪ V) = forward h U ∪ forward h V := by
  induction m, h using Nat.le_induction with
  | base => simp only [forward_self]
  | succ m h ih =>
    rw [forward_succ h, forward_succ h, forward_succ h, ih, tailPatch_union]
    rfl

/-- Extending through an intermediate stage gives the same final extension. -/
theorem forward_trans {n m k : ℕ} (h : n ≤ m) (h' : m ≤ k) (U : Set (Stage n)) :
    forward h' (forward h U) = forward (h.trans h') U := by
  induction k, h' using Nat.le_induction with
  | base => simp only [forward_self]
  | succ k hk ih => rw [forward_succ hk, forward_succ (h.trans hk), ih]

/-- Limit subsets are equal if their traces agree on all sufficiently late stages. -/
theorem eq_of_eventual_preimage_eq {A B : Set Limit} (n : ℕ)
    (h : ∀ k, n ≤ k → toLimit k ⁻¹' A = toLimit k ⁻¹' B) : A = B := by
  ext z
  obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit m x = z at hx
  let k := max n m
  let y := advance (Nat.le_max_right n m) x
  have hy : toLimit k y = z := (toLimit_advance _ x).trans hx
  have he := congrArg (fun S : Set (Stage k) ↦ y ∈ S) (h k (Nat.le_max_left n m))
  change (toLimit k y ∈ A) = (toLimit k y ∈ B) at he
  rw [hy] at he
  exact Iff.of_eq he

/-- Limit extension commutes with binary unions. -/
theorem limitSet_union (n : ℕ) (U V : Set (Stage n)) :
    limitSet n (U ∪ V) = limitSet n U ∪ limitSet n V := by
  apply eq_of_eventual_preimage_eq n
  intro k h
  simp only [preimage_union, preimage_limitSet, thread, dite_eq_left h, forward_union]

/-- Restarting a tail extension at a later trace leaves its limit subset unchanged. -/
theorem limitSet_forward {n m : ℕ} (h : n ≤ m) (U : Set (Stage n)) :
    limitSet m (forward h U) = limitSet n U := by
  apply eq_of_eventual_preimage_eq m
  intro k hk
  simp only [preimage_limitSet, thread]
  rw [dite_eq_left hk, dite_eq_left (h.trans hk), forward_trans]

/-- No connected open neighbourhood of an initial point fits inside its canonical tail extension. -/
theorem no_connected_open_neighbourhood (x : Stage 0) {C : Set Limit}
    (hC : IsOpen C) (hx : toLimit 0 x ∈ C)
    (hsub : C ⊆ limitSet 0 (univ : Set (Stage 0))) : ¬IsPreconnected C := by
  classical
  let U : Set (Stage 1) := forward (Nat.zero_le 1) (univ : Set (Stage 0))
  have hU : IsOpen U := isOpen_forward _ isOpen_univ
  have htrace : limitSet 1 U = limitSet 0 (univ : Set (Stage 0)) :=
    limitSet_forward (Nat.zero_le 1) univ
  have hx1 : step 0 x ∈ toLimit 1 ⁻¹' C := by
    change toLimit 1 (step 0 x) ∈ C
    rwa [← toLimit_step]
  obtain ⟨y, hyC, hynew⟩ := exists_new_mem x (hC.preimage (continuous_toLimit 1)) hx1
  have hyx : y ≠ step 0 x := fun h ↦ hynew ⟨x, h.symm⟩
  obtain ⟨W, hW, hyW, hxW⟩ : ∃ W : Set (Stage 1), IsClopen W ∧ y ∈ W ∧ step 0 x ∉ W := by
    rcases base_or_new allPairs y with ⟨a, ha⟩ | ⟨i, z, hz, rfl⟩
    · exact False.elim (hynew ⟨a, ha.symm⟩)
    · exact exists_clopen_separator_new allPairs i hz hyx
  let A := limitSet 1 (U ∩ W)
  let B := limitSet 1 (U ∩ Wᶜ)
  have hA : IsOpen A := isOpen_limitSet 1 (hU.inter hW.isOpen)
  have hB : IsOpen B := isOpen_limitSet 1 (hU.inter hW.isClosed.isOpen_compl)
  have hAB : Disjoint A B := disjoint_limitSet 1 (by
    apply disjoint_left.2
    exact fun z hz hz' ↦ hz'.2 hz.2)
  have hcover : A ∪ B = limitSet 0 (univ : Set (Stage 0)) := by
    rw [← limitSet_union]
    have he : (U ∩ W) ∪ (U ∩ Wᶜ) = U := by ext z; simp
    rw [he]
    exact htrace
  have hyU : y ∈ U := by
    have hm := hsub hyC
    rw [← htrace] at hm
    exact (preimage_limitSet_self 1 U) ▸ hm
  have hxU : step 0 x ∈ U := by
    have hm := hsub hx
    rw [toLimit_step 0 x, ← htrace] at hm
    exact (preimage_limitSet_self 1 U) ▸ hm
  have hya : toLimit 1 y ∈ A := by
    change (y : Stage 1) ∈ toLimit 1 ⁻¹' limitSet 1 (U ∩ W)
    exact (preimage_limitSet_self 1 (U ∩ W)).symm ▸ ⟨hyU, hyW⟩
  have hxb : toLimit 0 x ∈ B := by
    rw [toLimit_step 0 x]
    change step 0 x ∈ toLimit 1 ⁻¹' limitSet 1 (U ∩ Wᶜ)
    exact (preimage_limitSet_self 1 (U ∩ Wᶜ)).symm ▸ ⟨hxU, hxW⟩
  intro hc
  have hs : C ⊆ A ∪ B := by rwa [hcover]
  rcases hc.subset_or_subset hA hB hAB hs with ha | hb
  · exact disjoint_left.1 hAB (ha hx) hxb
  · exact disjoint_left.1 hAB hya (hb hyC)

/-- The all-pairs Misra limit is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Limit := by
  intro h
  let := h
  let x : Stage 0 := MisraE0.apex false
  let O := limitSet 0 (univ : Set (Stage 0))
  have hO : IsOpen O := isOpen_limitSet 0 isOpen_univ
  have hx : toLimit 0 x ∈ O := by
    change x ∈ toLimit 0 ⁻¹' limitSet 0 (univ : Set (Stage 0))
    exact (preimage_limitSet_self 0 (univ : Set (Stage 0))).symm ▸ mem_univ x
  obtain ⟨C, hsub, hC, hxC, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h (toLimit 0 x) O (hO.mem_nhds hx)
  exact no_connected_open_neighbourhood x hC hxC hsub hc.isPreconnected

end TopologyByExample.MisraAllPairs
end

/-! ## Further properties of Misra's spaces -/

section
open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Uncountably many isolated points rule out the countable chain condition. -/
theorem not_countableChainCondition_of_uncountable_isolated
    {X ι : Type*} [TopologicalSpace X] [Uncountable ι] {f : ι → X}
    (hf : Function.Injective f) (ho : ∀ i, IsOpen ({f i} : Set X)) :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let U : ι → Set X := fun i ↦ {f i}
  have hinj : Function.Injective U := fun i j h ↦ hf (singleton_injective h)
  intro h
  have hc : (range U).Countable := h _ (by
    rintro _ ⟨i, rfl⟩
    exact ⟨ho i, singleton_nonempty _⟩) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    apply disjoint_singleton.2
    intro heq
    exact hij (congrArg U (hf heq)))
  have hc' : (univ : Set ι).Countable :=
    countable_of_injective_of_countable_image hinj.injOn (by simpa using hc)
  exact not_countable_univ hc'

/-- A T₁ P-space with infinitely many isolated points is not pseudocompact. -/
theorem PSpace.not_pseudocompactSpace_of_isolated_sequence
    {X : Type*} [TopologicalSpace X] [PSpace X] [T1Space X] {f : ℕ → X}
    (hf : Function.Injective f) (ho : ∀ n, IsOpen ({f n} : Set X)) :
    ¬PseudocompactSpace X := by
  apply not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
    (infinite_range_of_injective hf) (PSpace.isClosed_of_countable (countable_range f))
  rintro _ ⟨n, rfl⟩
  exact ho n

end TopologyByExample

namespace TopologyByExample.MisraE0

instance : ScatteredSpace MisraE0 := by
  refine ⟨fun S hS ↦ eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_⟩
  have hcell (s : Bool) (α β : OmegaOne) (hc : cell s α β ∈ S) : False := by
    obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.1 (hS _ hc) _
      ((isOpen_singleton_cell s α β).mem_nhds (mem_singleton _))
    exact hne hy
  cases z with
  | cell s α β => exact hcell s α β hz
  | row α =>
    obtain ⟨y, ⟨hy, hyS⟩, hne⟩ := accPt_iff_nhds.1 (hS _ hz) _
      ((isOpen_rowNhd α).mem_nhds (by simp [rowNhd]))
    cases y with
    | apex s => simp [rowNhd] at hy
    | row γ => exact hne (congrArg row (by simpa [rowNhd] using hy))
    | cell s γ β => exact hcell s γ β hyS
  | apex s =>
    obtain ⟨y, ⟨hy, hyS⟩, hne⟩ := accPt_iff_nhds.1 (hS _ hz) _
      ((isOpen_apexNhd s ⊥).mem_nhds (by simp [apexNhd]))
    cases y with
    | apex t => exact hne (congrArg apex (by simpa [apexNhd] using hy))
    | row α => simp [apexNhd] at hy
    | cell t α β => exact hcell t α β hyS

/-- The row coordinate of a non-apex point; the value at an apex is immaterial. -/
noncomputable def rowIndex : MisraE0 → OmegaOne
  | apex _ => ⊥
  | row α => α
  | cell _ α _ => α

/-- Membership in a whole-row neighbourhood determines the row index. -/
theorem rowIndex_eq_of_mem_rowNhd {x : MisraE0} {α : OmegaOne} (h : x ∈ rowNhd α) :
    rowIndex x = α := by
  cases x with
  | apex s => simp [rowNhd] at h
  | row γ => simpa [rowIndex, rowNhd] using h
  | cell s γ β =>
    cases s <;> simpa [rowIndex, rowNhd] using h

/-- Refine a chosen neighbourhood according to the type of its point. -/
def coverPart (u : MisraE0 → Set MisraE0) : MisraE0 → Set MisraE0
  | apex s => u (apex s)
  | row α => u (row α) ∩ rowNhd α
  | cell s α β => {cell s α β}

/-- Each point meets only finitely many of these neighbourhood refinements. -/
theorem finite_coverPart_support (u : MisraE0 → Set MisraE0) (x : MisraE0) :
    {y | x ∈ coverPart u y}.Finite := by
  apply (show ({apex false, apex true, row (rowIndex x), x} : Set MisraE0).Finite by
    exact (finite_singleton x).insert _ |>.insert _ |>.insert _).subset
  intro y hy
  cases y with
  | apex s => cases s <;> simp
  | row α =>
    have heq := rowIndex_eq_of_mem_rowNhd hy.2
    simp [heq]
  | cell s α β =>
    have heq : x = cell s α β := hy
    simp [heq]

instance : MetacompactSpace MisraE0 := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcover (x : MisraE0) : ∃ u ∈ U, x ∈ u := mem_sUnion.1 (hU ▸ mem_univ x)
  choose u hu hxu using hcover
  refine ⟨range (coverPart u), ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    cases x with
    | apex s => exact hUo _ (hu _)
    | row α => exact (hUo _ (hu _)).inter (isOpen_rowNhd α)
    | cell s α β => exact isOpen_singleton_cell s α β
  · apply eq_univ_of_forall
    intro x
    refine mem_sUnion.2 ⟨coverPart u x, mem_range_self x, ?_⟩
    cases x with
    | apex s => exact hxu _
    | row α => exact ⟨hxu _, by simp [rowNhd]⟩
    | cell s α β => exact mem_singleton _
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_coverPart_support u x).image (coverPart u)).subset
    rintro _ ⟨⟨V, ⟨y, rfl⟩⟩, hx, rfl⟩
    exact ⟨y, hx, rfl⟩
  · rintro _ ⟨x, rfl⟩
    refine ⟨u x, hu x, ?_⟩
    cases x with
    | apex s => exact subset_rfl
    | row α => exact inter_subset_left
    | cell s α β => exact singleton_subset_iff.2 (hxu _)

/-- The isolated cells of one fixed row already violate the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_uncountable_isolated
    (f := cell false ⊥) (fun _ _ h ↦ (cell.inj h).2.2)
    (isOpen_singleton_cell false ⊥)

/-- A countable closed set of isolated cells witnesses failure of pseudocompactness. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace MisraE0 := by
  let e := Infinite.natEmbedding OmegaOne
  apply PSpace.not_pseudocompactSpace_of_isolated_sequence (f := fun n ↦ cell false ⊥ (e n))
  · intro m n h
    exact e.injective (cell.inj h).2.2
  · exact fun n ↦ isOpen_singleton_cell false ⊥ (e n)

end TopologyByExample.MisraE0

namespace TopologyByExample.MisraSubspace

instance : ScatteredSpace MisraSubspace :=
  ScatteredSpace.of_injective (f := (Subtype.val : MisraSubspace → MisraE0))
    Subtype.val_injective continuous_subtypeVal

instance : MetacompactSpace MisraSubspace := by
  have h : IsClosedEmbedding (Subtype.val : MisraSubspace → MisraE0) :=
    MisraE0.isClosed_keep.isClosedEmbedding_subtypeVal
  exact h.metacompactSpace

/-- Every retained cell is isolated in the subspace. -/
theorem isOpen_singleton_cell (α β : OmegaOne) : IsOpen ({cell α β} : Set MisraSubspace) := by
  have heq : (Subtype.val : MisraSubspace → MisraE0) ⁻¹' {MisraE0.cell false α β} =
      {cell α β} := by
    ext x
    change x.val = MisraE0.cell false α β ↔ x = cell α β
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  exact heq ▸ (MisraE0.isOpen_singleton_cell false α β).preimage
    (continuous_subtypeVal : Continuous (Subtype.val : MisraSubspace → MisraE0))

/-- The retained isolated cells violate the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set MisraSubspace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  apply not_countableChainCondition_of_uncountable_isolated (f := cell ⊥)
  · intro β γ h
    exact (MisraE0.cell.inj (congrArg Subtype.val h)).2.2
  · exact isOpen_singleton_cell ⊥

/-- The retained countable isolated sequence also witnesses failure of pseudocompactness. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace MisraSubspace := by
  let e := Infinite.natEmbedding OmegaOne
  apply PSpace.not_pseudocompactSpace_of_isolated_sequence (f := fun n ↦ cell ⊥ (e n))
  · intro m n h
    exact e.injective (MisraE0.cell.inj (congrArg Subtype.val h)).2.2
  · exact fun n ↦ isOpen_singleton_cell ⊥ (e n)

/-- Splitting an uncountable row into two uncountable sets obstructs extremal disconnectedness. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected MisraSubspace := by
  classical
  have he : Cardinal.mk (Bool × OmegaOne) = Cardinal.mk OmegaOne := by
    open Cardinal in
      rw [mk_prod, lift_id, lift_id, mk_bool, OrdinalCardinalities.omegaOne, mul_comm]
      exact mul_eq_left (aleph0_le_aleph _)
        ((natCast_le_aleph0 (n := 2)).trans (aleph0_le_aleph _)) (by norm_num)
  let e : Bool × OmegaOne ≃ OmegaOne := Classical.choice (Cardinal.eq.mp he)
  let U : Bool → Set MisraSubspace := fun s ↦ range (fun β ↦ cell ⊥ (e (s, β)))
  have hUo : ∀ s, IsOpen (U s) := by
    intro s
    change IsOpen (range (fun β ↦ cell ⊥ (e (s, β))))
    rw [range_eq_iUnion]
    exact isOpen_iUnion (fun β ↦ isOpen_singleton_cell _ _)
  have hr : ∀ s, row ⊥ ∈ closure (U s) := by
    intro s
    apply mem_closure_iff.2
    intro V hV hrV
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    have hc := hW.1 ⊥ hrV false
    have hex : ∃ β, MisraE0.cell false ⊥ (e (s, β)) ∈ W := by
      by_contra! hn
      have hi : Function.Injective (fun β : OmegaOne ↦ e (s, β)) := by
        intro β γ h
        exact (Prod.mk.inj (e.injective h)).2
      have hcount : (range (fun β : OmegaOne ↦ e (s, β))).Countable :=
        Set.Countable.mono (by rintro _ ⟨β, rfl⟩; exact hn β) hc
      exact not_countable_univ (countable_of_injective_of_countable_image hi.injOn
        (by simpa using hcount))
    obtain ⟨β, hβ⟩ := hex
    exact ⟨cell ⊥ (e (s, β)), hβ, mem_range_self β⟩
  have hd : Disjoint (U false) (U true) := by
    apply disjoint_left.2
    rintro x ⟨β, rfl⟩ ⟨γ, h⟩
    have hc := (MisraE0.cell.inj (congrArg Subtype.val h)).2.2
    have hs := (Prod.mk.inj (e.injective hc)).1
    exact Bool.noConfusion hs
  intro h
  let := h
  exact (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd
    (hUo false) (hUo true)).le_bot ⟨hr false, hr true⟩

end TopologyByExample.MisraSubspace
end

/-! ## Point-finite families in Misra attachments -/

section
open Set Topology

namespace TopologyByExample.MisraAttachment

/-- Extending a point-finite indexed family by apex tails preserves point finiteness. -/
theorem finite_tailPatch_support {X ι κ : Type*} (t : ι → Bool → X)
    (U : κ → Set X) (hU : ∀ x, {j | x ∈ U j}.Finite) (δ : OmegaOne) (z : Space t) :
    {j | z ∈ (tailPatch t (U j) δ).set}.Finite := by
  induction z using Quot.inductionOn with
  | h z =>
    cases z with
    | inl x => exact hU x
    | inr p =>
      apply ((hU (t p.1 false)).union (hU (t p.1 true))).subset
      intro j hj
      obtain ⟨s, hs, _⟩ := mem_iUnion₂.1 hj
      cases s
      · exact Or.inl hs
      · exact Or.inr hs

/-- A cover piece at a fresh point, with the two apex pieces omitted. -/
def freshPart (u : MisraE0 → Set MisraE0) : MisraE0 → Set MisraE0
  | .apex _ => ∅
  | .row α => u (.row α) ∩ MisraE0.rowNhd α
  | .cell s α β => {MisraE0.cell s α β}

/-- No fresh cover piece contains either apex. -/
theorem apex_notMem_freshPart (u : MisraE0 → Set MisraE0) (x : MisraE0) (s : Bool) :
    MisraE0.apex s ∉ freshPart u x := by
  cases x <;> simp [freshPart, MisraE0.rowNhd]

/-- Open selected neighbourhoods give open fresh cover pieces. -/
theorem isOpen_freshPart (u : MisraE0 → Set MisraE0) (hu : ∀ x, IsOpen (u x))
    (x : MisraE0) : IsOpen (freshPart u x) := by
  cases x with
  | apex s => exact isOpen_empty
  | row α => exact (hu _).inter (MisraE0.isOpen_rowNhd α)
  | cell s α β => exact MisraE0.isOpen_singleton_cell s α β

/-- Each non-apex point belongs to the fresh piece assigned to it. -/
theorem mem_freshPart (u : MisraE0 → Set MisraE0) (hu : ∀ x, x ∈ u x)
    (x : MisraE0) (hx : ∀ s, x ≠ MisraE0.apex s) : x ∈ freshPart u x := by
  cases x with
  | apex s => exact False.elim (hx s rfl)
  | row α => exact ⟨hu _, by simp [MisraE0.rowNhd]⟩
  | cell s α β => exact mem_singleton _

/-- Fresh pieces refine the selected neighbourhoods. -/
theorem freshPart_subset (u : MisraE0 → Set MisraE0) (hu : ∀ x, x ∈ u x)
    (x : MisraE0) : freshPart u x ⊆ u x := by
  cases x with
  | apex s => exact empty_subset _
  | row α => exact inter_subset_left
  | cell s α β => exact singleton_subset_iff.2 (hu _)

/-- Fresh cover pieces form a point-finite indexed family. -/
theorem finite_freshPart_support (u : MisraE0 → Set MisraE0) (x : MisraE0) :
    {y | x ∈ freshPart u y}.Finite := by
  apply (MisraE0.finite_coverPart_support u x).subset
  intro y hy
  cases y with
  | apex s => exact False.elim hy
  | row α => exact hy
  | cell s α β => exact hy

/-- Descend a chosen fresh cover piece in one attached copy. -/
noncomputable def freshPatch {X ι : Type*} (t : ι → Bool → X)
    (u : ι → MisraE0 → Set MisraE0) (i : ι) (x : MisraE0) : Patch t :=
  singlePatch t i (freshPart (u i) x) (apex_notMem_freshPart (u i) x)

/-- Every descended fresh cover piece is open when the selected neighbourhoods are open. -/
theorem isOpen_freshPatch {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X)
    (u : ι → MisraE0 → Set MisraE0) (hu : ∀ i x, IsOpen (u i x)) (i : ι) (x : MisraE0) :
    IsOpen (freshPatch t u i x).set := by
  classical
  apply Patch.isOpen _ isOpen_empty
  intro j
  by_cases hj : j = i
  · subst j
    simpa [freshPatch, singlePatch] using isOpen_freshPart (u i) (hu i) x
  · simp [freshPatch, singlePatch, hj]

/-- Fresh cover pieces in all copies together are point finite in the adjunction. -/
theorem finite_freshPatch_support {X ι : Type*} (t : ι → Bool → X)
    (u : ι → MisraE0 → Set MisraE0) (z : Space t) :
    {p : ι × MisraE0 | z ∈ (freshPatch t u p.1 p.2).set}.Finite := by
  classical
  induction z using Quot.inductionOn with
  | h z =>
    cases z with
    | inl x =>
      have he : {p : ι × MisraE0 | base t x ∈ (freshPatch t u p.1 p.2).set} = ∅ := by
        ext p
        rfl
      change {p : ι × MisraE0 | base t x ∈ (freshPatch t u p.1 p.2).set}.Finite
      rw [he]
      exact finite_empty
    | inr q =>
      apply ((finite_freshPart_support (u q.1) q.2).image (Prod.mk q.1)).subset
      rintro ⟨i, x⟩ hx
      change q.2 ∈ (freshPatch t u i x).fresh q.1 at hx
      by_cases hi : q.1 = i
      · subst i
        exact ⟨x, by simpa [freshPatch, singlePatch] using hx, rfl⟩
      · simp [freshPatch, singlePatch, hi] at hx

end TopologyByExample.MisraAttachment

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Iterated tail extension preserves point finiteness. -/
theorem finite_forward_support {κ : Type*} {n m : ℕ} (h : n ≤ m)
    (U : κ → Set (Stage n)) (hU : ∀ x, {i | x ∈ U i}.Finite) (x : Stage m) :
    {i | x ∈ forward h (U i)}.Finite := by
  induction m, h using Nat.le_induction with
  | base => simpa only [forward_self] using hU x
  | succ m h ih =>
    simp only [forward_succ h]
    exact finite_tailPatch_support allPairs (fun i ↦ forward h (U i)) ih ⊥ x

/-- Extending a point-finite family from a finite stage preserves point finiteness in the limit. -/
theorem finite_limitSet_support {κ : Type*} (n : ℕ) (U : κ → Set (Stage n))
    (hU : ∀ x, {i | x ∈ U i}.Finite) (z : Limit) : {i | z ∈ limitSet n (U i)}.Finite := by
  induction z using Quot.inductionOn with
  | h p =>
    change {i | p.2 ∈ thread n (U i) p.1}.Finite
    by_cases h : n ≤ p.1
    · simpa only [thread, dite_eq_left h] using finite_forward_support h U hU p.2
    · simpa only [thread, dite_eq_right h, mem_preimage] using
        hU (advance (Nat.le_of_lt (Nat.lt_of_not_ge h)) p.2)

end TopologyByExample.MisraAllPairs
end

/-! ## Metacompactness of the all-pairs limit -/

section
open Set Topology

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Indices for neighbourhood pieces born at a given stage. -/
def Birth : ℕ → Type
  | 0 => MisraE0
  | n + 1 => (Stage n × Stage n) × MisraE0

/-- The point associated with a birth index. -/
def birthPoint : (n : ℕ) → Birth n → Stage n
  | 0 => id
  | _n + 1 => fun p ↦ copy allPairs p.1 p.2

/-- Fixed neighbourhood pieces, omitting the apex pieces at positive birth stages. -/
noncomputable def birthPiece : (n : ℕ) → Birth n → Set (Stage n)
  | 0 => MisraE0.coverPart (fun _ ↦ univ)
  | n + 1 => fun p ↦ (freshPatch (allPairs (X := Stage n)) (fun _ _ ↦ univ) p.1 p.2).set

/-- Every birth piece is open in its stage. -/
theorem isOpen_birthPiece (n : ℕ) (i : Birth n) : IsOpen (birthPiece n i) := by
  cases n with
  | zero =>
    cases i with
    | apex s => exact isOpen_univ
    | row α => exact isOpen_univ.inter (MisraE0.isOpen_rowNhd α)
    | cell s α β => exact MisraE0.isOpen_singleton_cell s α β
  | succ n => exact isOpen_freshPatch allPairs _ (fun _ _ ↦ isOpen_univ) i.1 i.2

/-- Birth pieces form a point-finite indexed family at each stage. -/
theorem finite_birthPiece_support (n : ℕ) (x : Stage n) :
    {i | x ∈ birthPiece n i}.Finite := by
  cases n with
  | zero => exact MisraE0.finite_coverPart_support _ x
  | succ n => exact finite_freshPatch_support allPairs _ x

/-- Positive-stage birth pieces contain no point of the preceding stage. -/
theorem step_notMem_birthPiece (n : ℕ) (i : Birth (n + 1)) (x : Stage n) :
    step n x ∉ birthPiece (n + 1) i := notMem_empty x

/-- A subset avoiding the preceding stage has a limit extension avoiding all earlier stages. -/
theorem notMem_limitSet_of_old_trace_empty {n m : ℕ} (h : m ≤ n)
    {U : Set (Stage (n + 1))} (hU : ∀ x, step n x ∉ U) (x : Stage m) :
    toLimit m x ∉ limitSet (n + 1) U := by
  intro hx
  have he : toLimit (n + 1) (step n (advance h x)) = toLimit m x :=
    (toLimit_step n (advance h x)).symm.trans (toLimit_advance h x)
  have hm : step n (advance h x) ∈ toLimit (n + 1) ⁻¹' limitSet (n + 1) U := by
    change toLimit (n + 1) (step n (advance h x)) ∈ limitSet (n + 1) U
    rwa [he]
  rw [preimage_limitSet_self] at hm
  exact hU _ hm

/-- A point represented at stage m belongs to no extension born after m. -/
theorem notMem_later_birthPiece {m n : ℕ} (h : m < n) (i : Birth n) (x : Stage m) :
    toLimit m x ∉ limitSet n (birthPiece n i) := by
  cases n with
  | zero => omega
  | succ n =>
    exact notMem_limitSet_of_old_trace_empty (n := n) (m := m) (by omega)
      (step_notMem_birthPiece n i) x

/-- All extended birth families together are point finite in the limit. -/
theorem finite_all_birth_support (z : Limit) :
    {p : Σ n, Birth n | z ∈ limitSet p.1 (birthPiece p.1 p.2)}.Finite := by
  obtain ⟨⟨m, x⟩, hx⟩ := Quot.exists_rep z
  change toLimit m x = z at hx
  have hf (n : ℕ) : {i | z ∈ limitSet n (birthPiece n i)}.Finite :=
    finite_limitSet_support n (birthPiece n) (finite_birthPiece_support n) z
  apply ((finite_Iic m).biUnion (fun n _ ↦ (hf n).image (Sigma.mk n))).subset
  rintro ⟨n, i⟩ hi
  have hn : n ≤ m := by
    by_contra hn
    exact notMem_later_birthPiece (Nat.lt_of_not_ge hn) i x (hx.symm ▸ hi)
  exact mem_iUnion₂.2 ⟨n, hn, ⟨i, hi, rfl⟩⟩

/-- Every limit point is the centre of a birth piece containing it. -/
theorem exists_birth_centre (z : Limit) :
    ∃ n, ∃ i : Birth n, toLimit n (birthPoint n i) = z ∧ birthPoint n i ∈ birthPiece n i := by
  have hs (n : ℕ) (x : Stage n) :
      ∃ k, ∃ i : Birth k, toLimit k (birthPoint k i) = toLimit n x ∧
        birthPoint k i ∈ birthPiece k i := by
    induction n with
    | zero =>
      refine ⟨0, x, rfl, ?_⟩
      cases x with
      | apex s => exact mem_univ _
      | row α =>
        refine ⟨mem_univ _, ?_⟩
        change MisraE0.row α ∈ MisraE0.rowNhd α
        simp [MisraE0.rowNhd]
      | cell s α β => exact mem_singleton _
    | succ n ih =>
      rcases base_or_new allPairs x with ⟨y, rfl⟩ | ⟨i, y, hy, rfl⟩
      · obtain ⟨k, i, hi, hmem⟩ := ih y
        exact ⟨k, i, hi.trans (toLimit_step n y), hmem⟩
      · refine ⟨n + 1, (i, y), rfl, ?_⟩
        change copy allPairs i y ∈ (freshPatch allPairs (fun _ _ ↦ univ) i y).set
        classical
        simpa [freshPatch, singlePatch] using mem_freshPart (fun _ ↦ univ) (fun _ ↦ mem_univ _) y hy
  induction z using Quot.inductionOn with
  | h p => exact hs p.1 p.2

/-- The fixed birth pieces yield point-finite refinements of arbitrary open covers. -/
instance : MetacompactSpace Limit := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcover (z : Limit) : ∃ u ∈ U, z ∈ u := mem_sUnion.1 (hU ▸ mem_univ z)
  choose u hu hzu using hcover
  let F (p : Σ n, Birth n) : Set Limit :=
    limitSet p.1 (birthPiece p.1 p.2) ∩ u (toLimit p.1 (birthPoint p.1 p.2))
  refine ⟨range F, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (isOpen_limitSet p.1 (isOpen_birthPiece p.1 p.2)).inter (hUo _ (hu _))
  · apply eq_univ_of_forall
    intro z
    obtain ⟨n, i, hi, hmem⟩ := exists_birth_centre z
    refine mem_sUnion.2 ⟨F ⟨n, i⟩, mem_range_self _, ?_⟩
    change z ∈ limitSet n (birthPiece n i) ∩ u (toLimit n (birthPoint n i))
    rw [← hi]
    refine ⟨?_, hzu _⟩
    change birthPoint n i ∈ toLimit n ⁻¹' limitSet n (birthPiece n i)
    exact (preimage_limitSet_self n (birthPiece n i)).symm ▸ hmem
  · intro z
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_all_birth_support z).image F).subset
    rintro _ ⟨⟨V, ⟨p, rfl⟩⟩, hz, rfl⟩
    exact ⟨p, hz.1, rfl⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨u _, hu _, inter_subset_right⟩

end TopologyByExample.MisraAllPairs
end

end

end _Consolidated_009
