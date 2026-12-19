/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.LiphamGeneral
public import TopologyByExample.Theorems.DoubleJonesLocal
public import TopologyByExample.Spaces.SparseTwin007
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import Mathlib.Tactic.TypeStar

/-!
# Facts about library spaces used as fibres of Lipham spaces

The Lipham-space witnesses blow up points of biconnected spaces into copies of library spaces, or
attach such spaces as fibres of bouquets. This file collects the facts about those library spaces
that the witnesses need and that their own files do not state. They are kept in this leaf module
rather than appended to the spaces' files, which are imported by many other modules.

## Main results

* `ArensPlane.IsArensSet.not_regularSpace_of_mid`: in an Arens-type subspace whose points on the
  line `x = 1/2` have dense heights, no open set containing a point of that line is regular.
* `ArensSquare.exists_not_metrizableSpace`: some point of the Arens square has no metrizable open
  neighbourhood.
* `S2MillerRefinements.DeletedRatNiemytzkiCorkscrew.not_metrizableSpace_of_mem`: the upper end of
  the deleted rational Bernstein–Niemytzki corkscrew has no metrizable open neighbourhood.
* `DoubleArrow.prod_not_metrizableSpace_of_mem`: for `0 < x < 1`, no open set of the double arrow
  square containing `((x, 1), (x, 1))` is metrizable.
* `RationalSequence.onePoint_not_isCountablyGenerated_nhds_infty`: the point at infinity of the
  one-point compactification of the rational sequence topology has no countable neighbourhood
  base.
* `Pol.totallyDisconnectedSpace`: Pol's space is totally disconnected.
* Nonemptiness, infiniteness and failures of separation and covering properties of the Arens
  square, the Tychonoff corkscrew, the deleted Tychonoff plank, the Sorgenfrey line, `ℕ ^ 𝔠` and
  the double arrow square.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### The Arens square -/

namespace ArensPlane.IsArensSet

variable {A : Set ArensPlane}

