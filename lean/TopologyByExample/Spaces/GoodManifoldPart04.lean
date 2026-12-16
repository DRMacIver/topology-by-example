/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferPart01
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Order.IsLUB
public import TopologyByExample.Spaces.GoodManifoldPart01
public import TopologyByExample.Spaces.GoodManifoldPart02
public import TopologyByExample.Spaces.GoodManifoldPart03
public import TopologyByExample.Theorems.ArcScattered
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.NormalRealProduct
public import TopologyByExample.Theorems.PrueferPart02
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004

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
