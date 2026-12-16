/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.CWComplex.Classical.Subcomplex
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Order.IsLUB
public import TopologyByExample.Spaces.CWComplexes.Bundle02
public import TopologyByExample.Spaces.CWComplexes.Bundle04
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.RealAndMetric.Bundle12
import all TopologyByExample.Spaces.RealAndMetric.Bundle12
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CWComplexes.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle04
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle14
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle02

/-!
# `TopologyByExample.Spaces.CWComplexes.Bundle05`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.GoodManifoldPart04
section _Consolidated_001

/-!
# Good's manifold and Prüfer-attached spaces (part 4)

Consolidated module combining the following components:
- `GoodManifoldStripClub`: Club sections of closed long-strip sets
- `GoodManifoldStripNormal`: Normality of the open long strip and its lower bands
- `GoodManifoldStripTail`: A uniform height bound from ordinal vertical sections
- `GoodManifoldNormal`: Normality from the controlled surface construction
- `GoodManifoldGlobalControl`: Global controls from the constructed local stages
- `GoodManifoldStudy`: The connectedness and separation profile of a controlled Good surface
- `PrueferCorridorNative`: Native coordinates for the controlled slit placement
- `PrueferCorridorNativeLimits`: Boundary limits in the native strip chart
- `PrueferCorridorPlacement`: Quantitative placement of whole envelopes in the native strip
- `PrueferAttachmentNative`: The slit attachment in native old-stage coordinates

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Club sections of closed long-strip sets -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

/-- The well-order supplies its least element for the local order-topology argument. -/
local instance : OrderBot Index := WellFoundedLT.toOrderBot Index

/-- Countable bounded ordinal subsets have their ordinal suprema. -/
local instance : ConditionallyCompleteLinearOrderBot Index :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot Index

/-- This module uses the order topology only to prove the club projection lemma. -/
local instance : TopologicalSpace Index := Preorder.topology Index

local instance : OrderTopology Index := ⟨rfl⟩

private theorem continuous_cut : Continuous cut :=
  LongRay.continuous_ofOmegaOne.comp indexEquiv.toHomeomorph.continuous