/-- In an Arens-type subspace whose points on the line `x = 1/2` have dense heights, no open set
containing a point of that line is regular: the closure of every neighbourhood of a nearby
ordinary point picks up points of the line, which ordinary neighbourhoods miss. -/
theorem not_regularSpace_of_mid (hA : IsArensSet A)
    (hmid : ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → ∃ m ∈ A, m.x = 1 / 2 ∧ a < m.y ∧ m.y < b)
    (m : A) (hmx : m.val.x = 1 / 2) (hm0 : 0 < m.val.y) (hm1 : m.val.y < 1)
    {V : Set A} (hV : IsOpen V) (hmV : m ∈ V) : ¬RegularSpace V := by
  intro _
  obtain ⟨ε, hε, hεV⟩ := (hasBasis_nhds_sub m).mem_iff.1 (hV.mem_nhds hmV)
  rw [basic_mid hm0.ne' hmx] at hεV
  set η := min (ε / 2) (min m.val.y (1 - m.val.y)) with hη
  have hη0 : 0 < η := lt_min (half_pos hε) (lt_min hm0 (by linarith))
  have hηε : η ≤ ε / 2 := min_le_left _ _
  have hηm : η ≤ m.val.y := (min_le_right _ _).trans (min_le_left _ _)
  have hη1 : η ≤ 1 - m.val.y := (min_le_right _ _).trans (min_le_right _ _)
  obtain ⟨z, hzA, hz1, hz2, hz3, hz4, hzx⟩ := hA.dense (3 / 8) (5 / 8) (m.val.y - η / 2)
    (m.val.y + η / 2) (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
    (by linarith)
  have hz0 : 0 < z.y := by linarith
  have hzV : (⟨z, hzA⟩ : A) ∈ V := hεV ⟨by linarith, by linarith, hz0.ne',
    abs_lt.2 ⟨by linarith, by linarith⟩⟩
  let zz : V := ⟨⟨z, hzA⟩, hzV⟩
  have hN : {w : V | w.val.val ∈ basic z 1} ∈ 𝓝 zz :=
    ((isOpen_basic z one_pos).preimage
      (continuous_subtypeVal.comp continuous_subtypeVal)).mem_nhds (mem_basic_self z one_pos)
  obtain ⟨C, ⟨hCn, hCc⟩, hCN⟩ := (closed_nhds_basis zz).mem_iff.1 hN
  have hC' : ((↑) : V → A) '' C ∈ 𝓝 (⟨z, hzA⟩ : A) := by
    rw [← hV.isOpenEmbedding_subtypeVal.map_nhds_eq zz]
    exact image_mem_map hCn
  obtain ⟨δ, hδ, hδC⟩ := (hasBasis_nhds_sub _).mem_iff.1 hC'
  set θ := min δ (ε / 4) with hθ
  have hθ0 : 0 < θ := lt_min hδ (by linarith)
  have hθδ : θ ≤ δ := min_le_left _ _
  have hθε : θ ≤ ε / 4 := min_le_right _ _
  obtain ⟨m', hm'A, hm'x, hm'1, hm'2⟩ := hmid (max 0 (z.y - θ)) (min 1 (z.y + θ))
    (le_max_left _ _) (max_lt (lt_min one_pos (by linarith)) (lt_min (by linarith) (by linarith)))
    (min_le_left _ _)
  have hm'0 : 0 < m'.y := (le_max_left _ _).trans_lt hm'1
  have hm'lo : z.y - θ < m'.y := (le_max_right _ _).trans_lt hm'1
  have hm'hi : m'.y < z.y + θ := hm'2.trans_le (min_le_right _ _)
  have hm'u : m'.y < 1 := hm'2.trans_le (min_le_left _ _)
  have hm'V : (⟨m', hm'A⟩ : A) ∈ V := hεV ⟨by rw [hm'x]; norm_num, by rw [hm'x]; norm_num,
    hm'0.ne', abs_lt.2 ⟨by linarith, by linarith⟩⟩
  have hcl : (⟨m', hm'A⟩ : A) ∈ closure (((↑) : A → ArensPlane) ⁻¹' basic z δ) :=
    hA.mid_mem_closure_basic_ord ⟨m', hm'A⟩ hm'x hm'0 hm'u hz0 hzx (by linarith) (by linarith)
      (abs_lt.2 ⟨by linarith, by linarith⟩)
  have hmem : (⟨⟨m', hm'A⟩, hm'V⟩ : V) ∈ closure C := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact closure_mono hδC hcl
  have hmN : m' ∈ basic z 1 := hCN (hCc.closure_eq ▸ hmem)
  rw [basic_ord hz0.ne' hzx] at hmN
  exact hmN.2.2.2 hm'x

end ArensPlane.IsArensSet

namespace ArensSquare

/-- The Arens square is nonempty. -/
theorem nonempty : Nonempty ArensSquare := ⟨ArensSquare.p₁⟩

/-- The Arens square is not regular: a regular Hausdorff space is a Urysohn space. -/
theorem not_regularSpace : ¬RegularSpace ArensSquare := fun _ ↦
  ArensSquare.not_t25Space inferInstance

/-- The Arens square is infinite, not being regular. -/
theorem infinite : Infinite ArensSquare :=
  infinite_of_not_of_discreteTopology not_regularSpace fun _ ↦ inferInstance

/-- Points of the Arens square on the line `x = 1/2` have dense heights. -/
theorem exists_mid {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    ∃ m ∈ arensSet, m.x = 1 / 2 ∧ a < m.y ∧ m.y < b := by
  have hs : (0 : ℝ) < √2 := by positivity
  obtain ⟨r, h1, h2⟩ := exists_rat_btwn (div_lt_div_of_pos_right hab hs)
  have h1' : a < r * √2 := by rwa [div_lt_iff₀ hs] at h1
  have h2' : r * √2 < b := by rwa [lt_div_iff₀ hs] at h2
  exact ⟨ArensPlane.mk (1 / 2) (r * √2), .inr (.inr (.inr ⟨r, rfl, by linarith, by linarith⟩)),
    rfl, h1', h2'⟩

/-- Some point of the Arens square, on the line `x = 1/2`, has no metrizable (indeed no
regular) open neighbourhood. -/
theorem exists_not_metrizableSpace :
    ∃ m : ArensSquare, ∀ V : Set ArensSquare, IsOpen V → m ∈ V → ¬MetrizableSpace V := by
  obtain ⟨m, hmA, hmx, hm0, hm1⟩ := exists_mid (a := 0) (b := 1) le_rfl one_pos le_rfl
  refine ⟨⟨m, hmA⟩, fun V hV hmV _ ↦ ?_⟩
  let := metrizableSpaceMetric V
  have hreg : RegularSpace V := inferInstance
  exact ArensSquare.isArensSet.not_regularSpace_of_mid
    (fun _ _ ha hab hb ↦ exists_mid ha hab hb) ⟨m, hmA⟩ hmx hm0 hm1 hV hmV hreg

end ArensSquare

/-! ### The deleted rational Bernstein–Niemytzki corkscrew -/

namespace S2MillerRefinements.DeletedRatNiemytzkiCorkscrew

/-- The upper end of the deleted corkscrew. -/
def top : DeletedRatNiemytzkiCorkscrew := DoubleJones.Data.DeletedSpace.pos ratNiemytzkiGluing

/-- The deleted corkscrew is nonempty. -/
theorem nonempty : Nonempty DeletedRatNiemytzkiCorkscrew := ⟨top⟩

/-- The upper end of the deleted corkscrew has no completely regular, hence no metrizable, open
neighbourhood. -/
theorem not_metrizableSpace_of_mem (V : Set DeletedRatNiemytzkiCorkscrew) (hV : IsOpen V)
    (hV0 : top ∈ V) : ¬MetrizableSpace V := fun _ ↦ by
  let := metrizableSpaceMetric V
  exact DoubleJones.Data.DeletedSpace.not_completelyRegularSpace_of_mem ratNiemytzkiGluing
    RatNiemytzkiCorkscrew.ideal_values_eq_unitInterval hV hV0 inferInstance

end S2MillerRefinements.DeletedRatNiemytzkiCorkscrew

/-! ### The Tychonoff corkscrew and the deleted Tychonoff plank -/

namespace TychonoffCorkscrew

/-- The Tychonoff corkscrew is totally disconnected, being a scattered `T₁` space. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace TychonoffCorkscrew.Space :=
  haveI := TychonoffCorkscrew.scatteredSpace
  inferInstance

/-- The Tychonoff corkscrew is not completely regular: it is not functionally Hausdorff. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace TychonoffCorkscrew.Space := fun _ ↦
  TychonoffCorkscrew.not_functionallyHausdorffSpace inferInstance

/-- The Tychonoff corkscrew is infinite, not being completely regular. -/
theorem infinite : Infinite TychonoffCorkscrew.Space :=
  infinite_of_not_of_discreteTopology not_completelyRegularSpace fun _ ↦ inferInstance

end TychonoffCorkscrew

/-- The deleted Tychonoff plank is infinite, not being normal. -/
theorem DeletedTychonoffPlank.infinite : Infinite DeletedTychonoffPlank :=
  infinite_of_not_of_discreteTopology DeletedTychonoffPlank.not_normalSpace fun _ ↦ inferInstance

/-! ### The Sorgenfrey line -/

/-- The Sorgenfrey line is nontrivial. -/
theorem SorgenfreyLine.nontrivial : Nontrivial SorgenfreyLine :=
  SorgenfreyLine.toReal.injective.nontrivial

/-! ### An uncountable power of the naturals -/

theorem unitInterval_not_countable : ¬Countable unitInterval := fun _ ↦ by
  have hle := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [Cardinal.mk_unitInterval] at hle
  exact not_le_of_gt Cardinal.aleph0_lt_continuum hle

/-- `ℕ ^ 𝔠` is not Lindelöf, being regular and not normal. -/
theorem NaturalsContinuumPower.not_lindelofSpace : ¬LindelofSpace NaturalsContinuumPower :=
  fun _ ↦ NaturalsContinuumPower.not_normalSpace inferInstance

/-! ### The double arrow square -/

namespace DoubleArrow

/-- For `0 < x < 1`, no open set of the double arrow square containing `((x, 1), (x, 1))` is
metrizable. -/
theorem prod_not_metrizableSpace_of_mem {x : unitInterval} (hx0 : 0 < x) (hx1 : x < 1)
    (V : Set (DoubleArrow × DoubleArrow)) (hV : IsOpen V)
    (hmem : (upper x hx1, upper x hx1) ∈ V) : ¬MetrizableSpace V := by
  intro _
  obtain ⟨U₁, hU₁, U₂, hU₂, hUV⟩ := mem_nhds_prod_iff.1 (hV.mem_nhds hmem)
  obtain ⟨y, hxy, hy1⟩ := exists_between hx1
  obtain ⟨v, huv, hv⟩ := exists_Ico_subset_of_mem_nhds hU₁
    ⟨upper y hy1, upper_lt_upper.2 hxy⟩
  have hpv : x < proj v := by
    induction v using DoubleArrow.induction with
    | lower z hz => exact upper_lt_lower.1 huv
    | upper z hz => exact upper_lt_upper.1 huv
  let W := Ioo (lower x hx0) v
  have hWV : ∀ t ∈ W, (t, upper x hx1) ∈ V := fun t ht ↦
    hUV ⟨hv ⟨not_lt.1 (lower_covBy_upper.2 ht.1), ht.2⟩, mem_of_mem_nhds hU₂⟩
  let φ : W → V := fun t ↦ ⟨(t.val, upper x hx1), hWV t.val t.property⟩
  have hφ : IsEmbedding φ :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
      ((isEmbedding_prodMkLeft (upper x hx1)).comp IsEmbedding.subtypeVal)
  have : MetrizableSpace W := hφ.metrizableSpace
  have : SeparableSpace W := isOpen_Ioo.isOpenEmbedding_subtypeVal.separableSpace
  let := metrizableSpaceMetric W
  have hc := countable_setOfPred_covBy_left (α := W)
  have hIoo : (Ioo (x : ℝ) (proj v)).Countable := by
    refine (hc.image fun w : W ↦ (proj w.val : ℝ)).mono fun r hr ↦ ?_
    have hr0 : (0 : ℝ) ≤ r := x.property.1.trans hr.1.le
    have hr1 : r ≤ 1 := hr.2.le.trans (proj v).property.2
    let z : unitInterval := ⟨r, hr0, hr1⟩
    have hxz : x < z := hr.1
    have hzv : z < proj v := hr.2
    have hz0 : 0 < z := hx0.trans hxz
    have hz1 : z < 1 := hzv.trans_le unitInterval.le_one'
    have hl : lower z hz0 ∈ W := ⟨lower_lt_lower.2 hxz, lt_of_proj_lt hzv⟩
    have hu : upper z hz1 ∈ W := ⟨lower_lt_upper.2 hxz.le, lt_of_proj_lt hzv⟩
    have hcov : lower z hz0 ⋖ upper z hz1 := lower_covBy_upper
    exact ⟨⟨upper z hz1, hu⟩, ⟨⟨lower z hz0, hl⟩, hcov.1, fun c h₁ h₂ ↦ hcov.2 h₁ h₂⟩, rfl⟩
  have := Cardinal.mk_le_aleph0_iff.2 hIoo.to_subtype
  rw [Cardinal.mk_Ioo_real hpv] at this
  exact Cardinal.aleph0_lt_continuum.not_ge this

/-- The double arrow square is not second countable: it contains a copy of the double arrow. -/
theorem prod_not_secondCountableTopology :
    ¬SecondCountableTopology (DoubleArrow × DoubleArrow) := fun _ ↦
  DoubleArrow.not_secondCountableTopology
    (isEmbedding_prodMkLeft (upper 0 zero_lt_one)).secondCountableTopology

/-- The double arrow square is not perfectly normal: it is not even completely normal. -/
theorem prod_not_perfectlyNormalSpace :
    ¬PerfectlyNormalSpace (DoubleArrow × DoubleArrow) := fun _ ↦
  OpenProblems.Solutions.Sweep30E2Constructions.doubleArrow_prod_not_completelyNormalSpace
    inferInstance

end DoubleArrow

/-! ### The rational sequence topology -/

namespace RationalSequence

/-- The point at infinity of the one-point compactification of the rational sequence topology
has no countable neighbourhood base: every other point has one. -/
theorem onePoint_not_isCountablyGenerated_nhds_infty :
    ¬(𝓝 (OnePoint.infty : OnePoint RationalSequence)).IsCountablyGenerated := fun h ↦
  RationalSequence.not_firstCountableTopology_onePoint ⟨fun x ↦ by
    induction x using OnePoint.rec with
    | infty => exact h
    | coe a =>
      rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
      infer_instance⟩

end RationalSequence

/-! ### Pol's space -/

namespace Pol

/-- The coordinate ordinals carry the discrete topology. -/
local instance levelTopology : TopologicalSpace Pol.Level := ⊥

local instance levelDiscrete : DiscreteTopology Pol.Level := ⟨rfl⟩

theorem continuous_coord : Continuous Pol.Space.coord :=
  continuous_iff_le_induced.mpr inf_le_left

/-- Pol's space is totally disconnected: the coordinate map is a continuous injection into a
product of discrete spaces. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace Pol.Space := by
  refine ⟨fun s _ hs ↦ ?_⟩
  have h := isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_univ _)
    (hs.image _ continuous_coord.continuousOn)
  intro x hx y hy
  cases x
  cases y
  exact congrArg Pol.Space.mk (h ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩)

end Pol

end TopologyByExample