/-- An unbounded closed subset of the long ray meets cofinally many ordinal cuts. -/
theorem isCofinal_cut_preimage {A : Set LongRay} (hAc : IsClosed A) (hA : ¬BddAbove A) :
    IsCofinal (cut ⁻¹' A) := by
  have hAcf := not_bddAbove_iff_isCofinal.1 hA
  choose x hxA hcx using fun a : Index ↦ hAcf (cut a)
  intro b
  let t : ℕ → Index := Nat.rec b fun _ a ↦ next (indexEquiv.symm (ofLex (x a)).1)
  have htstep (n : ℕ) : x (t n) < cut (t (n + 1)) := by
    change x (t n) < cut (next (indexEquiv.symm (ofLex (x (t n))).1))
    simpa only [cut, next, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ (x (t n))
  obtain ⟨d, hd⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range t)
  have htb : BddAbove (range t) := ⟨d, fun a ha ↦ (hd ha).le⟩
  let a : Index := sSup (range t)
  have hsup : IsLUB (range t) a := isLUB_csSup (range_nonempty t) htb
  have hcut : IsLUB (range (fun n ↦ cut (t n))) (cut a) := by
    change IsLUB (range (cut ∘ t)) (cut a)
    rw [Set.range_comp]
    exact hsup.isLUB_of_tendsto (strictMono_cut.monotone.monotoneOn (range t)) (range_nonempty t)
      continuous_cut.continuousAt.continuousWithinAt
  have hxSup : IsLUB (range (fun n ↦ x (t n))) (cut a) := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact (htstep n).le.trans (hcut.1 (mem_range_self (n + 1)))
    · intro z hz
      apply hcut.2
      rintro _ ⟨n, rfl⟩
      exact (hcx (t n)).trans (hz (mem_range_self n))
  refine ⟨a, ?_, hsup.1 (mem_range_self 0)⟩
  exact hAc.closure_subset (closure_mono (by
    rintro _ ⟨n, rfl⟩
    exact hxA (t n)) (hxSup.mem_closure (range_nonempty _)))

/-- Closed unbounded long-ray sets have a club of ordinal sections. -/
theorem isClub_cut_preimage {A : Set LongRay} (hAc : IsClosed A) (hA : ¬BddAbove A) :
    IsClub (cut ⁻¹' A) where
  dirSupClosed := by
    intro B hBA hB _ a ha
    exact (hAc.preimage continuous_cut).closure_subset
      (closure_mono hBA (ha.mem_closure hB))
  isCofinal := isCofinal_cut_preimage hAc hA

/-- A closed set with compact vertical factor and unbounded projection meets a club of
positive ordinal vertical sections. -/
theorem exists_club_sections {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    {C : Set (OpenLongRay × Y)} (hC : IsClosed C) (hCu : ¬BddAbove (Prod.fst '' C)) :
    ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ y : Y, (positiveCut ⟨a, ha⟩, y) ∈ C := by
  let A : Set OpenLongRay := Prod.fst '' C
  have hAc : IsClosed A := isClosedMap_fst_of_compactSpace C hC
  let B : Set LongRay := closure (Subtype.val '' A)
  have hBu : ¬BddAbove B := by
    rintro ⟨b, hb⟩
    obtain ⟨c, hbc⟩ := exists_gt b
    apply hCu
    refine ⟨⟨c, bot_le.trans_lt hbc⟩, fun x hx ↦ ?_⟩
    exact (hb (subset_closure (mem_image_of_mem Subtype.val hx))).trans hbc.le
  refine ⟨cut ⁻¹' B, isClub_cut_preimage isClosed_closure hBu, ?_⟩
  intro a ha hapos
  have hx : positiveCut ⟨a, hapos⟩ ∈ closure A := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact ha
  obtain ⟨p, hp, hpa⟩ := hAc.closure_subset hx
  refine ⟨p.2, ?_⟩
  simpa only [← hpa, Prod.eta] using hp

/-- Some compact vertical part retains an unbounded projection when the factor is
sigma compact. -/
theorem exists_compact_unbounded_projection {Y : Type*} [TopologicalSpace Y]
    [SigmaCompactSpace Y] (C : Set (OpenLongRay × Y)) (hCu : ¬BddAbove (Prod.fst '' C)) :
    ∃ K : Set Y, IsCompact K ∧ ¬BddAbove (Prod.fst '' {p ∈ C | p.2 ∈ K}) := by
  obtain ⟨K, hKc, hKcover⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  by_contra! h
  choose b hb using fun n ↦ h (K n) (hKc n)
  obtain ⟨d, hd⟩ := OpenLongRay.bddAbove_of_countable (countable_range b)
  apply hCu
  refine ⟨d, ?_⟩
  rintro x ⟨p, hp, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ p.2)
  exact (hb n ⟨p, ⟨hp, hn⟩, rfl⟩).trans (hd (mem_range_self n))

/-- The club-section conclusion holds for any sigma-compact vertical factor. -/
theorem exists_club_sections_sigmaCompact {Y : Type*} [TopologicalSpace Y]
    [SigmaCompactSpace Y] {C : Set (OpenLongRay × Y)}
    (hC : IsClosed C) (hCu : ¬BddAbove (Prod.fst '' C)) :
    ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ y : Y, (positiveCut ⟨a, ha⟩, y) ∈ C := by
  obtain ⟨K, hKc, hKu⟩ := exists_compact_unbounded_projection C hCu
  let : CompactSpace K := isCompact_iff_compactSpace.1 hKc
  let f : OpenLongRay × K → OpenLongRay × Y := fun p ↦ (p.1, p.2.val)
  have hf : Continuous f := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  have hproj : Prod.fst '' (f ⁻¹' C) = Prod.fst '' {p ∈ C | p.2 ∈ K} := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨f p, ⟨hp, p.2.property⟩, rfl⟩
    · rintro ⟨p, ⟨hp, hpK⟩, rfl⟩
      exact ⟨(p.1, ⟨p.2, hpK⟩), hp, rfl⟩
  obtain ⟨D, hD, hDC⟩ := exists_club_sections (hC.preimage hf) (hproj.symm ▸ hKu)
  refine ⟨D, hD, ?_⟩
  intro a ha hapos
  obtain ⟨y, hy⟩ := hDC a ha hapos
  exact ⟨y.val, hy⟩

end TopologyByExample.GoodManifold
end

/-! ## Normality of the open long strip and its lower bands -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample
namespace GoodManifold

/-- The open long strip is normal. -/
theorem normalSpace_strip : NormalSpace Strip := by
  let : NormalSpace (OpenLongRay × ℝ) := normalSpace_prod_real_of_countablyParacompactSpace
  exact ((Homeomorph.refl OpenLongRay).prodCongr
    (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one)).isClosedEmbedding.normalSpace

/-- Every closed lower height band of the open long strip is normal. -/
theorem normalSpace_strip_lower_band (c : ℝ) :
    NormalSpace {p : Strip // (p.2 : ℝ) ≤ c} := by
  let := normalSpace_strip
  have h : IsClosed {p : Strip | (p.2 : ℝ) ≤ c} :=
    isClosed_le (continuous_subtypeVal.comp continuous_snd) continuous_const
  exact h.isClosedEmbedding_subtypeVal.normalSpace

end GoodManifold

end TopologyByExample
end

/-! ## A uniform height bound from ordinal vertical sections -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Reinterpret the upper portion of the unit interval as an interval in its own right. -/
def upperStripMap (q : ℝ) (hq : 0 < q) (p : OpenLongRay × Ioo q 1) : Strip :=
  (p.1, ⟨p.2.val, hq.trans p.2.property.1, p.2.property.2⟩)

/-- The upper-strip inclusion preserves the product topology. -/
theorem continuous_upperStripMap (q : ℝ) (hq : 0 < q) : Continuous (upperStripMap q hq) :=
  continuous_fst.prodMk ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)

/-- Unbounded intersection with an upper strip gives a club of vertical sections there. -/
theorem exists_club_sections_above {C : Set Strip} (hC : IsClosed C) (q : ℝ) (hq : 0 < q)
    (hCu : ¬BddAbove (Prod.fst '' {p ∈ C | q < (p.2 : ℝ)})) :
    ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ r : Ioo (0 : ℝ) 1, q < (r : ℝ) ∧ (positiveCut ⟨a, ha⟩, r) ∈ C := by
  let : LocallyCompactSpace (Ioo q 1) := isOpen_Ioo.locallyCompactSpace
  let f := upperStripMap q hq
  have hproj : Prod.fst '' (f ⁻¹' C) = Prod.fst '' {p ∈ C | q < (p.2 : ℝ)} := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨f p, ⟨hp, p.2.property.1⟩, rfl⟩
    · rintro ⟨p, ⟨hp, hqp⟩, rfl⟩
      exact ⟨(p.1, ⟨p.2.val, hqp, p.2.property.2⟩), hp, rfl⟩
  obtain ⟨D, hD, hDC⟩ := exists_club_sections_sigmaCompact
    (hC.preimage (continuous_upperStripMap q hq)) (hproj.symm ▸ hCu)
  refine ⟨D, hD, ?_⟩
  intro a ha hapos
  obtain ⟨r, hr⟩ := hDC a ha hapos
  exact ⟨⟨r.val, hq.trans r.property.1, r.property.2⟩, r.property.1, hr⟩

/-- Avoiding a final part of each sufficiently late ordinal vertical forces a bounded
projection above some fixed height. -/
theorem exists_bounded_high_projection {C : Set Strip} (hC : IsClosed C)
    (havoid : ∃ b : Index, ∀ a : PositiveIndex, b < a.val →
      ∃ c : ℝ, c < 1 ∧ ∀ r : Ioo (0 : ℝ) 1, c < (r : ℝ) → (positiveCut a, r) ∉ C) :
    ∃ c : ℝ, 0 < c ∧ c < 1 ∧ BddAbove (Prod.fst '' {p ∈ C | c < (p.2 : ℝ)}) := by
  by_contra! hu
  let Q := Ioo (0 : ℚ) 1
  have hclubs (q : Q) : ∃ D : Set Index, IsClub D ∧ ∀ a ∈ D, ∀ ha : zero < a,
      ∃ r : Ioo (0 : ℝ) 1, (q.val : ℝ) < (r : ℝ) ∧ (positiveCut ⟨a, ha⟩, r) ∈ C := by
    have hq0 : 0 < (q.val : ℝ) := by exact_mod_cast q.property.1
    have hq1 : (q.val : ℝ) < 1 := by exact_mod_cast q.property.2
    exact exists_club_sections_above hC q.val hq0 (hu q.val hq0 hq1)
  choose D hD hDC using hclubs
  have hAll : IsClub (⋂ q : Q, D q) :=
    IsClub.iInter_of_countable omegaOne_cof_ne_aleph0 hD
  obtain ⟨b, hb⟩ := havoid
  obtain ⟨a, ha, hga⟩ := hAll.isCofinal (next (max zero b))
  have hapos : zero < a := (le_max_left zero b).trans_lt ((lt_next _).trans_le hga)
  have hba : b < a := (le_max_right zero b).trans_lt ((lt_next _).trans_le hga)
  obtain ⟨c, hc, hcC⟩ := hb ⟨a, hapos⟩ hba
  obtain ⟨q, hqlo, hqhi⟩ := exists_rat_btwn (max_lt hc (zero_lt_one : (0 : ℝ) < 1))
  have hq0 : (0 : ℚ) < q := by exact_mod_cast (le_max_right c 0).trans_lt hqlo
  have hq1 : q < (1 : ℚ) := by exact_mod_cast hqhi
  obtain ⟨r, hrq, hrC⟩ := hDC ⟨q, hq0, hq1⟩ a (mem_iInter.1 ha _) hapos
  exact hcC r (((le_max_left c 0).trans_lt hqlo).trans hrq) hrC

/-- The closed strip set lies in a bounded ordinal cut together with a lower height band. -/
theorem strip_tail_bound {C : Set Strip} (hC : IsClosed C)
    (havoid : ∃ b : Index, ∀ a : PositiveIndex, b < a.val →
      ∃ c : ℝ, c < 1 ∧ ∀ r : Ioo (0 : ℝ) 1, c < (r : ℝ) → (positiveCut a, r) ∉ C) :
    ∃ b : Index, ∃ c : ℝ, 0 < c ∧ c < 1 ∧
      ∀ p ∈ C, p.1.val ≤ cut b ∨ (p.2 : ℝ) ≤ c := by
  obtain ⟨c, hc0, hc1, d, hd⟩ := exists_bounded_high_projection hC havoid
  let b := next (indexEquiv.symm (ofLex d.val).1)
  have hdb : d.val < cut b := by
    simpa only [b, cut, next, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ d.val
  refine ⟨b, c, hc0, hc1, ?_⟩
  intro p hp
  by_cases hpc : (p.2 : ℝ) ≤ c
  · exact Or.inr hpc
  · exact Or.inl ((show p.1.val ≤ d.val from
      hd ⟨p, ⟨hp, lt_of_not_ge hpc⟩, rfl⟩).trans hdb.le)

end TopologyByExample.GoodManifold
end

/-! ## Normality from the controlled surface construction -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}

/-- The concrete topological controls retained by the completed stage construction. -/
structure SurfaceControl (D : StageData) (P : OriginProfile G S) : Prop
    extends OriginStageData D P where
  /-- The original strip remains open with its usual topology. -/
  stripEmbedding : @IsOpenEmbedding Strip D.Space inferInstance inferInstance stripPoint
  /-- Collapsing each inserted fibre to its top-edge point is continuous. -/
  blowdownContinuous : @Continuous D.Space (LongRay × Ioc (0 : ℝ) 1)
    inferInstance inferInstance blowdown
  /-- Approaching height one on the central vertical converges to the inserted origin. -/
  verticalLimit : ∀ a : PositiveIndex,
    Tendsto (fun r : Ioo (0 : ℝ) 1 ↦ (stripPoint (positiveCut a, r) : D.Space)) atTop
      (@nhds D.Space inferInstance (origin a))
  /-- Every fixed compact portion of the selected old fibres eventually lies near the new origin. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ @nhds D.Space inferInstance (origin (positiveLimit G a)), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (fun t : Fibre ↦ (fibrePoint (positiveLadder G a j) t : D.Space)) '' K ⊆ U

namespace SurfaceControl

variable {D : StageData} {P : OriginProfile G S} (H : SurfaceControl D P)

include H

/-- The controlled fibres satisfy the abstract club-guessing interface. -/
def fibreControl : FibreControl P D.Space where
  point := fibrePoint
  continuousOrigin := H.toOriginStageData.continuous_originMap
  compactTail := H.compactTail

/-- The longitude is continuous in the constructed surface. -/
theorem continuous_longitude : @Continuous D.Space LongRay inferInstance inferInstance longitude :=
  H.blowdownContinuous.fst

/-- The height is continuous in the constructed surface. -/
theorem continuous_height : @Continuous D.Space ℝ inferInstance inferInstance height :=
  continuous_subtypeVal.comp H.blowdownContinuous.snd

/-- A closed longitude cut is a closed normal subspace of a plane stage. -/
theorem normalSpace_longitude_cut (b : Index) :
    NormalSpace {p : D.Space // longitude p ≤ cut b} := by
  let A : Set D.Space := {p | longitude p ≤ cut b}
  have hA : IsClosed A := isClosed_le H.continuous_longitude continuous_const
  have hAr : A ⊆ range (D.unionData.inclusion b) := by
    intro p hp
    exact ⟨⟨p, longitude_le_subset_stage b hp⟩, rfl⟩
  let : NormalSpace (D.Stage b) := (D.planeChart b).isClosedEmbedding.normalSpace
  let : NormalSpace (D.unionData.inclusion b ⁻¹' A) :=
    (hA.preimage (D.unionData.continuous_inclusion b)).isClosedEmbedding_subtypeVal.normalSpace
  let e := (D.unionData.isOpenEmbedding_inclusion b).isEmbedding.homeomorphOfSubsetRange hAr
  exact e.symm.isClosedEmbedding.normalSpace

/-- A closed band below height one is a closed normal part of the original strip. -/
theorem normalSpace_lower_band (c : ℝ) (hc : c < 1) :
    NormalSpace {p : D.Space // height p ≤ c} := by
  let A : Set D.Space := {p | height p ≤ c}
  have hAr : A ⊆ range (stripPoint : Strip → D.Space) := fun p hp ↦
    (height_lt_one_iff p).1 (hp.trans_lt hc)
  exact (Homeomorph.normalSpace_iff
    (H.stripEmbedding.isEmbedding.homeomorphOfSubsetRange hAr)).1 (normalSpace_strip_lower_band c)

/-- A closed set meeting only boundedly many fibres has a uniform height bound outside
another bounded longitude cut. -/
theorem closed_subset_cut_union_band {C : Set D.Space} (hC : IsClosed C)
    {b : Index} (hb : H.fibreControl.fibreIndices C ⊆ Iio b) :
    ∃ d : Index, ∃ c : ℝ, 0 < c ∧ c < 1 ∧
      C ⊆ {p | longitude p ≤ cut d} ∪ {p | height p ≤ c} := by
  have hCs : IsClosed ((stripPoint : Strip → D.Space) ⁻¹' C) :=
    hC.preimage H.stripEmbedding.continuous
  let : Nonempty (Ioo (0 : ℝ) 1) := ⟨⟨1 / 2, by constructor <;> norm_num⟩⟩
  have havoid : ∃ b : Index, ∀ a : PositiveIndex, b < a.val →
      ∃ c : ℝ, c < 1 ∧ ∀ r : Ioo (0 : ℝ) 1, c < (r : ℝ) →
        (positiveCut a, r) ∉ (stripPoint : Strip → D.Space) ⁻¹' C := by
    refine ⟨b, ?_⟩
    intro a hba
    have haC : (origin a : D.Space) ∉ C := by
      intro ha
      exact (not_lt_of_ge hba.le) (hb ⟨a.property, icoZero, ha⟩)
    obtain ⟨r, hr⟩ := eventually_atTop.1
      ((H.verticalLimit a) (hC.isOpen_compl.mem_nhds haC))
    exact ⟨r.val, r.property.2, fun t ht ↦ hr t (show r ≤ t from ht.le)⟩
  obtain ⟨d, c, hc0, hc1, htail⟩ := strip_tail_bound hCs havoid
  refine ⟨max d b, c, hc0, hc1, ?_⟩
  intro p hp
  cases p with
  | inl p =>
    rcases htail p hp with h | h
    · exact Or.inl (h.trans (strictMono_cut.monotone (le_max_left d b)))
    · exact Or.inr h
  | inr p =>
    have hpI : p.1.val ∈ H.fibreControl.fibreIndices C := ⟨p.1.property, p.2, hp⟩
    exact Or.inl (strictMono_cut.monotone ((hb hpI).le.trans (le_max_right d b)))

/-- Such a closed set has a closed normal neighbourhood. -/
theorem exists_closed_normal_neighbourhood {C : Set D.Space} (hC : IsClosed C)
    (hb : ∃ b : Index, H.fibreControl.fibreIndices C ⊆ Iio b) :
    ∃ A : Set D.Space, IsClosed A ∧ NormalSpace A ∧ C ⊆ interior A := by
  obtain ⟨b, hb⟩ := hb
  obtain ⟨d, c, _, hc1, hCD⟩ := H.closed_subset_cut_union_band hC hb
  let e : ℝ := (c + 1) / 2
  have hce : c < e := by dsimp [e]; linarith
  have he1 : e < 1 := by dsimp [e]; linarith
  let A : Set D.Space := {p | longitude p ≤ cut (next d)}
  let B : Set D.Space := {p | height p ≤ e}
  have hA : IsClosed A := isClosed_le H.continuous_longitude continuous_const
  have hB : IsClosed B := isClosed_le H.continuous_height continuous_const
  let : NormalSpace A := H.normalSpace_longitude_cut (next d)
  let : NormalSpace B := H.normalSpace_lower_band e he1
  refine ⟨A ∪ B, hA.union hB, normalSpace_closed_union hA hB, ?_⟩
  intro p hp
  apply subset_interior_union
  rcases hCD hp with hpA | hpB
  · apply Or.inl
    have hopen : IsOpen {q : D.Space | longitude q < cut (next d)} :=
      isOpen_lt H.continuous_longitude continuous_const
    have hsub : {q : D.Space | longitude q < cut (next d)} ⊆ A := by
      intro q hq
      exact (show longitude q < cut (next d) from hq).le
    exact interior_maximal hsub hopen
      (hpA.trans_lt (strictMono_cut (lt_next d)))
  · apply Or.inr
    have hopen : IsOpen {q : D.Space | height q < e} :=
      isOpen_lt H.continuous_height continuous_const
    have hsub : {q : D.Space | height q < e} ⊆ B := by
      intro q hq
      exact (show height q < e from hq).le
    exact interior_maximal hsub hopen (hpB.trans_lt hce)

/-- All the constructed controls together imply normality of the coherent surface. -/
theorem normalSpace : NormalSpace D.Space := by
  apply normalSpace_of_closed_normal_neighbourhoods
  intro C E hC hE hCE
  rcases H.fibreControl.bounded_fibres_of_disjoint_closed hC hE hCE with h | h
  · exact Or.inl (H.exists_closed_normal_neighbourhood hC h)
  · exact Or.inr (H.exists_closed_normal_neighbourhood hE h)

end SurfaceControl

end TopologyByExample.GoodManifold
end

/-! ## Global controls from the constructed local stages -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The standard inclusion of a bounded strip into the original long strip. -/
def boundedStripInStrip (a : Index) (p : BoundedStrip a) : Strip :=
  (⟨p.1.val, p.1.property.1⟩, p.2)

/-- Standard bounded strips are open subspaces of the original strip. -/
theorem isOpenEmbedding_boundedStripInStrip (a : Index) :
    IsOpenEmbedding (boundedStripInStrip a) := by
  have hs : Ioo (⊥ : LongRay) (cut (next a)) ⊆ Ioi (⊥ : LongRay) := fun _ hp ↦ hp.1
  exact (IsOpenEmbedding.inclusion hs (isOpen_Ioo.preimage continuous_subtypeVal)).prodMap
    IsOpenEmbedding.id

/-- Every original strip point belongs to a standard bounded strip. -/
theorem exists_boundedStrip (p : Strip) :
    ∃ a, ∃ q : BoundedStrip a, boundedStripInStrip a q = p := by
  obtain ⟨a, ha⟩ := mem_iUnion.1 (cover_stage.symm ▸ mem_univ (stripPoint p))
  exact ⟨a, (⟨p.1.val, p.1.property, ha⟩, p.2), rfl⟩

/-- The actual global stage data supplied by a coherent controlled topology family. -/
def controlledStageData (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (t : ∀ a : Index, TopologicalSpace (stage a)) (ht : ∀ a, LocalControl G S a (t a))
    (hc : ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
      (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩)) : StageData where
  topology := t
  chart a := Classical.choice (ht a).plane
  openEmbedding := hc

namespace LocalControl

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)
  (t : ∀ a : Index, TopologicalSpace (stage a)) (ht : ∀ a, LocalControl G S a (t a))
  (hc : ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
    (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩))

local notation "D" => controlledStageData G S t ht hc

/-- The literal original-strip map into the actual coherent surface. -/
def globalStrip (p : Strip) : (D).Space := stripPoint p

/-- The bounded strip maps are open embeddings into the actual global surface. -/
theorem global_bounded_strip (a : Index) :
    IsOpenEmbedding (globalStrip G S t ht hc ∘ boundedStripInStrip a) :=
  ((D).unionData.isOpenEmbedding_inclusion a).comp (ht a).stripEmbedding

/-- The full original strip maps continuously into the coherent surface. -/
theorem continuous_globalStrip : Continuous (globalStrip G S t ht hc) := by
  rw [continuous_iff_continuousAt]
  intro p
  obtain ⟨a, q, rfl⟩ := exists_boundedStrip p
  exact (isOpenEmbedding_boundedStripInStrip a).continuousAt_iff.1
    (global_bounded_strip G S t ht hc a).continuous.continuousAt

/-- The full original strip remains open in the coherent surface. -/
theorem isOpenMap_globalStrip : IsOpenMap (globalStrip G S t ht hc) := by
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨a, q, rfl⟩ := exists_boundedStrip p
  let V : Set (BoundedStrip a) := boundedStripInStrip a ⁻¹' U
  refine ⟨(globalStrip G S t ht hc ∘ boundedStripInStrip a) '' V, ?_,
    (global_bounded_strip G S t ht hc a).isOpenMap V
      (hU.preimage (isOpenEmbedding_boundedStripInStrip a).continuous), ?_⟩
  · rintro _ ⟨r, hr, rfl⟩
    exact ⟨boundedStripInStrip a r, hr, rfl⟩
  · exact ⟨q, hp, rfl⟩

/-- The original strip is an open subspace with exactly its original topology. -/
theorem isOpenEmbedding_globalStrip : IsOpenEmbedding (globalStrip G S t ht hc) :=
  .of_continuous_injective_isOpenMap (continuous_globalStrip G S t ht hc)
    (fun _ _ h ↦ Sum.inl.inj h) (isOpenMap_globalStrip G S t ht hc)

/-- All local blowdowns glue to the continuous literal global blowdown. -/
theorem continuous_global_blowdown :
    Continuous (fun p : (D).Space ↦ blowdown p) := by
  constructor
  intro U hU
  rw [(D).unionData.isOpen_iff]
  exact fun a ↦ hU.preimage (ht a).blowdownContinuous

/-- All literal origins form a closed subspace of the coherent surface. -/
theorem isClosed_global_origins : IsClosed (range (D).literalOrigin) := by
  apply (D).isClosed_originRange_of_stages
  intro a
  have he : (D).unionData.inclusion a ⁻¹' range (D).literalOrigin =
      {p : (D).Stage a | ∃ b : PositiveIndex, p.val = origin b} := by
    ext p
    exact ⟨fun ⟨b, hb⟩ ↦ ⟨b, hb.symm⟩, fun ⟨b, hb⟩ ↦ ⟨b, hb.symm⟩⟩
  rw [he]
  exact (ht a).originsClosed

/-- The local lower-rank neighborhoods remain such neighborhoods globally. -/
theorem global_lower_neighbourhood (b : PositiveIndex) :
    ∃ U : Set (D).Space, IsOpen U ∧ (show (D).Space from origin b) ∈ U ∧
      ∀ c : PositiveIndex, (show (D).Space from origin c) ∈ U →
        c = b ∨ S.level c.val < S.level b.val := by
  obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val).lowerOriginNeighbourhood b le_rfl
  refine ⟨(D).unionData.inclusion b.val '' V,
    ((D).unionData.isOpenEmbedding_inclusion b.val).isOpenMap V hV,
    ⟨stageOriginPoint b.val b le_rfl, hbV, rfl⟩, ?_⟩
  intro c hcU
  obtain ⟨p, hp, he⟩ := hcU
  have hcb : c.val ≤ b.val := by
    have hs := p.property
    change p.val = origin c at he
    rw [he] at hs
    exact hs
  have hcp : stageOriginPoint b.val c hcb = p := Subtype.ext he.symm
  apply hlow c hcb
  rwa [hcp]

/-- The selected compact fibre tails retain their convergence in the global topology. -/
theorem global_compactTail (b : LimitStage) (K : Set Fibre) (hK : IsCompact K)
    (U : Set (D).Space) (hU : U ∈ 𝓝 (show (D).Space from origin (positiveLimit G b))) :
    ∃ k : ℕ, ∀ n ≥ k, Active G S b n →
      (fun r : Fibre ↦ (fibrePoint (positiveLadder G b n) r : (D).Space)) '' K ⊆ U := by
  have hpre : (D).unionData.inclusion b.val ⁻¹' U ∈
      𝓝 (stageOriginPoint b.val (positiveLimit G b) le_rfl) :=
    ((D).unionData.continuous_inclusion b.val).continuousAt.preimage_mem_nhds hU
  obtain ⟨k, hk⟩ := (ht b.val).compactTail b le_rfl K hK _ hpre
  refine ⟨k, fun n hn ha ↦ ?_⟩
  rintro _ ⟨r, hr, rfl⟩
  exact hk n hn ha ⟨r, hr, rfl⟩

/-- Central vertical convergence is preserved by the open stage inclusion. -/
theorem global_verticalLimit (b : PositiveIndex) :
    Tendsto (fun r : Ioo (0 : ℝ) 1 ↦ (stripPoint (positiveCut b, r) : (D).Space)) atTop
      (@nhds (D).Space inferInstance (origin b)) :=
  ((D).unionData.continuous_inclusion b.val).continuousAt.tendsto.comp
    ((ht b.val).verticalLimit b le_rfl)

/-- The origin profile is recovered from the actual controlled surface. -/
theorem inducedOriginControl : InducedOriginControl (D) G S where
  longitudeContinuous := (continuous_global_blowdown G S t ht hc).fst
  lowerNeighbourhood := global_lower_neighbourhood G S t ht hc
  compactTail := global_compactTail G S t ht hc

/-- Every global normality control follows from the coherent local controls. -/
theorem surfaceControl : SurfaceControl (D) (inducedOriginControl G S t ht hc).profile where
  toOriginStageData := (inducedOriginControl G S t ht hc).originStageData
    (isClosed_global_origins G S t ht hc)
  stripEmbedding := isOpenEmbedding_globalStrip G S t ht hc
  blowdownContinuous := continuous_global_blowdown G S t ht hc
  verticalLimit := global_verticalLimit G S t ht hc
  compactTail := global_compactTail G S t ht hc

end LocalControl

end TopologyByExample.GoodManifold
end

/-! ## The connectedness and separation profile of a controlled Good surface -/

noncomputable section
open Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.SurfaceControl

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable {D : StageData} {P : OriginProfile G S} (H : SurfaceControl D P)

include H

/-- Six properties of an actual controlled surface suffice for its connectedness,
separation, and covering profile. -/
theorem study_facts :
    T2Space D.Space ∧ NormalSpace D.Space ∧ ¬CompletelyNormalSpace D.Space ∧
    InjectivelyPathConnectedSpace D.Space ∧ LocallyInjectivelyPathConnectedSpace D.Space ∧
    ¬CountablyMetacompactSpace D.Space :=
  ⟨inferInstance, H.normalSpace, H.toOriginStageData.not_completelyNormalSpace,
    inferInstance, inferInstance, H.toOriginStageData.not_countablyMetacompactSpace⟩

/-- The complete twenty-eight-property profile of an actual controlled surface,
in the order of the connectedness, separation, and covering study. -/
theorem study_profile :
    T0Space D.Space ∧ T1Space D.Space ∧ T2Space D.Space ∧ T25Space D.Space ∧
    FunctionallyHausdorffSpace D.Space ∧ RegularSpace D.Space ∧
    CompletelyRegularSpace D.Space ∧ NormalSpace D.Space ∧
    ¬CompletelyNormalSpace D.Space ∧ ¬PerfectlyNormalSpace D.Space ∧
    PreconnectedSpace D.Space ∧ PathPreconnectedSpace D.Space ∧
    InjectivelyPathConnectedSpace D.Space ∧ LocallyConnectedSpace D.Space ∧
    LocallyPathConnectedSpace D.Space ∧ LocallyInjectivelyPathConnectedSpace D.Space ∧
    ¬BiconnectedSpace D.Space ∧ ¬HasDispersionPoint D.Space ∧
    ¬StronglyConnectedSpace D.Space ∧ ¬TotallyPathDisconnectedSpace D.Space ∧
    ¬TotallyDisconnectedSpace D.Space ∧ ¬TotallySeparatedSpace D.Space ∧
    ¬ZeroDimensionalSpace D.Space ∧ ¬ScatteredSpace D.Space ∧
    ¬DiscreteTopology D.Space ∧ ¬MetrizableSpace D.Space ∧
    ¬IsCompletelyMetrizableSpace D.Space ∧ ¬CountablyMetacompactSpace D.Space := by
  let : NormalSpace D.Space := H.normalSpace
  have hcn := H.toOriginStageData.not_completelyNormalSpace
  have hnsub : ¬Subsingleton D.Space := by
    intro h
    exact hcn inferInstance
  have hbi : ¬BiconnectedSpace D.Space := by
    intro h
    exact hnsub BiconnectedSpace.subsingleton_of_injectivelyPathConnectedSpace
  have hdisp : ¬HasDispersionPoint D.Space := by
    intro h
    exact hbi inferInstance
  have hstrong : ¬StronglyConnectedSpace D.Space := by
    intro h
    exact hnsub subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
  have htpath : ¬TotallyPathDisconnectedSpace D.Space := by
    intro h
    exact hnsub TotallyPathDisconnectedSpace.subsingleton
  have htot : ¬TotallyDisconnectedSpace D.Space := by
    intro h
    exact htpath inferInstance
  have hsep : ¬TotallySeparatedSpace D.Space := by
    intro h
    exact htot inferInstance
  have hzero : ¬ZeroDimensionalSpace D.Space := by
    intro h
    let : IndiscreteTopology D.Space := indiscreteTopology_of_preconnectedSpace
    exact hnsub subsingleton_of_preirreducibleSpace_of_t2Space
  have hscattered : ¬ScatteredSpace D.Space := by
    intro h
    exact hnsub subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace
  have hdiscrete : ¬DiscreteTopology D.Space := by
    intro h
    exact hcn inferInstance
  have hperfect : ¬PerfectlyNormalSpace D.Space := by
    intro h
    exact hcn inferInstance
  have hmetric : ¬MetrizableSpace D.Space := by
    intro h
    exact hperfect inferInstance
  have hcomplete : ¬IsCompletelyMetrizableSpace D.Space := by
    intro h
    exact hmetric inferInstance
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, hcn, hperfect, inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    hbi, hdisp, hstrong, htpath, htot, hsep, hzero, hscattered, hdiscrete, hmetric,
    hcomplete, H.toOriginStageData.not_countablyMetacompactSpace⟩

end TopologyByExample.GoodManifold.SurfaceControl
end

/-! ## Native coordinates for the controlled slit placement -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The existing open unit interval coordinate is increasing. -/
theorem strictMono_openUnitHomeomorph : StrictMono openUnitHomeomorph := by
  have hres : StrictMono (SeparatedRealSubsets.intervalRescale 0 1 zero_lt_one) := by
    intro x y hxy
    change (2 * (x : ℝ) - 0 - 1) / (1 - 0) < (2 * (y : ℝ) - 0 - 1) / (1 - 0)
    simpa using (mul_lt_mul_of_pos_left (show (x : ℝ) < y from hxy) (by norm_num : (0 : ℝ) < 2))
  exact (orderIsoIooNegOneOne ℝ).symm.strictMono.comp hres

/-- The native height coordinate is an order isomorphism, so the upper edge corresponds
to positive infinity. -/
def nativeHeight : Ioo (0 : ℝ) 1 ≃o ℝ :=
  StrictMono.orderIsoOfSurjective openUnitHomeomorph strictMono_openUnitHomeomorph
    openUnitHomeomorph.surjective

/-- Every bounded open initial interval of the long ray has an ordered real coordinate.
The collar isomorphism reduces it to the already constructed first interval. -/
def longRayOpenIntervalReal (b : LongRay) (hb : ⊥ < b) : Ioo (⊥ : LongRay) b ≃o ℝ := by
  have hd : (⊥ : LongRay) < cut (next zero) := by
    simpa only [cut_zero] using strictMono_cut (lt_next zero)
  let c := Classical.choose (exists_between (lt_min hb hd))
  have hc := (Classical.choose_spec (exists_between (lt_min hb hd))).1
  have hcu := (Classical.choose_spec (exists_between (lt_min hb hd))).2
  let e := Classical.choice (nonempty_orderIso_longRay_Icc (hcu.trans_le (min_le_left _ _))
    (hcu.trans_le (min_le_right _ _)))
  exact ((collarOrderIso hc (hcu.trans_le (min_le_left _ _))
    (hcu.trans_le (min_le_right _ _)) e).trans initialHorizontalIso.symm).trans nativeHeight

/-- The actual horizontal interval of the old strip at a positive attachment stage. -/
abbrev NativeHorizontal (a : PositiveIndex) := Ioo (⊥ : LongRay) (cut (next a.val))

/-- The new cut is an interior point of the old strip's horizontal interval. -/
def nativeCut (a : PositiveIndex) : NativeHorizontal a :=
  ⟨cut a.val, by simpa only [cut_zero] using strictMono_cut a.property,
    strictMono_cut (lt_next a.val)⟩

/-- Native longitude is ordered and sends precisely the new cut to zero. -/
def nativeLongitude (a : PositiveIndex) : NativeHorizontal a ≃o ℝ := by
  let e := longRayOpenIntervalReal (cut (next a.val))
    ((nativeCut a).property.1.trans (nativeCut a).property.2)
  exact e.trans (OrderIso.addRight (-e (nativeCut a)))

/-- The central vertical line has longitude zero. -/
@[simp] theorem nativeLongitude_cut (a : PositiveIndex) : nativeLongitude a (nativeCut a) = 0 := by
  simp [nativeLongitude]

/-- Negative native longitude is exactly the portion preceding the new cut. -/
theorem nativeLongitude_neg_iff (a : PositiveIndex) (x : NativeHorizontal a) :
    nativeLongitude a x < 0 ↔ x.val < cut a.val := by
  calc
    nativeLongitude a x < 0 ↔ nativeLongitude a x < nativeLongitude a (nativeCut a) := by
      rw [nativeLongitude_cut]
    _ ↔ x < nativeCut a := (nativeLongitude a).lt_iff_lt
    _ ↔ x.val < cut a.val := by rfl

/-- The bounded native strip in its product coordinates. -/
abbrev NativeStrip (a : PositiveIndex) := NativeHorizontal a × Ioo (0 : ℝ) 1

/-- The native plane chart retains longitude order and the central vertical line. -/
def nativeStripChart (a : PositiveIndex) : NativeStrip a ≃ₜ (ℝ × ℝ) :=
  (nativeLongitude a).toHomeomorph.prodCongr nativeHeight.toHomeomorph

/-- Any approach to the top edge of the native strip has height tending to infinity. -/
theorem tendsto_nativeHeight {A : Type*} {l : Filter A} {r : A → Ioo (0 : ℝ) 1}
    (hr : Tendsto (fun i ↦ (r i : ℝ)) l (𝓝 1)) :
    Tendsto (fun i ↦ nativeHeight (r i)) l atTop := by
  apply tendsto_atTop.mpr
  intro b
  filter_upwards [(tendsto_order.mp hr).1 (nativeHeight.symm b).val
    (nativeHeight.symm b).property.2] with i hi
  simpa only [OrderIso.apply_symm_apply] using nativeHeight.monotone hi.le

/-- The native strip parametrization has the exact labels of the old stage. -/
def nativeStripInOld (a : PositiveIndex) (p : NativeStrip a) : old a.val :=
  ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩

variable (G : ClubGuessingStarSequence) (a : LimitStage)

/-- The midpoint of a ladder band as a point in the native horizontal interval. -/
def nativeBandPoint (n : ℕ) : NativeHorizontal (positiveLimit G a) :=
  ⟨bandMid G a n, bot_le.trans_lt (ladder_cut_lt_bandMid G a n),
    ((bandMid_lt_ladder_cut G a n).trans (strictMono_cut ((G.ladder a).below (n + 1)))).trans
      (strictMono_cut (lt_next a.val))⟩

/-- The real longitude of a ladder-band boundary. -/
def nativeBandLongitude (n : ℕ) : ℝ :=
  nativeLongitude (positiveLimit G a) (nativeBandPoint G a n)

/-- Every ladder-band boundary lies strictly to the left of the central line. -/
theorem nativeBandLongitude_neg (n : ℕ) : nativeBandLongitude G a n < 0 :=
  (nativeLongitude_neg_iff (positiveLimit G a) _).mpr
    ((bandMid_lt_ladder_cut G a n).trans (strictMono_cut ((G.ladder a).below (n + 1))))

/-- The native real band boundaries converge to the central cut. -/
theorem tendsto_nativeBandLongitude : Tendsto (nativeBandLongitude G a) atTop (𝓝 0) := by
  have ht : Tendsto (nativeBandPoint G a) atTop (𝓝 (nativeCut (positiveLimit G a))) :=
    tendsto_subtype_rng.mpr (tendsto_bandMid G a)
  have hc :=
    (nativeLongitude (positiveLimit G a)).toHomeomorph.continuous.continuousAt.tendsto.comp ht
  change Tendsto (nativeBandLongitude G a) atTop
    (𝓝 (nativeLongitude (positiveLimit G a) (nativeCut (positiveLimit G a)))) at hc
  simpa only [nativeLongitude_cut] using hc

/-- A closed real interval enclosing one open longitude band. -/
def nativeLongitudeBand (n : ℕ) : Set ℝ :=
  Icc (nativeBandLongitude G a n) (nativeBandLongitude G a (n + 1))

/-- The closed longitude bands are compact. -/
theorem isCompact_nativeLongitudeBand (n : ℕ) : IsCompact (nativeLongitudeBand G a n) :=
  isCompact_Icc

/-- The closed longitude bands shrink uniformly to zero. -/
theorem nativeLongitudeBand_shrink (U : Set ℝ) (hU : U ∈ 𝓝 0) :
    ∀ᶠ n : ℕ in atTop, nativeLongitudeBand G a n ⊆ U :=
  tendsto_smallSets_iff.mp ((tendsto_nativeBandLongitude G a).Icc
    ((tendsto_nativeBandLongitude G a).comp (tendsto_add_atTop_nat 1))) U hU

/-- The bands satisfy exactly the local finiteness hypothesis of the flat coefficient
construction: accumulation is permitted only at the new central cut. -/
theorem locallyFinite_nativeLongitudeBand :
    LocallyFinite fun n ↦
      (Subtype.val : PrueferAttachment.PuncturedLongitude → ℝ) ⁻¹' nativeLongitudeBand G a n := by
  apply PrueferAttachment.locallyFinite_of_missing_limit continuous_subtypeVal
    (show (0 : ℝ) ∉ range (Subtype.val : PrueferAttachment.PuncturedLongitude → ℝ) from
      fun ⟨x, hx⟩ ↦ x.property hx)
  intro U hU
  filter_upwards [nativeLongitudeBand_shrink G a U hU] with n hn
  exact preimage_mono hn

/-- The real height of the lower edge of the nth high strip band. -/
def nativeBandHeight (n : ℕ) : ℝ :=
  nativeHeight ⟨NestedRectangles.halfWidth n, NestedRectangles.halfWidth_pos n,
    NestedRectangles.halfWidth_lt_one n⟩

/-- The height bounds in successive bands tend to positive infinity. -/
theorem tendsto_nativeBandHeight : Tendsto nativeBandHeight atTop atTop :=
  tendsto_nativeHeight NestedRectangles.tendsto_halfWidth

/-- Native coordinates of a point in an actual old-stage band have the required longitude
and height bounds. These follow from the original strip labels, not an arbitrary plane chart. -/
theorem nativeStripChart_mem_band {n : ℕ} {p : NativeStrip (positiveLimit G a)}
    (hp : nativeStripInOld (positiveLimit G a) p ∈ oldBand G a n) :
    (nativeStripChart (positiveLimit G a) p).1 ∈ nativeLongitudeBand G a n ∧
      nativeBandHeight n < (nativeStripChart (positiveLimit G a) p).2 := by
  have hpl : nativeBandPoint G a n < p.1 := hp.1.1
  have hpu : p.1 < nativeBandPoint G a (n + 1) := hp.1.2
  refine ⟨⟨((nativeLongitude (positiveLimit G a)).strictMono hpl).le,
    ((nativeLongitude (positiveLimit G a)).strictMono hpu).le⟩, ?_⟩
  exact nativeHeight.strictMono hp.2

end TopologyByExample.GoodManifold
end

/-! ## Boundary limits in the native strip chart -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Escape in the real height coordinate is precisely approach to the original upper edge. -/
theorem tendsto_height_of_nativeHeight {A : Type*} {l : Filter A}
    {r : A → Ioo (0 : ℝ) 1} (hr : Tendsto (fun i ↦ nativeHeight (r i)) l atTop) :
    Tendsto (fun i ↦ (r i : ℝ)) l (𝓝 1) := by
  apply tendsto_order.mpr
  constructor
  · intro b hb
    obtain ⟨s, hs, hs1⟩ := exists_between (max_lt hb zero_lt_one)
    have hs0 : 0 < s := (le_max_right b 0).trans_lt hs
    have hbs : b < s := (le_max_left b 0).trans_lt hs
    filter_upwards [hr.eventually_ge_atTop (nativeHeight ⟨s, hs0, hs1⟩)] with i hi
    exact hbs.trans_le (show s ≤ (r i : ℝ) from nativeHeight.le_iff_le.mp hi)
  · intro b hb
    exact Eventually.of_forall fun i ↦ (r i).property.2.trans hb

/-- Native longitude and height limits follow from a blowdown limit on the upper edge. -/
theorem native_limits_of_blowdown {a : PositiveIndex} {q : NativeHorizontal a}
    {A : Type*} {l : Filter A} {u : A → NativeStrip a}
    (hu : Tendsto (fun i ↦ blowdown (nativeStripInOld a (u i)).val) l
      (𝓝 (q.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)))) :
    Tendsto (fun i ↦ (nativeStripChart a (u i)).1) l (𝓝 (nativeLongitude a q)) ∧
      Tendsto (fun i ↦ (nativeStripChart a (u i)).2) l atTop := by
  have hx0 := continuous_fst.continuousAt.tendsto.comp hu
  have hx : Tendsto (fun i ↦ (u i).1) l (𝓝 q) := tendsto_subtype_rng.mpr hx0
  have hy : Tendsto (fun i ↦ ((u i).2 : ℝ)) l (𝓝 1) :=
    continuous_subtypeVal.continuousAt.tendsto.comp
      (continuous_snd.continuousAt.tendsto.comp hu)
  exact ⟨(nativeLongitude a).toHomeomorph.continuous.continuousAt.tendsto.comp hx,
    tendsto_nativeHeight hy⟩

/-- Coordinate longitude convergence and height escape recover the original blowdown limit. -/
theorem blowdown_tendsto_of_native_limits {a : PositiveIndex} {q : NativeHorizontal a}
    {A : Type*} {l : Filter A} {u : A → NativeStrip a}
    (hx : Tendsto (fun i ↦ (nativeStripChart a (u i)).1) l (𝓝 (nativeLongitude a q)))
    (hy : Tendsto (fun i ↦ (nativeStripChart a (u i)).2) l atTop) :
    Tendsto (fun i ↦ blowdown (nativeStripInOld a (u i)).val) l
      (𝓝 (q.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) := by
  have hx' : Tendsto (fun i ↦ (u i).1) l (𝓝 q) := by
    have h := (nativeLongitude a).toHomeomorph.symm.continuous.continuousAt.tendsto.comp hx
    change Tendsto (fun i ↦ (nativeLongitude a).symm (nativeLongitude a (u i).1)) l
      (𝓝 ((nativeLongitude a).symm (nativeLongitude a q))) at h
    simpa only [OrderIso.symm_apply_apply] using h
  have hy' : Tendsto (fun i ↦ ((u i).2 : ℝ)) l (𝓝 1) := tendsto_height_of_nativeHeight hy
  exact (continuous_subtypeVal.continuousAt.tendsto.comp hx').prodMk_nhds
    (tendsto_subtype_rng.mpr hy')

/-- The original central vertical line in the old stage. -/
def nativeCentralLine (a : PositiveIndex) (r : Ioo (0 : ℝ) 1) : old a.val :=
  nativeStripInOld a (nativeCut a, r)

/-- The central vertical line misses all earlier ladder supports. -/
theorem nativeCentralLine_not_mem_oldBand (G : ClubGuessingStarSequence) (a : LimitStage)
    (r : Ioo (0 : ℝ) 1) (n : ℕ) :
    nativeCentralLine (positiveLimit G a) r ∉ oldBand G a n := by
  intro h
  have hlt : cut a.val < bandMid G a (n + 1) := h.1.2
  have hgt : bandMid G a (n + 1) < cut a.val :=
    (bandMid_lt_ladder_cut G a (n + 1)).trans (strictMono_cut ((G.ladder a).below (n + 2)))
  exact lt_asymm hlt hgt

/-- Every motion fixed off the ladder supports fixes the central incoming line pointwise. -/
theorem fixed_nativeCentralLine (G : ClubGuessingStarSequence) (a : LimitStage)
    {H : old a.val → old a.val} (hfix : EqOn H id (⋃ n, oldBand G a n)ᶜ)
    (r : Ioo (0 : ℝ) 1) :
    H (nativeCentralLine (positiveLimit G a) r) = nativeCentralLine (positiveLimit G a) r := by
  apply hfix
  intro h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact nativeCentralLine_not_mem_oldBand G a r n hn

end TopologyByExample.GoodManifold
end

/-! ## Quantitative placement of whole envelopes in the native strip -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The positive-index view uses exactly the specified old-stage topology. -/
local instance oldPositiveLimitTopology (G : ClubGuessingStarSequence) (a : LimitStage)
    [t : TopologicalSpace (old a.val)] : TopologicalSpace (old (positiveLimit G a).val) := t

/-- The native coordinates of the part of a moved compact set lying in the original strip. -/
def movedNativeCoordinates (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (H : old a.val ≃ₜ old a.val) (D : Set (old a.val)) : Set (ℝ × ℝ) :=
  nativeStripChart a '' (nativeStripInOld a ⁻¹' (H '' D))

/-- A whole compact envelope moved into the strip has a compact native coordinate image. -/
theorem isCompact_movedNativeCoordinates (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (hs : IsEmbedding (nativeStripInOld a)) (H : old a.val ≃ₜ old a.val)
    {D : Set (old a.val)} (hD : IsCompact D) (hinto : H '' D ⊆ range (nativeStripInOld a)) :
    IsCompact (movedNativeCoordinates a H D) :=
  (hs.isInducing.isCompact_preimage' (hD.image H.continuous) hinto).image
    (nativeStripChart a).continuous

/-- Staying in the prescribed old-stage band transfers both native coordinate bounds. -/
theorem movedNativeCoordinates_bounds (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] (H : old a.val ≃ₜ old a.val)
    {D : Set (old a.val)} {n : ℕ} (hband : H '' D ⊆ oldBand G a n)
    {p : ℝ × ℝ} (hp : p ∈ movedNativeCoordinates (positiveLimit G a) H D) :
    p.1 ∈ nativeLongitudeBand G a n ∧ nativeBandHeight n < p.2 := by
  obtain ⟨q, hq, rfl⟩ := hp
  exact nativeStripChart_mem_band G a (hband hq)

/-- Any choice of points in the native coordinate images approaches the central cut
and escapes to the top. No additional straightening of the original strip is used. -/
theorem movedNativeCoordinates_limits (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] (H : old a.val ≃ₜ old a.val)
    (D : ℕ → Set (old a.val)) (hband : ∀ n, H '' D n ⊆ oldBand G a n)
    (p : ℕ → ℝ × ℝ) (hp : ∀ n, p n ∈ movedNativeCoordinates (positiveLimit G a) H (D n)) :
    Tendsto (fun n ↦ (p n).1) atTop (𝓝 0) ∧ Tendsto (fun n ↦ (p n).2) atTop atTop := by
  constructor
  · apply tendsto_def.mpr
    intro U hU
    filter_upwards [nativeLongitudeBand_shrink G a U hU] with n hn
    exact hn (movedNativeCoordinates_bounds G a H (hband n) (hp n)).1
  · apply tendsto_atTop.mpr
    intro b
    filter_upwards [tendsto_nativeBandHeight.eventually_ge_atTop b] with n hn
    exact hn.trans (movedNativeCoordinates_bounds G a H (hband n) (hp n)).2.le

/-- The compact images of whole moved envelopes admit a coefficient controlling every
point of every envelope, with a uniform quadratic correction tending to zero. -/
theorem exists_nativePlacement_coefficient (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)]
    (hs : IsEmbedding (nativeStripInOld (positiveLimit G a))) (H : old a.val ≃ₜ old a.val)
    (D : ℕ → Set (old a.val)) (hD : ∀ n, IsCompact (D n))
    (hinto : ∀ n, H '' D n ⊆ range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ n, ∀ p ∈ movedNativeCoordinates (positiveLimit G a) H (D n),
        c p.1 * (max p.2 0) ^ 2 ≤ 1 / ((n : ℝ) + 1)) ∧
      (∀ p : ℕ → ℝ × ℝ,
        (∀ n, p n ∈ movedNativeCoordinates (positiveLimit G a) H (D n)) →
        Tendsto (fun n ↦ (p n).1) atTop (𝓝 0) ∧
        Tendsto (fun n ↦ (p n).2) atTop atTop ∧
        Tendsto (fun n ↦ c (p n).1 * (max (p n).2 0) ^ 2) atTop (𝓝 0)) := by
  let B := fun n ↦ movedNativeCoordinates (positiveLimit G a) H (D n)
  have hB : ∀ n, IsCompact (B n) := fun n ↦
    isCompact_movedNativeCoordinates (positiveLimit G a) hs H (hD n)
      ((hinto n).trans inter_subset_left)
  have hband := fun n ↦ (hinto n).trans inter_subset_right
  have hBK : ∀ n, ∀ p ∈ B n, p.1 ∈ nativeLongitudeBand G a n :=
    fun n _ hp ↦ (movedNativeCoordinates_bounds G a H (hband n) hp).1
  obtain ⟨c, hc, hc0, hcz, hca, hcontrol, hlimit⟩ :=
    PrueferAttachment.exists_flatCoefficient_tendsto (nativeLongitudeBand G a)
      (fun n ↦ (isCompact_nativeLongitudeBand G a n).isClosed)
      (locallyFinite_nativeLongitudeBand G a) B hB hBK
  refine ⟨c, hc, hc0, hcz, hca, hcontrol, ?_⟩
  intro p hp
  have hxy := movedNativeCoordinates_limits G a H D hband p hp
  exact ⟨hxy.1, hxy.2, hlimit p hp⟩

/-- The relative slit map sends the whole moved envelopes uniformly to its new origin.
This includes every origin in every selected compact clopen trace. -/
theorem movedNativeCoordinates_relative_shrink (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] (H : old a.val ≃ₜ old a.val)
    (D : ℕ → Set (old a.val)) (hband : ∀ n, H '' D n ⊆ oldBand G a n)
    (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (hcontrol : ∀ n, ∀ p ∈ movedNativeCoordinates (positiveLimit G a) H (D n),
      c p.1 * (max p.2 0) ^ 2 ≤ 1 / ((n : ℝ) + 1))
    {U : Set (ℝ × ℝ)} (hU : U ∈ 𝓝 ((0, 1) : ℝ × ℝ)) :
    ∀ᶠ n : ℕ in atTop, PrueferAttachment.relativeMap c ''
      movedNativeCoordinates (positiveLimit G a) H (D n) ⊆ U := by
  apply PrueferAttachment.relativeMap_eventually_subset c hc _ ?_ ?_ ?_ hU
  · intro ε hε
    filter_upwards [nativeLongitudeBand_shrink G a (Metric.ball 0 ε)
      (Metric.ball_mem_nhds 0 hε)] with n hn
    intro p hp
    have hm := hn (movedNativeCoordinates_bounds G a H (hband n) hp).1
    simpa only [Metric.mem_ball, Real.dist_eq, sub_zero] using hm
  · intro R
    filter_upwards [tendsto_nativeBandHeight.eventually_ge_atTop R] with n hn
    exact fun p hp ↦ hn.trans (movedNativeCoordinates_bounds G a H (hband n) hp).2.le
  · intro ε hε
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds hε)] with n hn
    exact fun p hp ↦ (hcontrol n p hp).trans_lt hn

/-- Retained insertion charts construct the supported motion and flat coefficient directly
in the actual old stage. Entire compact tubes, with their compact clopen origin traces,
are sent uniformly to the new slit origin, and the central incoming line is fixed. -/
theorem exists_retained_nativePlacement (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    {A : Type*} [TopologicalSpace A] [Countable A]
    {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    (e : ∀ n, X n ≃ₜ Complex.slitPlane) (t : ℕ → PrueferAttachment.Fibre)
    (j : ∀ n, PrueferAttachment.Attached (e n) → old a.val)
    (hj : ∀ n, IsOpenEmbedding (j n)) {o : A → old a.val} (ho : IsClosedEmbedding o)
    (hlabel : ∀ n s, j n (PrueferAttachment.fibre (e n) s) =
      ⟨fibrePoint (positiveLadder G a n) s, (G.ladder a).below (n + 1)⟩)
    (hs : IsOpenEmbedding (nativeStripInOld (positiveLimit G a)))
    (hdense : DenseRange (nativeStripInOld (positiveLimit G a)))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val)) :
    ∃ ε : ℕ → ℝ, ∃ H : old a.val ≃ₜ old a.val, ∃ c : ℝ → ℝ,
      (∀ n, 0 < ε n ∧ j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n) ⊆ oldBand G a n ∧
        IsClopen (o ⁻¹' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n))) ∧
        IsCompact (o ⁻¹' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)))) ∧
      (∀ n, H '' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)) ⊆
        range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n) ∧
      EqOn H id (⋃ n, oldBand G a n)ᶜ ∧
      (∀ a', (∀ n, o a' ∉ j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)) →
        H (o a') = o a') ∧
      (∃ K : ℕ → Set (old a.val), (∀ n, IsCompact (K n) ∧ K n ⊆ oldBand G a n) ∧
        EqOn H id (⋃ n, K n)ᶜ ∧ (∀ n, H '' oldBand G a n = oldBand G a n)) ∧
      Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ U ∈ 𝓝 ((0, 1) : ℝ × ℝ), ∀ᶠ n : ℕ in atTop,
        PrueferAttachment.relativeMap c '' movedNativeCoordinates (positiveLimit G a) H
          (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)) ⊆ U) ∧
      (∀ r, H (nativeCentralLine (positiveLimit G a) r) =
        nativeCentralLine (positiveLimit G a) r) := by
  have hhead : ∀ n, (j n ∘ PrueferAttachment.fibre (e n)) '' Iic (t n) ⊆ oldBand G a n := by
    intro n
    rintro _ ⟨s, _, rfl⟩
    change j n (PrueferAttachment.fibre (e n) s) ∈ oldBand G a n
    rw [hlabel]
    exact fibre_mem_oldBand G a n s
  obtain ⟨ε, H, hε, hinto, hfix, horigin, hsupport⟩ :=
    PrueferAttachment.exists_simultaneous_fibreTube_compression e t j hj ho (oldBand G a)
      (isOpen_oldBand G a hπ) hhead (locallyFinite_oldBand G a hπ)
      (pairwise_disjoint_oldBand G a) hs.isOpen_range hdense
  let D := fun n ↦ j n '' PrueferAttachment.fibreTube (e n) (t n) (ε n)
  have hD : ∀ n, IsCompact (D n) := fun n ↦
    (PrueferAttachment.isCompact_fibreTube (e n) (t n) (ε n)).image (hj n).continuous
  obtain ⟨c, hc, hc0, hcz, _, hcontrol, _⟩ :=
    exists_nativePlacement_coefficient G a hs.isEmbedding H D hD hinto
  refine ⟨ε, H, c, hε, hinto, hfix, horigin, hsupport, hc, hc0, hcz, ?_, ?_⟩
  · intro U hU
    exact movedNativeCoordinates_relative_shrink G a H D
      (fun n ↦ (hinto n).trans inter_subset_right) c hc0 hcontrol hU
  · exact fixed_nativeCentralLine G a hfix

end TopologyByExample.GoodManifold
end

/-! ## The slit attachment in native old-stage coordinates -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- The native strip chart on the actual range of the original strip parametrization. -/
def nativeRangeChart (hs : IsEmbedding (nativeStripInOld a)) :
    range (nativeStripInOld a) ≃ₜ (ℝ × ℝ) :=
  hs.toHomeomorph.symm.trans (nativeStripChart a)

/-- The joined-plane chart retains native longitude and height via the ambient motion. -/
def nativeJoinedChart (hs : IsEmbedding (nativeStripInOld a)) (H : old a.val ≃ₜ old a.val) :
    (H ⁻¹' range (nativeStripInOld a)) ≃ₜ (ℝ × ℝ) :=
  pullbackPlaneCoordinate H (nativeRangeChart a hs)

/-- Inverting the joined chart first uses the original strip, then undoes the motion. -/
theorem nativeJoinedChart_symm_val (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val) (p : ℝ × ℝ) :
    ((nativeJoinedChart a hs H).symm p : old a.val) =
      H.symm (nativeStripInOld a ((nativeStripChart a).symm p)) := by
  apply H.injective
  rw [H.apply_symm_apply]
  exact congrArg Subtype.val
    ((H.isEmbedding.homeomorphOfSubsetRange (fun y _ ↦ H.surjective y)).apply_symm_apply
      (hs.toHomeomorph ((nativeStripChart a).symm p)))

omit [TopologicalSpace (old a.val)] in
/-- Every point missing from the native strip is on an earlier fibre. -/
theorem exists_earlier_fibre_of_not_mem_native {y : old a.val}
    (hy : y ∉ range (nativeStripInOld a)) :
    ∃ b : PositiveIndex, ∃ t : Fibre, b.val < a.val ∧ y.val = fibrePoint b t := by
  obtain ⟨p, hp⟩ := y
  cases p with
  | inl p =>
    exact (hy ⟨(⟨p.1.val, p.1.property, hp⟩, p.2), rfl⟩).elim
  | inr p => exact ⟨p.1, p.2, hp, rfl⟩

/-- Approaching a boundary point of the joined plane gives a negative native longitude
limit and native height tending to infinity. -/
theorem nativeJoinedChart_boundary_limits (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    {y : old a.val} (hy : y ∉ H ⁻¹' range (nativeStripInOld a)) :
    ∃ x : ℝ, x < 0 ∧
      Tendsto (fun p : H ⁻¹' range (nativeStripInOld a) ↦
        (nativeJoinedChart a hs H p).1) (comap Subtype.val (𝓝 y)) (𝓝 x) ∧
      Tendsto (fun p : H ⁻¹' range (nativeStripInOld a) ↦
        (nativeJoinedChart a hs H p).2) (comap Subtype.val (𝓝 y)) atTop := by
  obtain ⟨b, t, hba, hyb⟩ := exists_earlier_fibre_of_not_mem_native a hy
  let q : NativeHorizontal a := ⟨cut b.val,
    by simpa only [cut_zero] using strictMono_cut b.property,
    strictMono_cut (hba.trans (lt_next a.val))⟩
  let u := fun p : H ⁻¹' range (nativeStripInOld a) ↦
    (nativeStripChart a).symm (nativeJoinedChart a hs H p)
  have hu : ∀ p, nativeStripInOld a (u p) = H p.val := by
    intro p
    have h := nativeJoinedChart_symm_val a hs H (nativeJoinedChart a hs H p)
    simpa only [u, Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply] using
      (congrArg H h).symm
  have hlim : Tendsto (fun p ↦ blowdown (nativeStripInOld a (u p)).val)
      (comap Subtype.val (𝓝 y))
      (𝓝 (q.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) := by
    have h := ((hπ.comp H.continuous).continuousAt.tendsto).comp
      (tendsto_comap : Tendsto (Subtype.val : H ⁻¹' range (nativeStripInOld a) → old a.val)
        (comap Subtype.val (𝓝 y)) (𝓝 y))
    simpa only [Function.comp_def, hu, hyb, blowdown, fibrePoint] using h
  have hcoords := native_limits_of_blowdown hlim
  refine ⟨nativeLongitude a q, (nativeLongitude_neg_iff a q).mpr (strictMono_cut hba), ?_, ?_⟩
  · simpa only [u, Homeomorph.apply_symm_apply] using hcoords.1
  · simpa only [u, Homeomorph.apply_symm_apply] using hcoords.2

/-- The native joined chart supplies the actual boundary identity; there is no assumed
ambient extension of an arbitrary planar chart. -/
theorem nativeJoinedChart_boundaryIdentity (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) :
    RelativeOpenEmbedding.BoundaryIdentity (chartSlit (nativeJoinedChart a hs H) c) := by
  apply chartSlit_boundaryIdentity_of_limits _ c hcont
  intro y hy
  obtain ⟨x, hx, hxlim, hylim⟩ := nativeJoinedChart_boundary_limits a hs H hπ hy
  exact ⟨x, lt_of_le_of_ne (hc x) (fun h ↦ (ne_of_lt hx) ((hzero x).mp h.symm)),
    hxlim, hylim⟩

end TopologyByExample.GoodManifold
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.GoodManifoldPart05
section _Consolidated_002

/-!
# Good's manifold and Prüfer-attached spaces (part 5)

Consolidated module combining the following components:
- `PrueferAttachmentNativeControl`: Blowdown and central-line control for native attachment
- `PrueferCorridorSelected`: Selected placement avoiding forbidden origins
- `PrueferAttachmentNativeTail`: Whole-envelope convergence in the actual native completion
- `PrueferAttachmentStage`: The controls produced by one actual fibre attachment
- `GoodManifoldPositiveAttachment`: The concrete positive attachment interface
- `GoodManifoldExtensionControl`: Retaining every local control after an actual positive
  attachment
- `PrueferAttachmentSelectedStage`: Constructing a controlled attachment at a limit stage
- `PrueferAttachmentUnselectedStage`: A fibre attachment with no selected old fibres
- `PrueferAttachmentFromStages`: Constructing an attachment from coherent earlier stages
- `GoodManifoldConstruction`: The constructed controlled Dowker manifold
- `GoodManifoldProperties`: The properties of the constructed Good manifold

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Blowdown and central-line control for native attachment -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- The missing upper endpoint at any positive attachment stage. -/
def nativeEnd : LongRay × Ioc (0 : ℝ) 1 :=
  (cut a.val, ⟨1, zero_lt_one, le_rfl⟩)

omit [TopologicalSpace (old a.val)] in
/-- The new fibre's collapsed value is absent from the entire old stage. -/
theorem nativeEnd_not_mem_range :
    nativeEnd a ∉ range (fun p : old a.val ↦ blowdown p.val) := by
  rintro ⟨⟨p, hp⟩, he⟩
  cases p with
  | inl p =>
    have ht : (p.2 : ℝ) = 1 := congrArg (fun z : LongRay × Ioc (0 : ℝ) 1 ↦ z.2.val) he
    exact (ne_of_lt p.2.property.2) ht
  | inr p =>
    have hc : cut p.1.val = cut a.val := congrArg Prod.fst he
    exact (ne_of_lt hp) (strictMono_cut.injective hc)

omit [TopologicalSpace (old a.val)] in
/-- Original native coordinates converge to the prescribed missing endpoint. -/
theorem nativeStripChart_end :
    Tendsto (fun p : ℝ × ℝ ↦ blowdown (nativeStripInOld a ((nativeStripChart a).symm p)).val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
  apply blowdown_tendsto_of_native_limits (q := nativeCut a)
  · simpa only [Homeomorph.apply_symm_apply, nativeLongitude_cut] using
      (tendsto_fst : Tendsto (Prod.fst : ℝ × ℝ → ℝ) ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 0))
  · simpa only [Homeomorph.apply_symm_apply] using
      (tendsto_snd : Tendsto (Prod.snd : ℝ × ℝ → ℝ) ((𝓝 (0 : ℝ)) ×ˢ atTop) atTop)

/-- The joined native chart approaches the same endpoint when the motion is supported on
compact sets in regions shrinking to that endpoint. -/
theorem nativeJoinedChart_end (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (K V : ℕ → Set (old a.val)) (hK : ∀ n, IsCompact (K n))
    (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ W ∈ 𝓝 (nativeEnd a), ∀ᶠ n : ℕ in atTop,
      V n ⊆ (fun p : old a.val ↦ blowdown p.val) ⁻¹' W)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, H '' V n = V n) :
    Tendsto (fun p : ℝ × ℝ ↦ blowdown ((nativeJoinedChart a hs H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
  let u := fun p : ℝ × ℝ ↦ H.symm (nativeStripInOld a ((nativeStripChart a).symm p))
  have h := (tendsto_motion_end_iff hπ (nativeEnd_not_mem_range a) hK hKV hshrink H
    hfix hpres (u := u)).mp (by
      simpa only [u, Function.comp_def, Homeomorph.apply_symm_apply] using nativeStripChart_end a)
  simpa only [u, Function.comp_def, nativeJoinedChart_symm_val] using h

/-- The concrete one-fibre completion built in the actual old-stage native coordinates. -/
def nativeSlitData (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : SlitCompletion.Data (old a.val) Fibre :=
  placedData (hs.isOpen_range.preimage H.continuous) (nativeJoinedChart a hs.isEmbedding H)
    c hcont hc hzero (nativeJoinedChart_boundaryIdentity a hs.isEmbedding H hπ c hcont hc hzero)

/-- The literal old blowdown extends by the new ordinal cut on the whole inserted fibre. -/
theorem continuous_nativeSlit_blowdown (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a))) :
    Continuous (show (nativeSlitData a hs H hπ c hcont hc hzero).Space →
      LongRay × Ioc (0 : ℝ) 1 from Sum.elim (fun p ↦ blowdown p.val) (fun _ ↦ nativeEnd a)) :=
  continuous_placed_blowdown _ _ c hcont hc hzero _ _ _ hπ hend

/-- The original central vertical line has exactly longitude zero in the joined chart
when the supported motion fixes it. -/
theorem nativeJoinedChart_central (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    (r : Ioo (0 : ℝ) 1) :
    ((nativeJoinedChart a hs H).symm (0, nativeHeight r) : old a.val) = nativeCentralLine a r := by
  rw [nativeJoinedChart_symm_val]
  have he : (nativeStripChart a).symm (0, nativeHeight r) = (nativeCut a, r) := by
    apply (nativeStripChart a).injective
    simp [nativeStripChart]
  rw [he]
  exact H.symm_apply_eq.mpr (hcentral r).symm

/-- Every prescribed approach up the original central vertical line tends to the new
origin in the completed topology. -/
theorem nativeSlit_central_tendsto (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    {A : Type*} {l : Filter A} {r : A → Ioo (0 : ℝ) 1}
    (hr : Tendsto (fun i ↦ (r i : ℝ)) l (𝓝 1)) :
    Tendsto (fun i ↦ (nativeSlitData a hs H hπ c hcont hc hzero).old (nativeCentralLine a (r i)))
      l (𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre PrueferAttachment.fibreZero)) := by
  apply SlitCompletion.Data.tendsto_old
  change Tendsto (fun i ↦ RelativeOpenEmbedding.extend
    (chartSlit (nativeJoinedChart a hs.isEmbedding H) c) (nativeCentralLine a (r i))) l
    (𝓝 (chartRay (nativeJoinedChart a hs.isEmbedding H) PrueferAttachment.fibreZero).val)
  have ht := (continuous_subtypeVal.comp
    (nativeJoinedChart a hs.isEmbedding H).symm.continuous).continuousAt.tendsto.comp
      ((relativeMap_central_tendsto c ((hzero 0).mpr rfl)).comp (tendsto_nativeHeight hr))
  convert ht using 1
  · funext i
    rw [← nativeJoinedChart_central a hs.isEmbedding H hcentral (r i),
      RelativeOpenEmbedding.extend_apply_mem]
    simp only [chartSlit, Function.comp_def, Homeomorph.apply_symm_apply]
  · simp only [chartRay, verticalRay_zero, Function.comp_apply]

end TopologyByExample.GoodManifold
end

/-! ## Selected placement avoiding forbidden origins -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Extend a selected family by empty sets at all unselected indices. -/
def selectedSets {Y : Type*} (J : Set ℕ) (D : J → Set Y) (n : ℕ) : Set Y := by
  classical
  exact if hn : n ∈ J then D ⟨n, hn⟩ else ∅

/-- At a selected index the extension is the original set. -/
@[simp] theorem selectedSets_mem {Y : Type*} (J : Set ℕ) (D : J → Set Y) (i : J) :
    selectedSets J D i.val = D i := by simp [selectedSets, i.property]

/-- At an unselected index the extension is empty. -/
@[simp] theorem selectedSets_notMem {Y : Type*} (J : Set ℕ) (D : J → Set Y)
    {n : ℕ} (hn : n ∉ J) : selectedSets J D n = ∅ := by simp [selectedSets, hn]

/-- Extending by empty sets leaves the union unchanged. -/
theorem iUnion_selectedSets {Y : Type*} (J : Set ℕ) (D : J → Set Y) :
    (⋃ n, selectedSets J D n) = ⋃ i : J, D i := by
  ext y
  constructor
  · intro hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    by_cases h : n ∈ J
    · exact mem_iUnion.mpr ⟨⟨n, h⟩, by simpa [selectedSets, h] using hn⟩
    · simp [selectedSets, h] at hn
  · intro hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨i.val, by simpa using hi⟩

/-- The actual selected supports exclude the closed forbidden set. -/
def selectedOldBands (G : ClubGuessingStarSequence) (a : LimitStage)
    (J : Set ℕ) (F : Set (old a.val)) : ℕ → Set (old a.val) :=
  selectedSets J (fun i ↦ oldBand G a i.val \ F)

/-- Selected supports stay in their actual high bands and avoid every forbidden point. -/
theorem selectedOldBands_subset (G : ClubGuessingStarSequence) (a : LimitStage)
    (J : Set ℕ) (F : Set (old a.val)) (n : ℕ) :
    selectedOldBands G a J F n ⊆ oldBand G a n \ F := by
  by_cases hn : n ∈ J <;> simp [selectedOldBands, selectedSets, hn]

/-- Selected supports retain the precise missing-end shrinkage needed for supported motions. -/
theorem selectedOldBands_shrink (G : ClubGuessingStarSequence) (a : LimitStage)
    (J : Set ℕ) (F : Set (old a.val))
    {U : Set (LongRay × Ioc (0 : ℝ) 1)}
    (hU : U ∈ 𝓝 (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) :
    ∀ᶠ n : ℕ in atTop, selectedOldBands G a J F n ⊆
      (fun p : old a.val ↦ blowdown p.val) ⁻¹' U := by
  filter_upwards [targetBand_shrink G a U hU] with n hn
  intro p hp
  exact hn ((selectedOldBands_subset G a J F n hp).1)

/-- The selected compact tubes, extended by empty sets at unselected ladder indices. -/
def selectedFibreTubes {Y : Type*} {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    (J : Set ℕ) (e : ∀ n, X n ≃ₜ Complex.slitPlane) (t : ℕ → PrueferAttachment.Fibre)
    (j : ∀ n, PrueferAttachment.Attached (e n) → Y) (ε : J → ℝ) : ℕ → Set Y :=
  selectedSets J (fun i ↦ j i.val '' PrueferAttachment.fibreTube (e i.val) (t i.val) (ε i))

attribute [local instance] oldPositiveLimitTopology

/-- Retained charts construct the native placement for an arbitrary selected set of ladder
indices, avoiding a closed forbidden set. The whole selected compact tubes approach the
new origin uniformly; all forbidden points and the central incoming line remain fixed. -/
theorem exists_selected_nativePlacement (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    {A : Type*} [TopologicalSpace A] [Countable A]
    {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    (J : Set ℕ) (F : Set (old a.val)) (hF : IsClosed F)
    (e : ∀ n, X n ≃ₜ Complex.slitPlane) (t : ℕ → PrueferAttachment.Fibre)
    (j : ∀ n, PrueferAttachment.Attached (e n) → old a.val)
    (hj : ∀ n, IsOpenEmbedding (j n)) {o : A → old a.val} (ho : IsClosedEmbedding o)
    (hlabel : ∀ n s, j n (PrueferAttachment.fibre (e n) s) =
      ⟨fibrePoint (positiveLadder G a n) s, (G.ladder a).below (n + 1)⟩)
    (havoid : ∀ i : J, ∀ s ≤ t i.val, j i.val (PrueferAttachment.fibre (e i.val) s) ∉ F)
    (hs : IsOpenEmbedding (nativeStripInOld (positiveLimit G a)))
    (hdense : DenseRange (nativeStripInOld (positiveLimit G a)))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val)) :
    ∃ ε : J → ℝ, ∃ H : old a.val ≃ₜ old a.val, ∃ c : ℝ → ℝ,
      (∀ i : J, 0 < ε i ∧ selectedFibreTubes J e t j ε i.val ⊆ oldBand G a i.val \ F ∧
        IsClopen (o ⁻¹' selectedFibreTubes J e t j ε i.val) ∧
        IsCompact (o ⁻¹' selectedFibreTubes J e t j ε i.val)) ∧
      (∀ n, H '' selectedFibreTubes J e t j ε n ⊆
        range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n) ∧
      EqOn H id F ∧ EqOn H id (⋃ n, oldBand G a n)ᶜ ∧
      (∀ a', (∀ n, o a' ∉ selectedFibreTubes J e t j ε n) → H (o a') = o a') ∧
      (∃ K : ℕ → Set (old a.val), (∀ n, IsCompact (K n) ∧ K n ⊆ selectedOldBands G a J F n) ∧
        EqOn H id (⋃ n, K n)ᶜ ∧
        (∀ n, H '' selectedOldBands G a J F n = selectedOldBands G a J F n)) ∧
      Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ U ∈ 𝓝 ((0, 1) : ℝ × ℝ), ∀ᶠ n : ℕ in atTop,
        PrueferAttachment.relativeMap c '' movedNativeCoordinates (positiveLimit G a) H
          (selectedFibreTubes J e t j ε n) ⊆ U) ∧
      (∀ r, H (nativeCentralLine (positiveLimit G a) r) =
        nativeCentralLine (positiveLimit G a) r) := by
  let V : J → Set (old a.val) := fun i ↦ oldBand G a i.val \ F
  have hV : ∀ i, IsOpen (V i) := fun i ↦ (isOpen_oldBand G a hπ i.val).sdiff hF
  have hhead : ∀ i : J,
      (j i.val ∘ PrueferAttachment.fibre (e i.val)) '' Iic (t i.val) ⊆ V i := by
    intro i
    rintro _ ⟨s, hst, rfl⟩
    refine ⟨?_, havoid i s hst⟩
    change j i.val (PrueferAttachment.fibre (e i.val) s) ∈ oldBand G a i.val
    rw [hlabel]
    exact fibre_mem_oldBand G a i.val s
  have hloc : LocallyFinite V :=
    ((locallyFinite_oldBand G a hπ).comp_injective Subtype.val_injective).subset
      (fun _ ↦ sdiff_subset)
  have hdis : Pairwise fun i k : J ↦ Disjoint (V i) (V k) := by
    intro i k hik
    exact (pairwise_disjoint_oldBand G a (fun h ↦ hik (Subtype.ext h))).mono
      sdiff_subset sdiff_subset
  obtain ⟨ε, H, hε, hinto, hfix, horigin, K, hK, hfixK, hpres⟩ :=
    PrueferAttachment.exists_simultaneous_fibreTube_compression
      (fun i : J ↦ e i.val) (fun i : J ↦ t i.val) (fun i : J ↦ j i.val)
      (fun i : J ↦ hj i.val) ho V hV hhead hloc hdis hs.isOpen_range hdense
  let D := selectedFibreTubes J e t j ε
  have hD : ∀ n, IsCompact (D n) := by
    intro n
    by_cases hn : n ∈ J
    · simpa [D, selectedFibreTubes, selectedSets, hn] using
        (PrueferAttachment.isCompact_fibreTube (e n) (t n) (ε ⟨n, hn⟩)).image (hj n).continuous
    · simp [D, selectedFibreTubes, hn]
  have hinto' : ∀ n, H '' D n ⊆ range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n := by
    intro n
    by_cases hn : n ∈ J
    · have h := hinto ⟨n, hn⟩
      simpa only [D, selectedFibreTubes, selectedSets, dite_eq_left hn] using
        (show H '' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε ⟨n, hn⟩)) ⊆
          range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n from
            fun y hy ↦ ⟨(h hy).1, (h hy).2.1⟩)
    · simp [D, selectedFibreTubes, hn]
  have hfixAll : EqOn H id (⋃ n, oldBand G a n)ᶜ := by
    intro y hy
    apply hfix
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact hy (mem_iUnion.mpr ⟨i.val, hi.1⟩)
  obtain ⟨c, hc, hc0, hcz, _, hcontrol, _⟩ :=
    exists_nativePlacement_coefficient G a hs.isEmbedding H D hD hinto'
  refine ⟨ε, H, c, ?_, hinto', ?_, hfixAll, ?_, ⟨selectedSets J K, ?_, ?_, ?_⟩,
    hc, hc0, hcz, ?_, fixed_nativeCentralLine G a hfixAll⟩
  · intro i
    simpa only [selectedFibreTubes, selectedSets_mem] using hε i
  · intro y hy
    apply hfix
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact hi.2 hy
  · intro b hb
    apply horigin b
    intro i hi
    apply hb i.val
    simpa only [selectedFibreTubes, selectedSets_mem] using hi
  · intro n
    by_cases hn : n ∈ J
    · simpa [selectedSets, selectedOldBands, hn, V] using hK ⟨n, hn⟩
    · simp [selectedSets, selectedOldBands, hn]
  · simpa only [iUnion_selectedSets] using hfixK
  · intro n
    by_cases hn : n ∈ J
    · simpa [selectedOldBands, selectedSets, hn, V] using hpres ⟨n, hn⟩
    · simp [selectedOldBands, selectedSets, hn]
  · intro U hU
    exact movedNativeCoordinates_relative_shrink G a H D
      (fun n ↦ (hinto' n).trans inter_subset_right) c hc0 hcontrol hU

end TopologyByExample.GoodManifold
end

/-! ## Whole-envelope convergence in the actual native completion -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- Uniform slit-coordinate control gives uniform whole-envelope containment in every
neighborhood of the actual inserted origin. -/
theorem nativeSlit_envelopes_shrink (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (E : ℕ → Set (old a.val))
    (hinto : ∀ n, H '' E n ⊆ range (nativeStripInOld a))
    (hshrink : ∀ W ∈ 𝓝 ((0, 1) : ℝ × ℝ), ∀ᶠ n : ℕ in atTop,
      relativeMap c '' movedNativeCoordinates a H (E n) ⊆ W)
    {W : Set (nativeSlitData a hs H hπ c hcont hc hzero).Space}
    (hW : W ∈ 𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre fibreZero)) :
    ∀ᶠ n : ℕ in atTop, (nativeSlitData a hs H hπ c hcont hc hzero).old '' E n ⊆ W := by
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  let e := nativeJoinedChart a hs.isEmbedding H
  let f : (ℝ × ℝ) → D.Space := fun p ↦ D.coordinate.symm (e.symm p).val
  have hf : Continuous f := D.coordinate.symm.continuous.comp
    (continuous_subtypeVal.comp e.symm.continuous)
  have hf0 : f (0, 1) = D.fibre fibreZero := by
    apply D.coordinate.injective
    simp only [f, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_fibre]
    change (e.symm (0, 1)).val = (chartRay e fibreZero).val
    rw [chartRay, verticalRay_zero]
  have hpre : f ⁻¹' W ∈ 𝓝 ((0, 1) : ℝ × ℝ) := by
    apply hf.continuousAt.preimage_mem_nhds
    rwa [hf0]
  filter_upwards [hshrink _ hpre] with n hn
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨u, hu⟩ := hinto n (mem_image_of_mem H hy)
  have huB : nativeStripChart a u ∈ movedNativeCoordinates a H (E n) :=
    ⟨u, ⟨y, hy, hu.symm⟩, rfl⟩
  have hmem := hn (mem_image_of_mem (relativeMap c) huB)
  have he : (e.symm (nativeStripChart a u)).val = y := by
    rw [nativeJoinedChart_symm_val, Homeomorph.symm_apply_apply, hu, H.symm_apply_apply]
  have heq : f (relativeMap c (nativeStripChart a u)) = D.old y := by
    apply D.coordinate.injective
    simp only [f, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_old]
    change (e.symm (relativeMap c (nativeStripChart a u))).val =
      RelativeOpenEmbedding.extend (chartSlit e c) y
    rw [← he, RelativeOpenEmbedding.extend_apply_mem]
    simp only [chartSlit, Homeomorph.apply_symm_apply]
  exact heq ▸ hmem

/-- The selected compact origin traces are exactly the origins in the joined plane.
This uses the actual supported motion, which fixes every unselected origin. -/
theorem joined_origin_trace {A : Type*} (o : A → old a.val)
    (H : old a.val ≃ₜ old a.val) (E : ℕ → Set (old a.val))
    (horigin : ∀ b, o b ∉ range (nativeStripInOld a))
    (hinto : ∀ n, H '' E n ⊆ range (nativeStripInOld a))
    (hfixed : ∀ b, (∀ n, o b ∉ E n) → H (o b) = o b) :
    range o ∩ (H ⁻¹' range (nativeStripInOld a)) = ⋃ n, range o ∩ E n := by
  ext y
  constructor
  · rintro ⟨⟨b, rfl⟩, hb⟩
    by_contra hn
    have hnot : ∀ n, o b ∉ E n := fun n h ↦
      hn (mem_iUnion.mpr ⟨n, ⟨mem_range_self b, h⟩⟩)
    exact horigin b (by simpa only [mem_preimage, hfixed b hnot] using hb)
  · intro hy
    obtain ⟨n, ho, hn⟩ := mem_iUnion.mp hy
    exact ⟨ho, hinto n (mem_image_of_mem H hn)⟩

end TopologyByExample.GoodManifold
end

/-! ## The controls produced by one actual fibre attachment -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

/-- The new-stage controls supplied by the concrete one-fibre completion.
Its coordinate homeomorphism supplies a plane chart whenever the old stage has one. -/
structure AttachmentControl (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (O F : Set (old a.val)) (D : SlitCompletion.Data (old a.val) Fibre) : Prop where
  /-- The original strip remains open with its original topology. -/
  stripEmbedding : IsOpenEmbedding (D.old ∘ nativeStripInOld a)
  /-- The original strip is dense in the completed stage. -/
  stripDense : DenseRange (D.old ∘ nativeStripInOld a)
  /-- The new fibre has a retained standard insertion chart. -/
  fibreChart : ∃ j : Attached planeSlit → D.Space, IsOpenEmbedding j ∧
    ∀ r : Fibre, j (fibre planeSlit r) = D.fibre r
  /-- The literal blowdown is constant at the new cut on the inserted fibre. -/
  blowdownContinuous : Continuous (show D.Space → LongRay × Ioc (0 : ℝ) 1 from
    Sum.elim (fun p ↦ blowdown p.val) (fun _ ↦ nativeEnd a))
  /-- The old origins together with the new origin form a closed set. -/
  originsClosed : IsClosed (insert (D.fibre fibreZero) (D.old '' O))
  /-- The forbidden origins remain closed and therefore can be avoided near the new origin. -/
  forbiddenClosed : IsClosed (D.old '' F)
  /-- The prescribed original central vertical line approaches the new origin. -/
  verticalLimit : Tendsto (D.old ∘ nativeCentralLine a) atTop (𝓝 (D.fibre fibreZero))

variable (a : PositiveIndex) [TopologicalSpace (old a.val)] [T2Space (old a.val)]

/-- All stage controls follow for the actual native completion from the proved motion-end
and compact-origin controls. The conclusion concerns the explicitly defined native completion. -/
theorem nativeSlit_control (hs : IsOpenEmbedding (nativeStripInOld a))
    (hdense : DenseRange (nativeStripInOld a)) (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)))
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    {O F : Set (old a.val)} (hO : IsClosed O) (hF : IsClosed F)
    (hFU : F ⊆ (H ⁻¹' range (nativeStripInOld a))ᶜ)
    (C : ℕ → Set (old a.val)) (hC : ∀ n, IsCompact (C n))
    (htrace : O ∩ (H ⁻¹' range (nativeStripInOld a)) = ⋃ n, C n)
    (htail : ∀ W ∈ 𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre fibreZero),
      ∀ᶠ n : ℕ in atTop, (nativeSlitData a hs H hπ c hcont hc hzero).old '' C n ⊆ W) :
    AttachmentControl a O F (nativeSlitData a hs H hπ c hcont hc hzero) := by
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  let e := nativeJoinedChart a hs.isEmbedding H
  let hU := hs.isOpen_range.preimage H.continuous
  let hfix := nativeJoinedChart_boundaryIdentity a hs.isEmbedding H hπ c hcont hc hzero
  refine ⟨D.isOpenEmbedding_old.comp hs, ?_, ?_,
    continuous_nativeSlit_blowdown a hs H hπ c hcont hc hzero hend, ?_, ?_, ?_⟩
  · exact (denseRange_placed_old hU e c hcont hc hzero hfix).comp hdense
      D.isOpenEmbedding_old.continuous
  · let j : Attached planeSlit → D.Space :=
      fun p ↦ D.coordinate.symm (e.symm (verticalRayChart p)).val
    refine ⟨j, D.coordinate.symm.isOpenEmbedding.comp
      (hU.isOpenEmbedding_subtypeVal.comp
        (e.symm.isOpenEmbedding.comp verticalRayChart.isOpenEmbedding)), ?_⟩
    intro r
    apply D.coordinate.injective
    simp only [j, Homeomorph.apply_symm_apply, verticalRayChart_fibre]
    rfl
  · exact isClosed_placed_origins hU e c hcont hc hzero hfix hO C hC htrace htail
  · apply isClosed_old_image_of_fixed D hF
    intro y hy
    exact RelativeOpenEmbedding.extend_apply_notMem (chartSlit e c) (hFU hy)
  · exact nativeSlit_central_tendsto a hs H hπ c hcont hc hzero hcentral
      (tendsto_height_of_nativeHeight nativeHeight.tendsto_atTop)

end TopologyByExample.GoodManifold
end

/-! ## The concrete positive attachment interface -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The literal set of all origins already present in an old stage. -/
def oldOriginSet (a : Index) : Set (old a) := {p | ∃ b : PositiveIndex, p.val = origin b}

/-- Compact selected fibre tails at the newly inserted origin, when its index is a limit. -/
def NewCompactTail (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    [TopologicalSpace (old a.val)] (C : SlitCompletion.Data (old a.val) Fibre) : Prop :=
  ∀ h : IsSuccLimit a.val, ∀ K : Set Fibre, IsCompact K →
    ∀ U ∈ 𝓝 (C.fibre icoZero), ∃ k : ℕ, ∀ n ≥ k, Active G S ⟨a.val, h⟩ n →
      (fun r : Fibre ↦ C.old ⟨fibrePoint (positiveLadder G ⟨a.val, h⟩ n) r,
        (G.ladder ⟨a.val, h⟩).below (n + 1)⟩) '' K ⊆ U

/-- Actual completion data and the proved new-origin controls for one positive stage. -/
structure PositiveAttachment (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (a : PositiveIndex) [TopologicalSpace (old a.val)] where
  /-- The explicitly constructed completion. -/
  completion : SlitCompletion.Data (old a.val) Fibre
  /-- The old origins excluded near the new origin. -/
  forbidden : Set (old a.val)
  /-- The geometric control supplied by the concrete native slit construction. -/
  control : AttachmentControl a (oldOriginSet a.val) forbidden completion
  /-- Every old origin of rank at least the new rank belongs to the forbidden set. -/
  rankCover : ∀ b : PositiveIndex, ∀ hb : b.val < a.val, S.level a.val ≤ S.level b.val →
    (⟨origin b, hb⟩ : old a.val) ∈ forbidden
  /-- Compact old fibre pieces converge along the selected ladder when the new index is a limit. -/
  compactTail : NewCompactTail G S a completion

end TopologyByExample.GoodManifold
end

/-! ## Retaining every local control after an actual positive attachment -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]
  (C : SlitCompletion.Data (old a.val) Fibre)

/-- The literal origin set is precisely the transported old origins together with the new one. -/
theorem completed_originSet :
    (completedStageHomeomorph a C).symm ''
      insert (C.fibre icoZero) (C.old '' oldOriginSet a.val) =
        {p : CompletedStage a C | ∃ b : PositiveIndex, p.val = origin b} := by
  ext p
  constructor
  · rintro ⟨q, hq, rfl⟩
    rcases hq with rfl | ⟨r, ⟨b, hb⟩, rfl⟩
    · exact ⟨a, rfl⟩
    · exact ⟨b, hb⟩
  · rintro ⟨b, hb⟩
    have hba : b.val ≤ a.val := by
      have hp := p.property
      rw [hb] at hp
      exact hp
    rcases hba.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      exact ⟨C.fibre icoZero, Or.inl rfl, Subtype.ext hb.symm⟩
    · let q : old a.val := ⟨origin b, hlt⟩
      exact ⟨C.old q, Or.inr ⟨q, ⟨b, rfl⟩, rfl⟩, Subtype.ext hb.symm⟩

/-- Blowdown on the transported carrier is the literal sum blowdown. -/
theorem completed_blowdown (p : C.Space) :
    blowdown ((completedStageHomeomorph a C).symm p).val =
      Sum.elim (fun q : old a.val ↦ blowdown q.val) (fun _ : Fibre ↦ nativeEnd a) p := by
  cases p <;> rfl

/-- The actual attachment extends every previously proved local control. -/
theorem localControl_of_positiveAttachment
    (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hc : CoherentBefore a.val t) :
    letI : TopologicalSpace (old a.val) :=
      inferInstanceAs (TopologicalSpace (earlierStages G S a.val t ht hc).Old)
    ∀ Q : PositiveAttachment G S a,
      LocalControl G S a.val (completedStageTopology a Q.completion) := by
  let D := earlierStages G S a.val t ht hc
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace D.Old)
  intro Q
  let C := Q.completion
  let : TopologicalSpace (stage a.val) := completedStageTopology a C
  let e := completedStageHomeomorph a C
  let inc : D.Old → stage a.val := fun p ↦ ⟨p.val, old_subset_stage a.val p.property⟩
  have hi : IsOpenEmbedding inc := isOpenEmbedding_completed_old a C
  let prev (b : Index) (hb : b < a.val) : D.Stage ⟨b, hb⟩ → stage a.val :=
    inc ∘ D.piece (some ⟨b, hb⟩)
  have hpemb (b : Index) (hb : b < a.val) : IsOpenEmbedding (prev b hb) :=
    hi.comp (D.isOpenEmbedding_piece (some ⟨b, hb⟩))
  refine {
    plane := ⟨completedStageChart a C (Classical.choice (D.nonempty_homeomorph_old a.property))⟩
    stripEmbedding := ?_
    stripDense := ?_
    blowdownContinuous := ?_
    originsClosed := ?_
    lowerOriginNeighbourhood := ?_
    fibreCharts := ?_
    verticalLimit := ?_
    compactTail := ?_ }
  · exact e.symm.isOpenEmbedding.comp Q.control.stripEmbedding
  · exact e.symm.surjective.denseRange.comp Q.control.stripDense e.symm.continuous
  · have hh := Q.control.blowdownContinuous.comp e.continuous
    apply hh.congr
    intro p
    symm
    exact (congrArg (fun q : CompletedStage a C ↦ blowdown q.val)
      (e.symm_apply_apply p)).symm.trans (completed_blowdown a C (e p))
  · exact (completed_originSet a C) ▸ e.symm.isClosedMap _ Q.control.originsClosed
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      let U : Set (stage a.val) := e ⁻¹' (C.old '' Q.forbidden)ᶜ
      refine ⟨U, Q.control.forbiddenClosed.isOpen_compl.preimage e.continuous, ?_, ?_⟩
      · change e (stageOriginPoint a.val a le_rfl) ∉ C.old '' Q.forbidden
        have he : e (stageOriginPoint a.val a le_rfl) = C.fibre icoZero :=
          completedStageHomeomorph_fibre a C icoZero
        rintro ⟨p, _, hp⟩
        have h := hp.trans he
        change Sum.inl _ = Sum.inr _ at h
        cases h
      · intro b hb hU
        rcases hb.eq_or_lt with heq | hlt
        · exact Or.inl (Subtype.ext heq)
        · apply Or.inr
          by_contra hn
          have hF := Q.rankCover b hlt (le_of_not_gt hn)
          apply hU
          refine ⟨⟨origin b, hlt⟩, hF, ?_⟩
          exact (completedStageHomeomorph_old a C ⟨origin b, hlt⟩).symm
    · obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val hlt).lowerOriginNeighbourhood b le_rfl
      refine ⟨prev b.val hlt '' V, (hpemb b.val hlt).isOpenMap V hV,
        ⟨stageOriginPoint b.val b le_rfl, hbV, rfl⟩, ?_⟩
      intro c hca hcV
      obtain ⟨p, hp, he⟩ := hcV
      have hep : p.val = origin c := congrArg (fun p : stage a.val ↦ p.val) he
      have hcb : c.val ≤ b.val := by
        have hs := p.property
        rw [hep] at hs
        exact hs
      apply hlow c hcb
      have he' : stageOriginPoint b.val c hcb = p := Subtype.ext hep.symm
      rwa [he']
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      obtain ⟨j, hj, hf⟩ := Q.control.fibreChart
      refine ⟨e.symm ∘ j, e.symm.isOpenEmbedding.comp hj, ?_⟩
      intro r
      exact congrArg e.symm (hf r)
    · obtain ⟨j, hj, hf⟩ := (ht b.val hlt).fibreCharts b le_rfl
      refine ⟨prev b.val hlt ∘ j, (hpemb b.val hlt).comp hj, ?_⟩
      intro r
      exact congrArg (prev b.val hlt) (hf r)
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      exact e.symm.continuous.continuousAt.tendsto.comp Q.control.verticalLimit
    · let := t b.val hlt
      exact (hpemb b.val hlt).continuous.continuousAt.tendsto.comp
        ((ht b.val hlt).verticalLimit b le_rfl)
  · intro b hb K hK U hU
    rcases hb.eq_or_lt with heq | hlt
    · have hlim : IsSuccLimit a.val := heq ▸ b.property
      have hb' : b = (⟨a.val, hlim⟩ : LimitStage) := Subtype.ext heq
      subst b
      have hpre : e.symm ⁻¹' U ∈ 𝓝 (C.fibre icoZero) :=
        e.symm.continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨k, hk⟩ := Q.compactTail hlim K hK _ hpre
      refine ⟨k, fun n hn ha ↦ ?_⟩
      rintro _ ⟨r, hr, rfl⟩
      exact hk n hn ha ⟨r, hr, rfl⟩
    · let := t b.val hlt
      have hpre : prev b.val hlt ⁻¹' U ∈
          𝓝 (stageOriginPoint b.val (positiveLimit G b) le_rfl) :=
        (hpemb b.val hlt).continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨k, hk⟩ := (ht b.val hlt).compactTail b le_rfl K hK _ hpre
      refine ⟨k, fun n hn ha ↦ ?_⟩
      rintro _ ⟨r, hr, rfl⟩
      exact hk n hn ha ⟨r, hr, rfl⟩

/-- Every earlier completed stage remains open after the actual positive attachment. -/
theorem isOpenEmbedding_earlier_completed
    (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hc : CoherentBefore a.val t) :
    letI : TopologicalSpace (old a.val) :=
      inferInstanceAs (TopologicalSpace (earlierStages G S a.val t ht hc).Old)
    ∀ Q : PositiveAttachment G S a, ∀ b (hb : b < a.val),
      @IsOpenEmbedding (stage b) (stage a.val) (t b hb)
        (completedStageTopology a Q.completion)
        (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩) := by
  let D := earlierStages G S a.val t ht hc
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace D.Old)
  intro Q b hb
  let := completedStageTopology a Q.completion
  exact (isOpenEmbedding_completed_old a Q.completion).comp
    (D.isOpenEmbedding_piece (some ⟨b, hb⟩))

end TopologyByExample.GoodManifold
end

/-! ## Constructing a controlled attachment at a limit stage -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

attribute [local instance] oldPositiveLimitTopology

/-- The literal earlier fibre at one positive ladder point, in the old-stage carrier. -/
def oldLadderFibre (G : ClubGuessingStarSequence) (a : LimitStage) (n : ℕ)
    (s : Fibre) : old a.val :=
  ⟨fibrePoint (positiveLadder G a n) s, (G.ladder a).below (n + 1)⟩

/-- The actual controlled one-fibre attachment at a limit stage. The hypotheses concern
only already constructed old-stage topology and retained charts; the new topology,
ambient placement, and compact-tail behavior are constructed in the proof. -/
theorem exists_selected_attachment (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    {A : Type*} [TopologicalSpace A] [Countable A]
    (J : Set ℕ) (F : Set (old a.val)) (hF : IsClosed F)
    (j : ℕ → Attached planeSlit → old a.val) (hj : ∀ n, IsOpenEmbedding (j n))
    {o : A → old a.val} (ho : IsClosedEmbedding o)
    (hlabel : ∀ n s, j n (fibre planeSlit s) = oldLadderFibre G a n s)
    (havoid : ∀ i : J, ∀ s : Fibre, oldLadderFibre G a i.val s ∉ F)
    (hs : IsOpenEmbedding (nativeStripInOld (positiveLimit G a)))
    (hdense : DenseRange (nativeStripInOld (positiveLimit G a)))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (horigin : ∀ b, o b ∉ range (nativeStripInOld (positiveLimit G a)))
    (hFM : F ⊆ (range (nativeStripInOld (positiveLimit G a)))ᶜ) :
    ∃ D : SlitCompletion.Data (old a.val) Fibre,
      AttachmentControl (positiveLimit G a) (range o) F D ∧
      ∀ K : Set Fibre, IsCompact K → ∀ W ∈ 𝓝 (D.fibre fibreZero),
        ∀ᶠ n : ℕ in atTop, n ∈ J → (D.old ∘ oldLadderFibre G a n) '' K ⊆ W := by
  let : T2Space (old (positiveLimit G a).val) := inferInstanceAs (T2Space (old a.val))
  obtain ⟨ε, H, c, hε, hinto, hfixF, _, horigfix, ⟨K, hK, hfixK, hpres⟩,
      hcont, hc, hzero, hshrink, hcentral⟩ :=
    exists_selected_nativePlacement G a J F hF (fun _ ↦ planeSlit) exhaustingHead j hj ho
      hlabel (fun i s _ ↦ by rw [hlabel]; exact havoid i s) hs hdense hπ
  let E := selectedFibreTubes J (fun _ ↦ planeSlit) exhaustingHead j ε
  let D := nativeSlitData (positiveLimit G a) hs H hπ c hcont hc hzero
  have hE : ∀ n, IsCompact (E n) := by
    intro n
    by_cases hn : n ∈ J
    · simpa only [E, selectedFibreTubes, selectedSets, dite_eq_left hn] using
        (isCompact_fibreTube planeSlit (exhaustingHead n) (ε ⟨n, hn⟩)).image (hj n).continuous
    · simp [E, selectedFibreTubes, hn]
  have hintoM : ∀ n, H '' E n ⊆ range (nativeStripInOld (positiveLimit G a)) :=
    fun n ↦ (hinto n).trans inter_subset_left
  have htailE : ∀ W ∈ 𝓝 (D.fibre fibreZero), ∀ᶠ n : ℕ in atTop, D.old '' E n ⊆ W :=
    fun _ hW ↦ nativeSlit_envelopes_shrink (positiveLimit G a) hs H hπ c hcont hc hzero
      E hintoM hshrink hW
  have hend := nativeJoinedChart_end (positiveLimit G a) hs.isEmbedding H hπ K
    (selectedOldBands G a J F) (fun n ↦ (hK n).1) (fun n ↦ (hK n).2)
    (fun _ hW ↦ selectedOldBands_shrink G a J F hW) hfixK hpres
  have hFU : F ⊆ (H ⁻¹' range (nativeStripInOld (positiveLimit G a)))ᶜ := by
    intro y hy hmem
    exact hFM hy (by simpa only [mem_preimage, hfixF hy, id_eq] using hmem)
  have htrace := joined_origin_trace (positiveLimit G a) o H E horigin hintoM horigfix
  have hcontrol : AttachmentControl (positiveLimit G a) (range o) F D := by
    apply nativeSlit_control (positiveLimit G a) hs hdense H hπ c hcont hc hzero hend hcentral
      ho.isClosed_range hF hFU (fun n ↦ range o ∩ E n)
      (fun n ↦ (hE n).inter_left ho.isClosed_range) htrace
    intro W hW
    filter_upwards [htailE W hW] with n hn
    exact (image_mono inter_subset_right).trans hn
  refine ⟨D, hcontrol, ?_⟩
  intro L hL W hW
  apply compactTail_of_cofinal_heads_selected
    (fun n ↦ D.old ∘ oldLadderFibre G a n) exhaustingHead (D.fibre fibreZero)
    (fun n ↦ n ∈ J) cofinal_exhaustingHead ?_ hL hW
  intro V hV
  filter_upwards [htailE V hV] with n hn hactive
  rintro _ ⟨s, hs, rfl⟩
  apply hn
  refine ⟨oldLadderFibre G a n s, ?_, rfl⟩
  change oldLadderFibre G a n s ∈ selectedFibreTubes J (fun _ ↦ planeSlit) exhaustingHead j ε n
  rw [selectedFibreTubes, selectedSets_mem J _ (⟨n, hactive⟩ : J)]
  rw [← hlabel n s]
  apply mem_image_of_mem
  exact interior_subset (fibre_initial_subset_interior_tube planeSlit (exhaustingHead n)
    (hε ⟨n, hactive⟩).1 ⟨s, hs, rfl⟩)

end TopologyByExample.GoodManifold
end

/-! ## A fibre attachment with no selected old fibres -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

/-- The actual empty-selection attachment at any positive cut, in particular at a
successor stage. No motion or ambient extension is supplied as a hypothesis. -/
theorem exists_unselected_attachment (a : PositiveIndex)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    (hs : IsOpenEmbedding (nativeStripInOld a))
    (hdense : DenseRange (nativeStripInOld a))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    {O : Set (old a.val)} (hO : IsClosed O)
    (hOM : O ⊆ (range (nativeStripInOld a))ᶜ) :
    ∃ D : SlitCompletion.Data (old a.val) Fibre, AttachmentControl a O O D := by
  let H := Homeomorph.refl (old a.val)
  let c := fun x : ℝ ↦ |x|
  have hcont : Continuous c := continuous_abs
  have hc : ∀ x, 0 ≤ c x := abs_nonneg
  have hzero : ∀ x, c x = 0 ↔ x = 0 := fun _ ↦ abs_eq_zero
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  have hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
    simpa only [nativeJoinedChart_symm_val, H, Homeomorph.refl_symm,
      Homeomorph.refl_apply, id_eq] using nativeStripChart_end a
  refine ⟨D, nativeSlit_control a hs hdense H hπ c hcont hc hzero hend
    (fun _ ↦ rfl) hO hO hOM (fun _ ↦ ∅) (fun _ ↦ isCompact_empty) ?_ ?_⟩
  · simp only [H, Homeomorph.refl_apply, preimage_id_eq, iUnion_empty]
    exact disjoint_iff_inter_eq_empty.mp (disjoint_left.mpr fun y hy hyM ↦ hOM hy hyM)
  · intro W _
    exact Eventually.of_forall fun _ ↦ by simp

end TopologyByExample.GoodManifold
end

/-! ## Constructing an attachment from coherent earlier stages -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

/-- A literal old origin never belongs to the original strip parametrization. -/
theorem oldOrigin_not_mem_native (a : PositiveIndex) (D : EarlierStages a.val)
    (b : OldOriginIndex a.val) : D.oldOrigin b ∉ range (nativeStripInOld a) := by
  rintro ⟨p, hp⟩
  have he : (p.2 : ℝ) = 1 := congrArg (fun y : old a.val ↦ height y.val) hp
  exact (ne_of_lt p.2.property.2) he

/-- Every coherent family of controlled earlier stages admits an actual controlled positive
attachment. All topology, chart, support, and compact-tail hypotheses are discharged here. -/
theorem exists_positiveAttachment_of_earlier (G : ClubGuessingStarSequence)
    (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hcoh : CoherentBefore a.val t) :
    let E := earlierStages G S a.val t ht hcoh
    letI : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace E.Old)
    Nonempty (PositiveAttachment G S a) := by
  let E := earlierStages G S a.val t ht hcoh
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace E.Old)
  let eOld := Classical.choice (E.nonempty_homeomorph_old a.property)
  let : T2Space (old a.val) := eOld.isEmbedding.t2Space
  let : TopologicalSpace (OldOriginIndex a.val) :=
    TopologicalSpace.induced E.oldOrigin inferInstance
  have hs : IsOpenEmbedding (nativeStripInOld a) := E.isOpenEmbedding_piece none
  have hdense : DenseRange (nativeStripInOld a) :=
    LocalControl.denseRange_old_strip G S a.val t ht hcoh
  have hπ : Continuous (fun p : old a.val ↦ blowdown p.val) :=
    LocalControl.continuous_old_blowdown G S a.val t ht hcoh
  have ho : IsClosedEmbedding E.oldOrigin :=
    LocalControl.isClosedEmbedding_oldOrigin G S a.val t ht hcoh
  have hO : range E.oldOrigin = oldOriginSet a.val :=
    LocalControl.range_oldOrigin G S a.val t ht hcoh
  have horigin : ∀ b, E.oldOrigin b ∉ range (nativeStripInOld a) :=
    oldOrigin_not_mem_native a E
  by_cases hlim : IsSuccLimit a.val
  · let J : Set ℕ := {n | Active G S ⟨a.val, hlim⟩ n}
    let F := E.oldOrigin '' {q : OldOriginIndex a.val | S.level a.val ≤ S.level q.val.val}
    have hF : IsClosed F := LocalControl.isClosed_old_upper_rank G S a.val t ht hcoh _
    choose j hj hlabel using fun n ↦
      LocalControl.old_fibre_chart G S a.val t ht hcoh
        ⟨positiveLadder G ⟨a.val, hlim⟩ n, (G.ladder ⟨a.val, hlim⟩).below (n + 1)⟩
    have havoid : ∀ i : J, ∀ s : Fibre, oldLadderFibre G ⟨a.val, hlim⟩ i.val s ∉ F := by
      intro i s
      apply LocalControl.old_fibre_avoids_upper_rank G S a.val t ht hcoh (S.level a.val)
        ⟨positiveLadder G ⟨a.val, hlim⟩ i.val, (G.ladder ⟨a.val, hlim⟩).below (i.val + 1)⟩
      have hi := i.property
      change S.level ((G.ladder ⟨a.val, hlim⟩).point (i.val + 1)) + 1 = S.level a.val at hi
      change S.level ((G.ladder ⟨a.val, hlim⟩).point (i.val + 1)) < S.level a.val
      omega
    have hFM : F ⊆ (range (nativeStripInOld a))ᶜ := by
      rintro _ ⟨q, _, rfl⟩
      exact horigin q
    obtain ⟨C, hC, htail⟩ := @exists_selected_attachment G ⟨a.val, hlim⟩
      (inferInstanceAs (TopologicalSpace E.Old)) eOld.isEmbedding.t2Space
      (OldOriginIndex a.val) (TopologicalSpace.induced E.oldOrigin inferInstance) inferInstance
      J F hF j hj E.oldOrigin ho hlabel havoid hs hdense hπ horigin hFM
    refine ⟨⟨C, F, ?_, ?_, ?_⟩⟩
    · rw [← hO]
      exact hC
    · intro q hq hlevel
      exact ⟨⟨q, hq⟩, hlevel, rfl⟩
    · intro h K hK U hU
      obtain ⟨k, hk⟩ := eventually_atTop.mp (htail K hK U hU)
      refine ⟨k, ?_⟩
      intro n hn hactive
      exact hk n hn hactive
  · have hOM : oldOriginSet a.val ⊆ (range (nativeStripInOld a))ᶜ := by
      rw [← hO]
      rintro _ ⟨q, rfl⟩
      exact horigin q
    obtain ⟨C, hC⟩ := exists_unselected_attachment a hs hdense hπ (hO ▸ ho.isClosed_range) hOM
    refine ⟨⟨C, oldOriginSet a.val, hC, ?_, ?_⟩⟩
    · intro q hq _
      exact ⟨q, rfl⟩
    · intro h
      exact (hlim h).elim

end TopologyByExample.GoodManifold
end

/-! ## The constructed controlled Dowker manifold -/

noncomputable section
open Set Order Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The actual initial and positive constructions extend every coherent controlled history. -/
theorem localControl_hasStageExtension (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    HasStageExtension (LocalControl G S) := by
  intro a t ht hc
  by_cases ha : a = zero
  · subst a
    refine ⟨initialTopology, initialLocalControl G S, ?_⟩
    intro b hb
    exact ((not_lt_of_ge (zero_le b)) hb).elim
  · let a' : PositiveIndex := ⟨a, lt_of_le_of_ne (zero_le a) (Ne.symm ha)⟩
    let D := earlierStages G S a t ht hc
    let : TopologicalSpace (old a) := inferInstanceAs (TopologicalSpace D.Old)
    obtain ⟨Q⟩ := exists_positiveAttachment_of_earlier G S a' t ht hc
    exact ⟨completedStageTopology a' Q.completion,
      localControl_of_positiveAttachment G S a' t ht hc Q,
      isOpenEmbedding_earlier_completed G S a' t ht hc Q⟩

/-- Actual controlled stage topologies exist simultaneously at every countable ordinal. -/
theorem exists_controlled_topologies (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∃ t : ∀ a : Index, TopologicalSpace (stage a), (∀ a, LocalControl G S a (t a)) ∧
      ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
        (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩) :=
  (localControl_hasStageExtension G S).exists_coherent_topologies

/-- The actual stage family and its induced origin profile satisfy every surface control. -/
theorem exists_controlled_surface (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∃ D : StageData, ∃ P : OriginProfile G S, SurfaceControl D P := by
  obtain ⟨t, ht, hc⟩ := exists_controlled_topologies G S
  exact ⟨controlledStageData G S t ht hc, (LocalControl.inducedOriginControl G S t ht hc).profile,
    LocalControl.surfaceControl G S t ht hc⟩

/-- The constructed stage family, selected from the proved simultaneous construction. -/
def constructedStages (G : ClubGuessingStarSequence) (S : StationaryLevels) : StageData :=
  Classical.choose (exists_controlled_surface G S)

/-- The actual origin profile in the selected construction. -/
def constructedOriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    OriginProfile G S := Classical.choose (Classical.choose_spec (exists_controlled_surface G S))

/-- All controls hold for the selected actual construction. -/
theorem constructedSurfaceControl (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    SurfaceControl (constructedStages G S) (constructedOriginProfile G S) :=
  Classical.choose_spec (Classical.choose_spec (exists_controlled_surface G S))

/-- Good's manifold under the precise club-guessing principle. -/
abbrev Space (h : ClubGuessingStar) :=
  (constructedStages (Classical.choice h) stationaryLevels).Space

/-- The proved control of Good's manifold, with no topological existence hypothesis. -/
theorem space_control (h : ClubGuessingStar) :
    SurfaceControl (constructedStages (Classical.choice h) stationaryLevels)
      (constructedOriginProfile (Classical.choice h) stationaryLevels) :=
  constructedSurfaceControl (Classical.choice h) stationaryLevels

end TopologyByExample.GoodManifold
end

/-! ## The properties of the constructed Good manifold -/

noncomputable section
namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (h : ClubGuessingStar)

/-- The constructed manifold is normal. -/
theorem normalSpace : NormalSpace (Space h) := (space_control h).normalSpace

/-- The constructed manifold is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (Space h) :=
  (space_control h).toOriginStageData.not_completelyNormalSpace

/-- The constructed manifold is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (Space h) :=
  (space_control h).toOriginStageData.not_countablyMetacompactSpace

/-- The constructed manifold has more than one point. -/
instance : Nontrivial (Space h) := by
  apply not_subsingleton_iff_nontrivial.mp
  intro hs
  exact not_completelyNormalSpace h inferInstance

/-- Six direct facts determine the manifold's connectedness, separation and covering profile. -/
theorem study_facts :
    T2Space (Space h) ∧ NormalSpace (Space h) ∧ ¬CompletelyNormalSpace (Space h) ∧
    InjectivelyPathConnectedSpace (Space h) ∧ LocallyInjectivelyPathConnectedSpace (Space h) ∧
    ¬CountablyMetacompactSpace (Space h) :=
  (space_control h).study_facts

end TopologyByExample.GoodManifold
end

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.KleinBottle
section _Consolidated_003

/-!
# The Klein bottle

We construct the Klein bottle `TopologyByExample.KleinBottle` as the orbit space of the free,
properly discontinuous action of the Klein bottle group `KleinGroup ≅ ℤ ⋊ ℤ` on `ℝ × ℝ`:
`(m, n) • (x, y) = (x + m, (-1)^m * y + n)`.

From the universal covering map `ℝ × ℝ → KleinBottle` and the standard 4-cell decomposition
(one 0-cell, two 1-cells, one 2-cell) we establish:

* `KleinBottle` is compact, Hausdorff, path-connected, and a CW-complex
  (`KleinBottle.cwComplexSpace`).
* `KleinBottle` is aspherical (`KleinBottle.asphericalSpace`), since its universal cover `ℝ × ℝ`
  is contractible.
* `KleinBottle` has torsion-free fundamental group
  (`KleinBottle.torsionFreeFundamentalGroupSpace`), isomorphic to `KleinGroupᵐᵒᵖ`.
* `KleinBottle` does not have torsion-free integral homology
  (`KleinBottle.not_torsionFreeHomologySpace`), since by the Hurewicz isomorphism its first
  integral homology is isomorphic to the abelianization of `KleinGroup`, which has an element of
  order `2`.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample

/-! ### The Klein bottle fundamental group `ℤ ⋊ ℤ` -/

/-- The fundamental group of the Klein bottle, `ℤ ⋊ ℤ` with multiplication
`(m₁, n₁) * (m₂, n₂) = (m₁ + m₂, n₁ + (-1)^m₁ * n₂)`. -/
@[ext]
structure KleinGroup where
  /-- The glide-reflection coordinate. -/
  fst : ℤ
  /-- The vertical translation coordinate. -/
  snd : ℤ
  deriving DecidableEq

namespace KleinGroup

/-- The parity sign `(-1)^m ∈ {1, -1}` of an integer `m`. -/
def sign (m : ℤ) : ℤ := if Even m then 1 else -1

theorem sign_zero : sign 0 = 1 := by simp [sign]

theorem sign_one : sign 1 = -1 := by simp [sign]

theorem sign_add (m₁ m₂ : ℤ) : sign (m₁ + m₂) = sign m₁ * sign m₂ := by
  unfold sign
  by_cases h₁ : Even m₁ <;> by_cases h₂ : Even m₂ <;> simp [Int.even_add, h₁, h₂]

theorem sign_neg (m : ℤ) : sign (-m) = sign m := by
  simp [sign, even_neg]

theorem sign_mul_self (m : ℤ) : sign m * sign m = 1 := by
  unfold sign
  split_ifs <;> norm_num

theorem sign_mul_self_real (m : ℤ) : (sign m : ℝ) * (sign m : ℝ) = 1 := by
  exact_mod_cast sign_mul_self m

theorem sign_abs_real (m : ℤ) : |(sign m : ℝ)| = 1 := by
  unfold sign
  split_ifs <;> norm_num

theorem sign_cast_zmod2 (m : ℤ) : (sign m : ZMod 2) = 1 := by
  unfold sign
  split_ifs <;> decide

instance : Group KleinGroup where
  mul g h := ⟨g.fst + h.fst, g.snd + sign g.fst * h.snd⟩
  one := ⟨0, 0⟩
  inv g := ⟨-g.fst, -(sign g.fst * g.snd)⟩
  mul_assoc g h k := by
    apply KleinGroup.ext
    · change g.fst + h.fst + k.fst = g.fst + (h.fst + k.fst); ring
    · change g.snd + sign g.fst * h.snd + sign (g.fst + h.fst) * k.snd =
        g.snd + sign g.fst * (h.snd + sign h.fst * k.snd)
      rw [sign_add]; ring
  one_mul g := by
    apply KleinGroup.ext
    · change 0 + g.fst = g.fst; ring
    · change 0 + sign 0 * g.snd = g.snd; rw [sign_zero]; ring
  mul_one g := by
    apply KleinGroup.ext
    · change g.fst + 0 = g.fst; ring
    · change g.snd + sign g.fst * 0 = g.snd; ring
  inv_mul_cancel g := by
    apply KleinGroup.ext
    · change -g.fst + g.fst = 0; ring
    · change -(sign g.fst * g.snd) + sign (-g.fst) * g.snd = 0
      rw [sign_neg]; ring

@[simp] theorem one_fst : (1 : KleinGroup).fst = 0 := rfl
@[simp] theorem one_snd : (1 : KleinGroup).snd = 0 := rfl
@[simp] theorem mul_fst (g h : KleinGroup) : (g * h).fst = g.fst + h.fst := rfl
@[simp] theorem mul_snd (g h : KleinGroup) : (g * h).snd = g.snd + sign g.fst * h.snd := rfl
@[simp] theorem inv_fst (g : KleinGroup) : g⁻¹.fst = -g.fst := rfl
@[simp] theorem inv_snd (g : KleinGroup) : g⁻¹.snd = -(sign g.fst * g.snd) := rfl

theorem pow_fst (g : KleinGroup) (n : ℕ) : (g ^ n).fst = n * g.fst := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_fst, ih]
    push_cast
    ring

theorem pow_snd_of_fst_eq_zero {g : KleinGroup} (hg : g.fst = 0) (n : ℕ) :
    (g ^ n).snd = n * g.snd := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_snd, pow_fst, hg, mul_zero, sign_zero, one_mul, ih]
    push_cast
    ring

/-- `KleinGroup` is torsion-free. -/
theorem eq_one_of_pow_eq_one {g : KleinGroup} {n : ℕ} (hn : n ≠ 0) (hgn : g ^ n = 1) :
    g = 1 := by
  have h1 : (g ^ n).fst = 0 := congrArg KleinGroup.fst hgn
  rw [pow_fst] at h1
  have hfst : g.fst = 0 := (mul_eq_zero.mp h1).resolve_left (Nat.cast_ne_zero.mpr hn)
  have h2 : (g ^ n).snd = 0 := congrArg KleinGroup.snd hgn
  rw [pow_snd_of_fst_eq_zero hfst] at h2
  have hsnd : g.snd = 0 := (mul_eq_zero.mp h2).resolve_left (Nat.cast_ne_zero.mpr hn)
  ext <;> assumption

/-- The homomorphism `(m, n) ↦ n mod 2` into `ZMod 2`. -/
def mod2Hom : KleinGroup →* Multiplicative (ZMod 2) where
  toFun g := Multiplicative.ofAdd (g.snd : ZMod 2)
  map_one' := by simp
  map_mul' g h := by
    apply Multiplicative.toAdd.injective
    simp [sign_cast_zmod2]

/-- The abelianization of `KleinGroup` has an element of order `2`. -/
theorem exists_order_two_abelianization :
    ∃ x : Group.Abelianization KleinGroup, x ≠ 1 ∧ x ^ 2 = 1 := by
  let a : KleinGroup := ⟨1, 0⟩
  let b : KleinGroup := ⟨0, 1⟩
  refine ⟨Group.Abelianization.of b, ?_, ?_⟩
  · intro h
    have hval := congrArg (Group.Abelianization.lift mod2Hom) h
    have h10 : (1 : ZMod 2) = 0 := by
      have h1 := congrArg Multiplicative.toAdd hval
      simp [mod2Hom, b] at h1
    exact one_ne_zero h10
  · have hconj : a * b * a⁻¹ = b⁻¹ := by
      ext <;> simp [a, b, sign_one, sign_zero]
    have hof : Group.Abelianization.of b = (Group.Abelianization.of b)⁻¹ := by
      calc Group.Abelianization.of b
          = Group.Abelianization.of a * Group.Abelianization.of b *
              (Group.Abelianization.of a)⁻¹ := by
            rw [mul_comm (Group.Abelianization.of a) (Group.Abelianization.of b),
              mul_assoc, mul_inv_cancel, mul_one]
        _ = Group.Abelianization.of (a * b * a⁻¹) := by simp
        _ = Group.Abelianization.of b⁻¹ := by rw [hconj]
        _ = (Group.Abelianization.of b)⁻¹ := map_inv _ _
    rw [sq]
    calc Group.Abelianization.of b * Group.Abelianization.of b
        = Group.Abelianization.of b * (Group.Abelianization.of b)⁻¹ := by nth_rw 2 [hof]
      _ = 1 := mul_inv_cancel _

/-! ### Isometric action of `KleinGroup` on `ℝ × ℝ` -/

instance : MulAction KleinGroup (ℝ × ℝ) where
  smul g p := (p.1 + g.fst, (sign g.fst : ℝ) * p.2 + g.snd)
  one_smul p := by
    apply Prod.ext
    · change p.1 + (0 : ℤ) = p.1; simp
    · change (sign 0 : ℝ) * p.2 + (0 : ℤ) = p.2; simp [sign_zero]
  mul_smul g h p := by
    apply Prod.ext
    · change p.1 + ((g.fst + h.fst : ℤ) : ℝ) = (p.1 + h.fst) + g.fst; push_cast; ring
    · change (sign (g.fst + h.fst) : ℝ) * p.2 + ((g.snd + sign g.fst * h.snd : ℤ) : ℝ) =
        (sign g.fst : ℝ) * ((sign h.fst : ℝ) * p.2 + h.snd) + g.snd
      rw [sign_add]; push_cast; ring

theorem smul_def (g : KleinGroup) (p : ℝ × ℝ) :
    g • p = (p.1 + g.fst, (sign g.fst : ℝ) * p.2 + g.snd) := rfl

theorem continuous_const_smul (g : KleinGroup) : Continuous (fun p : ℝ × ℝ ↦ g • p) :=
  (continuous_fst.add continuous_const).prodMk
    ((continuous_const.mul continuous_snd).add continuous_const)

theorem dist_smul_smul (g : KleinGroup) (p q : ℝ × ℝ) : dist (g • p) (g • q) = dist p q := by
  rw [Prod.dist_eq, Prod.dist_eq]
  congr 1
  · simp [smul_def, Real.dist_eq]
  · simp only [smul_def, Real.dist_eq]
    rw [show (sign g.fst : ℝ) * p.2 + g.snd - ((sign g.fst : ℝ) * q.2 + g.snd) =
        (sign g.fst : ℝ) * (p.2 - q.2) by ring, abs_mul, sign_abs_real, one_mul]

/-- Every non-identity element of `KleinGroup` moves every point of `ℝ × ℝ` by distance `≥ 1`. -/
theorem one_le_dist_smul {g : KleinGroup} (hg : g ≠ 1) (p : ℝ × ℝ) : 1 ≤ dist (g • p) p := by
  rw [Prod.dist_eq]
  by_cases h1 : g.fst ≠ 0
  · refine le_max_of_le_left ?_
    simp only [smul_def, Real.dist_eq, add_sub_cancel_left]
    exact_mod_cast Int.one_le_abs h1
  · push Not at h1
    have h2 : g.snd ≠ 0 := fun hs ↦ hg (by ext <;> assumption)
    refine le_max_of_le_right ?_
    simp only [smul_def, h1, sign_zero, Int.cast_one, one_mul, Real.dist_eq, add_sub_cancel_left]
    exact_mod_cast Int.one_le_abs h2

/-- Every point of `ℝ × ℝ` has an orbit representative in `[0, 1] × [0, 1]`. -/
theorem exists_mem_unitSquare (p : ℝ × ℝ) :
    ∃ g : KleinGroup, (g • p).1 ∈ Icc (0 : ℝ) 1 ∧ (g • p).2 ∈ Icc (0 : ℝ) 1 := by
  let m : ℤ := -⌊p.1⌋
  let y' : ℝ := (sign m : ℝ) * p.2
  let n : ℤ := -⌊y'⌋
  refine ⟨⟨m, n⟩, ?_, ?_⟩
  · simp only [smul_def, m, Int.cast_neg, mem_Icc]
    exact ⟨by linarith [Int.floor_le p.1], by linarith [Int.lt_floor_add_one p.1]⟩
  · simp only [smul_def, n, Int.cast_neg, mem_Icc]
    exact ⟨by linarith [Int.floor_le y'], by linarith [Int.lt_floor_add_one y']⟩

/-- Every point of `ℝ × ℝ` has a unique orbit representative in `[0, 1) × [0, 1)`. -/
theorem exists_mem_halfOpenSquare (p : ℝ × ℝ) :
    ∃ g : KleinGroup, (g • p).1 ∈ Ico (0 : ℝ) 1 ∧ (g • p).2 ∈ Ico (0 : ℝ) 1 := by
  let m : ℤ := -⌊p.1⌋
  let y' : ℝ := (sign m : ℝ) * p.2
  let n : ℤ := -⌊y'⌋
  refine ⟨⟨m, n⟩, ?_, ?_⟩
  · simp only [smul_def, m, Int.cast_neg, mem_Ico]
    exact ⟨by linarith [Int.floor_le p.1], by linarith [Int.lt_floor_add_one p.1]⟩
  · simp only [smul_def, n, Int.cast_neg, mem_Ico]
    exact ⟨by linarith [Int.floor_le y'], by linarith [Int.lt_floor_add_one y']⟩

/-- Two points of `[0, 1) × [0, 1)` in the same `KleinGroup`-orbit are equal. -/
theorem eq_of_smul_mem_halfOpenSquare {p q : ℝ × ℝ} {g : KleinGroup}
    (hp1 : p.1 ∈ Ico (0 : ℝ) 1) (hp2 : p.2 ∈ Ico (0 : ℝ) 1)
    (hq1 : q.1 ∈ Ico (0 : ℝ) 1) (hq2 : q.2 ∈ Ico (0 : ℝ) 1)
    (h : g • p = q) : g = 1 ∧ p = q := by
  have h1 : p.1 + g.fst = q.1 := congrArg Prod.fst h
  have h2 : (sign g.fst : ℝ) * p.2 + g.snd = q.2 := congrArg Prod.snd h
  have hfst : g.fst = 0 := by
    have hlt : |(g.fst : ℝ)| < 1 := abs_lt.mpr ⟨by linarith [hp1.1, hp1.2, hq1.1, hq1.2],
      by linarith [hp1.1, hp1.2, hq1.1, hq1.2]⟩
    exact Int.abs_lt_one_iff.mp (by exact_mod_cast hlt)
  rw [hfst, sign_zero, Int.cast_one, one_mul] at h2
  have hsnd : g.snd = 0 := by
    have hlt : |(g.snd : ℝ)| < 1 := abs_lt.mpr ⟨by linarith [hp2.1, hp2.2, hq2.1, hq2.2],
      by linarith [hp2.1, hp2.2, hq2.1, hq2.2]⟩
    exact Int.abs_lt_one_iff.mp (by exact_mod_cast hlt)
  have hg1 : g = 1 := by ext <;> assumption
  exact ⟨hg1, by rwa [hg1, one_smul] at h⟩

end KleinGroup

/-! ### The Klein bottle as a quotient space -/

/-- The Klein bottle, constructed as the orbit space of `KleinGroup` acting on `ℝ × ℝ`. -/
def KleinBottle : Type := Quotient (MulAction.orbitRel KleinGroup (ℝ × ℝ))

namespace KleinBottle

instance : TopologicalSpace KleinBottle :=
  inferInstanceAs (TopologicalSpace (Quotient (MulAction.orbitRel KleinGroup (ℝ × ℝ))))

/-- The universal covering projection `ℝ × ℝ → KleinBottle`. -/
def mk : ℝ × ℝ → KleinBottle := Quotient.mk (MulAction.orbitRel KleinGroup (ℝ × ℝ))

theorem continuous_mk : Continuous mk := continuous_quotient_mk'

theorem surjective_mk : Surjective mk := Quotient.mk_surjective

theorem mk_eq_iff {p q : ℝ × ℝ} : mk p = mk q ↔ ∃ g : KleinGroup, g • q = p :=
  Quotient.eq (r := MulAction.orbitRel KleinGroup (ℝ × ℝ))

theorem mk_smul (g : KleinGroup) (p : ℝ × ℝ) : mk (g • p) = mk p :=
  mk_eq_iff.mpr ⟨g, rfl⟩

/-- The projection `mk : ℝ × ℝ → KleinBottle` is an open map. -/
theorem isOpenMap_mk : IsOpenMap mk := by
  intro U hU
  have hq : IsQuotientMap mk := isQuotientMap_quotient_mk'
  rw [← hq.isOpen_preimage]
  have hpre : mk ⁻¹' (mk '' U) = ⋃ g : KleinGroup, (fun p : ℝ × ℝ ↦ g • p) ⁻¹' U := by
    ext p
    simp only [mem_preimage, mem_image, mem_iUnion]
    constructor
    · rintro ⟨q, hqU, hqp⟩
      obtain ⟨g, hg⟩ := mk_eq_iff.mp hqp
      exact ⟨g, by rwa [hg]⟩
    · rintro ⟨g, hgp⟩
      exact ⟨g • p, hgp, mk_smul g p⟩
  rw [hpre]
  exact isOpen_iUnion fun g ↦ hU.preimage (KleinGroup.continuous_const_smul g)

/-- The Klein bottle is Hausdorff. -/
instance : T2Space KleinBottle := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, rfl⟩ := surjective_mk x
  obtain ⟨q, rfl⟩ := surjective_mk y
  have hne : ∀ g : KleinGroup, g • p ≠ q := fun g hg ↦ hxy (mk_eq_iff.mpr ⟨g⁻¹, by
    rw [← hg, inv_smul_smul]⟩)
  let M : ℤ := ⌈|q.1 - p.1|⌉ + 1
  let N : ℤ := ⌈|q.2| + |p.2|⌉ + 1
  let box : Finset KleinGroup :=
    ((Finset.Icc (-M) M) ×ˢ (Finset.Icc (-N) N)).map
      ⟨fun ab ↦ ⟨ab.1, ab.2⟩, fun a b h ↦ by cases a; cases b; simpa using h⟩
  have hbox_pos : ∀ g ∈ box, 0 < dist (g • p) q := fun g _ ↦ dist_pos.mpr (hne g)
  let r : ℝ := if h : box.Nonempty then
    min (1 / 2) ((box.inf' h fun g ↦ dist (g • p) q) / 2) else 1 / 2
  have hr_pos : 0 < r := by
    dsimp only [r]
    split_ifs with h
    · apply lt_min (by norm_num)
      have : 0 < box.inf' h fun g ↦ dist (g • p) q :=
        (Finset.lt_inf'_iff h).mpr hbox_pos
      linarith
    · norm_num
  refine ⟨mk '' Metric.ball p r, mk '' Metric.ball q r,
    isOpenMap_mk _ isOpen_ball, isOpenMap_mk _ isOpen_ball,
    ⟨p, mem_ball_self hr_pos, rfl⟩, ⟨q, mem_ball_self hr_pos, rfl⟩, ?_⟩
  rw [Set.disjoint_left]
  rintro _ ⟨p', hp', rfl⟩ ⟨q', hq', hmk⟩
  obtain ⟨g, hg⟩ := mk_eq_iff.mp hmk
  have hdist : dist (g • p) q < 2 * r := by
    have h1 : dist (g • p) q' = dist p p' := by
      rw [← hg]; exact KleinGroup.dist_smul_smul g p p'
    have h2 : dist p p' < r := by rw [dist_comm]; exact hp'
    have h3 : dist q' q < r := hq'
    linarith [dist_triangle (g • p) q' q]
  have hr_half : r ≤ 1 / 2 := by
    dsimp only [r]
    split_ifs <;> [exact min_le_left _ _; exact le_rfl]
  have hlt1 : dist (g • p) q < 1 := by linarith
  have hg_mem : g ∈ box := by
    have h1 : |(p.1 + g.fst) - q.1| < 1 := by
      have hmax : max (dist (g • p).1 q.1) (dist (g • p).2 q.2) < 1 := by
        simpa [Prod.dist_eq] using hlt1
      simpa [KleinGroup.smul_def, Real.dist_eq] using (le_max_left _ _).trans_lt hmax
    have h2 : |(KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2| < 1 := by
      have hmax : max (dist (g • p).1 q.1) (dist (g • p).2 q.2) < 1 := by
        simpa [Prod.dist_eq] using hlt1
      simpa [KleinGroup.smul_def, Real.dist_eq] using (le_max_right _ _).trans_lt hmax
    have hm_le : |(g.fst : ℝ)| ≤ (M : ℝ) := by
      have htri : |(g.fst : ℝ)| ≤ |(p.1 + g.fst) - q.1| + |q.1 - p.1| := by
        calc |(g.fst : ℝ)| = |((p.1 + g.fst) - q.1) + (q.1 - p.1)| := by congr 1; ring
          _ ≤ |(p.1 + g.fst) - q.1| + |q.1 - p.1| := abs_add_le _ _
      have hceil : |q.1 - p.1| ≤ (⌈|q.1 - p.1|⌉ : ℝ) := Int.le_ceil _
      push_cast [M]
      linarith
    have hn_le : |(g.snd : ℝ)| ≤ (N : ℝ) := by
      have htri : |(g.snd : ℝ)| ≤ |(KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2| +
          |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2| := by
        calc |(g.snd : ℝ)|
            = |((KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2) +
                (q.2 - (KleinGroup.sign g.fst : ℝ) * p.2)| := by congr 1; ring
          _ ≤ |(KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2| +
                |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2| := abs_add_le _ _
      have htri2 : |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2| ≤ |q.2| + |p.2| := by
        calc |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2|
            ≤ |q.2| + |(KleinGroup.sign g.fst : ℝ) * p.2| := abs_sub _ _
          _ = |q.2| + |p.2| := by rw [abs_mul, KleinGroup.sign_abs_real, one_mul]
      have hceil : |q.2| + |p.2| ≤ (⌈|q.2| + |p.2|⌉ : ℝ) := Int.le_ceil _
      push_cast [N]
      linarith
    have hm_int : |g.fst| ≤ M := by exact_mod_cast hm_le
    have hn_int : |g.snd| ≤ N := by exact_mod_cast hn_le
    rw [Finset.mem_map]
    refine ⟨(g.fst, g.snd), Finset.mem_product.mpr ⟨?_, ?_⟩, rfl⟩
    · exact Finset.mem_Icc.mpr (abs_le.mp hm_int)
    · exact Finset.mem_Icc.mpr (abs_le.mp hn_int)
  have hne_box : box.Nonempty := ⟨g, hg_mem⟩
  have hinf : box.inf' hne_box (fun k ↦ dist (k • p) q) ≤ dist (g • p) q :=
    Finset.inf'_le _ hg_mem
  have hr_le : r ≤ (box.inf' hne_box fun k ↦ dist (k • p) q) / 2 := by
    dsimp only [r]
    split_ifs
    exact min_le_right _ _
  linarith

instance : Nonempty KleinBottle := ⟨mk (0, 0)⟩

instance : PathConnectedSpace KleinBottle :=
  pathConnectedSpace_iff_univ.mpr
    (by
      rw [← surjective_mk.range_eq, ← image_univ]
      exact (pathConnectedSpace_iff_univ.mp inferInstance).image' continuous_mk.continuousOn)

instance : PreconnectedSpace KleinBottle := inferInstance

instance : CompactSpace KleinBottle := by
  rw [← isCompact_univ_iff]
  have hsq : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := isCompact_Icc.prod isCompact_Icc
  have hcov : mk '' (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨p, rfl⟩ := surjective_mk x
    obtain ⟨g, h1, h2⟩ := KleinGroup.exists_mem_unitSquare p
    exact ⟨g • p, ⟨h1, h2⟩, mk_smul g p⟩
  rw [← hcov]
  exact hsq.image continuous_mk

/-- `mk : ℝ × ℝ → KleinBottle` is a quotient covering map for `KleinGroup`. -/
theorem isQuotientCoveringMap_mk :
    @IsQuotientCoveringMap (ℝ × ℝ) KleinBottle _ _ mk KleinGroup _ inferInstance where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul := KleinGroup.continuous_const_smul
  apply_eq_iff_mem_orbit := fun {p q} ↦ mk_eq_iff
  disjoint := fun e ↦ by
    refine ⟨Metric.ball e (1 / 2), Metric.ball_mem_nhds e (by norm_num),
      fun g ⟨y, ⟨x, hx, hgx⟩, hy⟩ ↦ ?_⟩
    by_contra hg
    have h1 := KleinGroup.one_le_dist_smul hg x
    have hx' : dist x e < 1 / 2 := hx
    have hgx' : g • x = y := hgx
    have hy' : dist (g • x) e < 1 / 2 := by rw [hgx']; exact hy
    have htri : dist (g • x) x ≤ dist (g • x) e + dist e x := dist_triangle _ _ _
    rw [dist_comm e x] at htri
    linarith

/-! ### Homotopy and homology properties -/

/-- The Klein bottle is aspherical (covered by the contractible plane `ℝ × ℝ`). -/
theorem asphericalSpace : AsphericalSpace KleinBottle := by
  have : AsphericalSpace (ℝ × ℝ) := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    isQuotientCoveringMap_mk.isCoveringMap surjective_mk

/-- The fundamental group of `KleinBottle` at every basepoint is isomorphic to `KleinGroupᵐᵒᵖ`. -/
theorem fundamentalGroupMulEquiv (x : KleinBottle) :
    Nonempty (FundamentalGroup KleinBottle x ≃* KleinGroupᵐᵒᵖ) := by
  obtain ⟨e, he⟩ := surjective_mk x
  exact ⟨@IsQuotientCoveringMap.fundamentalGroupEquiv (ℝ × ℝ) KleinBottle _ _
    mk KleinGroup _ inferInstance isQuotientCoveringMap_mk x ⟨e, he⟩ inferInstance⟩

/-- The Klein bottle has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace KleinBottle :=
  ⟨fun x g n hn hgn ↦ by
    obtain ⟨e⟩ := fundamentalGroupMulEquiv x
    apply e.injective
    rw [map_one]
    have hpow : (MulOpposite.unop (e g)) ^ n = 1 := by
      have h := congrArg (fun u ↦ MulOpposite.unop (e u)) hgn
      simpa [map_pow, map_one, MulOpposite.unop_pow] using h
    have h1 := KleinGroup.eq_one_of_pow_eq_one hn hpow
    exact MulOpposite.unop_injective (by simpa using h1)⟩

/-- The Klein bottle does not have torsion-free integral homology (`H₁(K; ℤ) ≅ ℤ ⊕ ℤ/2ℤ`). -/
theorem not_torsionFreeHomologySpace : ¬ TorsionFreeHomologySpace KleinBottle := by
  intro hTF
  let x₀ : KleinBottle := mk (0, 0)
  obtain ⟨e⟩ := fundamentalGroupMulEquiv x₀
  obtain ⟨u, hu_ne, hu_sq⟩ := KleinGroup.exists_order_two_abelianization
  let ψ : KleinGroup →* Multiplicative (SingularHomology ℤ KleinBottle 1) :=
    { toFun := fun g ↦ hurewiczH1 x₀
        (Group.Abelianization.of (e.symm (MulOpposite.op g)))
      map_one' := by simp
      map_mul' := fun g h ↦ by
        rw [MulOpposite.op_mul, map_mul, map_mul, map_mul, mul_comm] }
  let χ : Group.Abelianization (FundamentalGroup KleinBottle x₀) →*
      Group.Abelianization KleinGroup :=
    Group.Abelianization.lift
      { toFun := fun γ ↦ Group.Abelianization.of (MulOpposite.unop (e γ))
        map_one' := by simp
        map_mul' := fun γ₁ γ₂ ↦ by
          rw [map_mul, MulOpposite.unop_mul, map_mul, mul_comm] }
  let z_mul : Multiplicative (SingularHomology ℤ KleinBottle 1) :=
    Group.Abelianization.lift ψ u
  let z : SingularHomology ℤ KleinBottle 1 := Multiplicative.toAdd z_mul
  have hz_two : 2 • z = 0 := by
    apply Multiplicative.ofAdd.injective
    have hpow : z_mul ^ 2 = 1 := by
      rw [← map_pow, hu_sq, map_one]
    simpa [z] using hpow
  have hz_zero : z = 0 := hTF.out 1 z 2 (by norm_num) hz_two
  have hz_mul_one : z_mul = 1 := by
    apply Multiplicative.toAdd.injective
    simpa [z] using hz_zero
  have hcomp : ∀ w : Group.Abelianization KleinGroup,
      χ ((hurewiczH1 x₀).symm (Group.Abelianization.lift ψ w)) = w := by
    intro w
    refine QuotientGroup.induction_on w fun g ↦ ?_
    change χ ((hurewiczH1 x₀).symm (ψ g)) = Group.Abelianization.of g
    simp [ψ, χ]
  have hu1 : u = 1 := by
    have := hcomp u
    change χ ((hurewiczH1 x₀).symm z_mul) = u at this
    rw [hz_mul_one, map_one, map_one] at this
    exact this.symm
  exact hu_ne hu1

/-! ### CW-complex structure on `KleinBottle` (1 zero-cell, 2 one-cells, 1 two-cell) -/

section CWStructure

/-- Helper: map `[-1, 1]` to `[0, 1]` via `t ↦ (t + 1) / 2`. -/
private def rescale (t : ℝ) : ℝ := (t + 1) / 2

private theorem continuous_rescale : Continuous rescale :=
  (continuous_id.add continuous_const).div_const 2

private theorem rescale_mem_Ioo {t : ℝ} (ht : |t| < 1) : rescale t ∈ Ioo (0 : ℝ) 1 := by
  rcases abs_lt.mp ht with ⟨h1, h2⟩
  exact ⟨by unfold rescale; linarith, by unfold rescale; linarith⟩

/-- Coordinate extraction for points of `KleinBottle` via the unique representative in `[0, 1)²`. -/
private def rep (z : KleinBottle) : ℝ × ℝ :=
  (KleinGroup.exists_mem_halfOpenSquare (Quotient.out z)).choose • Quotient.out z

private theorem mk_rep (z : KleinBottle) : mk (rep z) = z := by
  dsimp only [rep]
  rw [mk_smul]
  exact Quotient.out_eq z

private theorem rep_mem (z : KleinBottle) :
    (rep z).1 ∈ Ico (0 : ℝ) 1 ∧ (rep z).2 ∈ Ico (0 : ℝ) 1 :=
  (KleinGroup.exists_mem_halfOpenSquare (Quotient.out z)).choose_spec

private theorem rep_mk_eq {p : ℝ × ℝ} (h1 : p.1 ∈ Ico (0 : ℝ) 1) (h2 : p.2 ∈ Ico (0 : ℝ) 1) :
    rep (mk p) = p := by
  obtain ⟨g, hg⟩ := mk_eq_iff.mp (mk_rep (mk p))
  exact (KleinGroup.eq_of_smul_mem_halfOpenSquare h1 h2
    (rep_mem (mk p)).1 (rep_mem (mk p)).2 hg).2.symm

/-- Continuity of `rep` on subsets of `[0, 1) × [0, 1)` admitting local uniqueness. -/
private theorem continuousOn_rep_image {S : Set (ℝ × ℝ)}
    (hS_sub : ∀ p ∈ S, p.1 ∈ Ico (0 : ℝ) 1 ∧ p.2 ∈ Ico (0 : ℝ) 1)
    (hS_open : ∀ p ∈ S, ∃ U : Set (ℝ × ℝ), IsOpen U ∧ p ∈ U ∧
      ∀ q ∈ U, mk q ∈ mk '' S → q ∈ S) :
    ContinuousOn rep (mk '' S) := by
  intro z hz
  obtain ⟨p, hpS, rfl⟩ := hz
  obtain ⟨U, hU_open, hpU, hU_eq⟩ := hS_open p hpS
  rw [ContinuousWithinAt, rep_mk_eq (hS_sub p hpS).1 (hS_sub p hpS).2]
  intro V hV
  have hU' : U ∩ V ∈ 𝓝 p := Filter.inter_mem (hU_open.mem_nhds hpU) hV
  obtain ⟨W, hW_sub, hW_open, hpW⟩ := _root_.mem_nhds_iff.mp hU'
  refine mem_nhdsWithin.mpr ⟨mk '' W, isOpenMap_mk W hW_open, ⟨p, hpW, rfl⟩, ?_⟩
  rintro _ ⟨⟨q, hqW, rfl⟩, hqS⟩
  have hqU : q ∈ U := (hW_sub hqW).1
  have hqV : q ∈ V := (hW_sub hqW).2
  have hq_in_S : q ∈ S := hU_eq q hqU hqS
  rw [mem_preimage, rep_mk_eq (hS_sub q hq_in_S).1 (hS_sub q hq_in_S).2]
  exact hqV

private def cell0 : PartialEquiv (Fin 0 → ℝ) KleinBottle where
  toFun _ := mk (0, 0)
  invFun _ := Fin.elim0
  source := Metric.ball 0 1
  target := {mk (0, 0)}
  map_source' _ _ := rfl
  map_target' _ _ := by
    rw [Metric.mem_ball, dist_zero_right]
    have : ‖(Fin.elim0 : Fin 0 → ℝ)‖ = 0 := by simp [Pi.norm_def]
    linarith
  left_inv' v _ := by ext i; exact i.elim0
  right_inv' _ hx := hx.symm

private def cell1 (b : Bool) : PartialEquiv (Fin 1 → ℝ) KleinBottle where
  toFun v := if b then mk (rescale (v 0), 0) else mk (0, rescale (v 0))
  invFun z _ := if b then 2 * (rep z).1 - 1 else 2 * (rep z).2 - 1
  source := Metric.ball 0 1
  target := if b then mk '' {p : ℝ × ℝ | p.1 ∈ Ioo (0 : ℝ) 1 ∧ p.2 = 0}
    else mk '' {p : ℝ × ℝ | p.1 = 0 ∧ p.2 ∈ Ioo (0 : ℝ) 1}
  map_source' v hv := by
    have h1 : |v 0| < 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have hr := rescale_mem_Ioo h1
    cases b
    · exact ⟨(0, rescale (v 0)), ⟨rfl, hr⟩, rfl⟩
    · exact ⟨(rescale (v 0), 0), ⟨hr, rfl⟩, rfl⟩
  map_target' z hz := by
    rw [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro i; fin_cases i
    cases b
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp1' : p.1 ∈ Ico (0 : ℝ) 1 := by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq hp1' ⟨hp2.1.le, hp2.2⟩
      simp only [Bool.false_eq_true, ↓reduceIte, hrep, Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp2.1], by linarith [hp2.2]⟩
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp2' : p.2 ∈ Ico (0 : ℝ) 1 := by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ hp2'
      simp only [↓reduceIte, hrep, Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp1.1], by linarith [hp1.2]⟩
  left_inv' v hv := by
    have h1 : |v 0| < 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have hr := rescale_mem_Ioo h1
    ext i; fin_cases i
    cases b
    · have hrep := rep_mk_eq (p := (0, rescale (v 0))) ⟨le_rfl, zero_lt_one⟩ ⟨hr.1.le, hr.2⟩
      simp only [Bool.false_eq_true, ↓reduceIte, hrep]
      change 2 * rescale (v 0) - 1 = v 0
      unfold rescale; ring
    · have hrep := rep_mk_eq (p := (rescale (v 0), 0)) ⟨hr.1.le, hr.2⟩ ⟨le_rfl, zero_lt_one⟩
      simp only [↓reduceIte, hrep]
      change 2 * rescale (v 0) - 1 = v 0
      unfold rescale; ring
  right_inv' z hz := by
    cases b
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp1' : p.1 ∈ Ico (0 : ℝ) 1 := by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq hp1' ⟨hp2.1.le, hp2.2⟩
      simp only [Bool.false_eq_true, ↓reduceIte, hrep, rescale]
      congr 1; ext
      · exact hp1.symm
      · ring
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp2' : p.2 ∈ Ico (0 : ℝ) 1 := by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ hp2'
      simp only [↓reduceIte, hrep, rescale]
      congr 1; ext
      · ring
      · exact hp2.symm

private def cell2 : PartialEquiv (Fin 2 → ℝ) KleinBottle where
  toFun v := mk (rescale (v 0), rescale (v 1))
  invFun z i := if i = 0 then 2 * (rep z).1 - 1 else 2 * (rep z).2 - 1
  source := Metric.ball 0 1
  target := mk '' {p : ℝ × ℝ | p.1 ∈ Ioo (0 : ℝ) 1 ∧ p.2 ∈ Ioo (0 : ℝ) 1}
  map_source' v hv := by
    have h0 : |v 0| < 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have h1 : |v 1| < 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 1).trans_lt (mem_ball_zero_iff.mp hv)
    exact ⟨(rescale (v 0), rescale (v 1)), ⟨rescale_mem_Ioo h0, rescale_mem_Ioo h1⟩, rfl⟩
  map_target' z hz := by
    obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
    have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
    rw [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro i; fin_cases i
    · simp only [Fin.zero_eta, ↓reduceIte, hrep, Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp1.1], by linarith [hp1.2]⟩
    · simp only [Fin.mk_one, Fin.one_eq_zero_iff, Nat.succ_ne_self, ↓reduceIte, hrep,
        Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp2.1], by linarith [hp2.2]⟩
  left_inv' v hv := by
    have h0 : |v 0| < 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have h1 : |v 1| < 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 1).trans_lt (mem_ball_zero_iff.mp hv)
    have hrep := rep_mk_eq (p := (rescale (v 0), rescale (v 1)))
      ⟨(rescale_mem_Ioo h0).1.le, (rescale_mem_Ioo h0).2⟩
      ⟨(rescale_mem_Ioo h1).1.le, (rescale_mem_Ioo h1).2⟩
    ext i; fin_cases i
    · simp only [Fin.zero_eta, ↓reduceIte, hrep]; unfold rescale; ring
    · simp only [Fin.mk_one, Fin.one_eq_zero_iff, Nat.succ_ne_self, ↓reduceIte, hrep]
      unfold rescale; ring
  right_inv' z hz := by
    obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
    have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
    dsimp only
    rw [hrep]
    congr 1; ext <;> simp [rescale]

private theorem continuousOn_cell1_symm (b : Bool) :
    ContinuousOn (cell1 b).symm (cell1 b).target := by
  have hrep : ContinuousOn rep (cell1 b).target := by
    cases b
    · apply continuousOn_rep_image
      · rintro p ⟨hp1, hp2⟩
        exact ⟨by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩, ⟨hp2.1.le, hp2.2⟩⟩
      · rintro p ⟨hp1, hp2⟩
        refine ⟨Metric.ball p (min (min p.2 (1 - p.2)) (1 / 2)), isOpen_ball,
          mem_ball_self (lt_min (lt_min hp2.1 (by linarith [hp2.2])) (by norm_num)), ?_⟩
        rintro q hq ⟨r, ⟨hr1, hr2⟩, hmk⟩
        obtain ⟨g, hg⟩ := mk_eq_iff.mp hmk.symm
        have hq_dist : max (dist q.1 p.1) (dist q.2 p.2) < min (min p.2 (1 - p.2)) (1 / 2) := by
          simpa [Prod.dist_eq] using hq
        have hq1 : |q.1| < 1 / 2 := by
          have h1 : |q.1 - p.1| < 1 / 2 := by
            have := ((le_max_left _ _).trans_lt hq_dist).trans_le (min_le_right _ _)
            simpa [Real.dist_eq] using this
          simpa [hp1] using h1
        have hq2 : q.2 ∈ Ioo (0 : ℝ) 1 := by
          have h2 : |q.2 - p.2| < min p.2 (1 - p.2) := by
            have := ((le_max_right _ _).trans_lt hq_dist).trans_le (min_le_left _ _)
            simpa [Real.dist_eq] using this
          rcases abs_lt.mp h2 with ⟨hl, hr⟩
          exact ⟨by linarith [min_le_left p.2 (1 - p.2)],
            by linarith [min_le_right p.2 (1 - p.2)]⟩
        have hfst : g.fst = 0 := by
          have h1 : (g.fst : ℝ) = q.1 := by
            have := congrArg Prod.fst hg
            simpa [KleinGroup.smul_def, hr1] using this
          have : |(g.fst : ℝ)| < 1 := by rw [h1]; linarith [hq1]
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hsnd : g.snd = 0 := by
          have h2 : r.2 + g.snd = q.2 := by
            have := congrArg Prod.snd hg
            simpa [KleinGroup.smul_def, hfst, KleinGroup.sign_zero] using this
          have : |(g.snd : ℝ)| < 1 := abs_lt.mpr
            ⟨by linarith [hr2.1, hr2.2, hq2.1, hq2.2], by linarith [hr2.1, hr2.2, hq2.1, hq2.2]⟩
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hg1 : g = 1 := by ext <;> assumption
        rw [hg1, one_smul] at hg
        exact hg ▸ ⟨hr1, hr2⟩
    · apply continuousOn_rep_image
      · rintro p ⟨hp1, hp2⟩
        exact ⟨⟨hp1.1.le, hp1.2⟩, by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩⟩
      · rintro p ⟨hp1, hp2⟩
        refine ⟨Metric.ball p (min (min p.1 (1 - p.1)) (1 / 2)), isOpen_ball,
          mem_ball_self (lt_min (lt_min hp1.1 (by linarith [hp1.2])) (by norm_num)), ?_⟩
        rintro q hq ⟨r, ⟨hr1, hr2⟩, hmk⟩
        obtain ⟨g, hg⟩ := mk_eq_iff.mp hmk.symm
        have hq_dist : max (dist q.1 p.1) (dist q.2 p.2) < min (min p.1 (1 - p.1)) (1 / 2) := by
          simpa [Prod.dist_eq] using hq
        have hq1 : q.1 ∈ Ioo (0 : ℝ) 1 := by
          have h1 : |q.1 - p.1| < min p.1 (1 - p.1) := by
            have := ((le_max_left _ _).trans_lt hq_dist).trans_le (min_le_left _ _)
            simpa [Real.dist_eq] using this
          rcases abs_lt.mp h1 with ⟨hl, hr⟩
          exact ⟨by linarith [min_le_left p.1 (1 - p.1)],
            by linarith [min_le_right p.1 (1 - p.1)]⟩
        have hq2 : |q.2| < 1 / 2 := by
          have h2 : |q.2 - p.2| < 1 / 2 := by
            have := ((le_max_right _ _).trans_lt hq_dist).trans_le (min_le_right _ _)
            simpa [Real.dist_eq] using this
          simpa [hp2] using h2
        have hfst : g.fst = 0 := by
          have h1 : r.1 + g.fst = q.1 := by
            have := congrArg Prod.fst hg
            simpa [KleinGroup.smul_def] using this
          have : |(g.fst : ℝ)| < 1 := abs_lt.mpr
            ⟨by linarith [hr1.1, hr1.2, hq1.1, hq1.2], by linarith [hr1.1, hr1.2, hq1.1, hq1.2]⟩
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hsnd : g.snd = 0 := by
          have h2 : (g.snd : ℝ) = q.2 := by
            have := congrArg Prod.snd hg
            simpa [KleinGroup.smul_def, hfst, KleinGroup.sign_zero, hr2] using this
          have : |(g.snd : ℝ)| < 1 := by rw [h2]; linarith [hq2]
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hg1 : g = 1 := by ext <;> assumption
        rw [hg1, one_smul] at hg
        exact hg ▸ ⟨hr1, hr2⟩
  apply continuousOn_pi.mpr
  intro _
  cases b
  · exact (continuousOn_const.mul (continuous_snd.comp_continuousOn hrep)).sub continuousOn_const
  · exact (continuousOn_const.mul (continuous_fst.comp_continuousOn hrep)).sub continuousOn_const

private theorem continuousOn_cell2_symm : ContinuousOn cell2.symm cell2.target := by
  have hrep : ContinuousOn rep cell2.target := by
    apply continuousOn_rep_image
    · rintro p ⟨hp1, hp2⟩; exact ⟨⟨hp1.1.le, hp1.2⟩, ⟨hp2.1.le, hp2.2⟩⟩
    · rintro p ⟨hp1, hp2⟩
      refine ⟨Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1, isOpen_Ioo.prod isOpen_Ioo, ⟨hp1, hp2⟩,
        fun q hq _ ↦ hq⟩
  apply continuousOn_pi.mpr
  intro i
  fin_cases i
  · exact (continuousOn_const.mul (continuous_fst.comp_continuousOn hrep)).sub continuousOn_const
  · exact (continuousOn_const.mul (continuous_snd.comp_continuousOn hrep)).sub continuousOn_const

private theorem cell_image_eq_target_0 : cell0 '' Metric.ball 0 1 = cell0.target :=
  cell0.image_source_eq_target

private theorem cell_image_eq_target_1 (b : Bool) :
    cell1 b '' Metric.ball 0 1 = (cell1 b).target :=
  (cell1 b).image_source_eq_target

private theorem cell_image_eq_target_2 : cell2 '' Metric.ball 0 1 = cell2.target :=
  cell2.image_source_eq_target

/-- Every point of `KleinBottle` lies in the closed 2-cell `cell2 '' closedBall 0 1`. -/
private theorem cell2_closedBall_eq_univ : cell2 '' Metric.closedBall 0 1 = univ := by
  apply eq_univ_of_forall
  intro z
  obtain ⟨p, rfl⟩ := surjective_mk z
  obtain ⟨g, h1, h2⟩ := KleinGroup.exists_mem_unitSquare p
  let q := g • p
  refine ⟨fun i ↦ if i = 0 then 2 * q.1 - 1 else 2 * q.2 - 1, ?_, ?_⟩
  · rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i; fin_cases i
    · simp only [Fin.zero_eta, ↓reduceIte, Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
    · simp only [Fin.mk_one, Fin.one_eq_zero_iff, Nat.succ_ne_self, ↓reduceIte,
        Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [h2.1], by linarith [h2.2]⟩
  · change mk (rescale (2 * q.1 - 1), rescale (2 * q.2 - 1)) = mk p
    have : (rescale (2 * q.1 - 1), rescale (2 * q.2 - 1)) = q := by
      ext <;> simp [rescale]
    rw [this]
    exact mk_smul g p

private theorem mk_mem_cell_disjoint {p q : ℝ × ℝ}
    (hp1 : p.1 ∈ Ico (0 : ℝ) 1) (hp2 : p.2 ∈ Ico (0 : ℝ) 1)
    (hq1 : q.1 ∈ Ico (0 : ℝ) 1) (hq2 : q.2 ∈ Ico (0 : ℝ) 1)
    (h : mk p = mk q) : p = q := by
  obtain ⟨g, hg⟩ := mk_eq_iff.mp h
  exact (KleinGroup.eq_of_smul_mem_halfOpenSquare hq1 hq2 hp1 hp2 hg).2.symm

private abbrev cellType (n : ℕ) : Type :=
  match n with | 0 => Unit | 1 => Bool | 2 => Unit | _ + 3 => Empty

private abbrev cellMap (n : ℕ) : cellType n → PartialEquiv (Fin n → ℝ) KleinBottle :=
  match n with
  | 0 => fun _ ↦ cell0
  | 1 => cell1
  | 2 => fun _ ↦ cell2
  | _ + 3 => Empty.elim

private theorem cells_pairwiseDisjoint :
    (univ : Set ((n : ℕ) × cellType n)).PairwiseDisjoint
      (fun x ↦ cellMap x.1 x.2 '' Metric.ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
  dsimp only [Function.onFun]
  match n, i, m, j with
  | 0, (), 0, () => exact (hne rfl).elim
  | 1, b₁, 1, b₂ =>
    by_cases hb : b₁ = b₂
    · exact (hne (by subst hb; rfl)).elim
    · rw [cellMap, cell_image_eq_target_1, cell_image_eq_target_1, Set.disjoint_left]
      cases b₁ <;> cases b₂
      · exact (hb rfl).elim
      · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
        have h := mk_mem_cell_disjoint (by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩)
          ⟨hp2.1.le, hp2.2⟩ ⟨hq1.1.le, hq1.2⟩
          (by rw [hq2]; exact ⟨le_rfl, zero_lt_one⟩) hmk.symm
        linarith [congrArg Prod.fst h, hq1.1]
      · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
        have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩
          (by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩)
          (by rw [hq1]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq2.1.le, hq2.2⟩ hmk.symm
        linarith [congrArg Prod.fst h, hp1.1]
      · exact (hb rfl).elim
  | 2, (), 2, () => exact (hne rfl).elim
  | 0, (), 1, b =>
    rw [cellMap, cellMap, cell_image_eq_target_0, cell_image_eq_target_1, Set.disjoint_left]
    cases b
    · rintro _ rfl ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩
        (by rw [hq1]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.snd h, hq2.1]
    · rintro _ rfl ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩
        ⟨hq1.1.le, hq1.2⟩ (by rw [hq2]; exact ⟨le_rfl, zero_lt_one⟩) hmk.symm
      linarith [congrArg Prod.fst h, hq1.1]
  | 1, b, 0, () =>
    rw [cellMap, cellMap, cell_image_eq_target_1, cell_image_eq_target_0, Set.disjoint_left]
    cases b
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ hmk
      have h := mk_mem_cell_disjoint (by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩)
        ⟨hp2.1.le, hp2.2⟩ ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩ hmk
      linarith [congrArg Prod.snd h, hp2.1]
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ hmk
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩
        (by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩) ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩ hmk
      linarith [congrArg Prod.fst h, hp1.1]
  | 0, (), 2, () =>
    rw [cellMap, cellMap, cell_image_eq_target_0, cell_image_eq_target_2, Set.disjoint_left]
    rintro _ rfl ⟨q, ⟨hq1, hq2⟩, hmk⟩
    have h := mk_mem_cell_disjoint ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩
      ⟨hq1.1.le, hq1.2⟩ ⟨hq2.1.le, hq2.2⟩ hmk.symm
    linarith [congrArg Prod.fst h, hq1.1]
  | 2, (), 0, () =>
    rw [cellMap, cellMap, cell_image_eq_target_2, cell_image_eq_target_0, Set.disjoint_left]
    rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ hmk
    have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
      ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩ hmk
    linarith [congrArg Prod.fst h, hp1.1]
  | 1, b, 2, () =>
    rw [cellMap, cellMap, cell_image_eq_target_1, cell_image_eq_target_2, Set.disjoint_left]
    cases b
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint (by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩)
        ⟨hp2.1.le, hp2.2⟩ ⟨hq1.1.le, hq1.2⟩ ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.fst h, hq1.1]
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩
        (by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq1.1.le, hq1.2⟩ ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.snd h, hq2.1]
  | 2, (), 1, b =>
    rw [cellMap, cellMap, cell_image_eq_target_2, cell_image_eq_target_1, Set.disjoint_left]
    cases b
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
        (by rw [hq1]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.fst h, hp1.1]
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
        ⟨hq1.1.le, hq1.2⟩ (by rw [hq2]; exact ⟨le_rfl, zero_lt_one⟩) hmk.symm
      linarith [congrArg Prod.snd h, hp2.1]

private theorem cells_mapsTo (n : ℕ) (i : cellType n) :
    ∃ I : ∀ m, Finset (cellType m),
      MapsTo (cellMap n i) (Metric.sphere 0 1)
        (⋃ (m < n) (j ∈ I m), cellMap m j '' Metric.closedBall 0 1) := by
  match n, i with
  | 0, () =>
    refine ⟨fun _ ↦ ∅, fun v hv ↦ ?_⟩
    rw [Metric.mem_sphere, dist_zero_right] at hv
    have : ‖v‖ = 0 := by simp [Pi.norm_def]
    linarith
  | 1, b =>
    refine ⟨fun m ↦ match m with | 0 => {()} | _ + 1 => ∅, fun v hv ↦ ?_⟩
    have hv1 := mem_sphere_zero_iff_norm.mp hv
    have h1 : |v 0| = 1 := le_antisymm
      (by simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1)
      (by
        rw [← hv1]
        exact (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun i ↦ by
          fin_cases i; simp [Real.norm_eq_abs])
    refine Set.mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one,
      Set.mem_iUnion₂.mpr ⟨(), Finset.mem_singleton_self (), ?_⟩⟩
    have h0_mem : (0 : Fin 0 → ℝ) ∈ Metric.closedBall (0 : Fin 0 → ℝ) 1 :=
      Metric.mem_closedBall_self zero_le_one
    refine ⟨0, h0_mem, ?_⟩
    rcases (abs_eq zero_le_one).mp h1 with hpos | hneg
    · cases b
      · change mk (0, 0) = mk (0, rescale (v 0))
        exact mk_eq_iff.mpr ⟨⟨0, -1⟩, by
          ext <;> simp [KleinGroup.smul_def, KleinGroup.sign_zero, rescale, hpos]⟩
      · change mk (0, 0) = mk (rescale (v 0), 0)
        exact mk_eq_iff.mpr ⟨⟨-1, 0⟩, by
          ext <;> simp [KleinGroup.smul_def, rescale, hpos]⟩
    · cases b
      · change mk (0, 0) = mk (0, rescale (v 0)); simp [rescale, hneg]
      · change mk (0, 0) = mk (rescale (v 0), 0); simp [rescale, hneg]
  | 2, () =>
    refine ⟨fun m ↦ match m with | 0 => {()} | 1 => {false, true} | _ + 2 => ∅, fun v hv ↦ ?_⟩
    have hv1 := mem_sphere_zero_iff_norm.mp hv
    have hle0 : |v 0| ≤ 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1
    have hle1 : |v 1| ≤ 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 1).trans_eq hv1
    have hbdry : |v 0| = 1 ∨ |v 1| = 1 := by
      by_contra h
      push Not at h
      have hlt : ‖v‖ < 1 := (pi_norm_lt_iff zero_lt_one).mpr fun i ↦ by
        fin_cases i
        · exact lt_of_le_of_ne hle0 h.1
        · exact lt_of_le_of_ne hle1 h.2
      linarith
    have hball1 (t : ℝ) (ht : |t| ≤ 1) :
        (fun _ : Fin 1 ↦ t) ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
      intro _; simpa [Real.norm_eq_abs] using ht
    rcases hbdry with h0 | h1
    · refine Set.mem_iUnion₂.mpr ⟨1, by omega,
        Set.mem_iUnion₂.mpr ⟨false, by simp, ?_⟩⟩
      rcases (abs_eq zero_le_one).mp h0 with hp0 | hn0
      · refine ⟨fun _ ↦ -v 1, hball1 (-v 1) (by simpa using hle1), ?_⟩
        change mk (0, rescale (-v 1)) = mk (rescale (v 0), rescale (v 1))
        exact mk_eq_iff.mpr ⟨⟨-1, 1⟩, by
          ext
          · simp [KleinGroup.smul_def, rescale, hp0]
          · simp [KleinGroup.smul_def, KleinGroup.sign_neg, KleinGroup.sign_one, rescale]; ring⟩
      · refine ⟨fun _ ↦ v 1, hball1 (v 1) hle1, ?_⟩
        change mk (0, rescale (v 1)) = mk (rescale (v 0), rescale (v 1))
        simp [rescale, hn0]
    · refine Set.mem_iUnion₂.mpr ⟨1, by omega,
        Set.mem_iUnion₂.mpr ⟨true, by simp, ?_⟩⟩
      rcases (abs_eq zero_le_one).mp h1 with hp1 | hn1
      · refine ⟨fun _ ↦ v 0, hball1 (v 0) hle0, ?_⟩
        change mk (rescale (v 0), 0) = mk (rescale (v 0), rescale (v 1))
        exact mk_eq_iff.mpr ⟨⟨0, -1⟩, by
          ext <;> simp [KleinGroup.smul_def, KleinGroup.sign_zero, rescale, hp1]⟩
      · refine ⟨fun _ ↦ v 0, hball1 (v 0) hle0, ?_⟩
        change mk (rescale (v 0), 0) = mk (rescale (v 0), rescale (v 1))
        simp [rescale, hn1]

/-- The Klein bottle is a finite CW-complex (one 0-cell, two 1-cells, one 2-cell). -/
theorem cwComplexSpace : CWComplexSpace KleinBottle := by
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk
    (cell := cellType)
    (map := cellMap)
    (source_eq := fun n i ↦ match n, i with | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl)
    (continuousOn := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, true => (continuous_mk.comp ((continuous_rescale.comp (continuous_apply 0)).prodMk
          continuous_const)).continuousOn
      | 1, false => (continuous_mk.comp (continuous_const.prodMk
          (continuous_rescale.comp (continuous_apply 0)))).continuousOn
      | 2, _ => (continuous_mk.comp ((continuous_rescale.comp (continuous_apply 0)).prodMk
          (continuous_rescale.comp (continuous_apply 1)))).continuousOn)
    (continuousOn_symm := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, b => continuousOn_cell1_symm b
      | 2, _ => continuousOn_cell2_symm)
    (pairwiseDisjoint' := cells_pairwiseDisjoint)
    (mapsTo' := cells_mapsTo)
    (closed' := fun A _ hA ↦ by
      have h2 := hA 2 ()
      change IsClosed (A ∩ cell2 '' Metric.closedBall 0 1) at h2
      rwa [cell2_closedBall_eq_univ, Set.inter_univ] at h2)
    (union' := by
      apply Set.Subset.antisymm (Set.subset_univ _)
      intro z _
      refine Set.mem_iUnion₂.mpr ⟨2, (), ?_⟩
      change z ∈ cell2 '' Metric.closedBall 0 1
      rw [cell2_closedBall_eq_univ]
      exact mem_univ z)⟩⟩

end CWStructure

/-! ### Homogeneity and non-group / non-H-space properties -/

/-- The Klein bottle does not have abelian fundamental group (`ℤ ⋊ ℤ` is non-abelian). -/
theorem not_abelianFundamentalGroupSpace : ¬ AbelianFundamentalGroupSpace KleinBottle := by
  intro hAb
  let x₀ : KleinBottle := mk (0, 0)
  obtain ⟨e⟩ := fundamentalGroupMulEquiv x₀
  let a : FundamentalGroup KleinBottle x₀ := e.symm (MulOpposite.op ⟨1, 0⟩)
  let b : FundamentalGroup KleinBottle x₀ := e.symm (MulOpposite.op ⟨0, 1⟩)
  have hcomm := hAb.out x₀ a b
  have h1 := congrArg (fun u ↦ (MulOpposite.unop (e u)).snd) hcomm
  simp only [a, b, map_mul, e.apply_symm_apply, MulOpposite.unop_mul, MulOpposite.unop_op] at h1
  change (1 : ℤ) + KleinGroup.sign 0 * 0 = 0 + KleinGroup.sign 1 * 1 at h1
  simp [KleinGroup.sign_zero, KleinGroup.sign_one] at h1

/-- The Klein bottle does not have finite fundamental group (`ℤ ⋊ ℤ` is infinite). -/
theorem not_finiteFundamentalGroupSpace : ¬ FiniteFundamentalGroupSpace KleinBottle := by
  intro hFin
  let x₀ : KleinBottle := mk (0, 0)
  obtain ⟨e⟩ := fundamentalGroupMulEquiv x₀
  have : Finite (FundamentalGroup KleinBottle x₀) := hFin.out x₀
  have hinj : Function.Injective (fun n : ℤ ↦ e.symm (MulOpposite.op ⟨n, 0⟩)) := fun m n h ↦ by
    have h' := congrArg (fun u ↦ (MulOpposite.unop (e u)).fst) h
    simpa using h'
  have : Finite ℤ := Finite.of_injective _ hinj
  exact _root_.not_finite ℤ

/-- The Klein bottle does not admit an H-space structure (its fundamental group is non-abelian). -/
theorem not_admitsHSpaceStructure : ¬ AdmitsHSpaceStructure KleinBottle := fun hH ↦
  not_abelianFundamentalGroupSpace
    (@CWComplexes.pathConnected_admitsHSpaceStructure_abelianFundamentalGroup
      KleinBottle _ inferInstance hH)

/-- The Klein bottle does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬ AdmitsTopologicalGroupStructure KleinBottle :=
  fun hG ↦ not_admitsHSpaceStructure
    (@CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure KleinBottle _ hG)

private theorem cos_pi_mul_add_int (x : ℝ) (m : ℤ) :
    Real.cos (Real.pi * (x + m)) = (KleinGroup.sign m : ℝ) * Real.cos (Real.pi * x) := by
  unfold KleinGroup.sign
  by_cases hm : Even m
  · obtain ⟨k, rfl⟩ := hm
    have heq : Real.pi * (x + ((k + k : ℤ) : ℝ)) = Real.pi * x + (k : ℤ) * (2 * Real.pi) := by
      push_cast; ring
    rw [ite_eq_left ⟨k, rfl⟩, heq, Real.cos_add_int_mul_two_pi]
    simp
  · have hodd : Odd m := Int.not_even_iff_odd.mp hm
    obtain ⟨k, rfl⟩ := hodd
    have heq : Real.pi * (x + ((2 * k + 1 : ℤ) : ℝ)) =
        (Real.pi * x + Real.pi) + (k : ℤ) * (2 * Real.pi) := by
      push_cast; ring
    rw [ite_eq_right hm, heq, Real.cos_add_int_mul_two_pi, Real.cos_add_pi]
    simp

/-- Horizontal translation `(x, y) ↦ (x + a, y)` descends to an autohomeomorphism of `KleinBottle`.
-/
private noncomputable def shiftX (a : ℝ) : KleinBottle ≃ₜ KleinBottle :=
  let f : ℝ × ℝ → ℝ × ℝ := fun p ↦ (p.1 + a, p.2)
  have hf_eqv : ∀ (g : KleinGroup) (p : ℝ × ℝ), f (g • p) = g • f p := fun g p ↦ by
    apply Prod.ext
    · change p.1 + (g.fst : ℝ) + a = p.1 + a + (g.fst : ℝ); ring
    · rfl
  let toFun : KleinBottle → KleinBottle :=
    Quotient.lift (fun p ↦ mk (f p)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg, hf_eqv]; exact mk_smul g (f q))
  let invFun : KleinBottle → KleinBottle :=
    Quotient.lift (fun p ↦ mk (p.1 - a, p.2)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg]
      have heq : ((g • q).1 - a, (g • q).2) = g • (q.1 - a, q.2) := by
        apply Prod.ext
        · change q.1 + (g.fst : ℝ) - a = q.1 - a + (g.fst : ℝ); ring
        · rfl
      rw [heq]; exact mk_smul g (q.1 - a, q.2))
  { toFun := toFun
    invFun := invFun
    left_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1 + a - a, p.2) = mk p
      congr 1; exact Prod.ext (by ring) rfl
    right_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1 - a + a, p.2) = mk p
      congr 1; exact Prod.ext (by ring) rfl
    continuous_toFun := continuous_quot_lift _
      (continuous_mk.comp ((continuous_fst.add continuous_const).prodMk continuous_snd))
    continuous_invFun := continuous_quot_lift _
      (continuous_mk.comp ((continuous_fst.sub continuous_const).prodMk continuous_snd)) }

/-- Antiperiodic vertical shear `(x, y) ↦ (x, y + b * cos (π * x))` descends to an
autohomeomorphism of `KleinBottle`. -/
private noncomputable def shearY (b : ℝ) : KleinBottle ≃ₜ KleinBottle :=
  let f : ℝ × ℝ → ℝ × ℝ := fun p ↦ (p.1, p.2 + b * Real.cos (Real.pi * p.1))
  have hf_eqv : ∀ (g : KleinGroup) (p : ℝ × ℝ), f (g • p) = g • f p := fun g p ↦ by
    apply Prod.ext
    · rfl
    · change (KleinGroup.sign g.fst : ℝ) * p.2 + (g.snd : ℝ) +
          b * Real.cos (Real.pi * (p.1 + (g.fst : ℝ))) =
          (KleinGroup.sign g.fst : ℝ) * (p.2 + b * Real.cos (Real.pi * p.1)) + (g.snd : ℝ)
      rw [cos_pi_mul_add_int]; ring
  let ginv : ℝ × ℝ → ℝ × ℝ := fun p ↦ (p.1, p.2 - b * Real.cos (Real.pi * p.1))
  have hginv_eqv : ∀ (g : KleinGroup) (p : ℝ × ℝ), ginv (g • p) = g • ginv p := fun g p ↦ by
    apply Prod.ext
    · rfl
    · change (KleinGroup.sign g.fst : ℝ) * p.2 + (g.snd : ℝ) -
          b * Real.cos (Real.pi * (p.1 + (g.fst : ℝ))) =
          (KleinGroup.sign g.fst : ℝ) * (p.2 - b * Real.cos (Real.pi * p.1)) + (g.snd : ℝ)
      rw [cos_pi_mul_add_int]; ring
  { toFun := Quotient.lift (fun p ↦ mk (f p)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg, hf_eqv]; exact mk_smul g (f q))
    invFun := Quotient.lift (fun p ↦ mk (ginv p)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg, hginv_eqv]; exact mk_smul g (ginv q))
    left_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1, p.2 + b * Real.cos (Real.pi * p.1) - b * Real.cos (Real.pi * p.1)) = mk p
      congr 1; exact Prod.ext rfl (by ring)
    right_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1, p.2 - b * Real.cos (Real.pi * p.1) + b * Real.cos (Real.pi * p.1)) = mk p
      congr 1; exact Prod.ext rfl (by ring)
    continuous_toFun := continuous_quot_lift _ (continuous_mk.comp
      (continuous_fst.prodMk (continuous_snd.add (continuous_const.mul
        (Real.continuous_cos.comp (continuous_const.mul continuous_fst))))))
    continuous_invFun := continuous_quot_lift _ (continuous_mk.comp
      (continuous_fst.prodMk (continuous_snd.sub (continuous_const.mul
        (Real.continuous_cos.comp (continuous_const.mul continuous_fst)))))) }

/-- The Klein bottle is homogeneous: composing horizontal translations `shiftX` with the
antiperiodic vertical shear `shearY` maps any point to any other point. -/
theorem homogeneousSpace : HomogeneousSpace KleinBottle :=
  ⟨fun x y ↦ by
    obtain ⟨p, rfl⟩ := surjective_mk x
    obtain ⟨q, rfl⟩ := surjective_mk y
    refine ⟨((shiftX (-p.1)).trans (shearY (q.2 - p.2))).trans (shiftX q.1), ?_⟩
    change mk (p.1 + -p.1 + q.1, p.2 + (q.2 - p.2) * Real.cos (Real.pi * (p.1 + -p.1))) = mk q
    congr 1
    apply Prod.ext
    · ring
    · simp⟩

end KleinBottle

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.KleinBottleCDH
section _Consolidated_004

/-!
# The Klein bottle is countable dense homogeneous

The Klein bottle is the orbit space of an action of a group on the plane by isometries moving
every point by at least `1`, so the projection is injective on balls of radius `1 / 2` and is an
open map; it restricts to an open embedding of such a ball. Transporting the plane's bump
homeomorphisms `z ↦ z + ψ(z) v` (with `ψ` a tent function supported on a small ball around
`p₀`) through this chart, and extending by the identity off the image of the closed ball, moves
the image of `p₀` to any nearby point by a homeomorphism supported in a given neighbourhood. The
Klein bottle is compact metrizable, so the local bump criterion makes it countable dense
homogeneous.

The tent bump homeomorphism of a complete normed space is the construction used for the plane in
`TopologyByExample.Theorems.PolishSpacesCDHAndTail`, repeated here because it is private there.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped NNReal

namespace TopologyByExample.KleinBottleCDH

/-! ### Tent bump homeomorphisms -/

section Bump

variable {E : Type*} [NormedAddCommGroup E]

/-- The tent function `max 0 (1 - ‖z - x₀‖ / r)`. -/
def tent (x₀ : E) (r : ℝ) (z : E) : ℝ := max 0 (1 - ‖z - x₀‖ / r)

/-- The tent function is continuous. -/
theorem continuous_tent (x₀ : E) (r : ℝ) : Continuous (tent x₀ r) :=
  continuous_const.max
    (continuous_const.sub ((continuous_id.sub continuous_const).norm.div_const r))

/-- The tent function is `1` at its centre. -/
theorem tent_self (x₀ : E) (r : ℝ) : tent x₀ r x₀ = 1 := by simp [tent]

/-- The tent function is at most `1`. -/
theorem tent_le_one (x₀ : E) {r : ℝ} (hr : 0 < r) (z : E) : tent x₀ r z ≤ 1 :=
  max_le zero_le_one (by have := div_nonneg (norm_nonneg (z - x₀)) hr.le; linarith)

/-- The tent function is nonnegative. -/
theorem tent_nonneg (x₀ : E) (r : ℝ) (z : E) : 0 ≤ tent x₀ r z := le_max_left _ _

/-- The tent function vanishes off the ball of radius `r`. -/
theorem tent_eq_zero (x₀ : E) {r : ℝ} (hr : 0 < r) {z : E} (hz : z ∉ Metric.ball x₀ r) :
    tent x₀ r z = 0 := by
  rw [Metric.mem_ball, dist_eq_norm, not_lt] at hz
  have h1 : 1 ≤ ‖z - x₀‖ / r := (one_le_div hr).2 hz
  exact max_eq_left (by linarith)

/-- The tent function is `1 / r`-Lipschitz. -/
theorem abs_tent_sub_le (x₀ : E) {r : ℝ} (hr : 0 < r) (z w : E) :
    |tent x₀ r z - tent x₀ r w| ≤ ‖z - w‖ / r := by
  have h1 : |tent x₀ r z - tent x₀ r w| ≤ |(1 - ‖z - x₀‖ / r) - (1 - ‖w - x₀‖ / r)| := by
    rw [tent, tent, max_comm 0, max_comm 0]
    exact abs_max_sub_max_le_abs _ _ _
  have h2 : (1 - ‖z - x₀‖ / r) - (1 - ‖w - x₀‖ / r) = (‖w - x₀‖ - ‖z - x₀‖) / r := by ring
  rw [h2, abs_div, abs_of_pos hr] at h1
  have h3 : |‖w - x₀‖ - ‖z - x₀‖| ≤ ‖z - w‖ := by
    have h4 := abs_norm_sub_norm_le (w - x₀) (z - x₀)
    have heq : (w - x₀) - (z - x₀) = w - z := by abel
    rw [heq, norm_sub_rev w z] at h4
    exact h4
  exact h1.trans (div_le_div_of_nonneg_right h3 hr.le)

variable [NormedSpace ℝ E] [CompleteSpace E]

/-- The homeomorphism `z ↦ z + tent x₀ r z • v` of a complete normed space, for `‖v‖ ≤ r / 2`. -/
def bump (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) : E ≃ₜ E := by
  let f : E → E := fun z ↦ z + tent x₀ r z • v
  have hlip : ∀ z w : E, ‖tent x₀ r z • v - tent x₀ r w • v‖ ≤ (1 / 2 : ℝ) * ‖z - w‖ := by
    intro z w
    rw [← sub_smul, norm_smul, Real.norm_eq_abs]
    calc |tent x₀ r z - tent x₀ r w| * ‖v‖
        ≤ (‖z - w‖ / r) * (r / 2) :=
          mul_le_mul (abs_tent_sub_le x₀ hr z w) hv (norm_nonneg v)
            (div_nonneg (norm_nonneg _) hr.le)
      _ = (1 / 2 : ℝ) * ‖z - w‖ := by field_simp
  let T : E → E → E := fun y z ↦ y - tent x₀ r z • v
  have hT : ∀ y : E, ContractingWith (1 / 2 : ℝ≥0) (T y) := by
    intro y
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun z w ↦ ?_⟩
    rw [dist_eq_norm, dist_eq_norm]
    have heq : T y z - T y w = -(tent x₀ r z • v - tent x₀ r w • v) := by
      dsimp [T]; abel
    rw [heq, norm_neg]
    exact hlip z w
  have _ : Nonempty E := ⟨x₀⟩
  let g : E → E := fun y ↦ (hT y).fixedPoint (T y)
  have hright : ∀ y : E, f (g y) = y := fun y ↦ by
    have hfix : y - tent x₀ r (g y) • v = g y := (hT y).fixedPoint_isFixedPt
    change g y + tent x₀ r (g y) • v = y
    exact (eq_add_of_sub_eq hfix).symm
  have hleft : ∀ z : E, g (f z) = z := fun z ↦ by
    have hfix : IsFixedPt (T (f z)) z := by
      change f z - tent x₀ r z • v = z
      dsimp [f]; abel
    exact ((hT (f z)).fixedPoint_unique hfix).symm
  have hg : Continuous g := by
    refine LipschitzWith.continuous (K := 2) (LipschitzWith.of_dist_le_mul fun y₁ y₂ ↦ ?_)
    rw [dist_eq_norm, dist_eq_norm]
    have h1 : g y₁ = y₁ - tent x₀ r (g y₁) • v := ((hT y₁).fixedPoint_isFixedPt).symm
    have h2 : g y₂ = y₂ - tent x₀ r (g y₂) • v := ((hT y₂).fixedPoint_isFixedPt).symm
    have heq : g y₁ - g y₂ = (y₁ - y₂) - (tent x₀ r (g y₁) • v - tent x₀ r (g y₂) • v) := by
      conv_lhs => rw [h1, h2]
      abel
    have hle : ‖g y₁ - g y₂‖ ≤ ‖y₁ - y₂‖ + (1 / 2 : ℝ) * ‖g y₁ - g y₂‖ :=
      calc ‖g y₁ - g y₂‖
          = ‖(y₁ - y₂) - (tent x₀ r (g y₁) • v - tent x₀ r (g y₂) • v)‖ := congrArg norm heq
        _ ≤ ‖y₁ - y₂‖ + ‖tent x₀ r (g y₁) • v - tent x₀ r (g y₂) • v‖ := norm_sub_le _ _
        _ ≤ ‖y₁ - y₂‖ + (1 / 2 : ℝ) * ‖g y₁ - g y₂‖ := add_le_add le_rfl (hlip _ _)
    norm_num
    linarith
  exact
    { toFun := f
      invFun := g
      left_inv := hleft
      right_inv := hright
      continuous_toFun := continuous_id.add ((continuous_tent x₀ r).smul continuous_const)
      continuous_invFun := hg }

/-- The formula for the bump homeomorphism. -/
theorem bump_apply (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) (z : E) :
    bump x₀ r hr v hv z = z + tent x₀ r z • v := rfl

/-- The bump homeomorphism moves the centre by `v`. -/
theorem bump_self (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) :
    bump x₀ r hr v hv x₀ = x₀ + v := by
  simp [bump_apply, tent_self]

/-- The bump homeomorphism fixes the complement of the ball of radius `r`. -/
theorem bump_eq_self (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) {z : E}
    (hz : z ∉ Metric.ball x₀ r) : bump x₀ r hr v hv z = z := by
  simp [bump_apply, tent_eq_zero x₀ hr hz]

/-- The bump homeomorphism moves every point by at most `r / 2`. -/
theorem dist_bump_le (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) (z : E) :
    dist (bump x₀ r hr v hv z) z ≤ r / 2 := by
  rw [bump_apply, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (tent_nonneg x₀ r z)]
  calc tent x₀ r z * ‖v‖ ≤ 1 * (r / 2) :=
        mul_le_mul (tent_le_one x₀ hr z) hv (norm_nonneg v) zero_le_one
    _ = r / 2 := one_mul _

end Bump

/-- A map continuous on an open set `W` and equal to the identity off a closed set `K ⊆ W` is
continuous. -/
theorem continuous_of_eq_id_outside {X : Type*} [TopologicalSpace X] {W K : Set X}
    (hWo : IsOpen W) (hKc : IsClosed K) (hKW : K ⊆ W) {f : X → X} (hf : ContinuousOn f W)
    (hsupp : ∀ x ∉ K, f x = x) : Continuous f := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hxW : x ∈ W
  · exact hf.continuousAt (hWo.mem_nhds hxW)
  · refine continuousAt_id.congr ?_
    filter_upwards [hKc.isOpen_compl.mem_nhds fun hxK => hxW (hKW hxK)] with y hy
    exact (hsupp y hy).symm

/-! ### Charts of the Klein bottle -/

open KleinBottle

/-- The projection is injective on balls of radius `1 / 2`. -/
theorem injOn_mk_ball (p₀ : ℝ × ℝ) : InjOn mk (Metric.ball p₀ (1 / 2)) := by
  intro a ha b hb hab
  obtain ⟨g, hg⟩ := mk_eq_iff.1 hab
  by_cases h1 : g = 1
  · rw [h1, one_smul] at hg; exact hg.symm
  · have h2 := KleinGroup.one_le_dist_smul h1 b
    rw [hg] at h2
    have h3 : dist a b < 1 := by
      have := dist_triangle a p₀ b
      rw [Metric.mem_ball] at ha hb
      rw [dist_comm p₀ b] at this
      linarith
    linarith

/-- The Klein bottle is second countable. -/
theorem secondCountableTopology : SecondCountableTopology KleinBottle :=
  IsOpenQuotientMap.secondCountableTopology (π := mk)
    ⟨surjective_mk, continuous_mk, isOpenMap_mk⟩

/-- Bump homeomorphisms of the Klein bottle. -/
theorem exists_bump (x : KleinBottle) (U : Set KleinBottle) (hU : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set KleinBottle, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∀ y ∈ V, ∃ h : KleinBottle ≃ₜ KleinBottle, h x = y ∧ ∀ z ∉ U, h z = z := by
  obtain ⟨p₀, rfl⟩ := surjective_mk x
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.preimage continuous_mk) p₀ hx
  set r : ℝ := min (ε / 2) (1 / 4) with hr_def
  have hr : 0 < r := lt_min (half_pos hε) (by norm_num)
  have hrε : r < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hr4 : r ≤ 1 / 4 := min_le_right _ _
  let B : Set (ℝ × ℝ) := Metric.ball p₀ (1 / 2)
  let f : B → KleinBottle := fun b => mk b.val
  have hfc : Continuous f := continuous_mk.comp continuous_subtypeVal
  have hfi : Injective f := fun a b h => Subtype.ext (injOn_mk_ball p₀ a.property b.property h)
  have hfo : IsOpenMap f := isOpenMap_mk.comp Metric.isOpen_ball.isOpenMap_subtypeVal
  have hfe : IsOpenEmbedding f := .of_continuous_injective_isOpenMap hfc hfi hfo
  let Φ : B ≃ₜ range f := hfe.isEmbedding.toHomeomorph
  let W : Set KleinBottle := range f
  have hWo : IsOpen W := hfe.isOpen_range
  let K : Set KleinBottle := mk '' Metric.closedBall p₀ r
  have hKc : IsClosed K := ((isCompact_closedBall p₀ r).image continuous_mk).isClosed
  have hcB : Metric.closedBall p₀ r ⊆ B := Metric.closedBall_subset_ball (by linarith)
  have hKW : K ⊆ W := by
    rintro _ ⟨q, hq, rfl⟩
    exact ⟨⟨q, hcB hq⟩, rfl⟩
  have hKU : K ⊆ U := by
    rintro _ ⟨q, hq, rfl⟩
    exact hball (Metric.closedBall_subset_ball hrε hq)
  refine ⟨mk '' Metric.ball p₀ (r / 2), isOpenMap_mk _ Metric.isOpen_ball,
    ⟨p₀, Metric.mem_ball_self (half_pos hr), rfl⟩, ?_, ?_⟩
  · rintro _ ⟨q, hq, rfl⟩
    exact hball (Metric.ball_subset_ball (by linarith) hq)
  rintro _ ⟨q, hq, rfl⟩
  have hv : ‖q - p₀‖ ≤ r / 2 := (dist_eq_norm q p₀ ▸ (Metric.mem_ball.1 hq)).le
  let E := bump p₀ r hr (q - p₀) hv
  have hEB : ∀ b ∈ B, E b ∈ B := by
    intro b hb
    by_cases hbr : b ∈ Metric.ball p₀ r
    · rw [Metric.mem_ball] at hbr ⊢
      have := dist_bump_le p₀ r hr (q - p₀) hv b
      have := dist_triangle (E b) b p₀
      linarith
    · rw [show E b = b from bump_eq_self p₀ r hr _ hv hbr]; exact hb
  have hEsB : ∀ b ∈ B, E.symm b ∈ B := by
    intro b hb
    by_cases hbr : E.symm b ∈ Metric.ball p₀ r
    · exact Metric.ball_subset_ball (by linarith) hbr
    · have := bump_eq_self p₀ r hr _ hv hbr
      rw [Homeomorph.apply_symm_apply] at this
      rw [← this]; exact hb
  let EB : B → B := fun b => ⟨E b, hEB b b.property⟩
  let EBs : B → B := fun b => ⟨E.symm b, hEsB b b.property⟩
  have hEB_c : Continuous EB := (E.continuous.comp continuous_subtypeVal).subtype_mk _
  have hEBs_c : Continuous EBs := (E.symm.continuous.comp continuous_subtypeVal).subtype_mk _
  have hEBs_EB : ∀ b, EBs (EB b) = b := fun b => Subtype.ext (E.symm_apply_apply b.val)
  have hEB_EBs : ∀ b, EB (EBs b) = b := fun b => Subtype.ext (E.apply_symm_apply b.val)
  classical
  let F : (B → B) → KleinBottle → KleinBottle := fun G z =>
    if hz : z ∈ W then f (G (Φ.symm ⟨z, hz⟩)) else z
  have hF_f : ∀ (G : B → B) (b : B), F G (f b) = f (G b) := by
    intro G b
    have hmem : f b ∈ W := ⟨b, rfl⟩
    simp only [F, hmem, dite_true]
    congr 2
    exact Φ.symm_apply_eq.2 (Subtype.ext rfl)
  have hF_out : ∀ G : B → B, (∀ b : B, b.val ∉ Metric.ball p₀ r → G b = b) →
      ∀ z ∉ K, F G z = z := by
    intro G hG z hz
    by_cases hzW : z ∈ W
    · obtain ⟨b, rfl⟩ := hzW
      rw [hF_f, hG b fun hb => hz ⟨b.val, Metric.ball_subset_closedBall hb, rfl⟩]
    · simp [F, hzW]
  have hF_cont : ∀ G : B → B, Continuous G →
      (∀ b : B, b.val ∉ Metric.ball p₀ r → G b = b) → Continuous (F G) := by
    intro G hG hGs
    refine continuous_of_eq_id_outside hWo hKc hKW ?_ (hF_out G hGs)
    rw [continuousOn_iff_continuous_domRestrict]
    have : W.domRestrict (F G) = fun z : W => f (G (Φ.symm z)) := by
      funext z
      simp [F, domRestrict, z.property]
    rw [this]
    exact hfc.comp (hG.comp Φ.symm.continuous)
  have hEB_s : ∀ b : B, b.val ∉ Metric.ball p₀ r → EB b = b := fun b hb =>
    Subtype.ext (bump_eq_self p₀ r hr _ hv hb)
  have hEBs_s : ∀ b : B, b.val ∉ Metric.ball p₀ r → EBs b = b := fun b hb => by
    have h1 := hEB_s b hb
    conv_lhs => rw [← h1]
    exact hEBs_EB b
  have hinv1 : ∀ z, F EBs (F EB z) = z := by
    intro z
    by_cases hzW : z ∈ W
    · obtain ⟨b, rfl⟩ := hzW
      rw [hF_f, hF_f, hEBs_EB]
    · simp [F, hzW]
  have hinv2 : ∀ z, F EB (F EBs z) = z := by
    intro z
    by_cases hzW : z ∈ W
    · obtain ⟨b, rfl⟩ := hzW
      rw [hF_f, hF_f, hEB_EBs]
    · simp [F, hzW]
  refine ⟨⟨⟨F EB, F EBs, hinv1, hinv2⟩, hF_cont EB hEB_c hEB_s, hF_cont EBs hEBs_c hEBs_s⟩,
    ?_, fun z hz => hF_out EB hEB_s z fun hzK => hz (hKU hzK)⟩
  change F EB (f ⟨p₀, Metric.mem_ball_self (by norm_num)⟩) = mk q
  rw [hF_f]
  change mk (E p₀) = mk q
  rw [show E p₀ = p₀ + (q - p₀) from bump_self p₀ r hr _ hv, add_sub_cancel]

/-- The Klein bottle is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace KleinBottle := by
  have := secondCountableTopology
  have : MetrizableSpace KleinBottle := metrizableSpace_of_t3_secondCountable _
  let _ := metrizableSpaceMetric KleinBottle
  have : IsCompletelyMetrizableSpace KleinBottle := inferInstance
  exact PolishSpaces.cdh_of_local_bump_homeomorphs exists_bump

end TopologyByExample.KleinBottleCDH

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.KleinBottleModels
section _Consolidated_005

/-!
# The two models of the Klein bottle are homeomorphic

The library has two planar models of the Klein bottle. `TopologyByExample.KleinBottle` is the
orbit space of `KleinGroup` acting by `(m, n) • (x, y) = (x + m, (-1)^m y + n)`, and
`TopologyByExample.CWKleinBottle` is the orbit space of `CWKleinBottle.Deck` acting by
`(a, b) • (x, y) = (2a + (-1)^b x, 2b + y)`.

The linear map `(x, y) ↦ (y / 2, x / 2)` intertwines the two actions along the group
isomorphism `(a, b) ↦ (b, a)`, and so descends to a homeomorphism of the orbit spaces,
`CWKleinBottle.homeomorphKleinBottle`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample
namespace CWKleinBottle

/-- Exchange the coordinates and halve them, taking the deck action to the `KleinGroup` action. -/
def toKleinPlane (p : ℝ × ℝ) : ℝ × ℝ := (p.2 / 2, p.1 / 2)

/-- The inverse of `toKleinPlane`: exchange the coordinates and double them. -/
def ofKleinPlane (p : ℝ × ℝ) : ℝ × ℝ := (2 * p.2, 2 * p.1)

theorem continuous_toKleinPlane : Continuous toKleinPlane := by
  unfold toKleinPlane; fun_prop

theorem continuous_ofKleinPlane : Continuous ofKleinPlane := by
  unfold ofKleinPlane; fun_prop

theorem ofKleinPlane_toKleinPlane (p : ℝ × ℝ) : ofKleinPlane (toKleinPlane p) = p := by
  simp only [ofKleinPlane, toKleinPlane]
  exact Prod.ext (by ring) (by ring)

theorem toKleinPlane_ofKleinPlane (p : ℝ × ℝ) : toKleinPlane (ofKleinPlane p) = p := by
  simp only [ofKleinPlane, toKleinPlane]
  exact Prod.ext (by ring) (by ring)

theorem σ_eq_sign (n : ℤ) : σ n = KleinGroup.sign n := by
  unfold σ KleinGroup.sign
  simp only [Int.even_iff]

/-- The deck transformation `(a, b)` corresponds to the element `(b, a)` of `KleinGroup`. -/
def deckToKlein (g : Deck) : KleinGroup := ⟨g.y, g.x⟩

/-- The element `(m, n)` of `KleinGroup` corresponds to the deck transformation `(n, m)`. -/
def kleinToDeck (h : KleinGroup) : Deck := ⟨h.snd, h.fst⟩

theorem toKleinPlane_smul (g : Deck) (p : ℝ × ℝ) :
    toKleinPlane (g • p) = deckToKlein g • toKleinPlane p := by
  rw [action, KleinGroup.smul_def]
  simp only [toKleinPlane, deckToKlein, σ_eq_sign]
  exact Prod.ext (by ring) (by ring)

theorem ofKleinPlane_smul (h : KleinGroup) (p : ℝ × ℝ) :
    ofKleinPlane (h • p) = kleinToDeck h • ofKleinPlane p := by
  rw [action, KleinGroup.smul_def]
  simp only [ofKleinPlane, kleinToDeck, σ_eq_sign]
  exact Prod.ext (by ring) (by ring)

/-- The map from the deck model of the Klein bottle to `KleinBottle`. -/
def toKleinBottle : CWKleinBottle → KleinBottle :=
  Quotient.lift (fun p ↦ KleinBottle.mk (toKleinPlane p)) <| by
    rintro p p' ⟨g, rfl⟩
    exact (congrArg KleinBottle.mk (toKleinPlane_smul g p')).trans (KleinBottle.mk_smul _ _)

/-- The map from `KleinBottle` to the deck model of the Klein bottle. -/
def ofKleinBottle : KleinBottle → CWKleinBottle :=
  Quotient.lift (s := MulAction.orbitRel KleinGroup (ℝ × ℝ)) (fun p ↦ q (ofKleinPlane p)) <| by
    rintro p p' ⟨h, rfl⟩
    exact (congrArg q (ofKleinPlane_smul h p')).trans (Quotient.sound ⟨_, rfl⟩)

theorem toKleinBottle_q (p : ℝ × ℝ) : toKleinBottle (q p) = KleinBottle.mk (toKleinPlane p) :=
  rfl

theorem ofKleinBottle_mk (p : ℝ × ℝ) : ofKleinBottle (KleinBottle.mk p) = q (ofKleinPlane p) :=
  rfl

/-- The two planar models of the Klein bottle are homeomorphic. -/
def homeomorphKleinBottle : CWKleinBottle ≃ₜ KleinBottle where
  toFun := toKleinBottle
  invFun := ofKleinBottle
  left_inv z := by
    obtain ⟨p, rfl⟩ := Quotient.mk_surjective z
    exact congrArg q (ofKleinPlane_toKleinPlane p)
  right_inv z := by
    obtain ⟨p, rfl⟩ := KleinBottle.surjective_mk z
    exact congrArg KleinBottle.mk (toKleinPlane_ofKleinPlane p)
  continuous_toFun :=
    (KleinBottle.continuous_mk.comp continuous_toKleinPlane).quotient_lift _
  continuous_invFun :=
    (q_cont.comp continuous_ofKleinPlane).quotient_lift (s := MulAction.orbitRel KleinGroup _) _

end CWKleinBottle
end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.RealDirectSumWedge
section _Consolidated_006

/-!
# The wedge of two copies of `ℝ^∞`

Inside `ℝ^∞`, the countable direct sum of real lines with its CW topology, take the union `W` of
the points supported on the even coordinates and the points supported on the odd coordinates.
These two copies of `ℝ^∞` meet only at the origin, and `W` is a subcomplex of the cubical cell
structure of `ℝ^∞`, so it is a CW-complex.

Removing the origin disconnects `W`. Removing any other point `x` does not: every remaining point
`y` is joined to the origin by two segments through a point `z` on a fresh axis of the copy
containing `y`, and these segments avoid `x`. So every autohomeomorphism fixes the origin, and a
countable dense set avoiding the origin cannot be carried onto the same set with the origin added.

Finally `W` is the union of its traces on the finite-dimensional subspaces `ℝⁿ`; each is closed
with empty interior, as one can move off it along a fresh axis. So `W` is meagre in itself.

The declarations are in the namespace `TopologyByExample.RealDirectSumWedge`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.RealDirectSumWedge

open RealDirectSum

/-! ### The cubical cell structure and the wedge -/

/-- The cubical cell structure of `ℝ^∞`. -/
@[instance_reducible]
private noncomputable def cubicalCW : Topology.CWComplex (univ : Set RealDirectSum) where
  cell := CubicalCell
  map := cubicalMapCell
  source_eq _ _ := rfl
  continuousOn d c := (continuous_cubicalToPt d c).continuousOn
  continuousOn_symm d c := by
    refine (continuous_pi fun i ↦ ?_).continuousOn
    exact (continuous_const.mul ((continuous_eval _).sub continuous_const)).sub continuous_const
  pairwiseDisjoint' := by
    rintro ⟨d₁, c₁⟩ _ ⟨d₂, c₂⟩ _ hne
    dsimp only [Function.onFun]
    rw [Set.disjoint_left]
    rintro x ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx₂⟩
    have hx1 : cubicalToPt d₁ c₁ v₁ ∈ cubicalOpenTgt d₁ c₁ :=
      (cubicalMapCell d₁ c₁).map_source hv₁
    have hx2 : cubicalToPt d₁ c₁ v₁ ∈ cubicalOpenTgt d₂ c₂ := by
      have hEq : cubicalToPt d₂ c₂ v₂ = cubicalToPt d₁ c₁ v₁ := hx₂
      rw [← hEq]; exact (cubicalMapCell d₂ c₂).map_source hv₂
    have hc_eq : c₁.val = c₂.val := by
      ext k
      have h1 := hx1 k
      have h2 := hx2 k
      cases hc1 : c₁.val k <;> cases hc2 : c₂.val k <;> rw [hc1] at h1 <;> rw [hc2] at h2
      · rename_i z₁ z₂
        have : (z₁ : ℝ) = (z₂ : ℝ) := h1.symm.trans h2
        exact congrArg Sum.inl (Int.cast_injective this)
      · rename_i z₁ z₂
        rw [h1] at h2
        have hlt1 : z₂ < z₁ := by exact_mod_cast h2.1
        have hlt2 : z₁ < z₂ + 1 := by exact_mod_cast h2.2
        omega
      · rename_i z₁ z₂
        rw [h2] at h1
        have hlt1 : z₁ < z₂ := by exact_mod_cast h1.1
        have hlt2 : z₂ < z₁ + 1 := by exact_mod_cast h1.2
        omega
      · rename_i z₁ z₂
        have hlt1 : z₁ < z₂ + 1 := by exact_mod_cast lt_trans h1.1 h2.2
        have hlt2 : z₂ < z₁ + 1 := by exact_mod_cast lt_trans h2.1 h1.2
        exact congrArg Sum.inr (by omega)
    apply hne
    have hd : d₁ = d₂ := by rw [← c₁.property, ← c₂.property, hc_eq]
    subst hd
    have : c₁ = c₂ := Subtype.ext hc_eq
    subst this; rfl
  mapsTo' := cubical_mapsTo
  closed' A _ hA := cubical_closed A hA
  union' := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    let c : CubicalCell (activeDims (cubicalCodeOf x)).card := ⟨cubicalCodeOf x, rfl⟩
    refine ⟨(activeDims (cubicalCodeOf x)).card, c, cubicalInvPt _ c x, ?_, ?_⟩
    · exact Metric.ball_subset_closedBall ((cubicalMapCell _ c).map_target (cubicalCodeOf_mem x))
    · exact (cubicalMapCell _ c).right_inv (cubicalCodeOf_mem x)

/-- The points vanishing at every coordinate satisfying `Q`. -/
def suppSet (Q : ℕ → Prop) : Set RealDirectSum := {x | ∀ k, Q k → x k = 0}

/-- The union of the copies of `ℝ^∞` on the even and on the odd coordinates. -/
def wedgeSet : Set RealDirectSum := suppSet Odd ∪ suppSet Even

/-- The wedge of two copies of `ℝ^∞`, as a subspace of `ℝ^∞`. -/
abbrev W : Type := wedgeSet

/-- Each of the two copies is closed. -/
theorem isClosedSuppSet (Q : ℕ → Prop) : IsClosed (suppSet Q) := by
  have : suppSet Q = ⋂ k, ⋂ (_ : Q k), {x : RealDirectSum | x k = 0} := by
    ext x; simp [suppSet]
  rw [this]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_eval k) continuous_const

/-- The wedge is closed. -/
theorem isClosedWedgeSet : IsClosed wedgeSet :=
  (isClosedSuppSet _).union (isClosedSuppSet _)

/-- The two copies meet only at the origin. -/
theorem eqZeroOfMem {x : RealDirectSum} (h1 : x ∈ suppSet Odd) (h2 : x ∈ suppSet Even) :
    x = 0 :=
  ext fun k ↦ (Nat.even_or_odd k).elim (fun h ↦ (h2 k h).trans (zero_apply k).symm)
    fun h ↦ (h1 k h).trans (zero_apply k).symm

/-- The cell of a point has the point's integer coordinates as vertex coordinates. -/
private theorem codeOfInt {x : RealDirectSum} {k : ℕ} (h : ∃ z : ℤ, x k = z) :
    ∃ z : ℤ, cubicalCodeOf x k = Sum.inl z ∧ x k = z := by
  classical
  refine ⟨h.choose, ?_, h.choose_spec⟩
  simp only [cubicalCodeOf, Finsupp.onFinset_apply]
  exact dite_eq_left h

/-- The closed cell of a point of `suppSet Q` lies in `suppSet Q`. -/
private theorem closedCellSubset {Q : ℕ → Prop} {x : RealDirectSum} (hx : x ∈ suppSet Q)
    {d : ℕ} (c : CubicalCell d) (hc : c.val = cubicalCodeOf x) :
    cubicalMapCell d c '' closedBall 0 1 ⊆ suppSet Q := by
  intro y hy k hk
  rw [cubicalClosed_eq] at hy
  have hyk := hy k
  obtain ⟨z, hz, hxz⟩ := codeOfInt ⟨0, by rw [hx k hk]; simp⟩
  rw [hc, hz] at hyk
  rw [hyk, ← hxz, hx k hk]

/-- The wedge is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace W := by
  let _ := cubicalCW
  let I (n : ℕ) : Set (CubicalCell n) := {j | cubicalMapCell n j '' closedBall 0 1 ⊆ wedgeSet}
  have hcov : (⋃ (n : ℕ) (j : I n),
      Topology.RelCWComplex.openCell (C := (univ : Set RealDirectSum)) n j.val) = wedgeSet := by
    apply Subset.antisymm
    · exact iUnion₂_subset fun n j ↦
        (Topology.RelCWComplex.openCell_subset_closedCell (C := (univ : Set RealDirectSum))
          n j.val).trans j.property
    · intro x hx
      let c : CubicalCell (activeDims (cubicalCodeOf x)).card := ⟨cubicalCodeOf x, rfl⟩
      have hc : c ∈ I _ := by
        rcases hx with hx | hx
        · exact (closedCellSubset hx c rfl).trans subset_union_left
        · exact (closedCellSubset hx c rfl).trans subset_union_right
      refine mem_iUnion₂.mpr ⟨_, ⟨c, hc⟩, ?_⟩
      change x ∈ cubicalMapCell _ c '' ball 0 1
      rw [show ball (0 : Fin _ → ℝ) 1 = (cubicalMapCell _ c).source from rfl,
        (cubicalMapCell _ c).image_source_eq_target]
      exact cubicalCodeOf_mem x
  let E := Topology.CWComplex.Subcomplex.mk' univ wedgeSet I (fun _ j ↦ j.property) hcov
  have : Topology.CWComplex wedgeSet := inferInstanceAs (Topology.CWComplex (E : Set RealDirectSum))
  exact cwComplexSpaceOfClosed isClosedWedgeSet 0 (Or.inl fun k _ ↦ zero_apply k)

/-! ### Segments -/

/-- The affine segment from `a` to `b`. -/
noncomputable def seg (a b : RealDirectSum) (t : ℝ) : RealDirectSum := a + t • (b - a)

/-- Segments are continuous. -/
theorem continuousSeg (a b : RealDirectSum) : Continuous (seg a b) :=
  RealDirectSum.continuous_add.comp (continuous_const.prodMk
    (RealDirectSum.continuous_smul.comp (continuous_id.prodMk continuous_const)))

/-- Coordinates of a segment. -/
theorem segApply (a b : RealDirectSum) (t : ℝ) (k : ℕ) :
    seg a b t k = a k + t * (b k - a k) := by
  rw [seg, RealDirectSum.add_apply, smul_apply, sub_apply]

/-- A segment between points of `suppSet Q` stays in `suppSet Q`. -/
theorem segMem {Q : ℕ → Prop} {a b : RealDirectSum} (ha : a ∈ suppSet Q) (hb : b ∈ suppSet Q)
    (t : ℝ) : seg a b t ∈ suppSet Q := fun k hk ↦ by
  rw [segApply, ha k hk, hb k hk]; ring

/-- A point vanishes at all large coordinates. -/
theorem eventuallyZero (x : RealDirectSum) : ∃ n, ∀ k, n ≤ k → x k = 0 := by
  obtain ⟨n, v, rfl⟩ := exists_embedN x
  exact ⟨n, mem_range_embedN_iff.1 ⟨v, rfl⟩⟩

/-- The unit vector on axis `m`. -/
noncomputable def axis (m : ℕ) : RealDirectSum := single m 1

/-- The unit vector on an axis outside `Q` lies in `suppSet Q`. -/
theorem axisMem {Q : ℕ → Prop} {m : ℕ} (hm : ¬Q m) : axis m ∈ suppSet Q := fun k hk ↦ by
  have : m ≠ k := fun h ↦ hm (h ▸ hk)
  simp [axis, single_apply, this]

/-- The origin lies in every `suppSet Q`. -/
theorem zeroMem (Q : ℕ → Prop) : (0 : RealDirectSum) ∈ suppSet Q := fun k _ ↦ zero_apply k

/-- Two segments through a fresh axis join `y` to the origin while avoiding `x`. -/
theorem chain {Q : ℕ → Prop} (hQ : ∀ n, ∃ m, n ≤ m ∧ ¬Q m) {x y : RealDirectSum}
    (hy : y ∈ suppSet Q) (hx0 : x ≠ 0) (hxy : y ≠ x) :
    ∃ t ⊆ suppSet Q \ {x}, 0 ∈ t ∧ y ∈ t ∧ IsPreconnected t := by
  obtain ⟨n₁, h₁⟩ := eventuallyZero x
  obtain ⟨n₂, h₂⟩ := eventuallyZero y
  obtain ⟨m, hm, hQm⟩ := hQ (n₁ + n₂)
  have hxm : x m = 0 := h₁ m (by omega)
  have hym : y m = 0 := h₂ m (by omega)
  have hz := axisMem hQm
  have hzm : axis m m = 1 := by simp [axis, single_apply]
  let t := seg 0 (axis m) '' Icc 0 1 ∪ seg (axis m) y '' Icc 0 1
  have hz1 : axis m ∈ seg 0 (axis m) '' Icc 0 1 :=
    ⟨1, right_mem_Icc.2 zero_le_one, by simp [seg]⟩
  have hz2 : axis m ∈ seg (axis m) y '' Icc 0 1 :=
    ⟨0, left_mem_Icc.2 zero_le_one, by simp [seg]⟩
  refine ⟨t, ?_, Or.inl ⟨0, left_mem_Icc.2 zero_le_one, by simp [seg]⟩,
    Or.inr ⟨1, right_mem_Icc.2 zero_le_one, by simp [seg]⟩,
    (isPreconnected_Icc.image _ (continuousSeg _ _).continuousOn).union (axis m) hz1 hz2
      (isPreconnected_Icc.image _ (continuousSeg _ _).continuousOn)⟩
  rintro _ (⟨s, -, rfl⟩ | ⟨s, -, rfl⟩)
  · refine ⟨segMem (zeroMem Q) hz s, fun he ↦ hx0 ?_⟩
    have hs : s = 0 := by
      have := congrArg (fun w : RealDirectSum ↦ w m) he
      simp only [segApply, zero_apply, hzm, hxm] at this
      linarith
    rw [← mem_singleton_iff.1 he, hs]
    simp [seg]
  · refine ⟨segMem hz hy s, fun he ↦ hxy ?_⟩
    have hs : s = 1 := by
      have := congrArg (fun w : RealDirectSum ↦ w m) he
      simp only [segApply, hzm, hym, hxm] at this
      linarith
    rw [← mem_singleton_iff.1 he, hs]
    simp [seg]

/-- Every natural number is exceeded by an even one. -/
theorem existsEven (n : ℕ) : ∃ m, n ≤ m ∧ ¬Odd m :=
  ⟨2 * n, by omega, by simp⟩

/-- Every natural number is exceeded by an odd one. -/
theorem existsOdd (n : ℕ) : ∃ m, n ≤ m ∧ ¬Even m :=
  ⟨2 * n + 1, by omega, by simp⟩

/-! ### The origin is the only cut point -/

/-- The origin of the wedge. -/
noncomputable def o : W := ⟨0, Or.inl (zeroMem _)⟩

/-- Removing a point other than the origin leaves the wedge preconnected. -/
theorem isPreconnectedCompl {x : W} (hx : x ≠ o) : IsPreconnected ({x}ᶜ : Set W) := by
  have hx0 : (x : RealDirectSum) ≠ 0 := fun h ↦ hx (Subtype.ext h)
  refine isPreconnected_of_forall o fun y hy ↦ ?_
  have hyx : (y : RealDirectSum) ≠ x := fun h ↦ hy (Subtype.ext h)
  obtain ⟨t, hts, h0, hyt, ht⟩ : ∃ t ⊆ wedgeSet \ {(x : RealDirectSum)}, (0 : RealDirectSum) ∈ t ∧
      (y : RealDirectSum) ∈ t ∧ IsPreconnected t := by
    rcases y.property with h | h
    · obtain ⟨t, hts, h0, hyt, ht⟩ := chain existsEven h hx0 hyx
      exact ⟨t, fun z hz ↦ ⟨Or.inl (hts hz).1, (hts hz).2⟩, h0, hyt, ht⟩
    · obtain ⟨t, hts, h0, hyt, ht⟩ := chain existsOdd h hx0 hyx
      exact ⟨t, fun z hz ↦ ⟨Or.inr (hts hz).1, (hts hz).2⟩, h0, hyt, ht⟩
  refine ⟨Subtype.val ⁻¹' t, fun z hz hzx ↦ (hts hz).2 (by rw [mem_singleton_iff.1 hzx]; rfl),
    h0, hyt, ?_⟩
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
    inter_eq_self_of_subset_right fun z hz ↦ (hts hz).1]
  exact ht

/-- Removing the origin disconnects the wedge. -/
theorem notIsPreconnectedCompl : ¬IsPreconnected ({o}ᶜ : Set W) := by
  intro h
  have hu : IsOpen (Subtype.val ⁻¹' (suppSet Even)ᶜ : Set W) :=
    (isClosedSuppSet _).isOpen_compl.preimage continuous_subtypeVal
  have hv : IsOpen (Subtype.val ⁻¹' (suppSet Odd)ᶜ : Set W) :=
    (isClosedSuppSet _).isOpen_compl.preimage continuous_subtypeVal
  have he : axis 0 ∈ suppSet Odd := axisMem (by simp)
  have hd : axis 1 ∈ suppSet Even := axisMem (by simp)
  have he0 : axis 0 0 = 1 := by simp [axis, single_apply]
  have hd1 : axis 1 1 = 1 := by simp [axis, single_apply]
  obtain ⟨z, -, hzu, hzv⟩ := h _ _ hu hv (fun z hz ↦ by
      rcases z.property with h1 | h2
      · refine Or.inl fun h2 ↦ hz ?_
        exact Subtype.ext (eqZeroOfMem h1 h2)
      · refine Or.inr fun h1 ↦ hz ?_
        exact Subtype.ext (eqZeroOfMem h1 h2))
    ⟨⟨axis 0, Or.inl he⟩, fun h ↦ by
      have := congrArg (fun w : W ↦ (w : RealDirectSum) 0) h
      simp [o, he0] at this, fun h ↦ by
      have := h 0 (by simp)
      rw [he0] at this
      exact one_ne_zero this⟩
    ⟨⟨axis 1, Or.inr hd⟩, fun h ↦ by
      have := congrArg (fun w : W ↦ (w : RealDirectSum) 1) h
      simp [o, hd1] at this, fun h ↦ by
      have := h 1 (by simp)
      rw [hd1] at this
      exact one_ne_zero this⟩
  rcases z.property with h1 | h2
  · exact hzv h1
  · exact hzu h2

/-- Every autohomeomorphism of the wedge fixes the origin. -/
theorem homeomorphFix (h : W ≃ₜ W) : h o = o := by
  by_contra hne
  apply notIsPreconnectedCompl
  have hc := (isPreconnectedCompl hne).image h.symm h.symm.continuous.continuousOn
  rwa [Homeomorph.image_compl, image_singleton, h.symm_apply_apply] at hc

/-- The origin is not isolated in the wedge. -/
instance neBotO : NeBot (𝓝[≠] o) := by
  rw [← mem_closure_iff_nhdsWithin_neBot]
  let g : ℝ → W := fun t ↦ ⟨seg 0 (axis 0) t, Or.inl (segMem (zeroMem _) (axisMem (by simp)) t)⟩
  have hg : Continuous g := (continuousSeg _ _).subtype_mk _
  have hg0 : g 0 = o := Subtype.ext (by simp [g, seg, o])
  rw [← hg0]
  refine map_mem_closure hg (by rw [closure_compl_singleton (0 : ℝ)]; exact mem_univ _)
    fun t ht hgt ↦ ?_
  have := congrArg (fun w : W ↦ (w : RealDirectSum) 0) (mem_singleton_iff.1 hgt)
  simp only [g, segApply, RealDirectSum.zero_apply, axis, single_apply, ite_true] at this
  exact ht (by simpa using this)

/-- The wedge is not countable dense homogeneous. -/
theorem notCountableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace W := by
  intro hcdh
  have : SeparableSpace W := hereditarilySeparableSpace.out wedgeSet
  obtain ⟨D₀, hD₀c, hD₀d⟩ := exists_countable_dense W
  let D := D₀ \ {o}
  have hDd : Dense D := hD₀d.sdiff_singleton o
  have hDc : D.Countable := hD₀c.mono sdiff_subset
  obtain ⟨h, hh⟩ := hcdh.out D (insert o D) hDc hDd (hDc.insert o)
    (hDd.mono (subset_insert _ _))
  have : o ∈ h '' D := hh ▸ mem_insert o D
  obtain ⟨d, hd, hdo⟩ := this
  apply hd.2
  apply h.injective
  rw [hdo, homeomorphFix]

/-! ### The wedge is meagre in itself -/

/-- The trace of the wedge on `ℝⁿ` has empty interior. -/
theorem interiorTrace (n : ℕ) :
    interior (Subtype.val ⁻¹' range (embedN n) : Set W) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
  obtain ⟨Q, hxQ, hm', m, hm, hQm⟩ : ∃ Q : ℕ → Prop, (x : RealDirectSum) ∈ suppSet Q ∧
      (suppSet Q ⊆ wedgeSet) ∧ ∃ m, n ≤ m ∧ ¬Q m := by
    rcases x.property with h | h
    · exact ⟨Odd, h, subset_union_left, existsEven n⟩
    · exact ⟨Even, h, subset_union_right, existsOdd n⟩
  have hxm : (x : RealDirectSum) m = 0 :=
    mem_range_embedN_iff.1
      (interior_subset (s := (Subtype.val ⁻¹' range (embedN n) : Set W)) hx) m hm
  have hmemQ (t : ℝ) : (x : RealDirectSum) + t • axis m ∈ suppSet Q := fun k hk ↦ by
    rw [RealDirectSum.add_apply, smul_apply, hxQ k hk, axisMem hQm k hk]; ring
  let g : ℝ → W := fun t ↦ ⟨x + t • axis m, hm' (hmemQ t)⟩
  have hg : Continuous g :=
    (RealDirectSum.continuous_add.comp (continuous_const.prodMk
      (RealDirectSum.continuous_smul.comp (continuous_id.prodMk continuous_const)))).subtype_mk _
  have hg0 : g 0 = x := Subtype.ext (by simp [g])
  have hnhds : g ⁻¹' interior (Subtype.val ⁻¹' range (embedN n) : Set W) ∈ 𝓝 (0 : ℝ) :=
    hg.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds (hg0 ▸ hx))
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  have ht : ε / 2 ∈ g ⁻¹' interior (Subtype.val ⁻¹' range (embedN n) : Set W) :=
    hball (by simpa [abs_of_pos hε] using half_lt_self hε)
  have hmem := mem_range_embedN_iff.1
    (interior_subset (s := (Subtype.val ⁻¹' range (embedN n) : Set W)) ht) m hm
  have hzm : axis m m = 1 := by simp [axis, single_apply]
  simp only [g, RealDirectSum.add_apply, smul_apply, hxm, hzm] at hmem
  linarith

/-- The wedge is meagre in itself. -/
theorem isMeagreUniv : IsMeagre (univ : Set W) := by
  have hcov : (univ : Set W) ⊆ ⋃ n, (Subtype.val ⁻¹' range (embedN n) : Set W) := fun x _ ↦ by
    obtain ⟨n, v, hv⟩ := exists_embedN (x : RealDirectSum)
    exact mem_iUnion.2 ⟨n, v, hv⟩
  refine IsMeagre.mono hcov ?_
  exact isMeagre_iUnion fun n ↦ (((isClosed_range_embedN n).preimage
    continuous_subtypeVal).isNowhereDense_iff.2 (interiorTrace n)).isMeagre

end TopologyByExample.RealDirectSumWedge

end

end _Consolidated_006
