/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle09
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.Polish.Bundle13
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
public import TopologyByExample.Spaces.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle02

/-!
# `TopologyByExample.Spaces.Polish.Bundle14`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.SplitOriginHewittBernsteinTPD
section _Consolidated_001

/-!
# Split-origin Hewitt condensed Bernstein TPD corkscrew

We construct a Hausdorff, non-Urysohn, strongly connected, locally connected, totally path
disconnected, countably metacompact space
`TopologyByExample.SplitOriginHewittBernsteinTPD.Space`.

Starting from `HewittBernsteinTPD.Space`, delete the single interior point `basePt` in level `0` of
copy `0`, and adjoin two new points `posOrigin` and `negOrigin`. A subset `U` is open if its trace
on the punctured space is open, `posOrigin ∈ U` implies the open first-quadrant box
`(x₀, x₀ + ε) × (y₀, y₀ + ε)` (around `basePlane = (x₀, y₀)` in level `0` of copy `0`) lies in `U`
for some `0 < ε ≤ 1 / 2`, and `negOrigin ∈ U` implies the open fourth-quadrant box
`(x₀, x₀ + ε) × (y₀ - ε, y₀)` lies in `U` for some `0 < ε ≤ 1 / 2`.

* Disjoint open neighbourhoods of `posOrigin` and `negOrigin` are grown in `HewittBernsteinTPD`
  from the two disjoint open quadrant boxes using `grow`, giving `T2Space`.
* Every nondegenerate closed horizontal segment inside `(x₀, x₀ + min ε η) × {y₀}` meets
  `BernsteinPlane.carrier`, giving a point in the closure of both quadrant boxes, so `Space` is not
  Urysohn.
* The punctured space embeds as an open dense strongly connected subspace, so `Space` is strongly
  connected; its complement `{posOrigin, negOrigin}` is finite, so `Space` is countably metacompact.
* Each quadrant box is the preimage of an open convex rectangle in `{y > 0}`, hence connected, and
  contains `posOrigin` (respectively `negOrigin`) in its closure, making connected components of
  open sets open and yielding `LocallyConnectedSpace`.
* Collapsing `posOrigin` and `negOrigin` back to `basePt` is continuous into the totally path
  disconnected space `HewittBernsteinTPD.Space` with finite discrete fibres, giving
  `TotallyPathDisconnectedSpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SplitOriginHewittBernsteinTPD

open DoubleJones
open BernsteinTPDCorkscrew (Level toPlane ofCarrier axis gluing slot_of_pos_snd)
open HewittBernsteinTPD

/-- The base Hewitt condensed Bernstein TPD corkscrew with `basePt` removed. -/
abbrev Punctured := {x : HewittBernsteinTPD.Space // x ≠ ⟨basePt⟩}

/-- The closed chart embedding of `Level` as level `0` of copy `0`. -/
def chartBase (p : Level) : HewittBernsteinTPD.Space :=
  copy pairs 0 (gluing.chart 0 p)

private theorem continuous_chartBase : Continuous chartBase :=
  (closedEmbedding_chart 0 0).continuous

private theorem chartBase_baseLevel :
    chartBase baseLevel = (⟨basePt⟩ : HewittBernsteinTPD.Space) := by
  apply Condensed.ext
  change (⟨0, gluing.slot 0 baseLevel, baseLevel⟩ : Point) = basePt
  rw [slot_of_pos_snd 0 (by rw [toPlane_baseLevel]; linarith [one_lt_basePlane_snd])]
  rfl

private theorem chartBase_ne_basePt {p : Level} (hp : (toPlane p).1 ≠ basePlane.1) :
    chartBase p ≠ ⟨basePt⟩ := by
  intro h
  have hcoord : p = baseLevel :=
    congrArg (fun x : HewittBernsteinTPD.Space ↦ x.toPoint.coord) h
  rw [hcoord, toPlane_baseLevel] at hp
  exact hp rfl

/-- The open first-quadrant box `(x₀, x₀ + ε) × (y₀, y₀ + ε)` in `ℝ × ℝ`. -/
def quadPosPlane (ε : ℝ) : Set (ℝ × ℝ) :=
  Ioo basePlane.1 (basePlane.1 + ε) ×ˢ Ioo basePlane.2 (basePlane.2 + ε)

/-- The open fourth-quadrant box `(x₀, x₀ + ε) × (y₀ - ε, y₀)` in `ℝ × ℝ`. -/
def quadNegPlane (ε : ℝ) : Set (ℝ × ℝ) :=
  Ioo basePlane.1 (basePlane.1 + ε) ×ˢ Ioo (basePlane.2 - ε) basePlane.2

/-- The open first-quadrant box in `Level`. -/
def quadPosLev (ε : ℝ) : Set Level := toPlane ⁻¹' quadPosPlane ε

/-- The open fourth-quadrant box in `Level`. -/
def quadNegLev (ε : ℝ) : Set Level := toPlane ⁻¹' quadNegPlane ε

/-- The first-quadrant box transferred to `Punctured`. -/
def quadPos (ε : ℝ) : Set Punctured := {z | z.val ∈ chartBase '' quadPosLev ε}

/-- The fourth-quadrant box transferred to `Punctured`. -/
def quadNeg (ε : ℝ) : Set Punctured := {z | z.val ∈ chartBase '' quadNegLev ε}

private theorem quadPos_mono {ε₁ ε₂ : ℝ} (h : ε₁ ≤ ε₂) : quadPos ε₁ ⊆ quadPos ε₂ := by
  rintro z ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpz⟩
  exact ⟨p, ⟨⟨h1, h2.trans_le (by linarith)⟩, ⟨h3, h4.trans_le (by linarith)⟩⟩, hpz⟩

private theorem quadNeg_mono {ε₁ ε₂ : ℝ} (h : ε₁ ≤ ε₂) : quadNeg ε₁ ⊆ quadNeg ε₂ := by
  rintro z ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpz⟩
  exact ⟨p, ⟨⟨h1, h2.trans_le (by linarith)⟩, ⟨by linarith, h4⟩⟩, hpz⟩

private theorem isOpen_quadPosPlane (ε : ℝ) : IsOpen (quadPosPlane ε) :=
  isOpen_Ioo.prod isOpen_Ioo

private theorem isOpen_quadNegPlane (ε : ℝ) : IsOpen (quadNegPlane ε) :=
  isOpen_Ioo.prod isOpen_Ioo

private theorem quadPos_nonempty {ε : ℝ} (hε : 0 < ε) : (quadPos ε).Nonempty := by
  have hne : (quadPosPlane ε).Nonempty :=
    ⟨(basePlane.1 + ε / 2, basePlane.2 + ε / 2),
      ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨q, hq, hqcar⟩ :=
    BernsteinPlane.dense_carrier.inter_open_nonempty _ (isOpen_quadPosPlane ε) hne
  have hqpos : 0 < q.2 := by linarith [one_lt_basePlane_snd, hq.2.1]
  let p : Level := ofCarrier hqpos.le hqcar
  have hp_ne : chartBase p ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
    rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
    exact hq.1.1.ne')
  refine ⟨⟨chartBase p, hp_ne⟩, p, ?_, rfl⟩
  change toPlane p ∈ quadPosPlane ε
  rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier]

private theorem quadNeg_nonempty {ε : ℝ} (hε : 0 < ε) (hle : ε ≤ 1 / 2) :
    (quadNeg ε).Nonempty := by
  have hne : (quadNegPlane ε).Nonempty :=
    ⟨(basePlane.1 + ε / 2, basePlane.2 - ε / 2),
      ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨q, hq, hqcar⟩ :=
    BernsteinPlane.dense_carrier.inter_open_nonempty _ (isOpen_quadNegPlane ε) hne
  have hqpos : 0 < q.2 := by linarith [one_lt_basePlane_snd, hq.2.1]
  let p : Level := ofCarrier hqpos.le hqcar
  have hp_ne : chartBase p ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
    rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
    exact hq.1.1.ne')
  refine ⟨⟨chartBase p, hp_ne⟩, p, ?_, rfl⟩
  change toPlane p ∈ quadNegPlane ε
  rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier]

/-- Carrier of the split-origin Hewitt condensed Bernstein TPD corkscrew: `Punctured` together with
two replacement origins `posOrigin` and `negOrigin`. -/
inductive Space
  | old (x : Punctured)
  | posOrigin
  | negOrigin

instance : TopologicalSpace Space where
  IsOpen U :=
    IsOpen (Space.old ⁻¹' U) ∧
    (Space.posOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadPos ε ⊆ Space.old ⁻¹' U) ∧
    (Space.negOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadNeg ε ⊆ Space.old ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ,
    fun _ ↦ ⟨1 / 2, by norm_num, le_rfl, subset_univ _⟩,
    fun _ ↦ ⟨1 / 2, by norm_num, le_rfl, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, ?_, ?_⟩
    · rintro ⟨hu, hv⟩
      obtain ⟨ε₁, hε₁, hle₁, hs₁⟩ := hU.2.1 hu
      obtain ⟨ε₂, hε₂, hle₂, hs₂⟩ := hV.2.1 hv
      refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, (min_le_left _ _).trans hle₁, ?_⟩
      exact subset_inter ((quadPos_mono (min_le_left _ _)).trans hs₁)
        ((quadPos_mono (min_le_right _ _)).trans hs₂)
    · rintro ⟨hu, hv⟩
      obtain ⟨ε₁, hε₁, hle₁, hs₁⟩ := hU.2.2 hu
      obtain ⟨ε₂, hε₂, hle₂, hs₂⟩ := hV.2.2 hv
      refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, (min_le_left _ _).trans hle₁, ?_⟩
      exact subset_inter ((quadNeg_mono (min_le_left _ _)).trans hs₁)
        ((quadNeg_mono (min_le_right _ _)).trans hs₂)
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1, ?_, ?_⟩
    · rintro ⟨U, hU, hpos⟩
      obtain ⟨ε, hε, hle, hsub⟩ := (hS U hU).2.1 hpos
      exact ⟨ε, hε, hle, hsub.trans (preimage_mono (subset_sUnion_of_mem hU))⟩
    · rintro ⟨U, hU, hneg⟩
      obtain ⟨ε, hε, hle, hsub⟩ := (hS U hU).2.2 hneg
      exact ⟨ε, hε, hle, hsub.trans (preimage_mono (subset_sUnion_of_mem hU))⟩

instance : Nonempty Space := ⟨Space.posOrigin⟩

instance : Nontrivial Space := ⟨⟨Space.posOrigin, Space.negOrigin, by intro h; cases h⟩⟩

/-- `Space` is not subsingleton. -/
theorem not_subsingleton : ¬Subsingleton Space :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- Characterisation of open sets in `Space`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔
      IsOpen (Space.old ⁻¹' U) ∧
      (Space.posOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadPos ε ⊆ Space.old ⁻¹' U) ∧
      (Space.negOrigin ∈ U → ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧ quadNeg ε ⊆ Space.old ⁻¹' U) :=
  Iff.rfl

/-- The punctured condensed corkscrew embeds as an open subspace of `Space`. -/
theorem isOpenEmbedding_old : IsOpenEmbedding Space.old := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_def.mpr fun _ hU ↦ (isOpen_iff.mp hU).1
  · intro x y h
    cases h
    rfl
  · intro V hV
    refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
    · convert hV
      ext x
      simp
    · rintro ⟨x, -, hx⟩
      cases hx
    · rintro ⟨x, -, hx⟩
      cases hx

/-! ### Hausdorffness and failure of Urysohn -/

/-- Any open set `U₀` in `HewittBernsteinTPD.Space` containing `⟨basePt⟩` contains both
`quadPos ε` and `quadNeg ε` for some `0 < ε ≤ 1 / 2`. -/
private theorem exists_quads_subset_of_open_nhds_basePt {U₀ : Set HewittBernsteinTPD.Space}
    (hU₀ : IsOpen U₀) (hbase : (⟨basePt⟩ : HewittBernsteinTPD.Space) ∈ U₀) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧
      quadPos ε ⊆ Subtype.val ⁻¹' U₀ ∧ quadNeg ε ⊆ Subtype.val ⁻¹' U₀ := by
  let Upper : Set Level := {p : Level | 0 < (toPlane p).2}
  have hbaseU : baseLevel ∈ Upper := by
    change 0 < (toPlane baseLevel).2
    rw [toPlane_baseLevel]
    linarith [one_lt_basePlane_snd]
  have hopen_sub : IsOpen ((Subtype.val : Upper → Level) ⁻¹' (chartBase ⁻¹' U₀)) :=
    (hU₀.preimage continuous_chartBase).preimage continuous_subtypeVal
  rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
  obtain ⟨G, hG_open, hG_eq⟩ := hopen_sub
  have hbaseG : basePlane ∈ G := by
    have hmem : (⟨baseLevel, hbaseU⟩ : Upper) ∈ (fun p : Upper ↦ toPlane p.val) ⁻¹' G :=
      hG_eq.symm ▸ (by simpa [chartBase_baseLevel] using hbase)
    simpa [toPlane_baseLevel] using hmem
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.mp hG_open basePlane hbaseG
  let ε : ℝ := min (ε₀ / 2) (1 / 2)
  have hε_pos : 0 < ε := lt_min (half_pos hε₀) (by norm_num)
  have hε_le : ε ≤ 1 / 2 := min_le_right _ _
  have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
  refine ⟨ε, hε_pos, hε_le, ?_, ?_⟩
  · rintro w ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpw⟩
    have hd : dist (toPlane p) basePlane < ε₀ := by
      rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_of_pos (by linarith),
        abs_of_pos (by linarith)]
      exact ⟨by linarith, by linarith⟩
    have hp_pos : 0 < (toPlane p).2 := by linarith [one_lt_basePlane_snd]
    have hmem : chartBase p ∈ U₀ := (Set.ext_iff.mp hG_eq ⟨p, hp_pos⟩).mp (hball hd)
    change w.val ∈ U₀
    exact hpw ▸ hmem
  · rintro w ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpw⟩
    have hd : dist (toPlane p) basePlane < ε₀ := by
      rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_of_pos (by linarith),
        abs_of_neg (by linarith)]
      exact ⟨by linarith, by linarith⟩
    have hp_pos : 0 < (toPlane p).2 := by linarith [one_lt_basePlane_snd]
    have hmem : chartBase p ∈ U₀ := (Set.ext_iff.mp hG_eq ⟨p, hp_pos⟩).mp (hball hd)
    change w.val ∈ U₀
    exact hpw ▸ hmem

private theorem exists_disjoint_open_quadrants :
    ∃ V₁ V₂ : Set HewittBernsteinTPD.Space,
      IsOpen V₁ ∧ IsOpen V₂ ∧ Disjoint V₁ V₂ ∧
      chartBase '' quadPosLev (1 / 2) ⊆ V₁ ∧
      chartBase '' quadNegLev (1 / 2) ⊆ V₂ := by
  classical
  let E_lev : Set Level :=
    {p | basePlane.1 ≤ (toPlane p).1 ∧ (toPlane p).1 ≤ basePlane.1 + 1 / 2 ∧
      basePlane.2 - 1 / 2 ≤ (toPlane p).2 ∧ (toPlane p).2 ≤ basePlane.2 + 1 / 2}
  have hE_cl_lev : IsClosed E_lev :=
    (isClosed_le continuous_const
      (continuous_fst.comp BernsteinTPDCorkscrew.continuous_toPlane)).inter
      ((isClosed_le (continuous_fst.comp BernsteinTPDCorkscrew.continuous_toPlane)
        continuous_const).inter
        ((isClosed_le continuous_const
          (continuous_snd.comp BernsteinTPDCorkscrew.continuous_toPlane)).inter
          (isClosed_le (continuous_snd.comp BernsteinTPDCorkscrew.continuous_toPlane)
            continuous_const)))
  let E : Set BernsteinTPDCorkscrew.Space := gluing.chart 0 '' E_lev
  have hE_cl : IsClosed E := (gluing.closedEmbedding_chart 0).isClosedMap _ hE_cl_lev
  have htip_notE (b : Bool) : tip b ∉ E := by
    rintro ⟨p, -, hp⟩
    cases b <;> cases hp
  obtain ⟨L, R, hL, hR, hLtip, hRtip, hLR⟩ :=
    t2_separation (show tip false ≠ tip true by intro h; cases h)
  let tail (b : Bool) : Set BernsteinTPDCorkscrew.Space := (if b then R else L) \ E
  have htail_open (b : Bool) : IsOpen (tail b) := by
    cases b <;> simp [tail, hL.sdiff hE_cl, hR.sdiff hE_cl]
  have htail_tip (b c : Bool) : tip c ∈ tail b ↔ c = b := by
    cases b <;> cases c
    · simp [tail, hLtip, htip_notE false]
    · exact ⟨fun h ↦ (disjoint_left.mp hLR h.1 hRtip).elim, by simp⟩
    · exact ⟨fun h ↦ (disjoint_left.mp hLR hLtip h.1).elim, by simp⟩
    · simp [tail, hRtip, htip_notE true]
  have htail_unique {b c : Bool} {t : BernsteinTPDCorkscrew.Space}
      (hb : t ∈ tail b) (hc : t ∈ tail c) : b = c := by
    cases b <;> cases c
    · rfl
    · exact (disjoint_left.mp hLR hb.1 hc.1).elim
    · exact (disjoint_left.mp hLR hc.1 hb.1).elim
    · rfl
  have hpos_open_lev : IsOpen (quadPosLev (1 / 2)) :=
    (isOpen_quadPosPlane (1 / 2)).preimage BernsteinTPDCorkscrew.continuous_toPlane
  have hneg_open_lev : IsOpen (quadNegLev (1 / 2)) :=
    (isOpen_quadNegPlane (1 / 2)).preimage BernsteinTPDCorkscrew.continuous_toPlane
  have hpos_disjH : Disjoint (quadPosLev (1 / 2)) gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : basePlane.2 < (toPlane p).2 := hp.2.1
    rw [← hpx, BernsteinTPDCorkscrew.toPlane_axis] at h2
    linarith [one_lt_basePlane_snd]
  have hpos_disjK : Disjoint (quadPosLev (1 / 2)) gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : basePlane.2 < (toPlane p).2 := hp.2.1
    rw [← hpx, BernsteinTPDCorkscrew.toPlane_axis] at h2
    linarith [one_lt_basePlane_snd]
  have hneg_disjH : Disjoint (quadNegLev (1 / 2)) gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : basePlane.2 - 1 / 2 < (toPlane p).2 := hp.2.1
    rw [← hpx, BernsteinTPDCorkscrew.toPlane_axis] at h2
    linarith [one_lt_basePlane_snd]
  have hneg_disjK : Disjoint (quadNegLev (1 / 2)) gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have h2 : basePlane.2 - 1 / 2 < (toPlane p).2 := hp.2.1
    rw [← hpx, BernsteinTPDCorkscrew.toPlane_axis] at h2
    linarith [one_lt_basePlane_snd]
  let S₁ (i : ℝ) : Set BernsteinTPDCorkscrew.Space :=
    if i = 0 then gluing.chart 0 '' quadPosLev (1 / 2) else ∅
  let S₂ (i : ℝ) : Set BernsteinTPDCorkscrew.Space :=
    if i = 0 then gluing.chart 0 '' quadNegLev (1 / 2) else ∅
  have hS₁_sub_E (i : ℝ) : S₁ i ⊆ E := by
    dsimp [S₁]
    split
    · rintro _ ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, rfl⟩
      exact ⟨p, ⟨h1.le, h2.le, by linarith, h4.le⟩, rfl⟩
    · exact empty_subset _
  have hS₂_sub_E (i : ℝ) : S₂ i ⊆ E := by
    dsimp [S₂]
    split
    · rintro _ ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, rfl⟩
      exact ⟨p, ⟨h1.le, h2.le, h3.le, by linarith⟩, rfl⟩
    · exact empty_subset _
  have hS₁_open (i : ℝ) : IsOpen (S₁ i) := by
    dsimp [S₁]
    split
    · exact gluing.isOpen_chart_image hpos_open_lev hpos_disjH hpos_disjK 0
    · exact isOpen_empty
  have hS₂_open (i : ℝ) : IsOpen (S₂ i) := by
    dsimp [S₂]
    split
    · exact gluing.isOpen_chart_image hneg_open_lev hneg_disjH hneg_disjK 0
    · exact isOpen_empty
  have hS₁_notip (i : ℝ) (b : Bool) : tip b ∉ S₁ i :=
    fun h ↦ htip_notE b (hS₁_sub_E i h)
  have hS₂_notip (i : ℝ) (b : Bool) : tip b ∉ S₂ i :=
    fun h ↦ htip_notE b (hS₂_sub_E i h)
  let V₁ := grow pairs S₁ (fun _ ↦ tail)
  let V₂ := grow pairs S₂ (fun _ ↦ tail)
  refine ⟨V₁, V₂,
    isOpen_grow hS₁_notip (fun _ ↦ htail_tip) hS₁_open (fun _ ↦ htail_open),
    isOpen_grow hS₂_notip (fun _ ↦ htail_tip) hS₂_open (fun _ ↦ htail_open), ?_, ?_, ?_⟩
  · refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
    change Reached pairs S₁ (fun _ ↦ tail) z at hz₁
    induction hz₁ with
    | seed z hs₁ =>
      cases (show Reached pairs S₂ (fun _ ↦ tail) z from hz₂) with
      | seed _ hs₂ =>
        have hi : z.toPoint.index = 0 := by
          by_contra hne
          simp [S₁, hne] at hs₁
        simp only [S₁, S₂, hi, ↓reduceIte] at hs₁ hs₂
        obtain ⟨p₁, hp₁, hpeq₁⟩ := hs₁
        obtain ⟨p₂, hp₂, hpeq₂⟩ := hs₂
        have hpeq : p₁ = p₂ :=
          (DoubleJones.Space.point.inj (hpeq₁.trans hpeq₂.symm)).2
        subst hpeq
        linarith [hp₁.2.1, hp₂.2.2]
      | child _ b _ ht => exact ht.2 (hS₁_sub_E _ hs₁)
    | child z b _ ht ih =>
      cases (show Reached pairs S₂ (fun _ ↦ tail) z from hz₂) with
      | seed _ hs₂ => exact ht.2 (hS₂_sub_E _ hs₂)
      | child _ c hc ht' =>
        obtain rfl := htail_unique ht ht'
        exact ih hc
  · rintro _ ⟨p, hp, rfl⟩
    refine Reached.seed _ ?_
    change ordinary (chartBase p).toPoint ∈ S₁ 0
    simp only [S₁, ↓reduceIte]
    exact ⟨p, hp, rfl⟩
  · rintro _ ⟨p, hp, rfl⟩
    refine Reached.seed _ ?_
    change ordinary (chartBase p).toPoint ∈ S₂ 0
    simp only [S₂, ↓reduceIte]
    exact ⟨p, hp, rfl⟩

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hsep_origin_old (b : Bool) (z : Punctured) :
      ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧
        (if b then Space.posOrigin else Space.negOrigin) ∈ U ∧
        Space.old z ∈ V ∧ Disjoint U V := by
    obtain ⟨U₀, V₀, hU₀, hV₀, hbaseU₀, hzV₀, hdisj⟩ := t2_separation z.property.symm
    obtain ⟨ε, hε_pos, hε_le, hQp, hQn⟩ := exists_quads_subset_of_open_nhds_basePt hU₀ hbaseU₀
    let U : Set Space :=
      insert (if b then Space.posOrigin else Space.negOrigin)
        (Space.old '' (Subtype.val ⁻¹' U₀))
    let V : Set Space := Space.old '' (Subtype.val ⁻¹' V₀)
    have hU_open : IsOpen U := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · have heq : Space.old ⁻¹' U = Subtype.val ⁻¹' U₀ := by
          ext w
          cases b <;> simp [U]
        rw [heq]
        exact hU₀.preimage continuous_subtypeVal
      · intro hpos
        cases b
        · simp [U] at hpos
        · exact ⟨ε, hε_pos, hε_le, fun w hw ↦ Or.inr ⟨w, hQp hw, rfl⟩⟩
      · intro hneg
        cases b
        · exact ⟨ε, hε_pos, hε_le, fun w hw ↦ Or.inr ⟨w, hQn hw, rfl⟩⟩
        · simp [U] at hneg
    have hV_open : IsOpen V :=
      isOpenEmbedding_old.isOpenMap _ (hV₀.preimage continuous_subtypeVal)
    refine ⟨U, V, hU_open, hV_open, mem_insert _ _, ⟨z, hzV₀, rfl⟩, ?_⟩
    refine disjoint_left.mpr fun w hwU hwV ↦ ?_
    obtain ⟨v, hv, rfl⟩ := hwV
    rcases hwU with h | ⟨u, hu, huw⟩
    · cases b <;> cases h
    · cases huw
      exact disjoint_left.mp hdisj hu hv
  have hsep_origins :
      ∃ U₁ U₂ : Set Space, IsOpen U₁ ∧ IsOpen U₂ ∧
        Space.posOrigin ∈ U₁ ∧ Space.negOrigin ∈ U₂ ∧ Disjoint U₁ U₂ := by
    obtain ⟨V₁, V₂, hV₁, hV₂, hd, hQ₁, hQ₂⟩ := exists_disjoint_open_quadrants
    let U₁ : Set Space := insert Space.posOrigin (Space.old '' (Subtype.val ⁻¹' V₁))
    let U₂ : Set Space := insert Space.negOrigin (Space.old '' (Subtype.val ⁻¹' V₂))
    have hU₁ : IsOpen U₁ := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · have heq : Space.old ⁻¹' U₁ = Subtype.val ⁻¹' V₁ := by ext w; simp [U₁]
        rw [heq]
        exact hV₁.preimage continuous_subtypeVal
      · intro _
        exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₁ hw, rfl⟩⟩
      · intro h
        simp [U₁] at h
    have hU₂ : IsOpen U₂ := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · have heq : Space.old ⁻¹' U₂ = Subtype.val ⁻¹' V₂ := by ext w; simp [U₂]
        rw [heq]
        exact hV₂.preimage continuous_subtypeVal
      · intro h
        simp [U₂] at h
      · intro _
        exact ⟨1 / 2, by norm_num, le_rfl, fun w hw ↦ Or.inr ⟨w, hQ₂ hw, rfl⟩⟩
    refine ⟨U₁, U₂, hU₁, hU₂, mem_insert _ _, mem_insert _ _, ?_⟩
    refine disjoint_left.mpr fun w hw₁ hw₂ ↦ ?_
    rcases hw₁ with rfl | ⟨u, hu, rfl⟩
    · rcases hw₂ with h | ⟨v, -, hv⟩
      · cases h
      · cases hv
    · rcases hw₂ with h | ⟨v, hv, huv⟩
      · cases h
      · cases huv
        exact disjoint_left.mp hd hu hv
  cases x with
  | old x =>
    cases y with
    | old y =>
      have hne : x ≠ y := fun h ↦ hxy (congrArg Space.old h)
      obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hne
      refine ⟨Space.old '' U, Space.old '' V,
        isOpenEmbedding_old.isOpenMap _ hU, isOpenEmbedding_old.isOpenMap _ hV,
        ⟨x, hxU, rfl⟩, ⟨y, hyV, rfl⟩,
        disjoint_image_of_injective isOpenEmbedding_old.injective hd⟩
    | posOrigin =>
      obtain ⟨U, V, hU, hV, hposU, hxV, hd⟩ := hsep_origin_old true x
      exact ⟨V, U, hV, hU, hxV, hposU, hd.symm⟩
    | negOrigin =>
      obtain ⟨U, V, hU, hV, hnegU, hxV, hd⟩ := hsep_origin_old false x
      exact ⟨V, U, hV, hU, hxV, hnegU, hd.symm⟩
  | posOrigin =>
    cases y with
    | old y => exact hsep_origin_old true y
    | posOrigin => exact (hxy rfl).elim
    | negOrigin => exact hsep_origins
  | negOrigin =>
    cases y with
    | old y => exact hsep_origin_old false y
    | posOrigin =>
      obtain ⟨U₁, U₂, hU₁, hU₂, h1, h2, hd⟩ := hsep_origins
      exact ⟨U₂, U₁, hU₂, hU₁, h2, h1, hd.symm⟩
    | negOrigin => exact (hxy rfl).elim

/-- `Space` is not Urysohn: every pair of open neighbourhoods of `posOrigin` and `negOrigin`
contain quadrant boxes whose closures meet at a Bernstein point on the shared horizontal
segment. -/
theorem not_urysohnSpace : ¬T25Space Space := by
  intro h25
  have hdisj := disjoint_lift'_closure_nhds.mpr (show Space.posOrigin ≠ Space.negOrigin by
    intro h; cases h)
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨A, hA, B, hB, hAB⟩ := hdisj
  obtain ⟨U, hU, hUcl⟩ := (Filter.mem_lift'_sets (monotone_closure Space)).mp hA
  obtain ⟨V, hV, hVcl⟩ := (Filter.mem_lift'_sets (monotone_closure Space)).mp hB
  obtain ⟨U₀, hU₀U, hU₀o, hposU₀⟩ := mem_nhds_iff.mp hU
  obtain ⟨V₀, hV₀V, hV₀o, hnegV₀⟩ := mem_nhds_iff.mp hV
  obtain ⟨ε, hε, hleε, hQpos⟩ := (isOpen_iff.mp hU₀o).2.1 hposU₀
  obtain ⟨η, hη, hleη, hQneg⟩ := (isOpen_iff.mp hV₀o).2.2 hnegV₀
  let m : ℝ := min ε η
  have hm : 0 < m := lt_min hε hη
  have hme : m ≤ ε := min_le_left _ _
  have hmn : m ≤ η := min_le_right _ _
  have hm_half : m ≤ 1 / 2 := hme.trans hleε
  let Seg : Set (ℝ × ℝ) :=
    Icc (basePlane.1 + m / 3) (basePlane.1 + 2 * m / 3) ×ˢ {basePlane.2}
  have hSeg_cl : IsClosed Seg := isClosed_Icc.prod isClosed_singleton
  have hSeg_conn : IsPreconnected Seg := isPreconnected_Icc.prod isPreconnected_singleton
  have hSeg_nt : Seg.Nontrivial :=
    ⟨(basePlane.1 + m / 3, basePlane.2), ⟨⟨le_rfl, by linarith⟩, rfl⟩,
      (basePlane.1 + 2 * m / 3, basePlane.2), ⟨⟨by linarith, le_rfl⟩, rfl⟩,
      fun h ↦ by
        have h1 := congrArg Prod.fst h
        dsimp at h1
        linarith⟩
  obtain ⟨q, ⟨⟨hq1_lo, hq1_hi⟩, hq2⟩, hqcar⟩ :=
    BernsteinPlane.meets ⟨Seg, hSeg_cl, hSeg_conn, hSeg_nt⟩
  have hq2_eq : q.2 = basePlane.2 := hq2
  have hq2_pos : 0 < q.2 := by linarith [one_lt_basePlane_snd]
  let p₀ : Level := ofCarrier hq2_pos.le hqcar
  have hp₀_ne : chartBase p₀ ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
    rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
    linarith)
  let z : Space := Space.old ⟨chartBase p₀, hp₀_ne⟩
  let Upper : Set Level := {p : Level | 0 < (toPlane p).2}
  have hp₀_up : p₀ ∈ Upper := by
    change 0 < (toPlane p₀).2
    rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
    exact hq2_pos
  have hcl_pos : z ∈ closure U₀ := by
    rw [mem_closure_iff]
    intro W hW hzW
    obtain ⟨W_H, hW_H, hW_eq⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hW).1
    have hopen_sub : IsOpen ((Subtype.val : Upper → Level) ⁻¹' (chartBase ⁻¹' W_H)) :=
      (hW_H.preimage continuous_chartBase).preimage continuous_subtypeVal
    rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
    obtain ⟨G, hG_open, hG_eq⟩ := hopen_sub
    have hqG : q ∈ G := by
      have hpW : chartBase p₀ ∈ W_H := by
        have hmem : (⟨chartBase p₀, hp₀_ne⟩ : Punctured) ∈ Subtype.val ⁻¹' W_H :=
          hW_eq.symm ▸ hzW
        exact hmem
      have hmem : (⟨p₀, hp₀_up⟩ : Upper) ∈ (fun u : Upper ↦ toPlane u.val) ⁻¹' G :=
        hG_eq.symm ▸ hpW
      simpa [p₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using hmem
    obtain ⟨δ, hδ, hδsub⟩ := Metric.isOpen_iff.mp hG_open q hqG
    let t : ℝ := min (δ / 2) (m / 2)
    have ht : 0 < t := lt_min (half_pos hδ) (half_pos hm)
    have ht_le : t ≤ m / 2 := min_le_right _ _
    have hne : (G ∩ quadPosPlane ε).Nonempty := by
      refine ⟨(q.1, q.2 + t), hδsub ?_, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
      rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
      have hsub : q.2 + t - q.2 = t := by ring
      rw [hsub, abs_of_pos ht]
      exact (min_le_left _ _).trans_lt (half_lt_self hδ)
    obtain ⟨q', ⟨hq'G, hq'Q⟩, hq'car⟩ :=
      BernsteinPlane.dense_carrier.inter_open_nonempty _ (hG_open.inter (isOpen_quadPosPlane ε)) hne
    have hq'pos : 0 < q'.2 := by linarith [one_lt_basePlane_snd, hq'Q.2.1]
    let p' : Level := ofCarrier hq'pos.le hq'car
    have hp'_ne : chartBase p' ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
      rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
      exact hq'Q.1.1.ne')
    have hp'_up : p' ∈ Upper := by
      change 0 < (toPlane p').2
      rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
      exact hq'pos
    have hp'_WH : chartBase p' ∈ W_H :=
      (Set.ext_iff.mp hG_eq ⟨p', hp'_up⟩).mp
        (by simpa [p', BernsteinTPDCorkscrew.toPlane_ofCarrier] using hq'G)
    have hp'_W : Space.old ⟨chartBase p', hp'_ne⟩ ∈ W := by
      change (⟨chartBase p', hp'_ne⟩ : Punctured) ∈ Space.old ⁻¹' W
      rw [← hW_eq]
      exact hp'_WH
    have hp'_U₀ : Space.old ⟨chartBase p', hp'_ne⟩ ∈ U₀ := by
      apply hQpos
      refine ⟨p', ?_, rfl⟩
      change toPlane p' ∈ quadPosPlane ε
      rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier]
    exact ⟨Space.old ⟨chartBase p', hp'_ne⟩, hp'_W, hp'_U₀⟩
  have hcl_neg : z ∈ closure V₀ := by
    rw [mem_closure_iff]
    intro W hW hzW
    obtain ⟨W_H, hW_H, hW_eq⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hW).1
    have hopen_sub : IsOpen ((Subtype.val : Upper → Level) ⁻¹' (chartBase ⁻¹' W_H)) :=
      (hW_H.preimage continuous_chartBase).preimage continuous_subtypeVal
    rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
    obtain ⟨G, hG_open, hG_eq⟩ := hopen_sub
    have hqG : q ∈ G := by
      have hpW : chartBase p₀ ∈ W_H := by
        have hmem : (⟨chartBase p₀, hp₀_ne⟩ : Punctured) ∈ Subtype.val ⁻¹' W_H :=
          hW_eq.symm ▸ hzW
        exact hmem
      have hmem : (⟨p₀, hp₀_up⟩ : Upper) ∈ (fun u : Upper ↦ toPlane u.val) ⁻¹' G :=
        hG_eq.symm ▸ hpW
      simpa [p₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using hmem
    obtain ⟨δ, hδ, hδsub⟩ := Metric.isOpen_iff.mp hG_open q hqG
    let t : ℝ := min (δ / 2) (m / 2)
    have ht : 0 < t := lt_min (half_pos hδ) (half_pos hm)
    have ht_le : t ≤ m / 2 := min_le_right _ _
    have hne : (G ∩ quadNegPlane η).Nonempty := by
      refine ⟨(q.1, q.2 - t), hδsub ?_, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
      rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
      have hsub : q.2 - t - q.2 = -t := by ring
      rw [hsub, abs_neg, abs_of_pos ht]
      exact (min_le_left _ _).trans_lt (half_lt_self hδ)
    obtain ⟨q', ⟨hq'G, hq'Q⟩, hq'car⟩ :=
      BernsteinPlane.dense_carrier.inter_open_nonempty _ (hG_open.inter (isOpen_quadNegPlane η)) hne
    have hq'pos : 0 < q'.2 := by linarith [one_lt_basePlane_snd, hq'Q.2.1, hleη]
    let p' : Level := ofCarrier hq'pos.le hq'car
    have hp'_ne : chartBase p' ≠ ⟨basePt⟩ := chartBase_ne_basePt (by
      rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
      exact hq'Q.1.1.ne')
    have hp'_up : p' ∈ Upper := by
      change 0 < (toPlane p').2
      rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
      exact hq'pos
    have hp'_WH : chartBase p' ∈ W_H :=
      (Set.ext_iff.mp hG_eq ⟨p', hp'_up⟩).mp
        (by simpa [p', BernsteinTPDCorkscrew.toPlane_ofCarrier] using hq'G)
    have hp'_W : Space.old ⟨chartBase p', hp'_ne⟩ ∈ W := by
      change (⟨chartBase p', hp'_ne⟩ : Punctured) ∈ Space.old ⁻¹' W
      rw [← hW_eq]
      exact hp'_WH
    have hp'_V₀ : Space.old ⟨chartBase p', hp'_ne⟩ ∈ V₀ := by
      apply hQneg
      refine ⟨p', ?_, rfl⟩
      change toPlane p' ∈ quadNegPlane η
      rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier]
    exact ⟨Space.old ⟨chartBase p', hp'_ne⟩, hp'_W, hp'_V₀⟩
  have hzA : z ∈ A := hUcl (closure_mono hU₀U hcl_pos)
  have hzB : z ∈ B := hVcl (closure_mono hV₀V hcl_neg)
  exact disjoint_left.mp hAB hzA hzB

/-! ### Strong connectedness, countable metacompactness, local connectedness, and TPD -/

/-- `range Space.old` is dense in `Space`. -/
theorem denseRange_old : DenseRange Space.old := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨w, hwU⟩ := hne
  cases w with
  | old z => exact ⟨Space.old z, hwU, z, rfl⟩
  | posOrigin =>
    obtain ⟨ε, hε, -, hQ⟩ := (isOpen_iff.mp hU).2.1 hwU
    obtain ⟨z, hz⟩ := quadPos_nonempty hε
    exact ⟨Space.old z, hQ hz, z, rfl⟩
  | negOrigin =>
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hU).2.2 hwU
    obtain ⟨z, hz⟩ := quadNeg_nonempty hε hle
    exact ⟨Space.old z, hQ hz, z, rfl⟩

/-- `Space` is strongly connected: `Punctured` is strongly connected and embeds densely via
`Space.old`. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  let _ : StronglyConnectedSpace Punctured := stronglyConnectedSpace_compl_basePt
  have hnon : Nonempty Punctured :=
    ⟨⟨⟨⟨1, 0, axis 0⟩⟩, fun h ↦ one_ne_zero (congrArg (fun z ↦ z.toPoint.index) h)⟩⟩
  obtain ⟨z₀⟩ := hnon
  let c : ℝ := f (Space.old z₀)
  have hconst_old : ∀ z : Punctured, f (Space.old z) = c := fun z ↦
    StronglyConnectedSpace.apply_eq_apply
      (f.comp ⟨Space.old, isOpenEmbedding_old.continuous⟩) z z₀
  have hconst_all : f = ContinuousMap.const Space c := by
    ext w
    have hfun : (f : Space → ℝ) = fun _ ↦ c :=
      denseRange_old.equalizer f.continuous continuous_const (funext hconst_old)
    exact congrFun hfun w
  rw [hconst_all]
  rfl

/-- `Space` is countably metacompact: `range Space.old` is an open countably metacompact subspace
whose complement `{posOrigin, negOrigin}` is finite. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  have hO : IsOpen (range Space.old) := isOpenEmbedding_old.isOpen_range
  have hcm : CountablyMetacompactSpace (range Space.old) :=
    (Homeomorph.countablyMetacompactSpace_iff
      isOpenEmbedding_old.isEmbedding.toHomeomorph).mp countablyMetacompactSpace_compl_basePt
  have hcompl : (range Space.old)ᶜ = {Space.posOrigin, Space.negOrigin} := by
    ext w
    cases w <;> simp
  have hK : IsCountablyCompact (range Space.old)ᶜ := by
    rw [hcompl]
    exact (show ({Space.posOrigin, Space.negOrigin} : Set Space).Finite by simp).isCompact
      |>.isCountablyCompact
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl hO hK

private theorem isPreconnected_image_quadPos {ε : ℝ} :
    IsPreconnected (Space.old '' quadPos ε) := by
  have hconv : Convex ℝ (quadPosPlane ε) := (convex_Ioo _ _).prod (convex_Ioo _ _)
  have hpos : ∀ q ∈ quadPosPlane ε, 0 < q.2 := fun q hq ↦ by
    linarith [one_lt_basePlane_snd, hq.2.1]
  have hlev : IsPreconnected (quadPosLev ε) :=
    BernsteinTPDCorkscrew.isPreconnected_preimage_open_convex (isOpen_quadPosPlane ε) hconv hpos
  let f : quadPosLev ε → Space := fun p ↦
    Space.old ⟨chartBase p.val, chartBase_ne_basePt p.property.1.1.ne'⟩
  have hf_cont : Continuous f :=
    isOpenEmbedding_old.continuous.comp
      ((continuous_chartBase.comp continuous_subtypeVal).subtype_mk _)
  have hrange : range f = Space.old '' quadPos ε := by
    ext w
    constructor
    · rintro ⟨p, rfl⟩
      exact ⟨⟨chartBase p.val, chartBase_ne_basePt p.property.1.1.ne'⟩,
        ⟨p.val, p.property, rfl⟩, rfl⟩
    · rintro ⟨z, ⟨p, hp, hpz⟩, rfl⟩
      refine ⟨⟨p, hp⟩, ?_⟩
      dsimp [f]
      congr 1
      exact Subtype.ext hpz
  rw [← hrange]
  let _ : PreconnectedSpace (quadPosLev ε) := Subtype.preconnectedSpace hlev
  exact isPreconnected_range hf_cont

private theorem isPreconnected_image_quadNeg {ε : ℝ} (hle : ε ≤ 1 / 2) :
    IsPreconnected (Space.old '' quadNeg ε) := by
  have hconv : Convex ℝ (quadNegPlane ε) := (convex_Ioo _ _).prod (convex_Ioo _ _)
  have hpos : ∀ q ∈ quadNegPlane ε, 0 < q.2 := fun q hq ↦ by
    linarith [one_lt_basePlane_snd, hq.2.1]
  have hlev : IsPreconnected (quadNegLev ε) :=
    BernsteinTPDCorkscrew.isPreconnected_preimage_open_convex (isOpen_quadNegPlane ε) hconv hpos
  let f : quadNegLev ε → Space := fun p ↦
    Space.old ⟨chartBase p.val, chartBase_ne_basePt p.property.1.1.ne'⟩
  have hf_cont : Continuous f :=
    isOpenEmbedding_old.continuous.comp
      ((continuous_chartBase.comp continuous_subtypeVal).subtype_mk _)
  have hrange : range f = Space.old '' quadNeg ε := by
    ext w
    constructor
    · rintro ⟨p, rfl⟩
      exact ⟨⟨chartBase p.val, chartBase_ne_basePt p.property.1.1.ne'⟩,
        ⟨p.val, p.property, rfl⟩, rfl⟩
    · rintro ⟨z, ⟨p, hp, hpz⟩, rfl⟩
      refine ⟨⟨p, hp⟩, ?_⟩
      dsimp [f]
      congr 1
      exact Subtype.ext hpz
  rw [← hrange]
  let _ : PreconnectedSpace (quadNegLev ε) := Subtype.preconnectedSpace hlev
  exact isPreconnected_range hf_cont

private theorem posOrigin_mem_closure_quadPos {ε : ℝ} (hε : 0 < ε) :
    Space.posOrigin ∈ closure (Space.old '' quadPos ε) := by
  rw [mem_closure_iff]
  intro W hW hposW
  obtain ⟨δ, hδ, -, hQW⟩ := (isOpen_iff.mp hW).2.1 hposW
  obtain ⟨z, hz⟩ := quadPos_nonempty (lt_min hε hδ)
  exact ⟨Space.old z, hQW (quadPos_mono (min_le_right _ _) hz),
    ⟨z, quadPos_mono (min_le_left _ _) hz, rfl⟩⟩

private theorem negOrigin_mem_closure_quadNeg {ε : ℝ} (hε : 0 < ε) (hle : ε ≤ 1 / 2) :
    Space.negOrigin ∈ closure (Space.old '' quadNeg ε) := by
  rw [mem_closure_iff]
  intro W hW hnegW
  obtain ⟨δ, hδ, -, hQW⟩ := (isOpen_iff.mp hW).2.2 hnegW
  obtain ⟨z, hz⟩ := quadNeg_nonempty (lt_min hε hδ) ((min_le_left _ _).trans hle)
  exact ⟨Space.old z, hQW (quadNeg_mono (min_le_right _ _) hz),
    ⟨z, quadNeg_mono (min_le_left _ _) hz, rfl⟩⟩

/-- `Space` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space := by
  let _ : T2Space Space := t2Space
  let _ : LocallyConnectedSpace Punctured :=
    isOpen_compl_singleton.isOpenEmbedding_subtypeVal.locallyConnectedSpace
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  cases x with
  | old z =>
    have hO' : Space.old ⁻¹' O ∈ 𝓝 z := (hO.preimage isOpenEmbedding_old.continuous).mem_nhds hxO
    obtain ⟨V, ⟨hVo, hzV, hVc⟩, hVO⟩ :=
      (LocallyConnectedSpace.open_connected_basis z).mem_iff.mp hO'
    refine ⟨Space.old '' V, (isOpenEmbedding_old.isOpenMap _ hVo).mem_nhds ⟨z, hzV, rfl⟩,
      hVc.isPreconnected.image Space.old isOpenEmbedding_old.continuous.continuousOn, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hOU (hVO hw)
  | posOrigin =>
    let O' : Set Space := O \ {Space.negOrigin}
    have hO'o : IsOpen O' := hO.sdiff isClosed_singleton
    have hposO' : Space.posOrigin ∈ O' := ⟨hxO, by intro h; cases h⟩
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hO'o).2.1 hposO'
    let C : Set Space := connectedComponentIn O' Space.posOrigin
    have hQ_sub_C : quadPos ε ⊆ Space.old ⁻¹' C := by
      let T : Set Space := insert Space.posOrigin (Space.old '' quadPos ε)
      have hT_pre : IsPreconnected T :=
        isPreconnected_image_quadPos.subset_closure (subset_insert _ _)
          (insert_subset (posOrigin_mem_closure_quadPos hε) subset_closure)
      have hT_sub : T ⊆ O' := insert_subset hposO' (image_subset_iff.mpr hQ)
      have hTC : T ⊆ C := hT_pre.subset_connectedComponentIn (mem_insert _ _) hT_sub
      exact fun z hz ↦ hTC (mem_insert_of_mem _ ⟨z, hz, rfl⟩)
    have hC_open : IsOpen C := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · apply isOpen_iff_mem_nhds.mpr
        intro z hz
        have hzO' : Space.old z ∈ O' := connectedComponentIn_subset O' _ hz
        obtain ⟨V, ⟨hVo, hzV, hVc⟩, hVO'⟩ :=
          (LocallyConnectedSpace.open_connected_basis z).mem_iff.mp
            ((hO'o.preimage isOpenEmbedding_old.continuous).mem_nhds hzO')
        refine mem_of_superset (hVo.mem_nhds hzV) fun w hw ↦ ?_
        have himg_pre : IsPreconnected (Space.old '' V) :=
          hVc.isPreconnected.image Space.old isOpenEmbedding_old.continuous.continuousOn
        have hcomp_eq : connectedComponentIn O' (Space.old z) = C :=
          (connectedComponentIn_eq hz).symm
        rw [← hcomp_eq]
        exact himg_pre.subset_connectedComponentIn ⟨z, hzV, rfl⟩ (image_subset_iff.mpr hVO')
          ⟨w, hw, rfl⟩
      · intro _
        exact ⟨ε, hε, hle, hQ_sub_C⟩
      · intro hnegC
        exact ((connectedComponentIn_subset O' _ hnegC).2 rfl).elim
    exact ⟨C, hC_open.mem_nhds (mem_connectedComponentIn hposO'),
      isPreconnected_connectedComponentIn, (connectedComponentIn_subset O' _).trans
        (sdiff_subset.trans hOU)⟩
  | negOrigin =>
    let O' : Set Space := O \ {Space.posOrigin}
    have hO'o : IsOpen O' := hO.sdiff isClosed_singleton
    have hnegO' : Space.negOrigin ∈ O' := ⟨hxO, by intro h; cases h⟩
    obtain ⟨ε, hε, hle, hQ⟩ := (isOpen_iff.mp hO'o).2.2 hnegO'
    let C : Set Space := connectedComponentIn O' Space.negOrigin
    have hQ_sub_C : quadNeg ε ⊆ Space.old ⁻¹' C := by
      let T : Set Space := insert Space.negOrigin (Space.old '' quadNeg ε)
      have hT_pre : IsPreconnected T :=
        (isPreconnected_image_quadNeg hle).subset_closure (subset_insert _ _)
          (insert_subset (negOrigin_mem_closure_quadNeg hε hle) subset_closure)
      have hT_sub : T ⊆ O' := insert_subset hnegO' (image_subset_iff.mpr hQ)
      have hTC : T ⊆ C := hT_pre.subset_connectedComponentIn (mem_insert _ _) hT_sub
      exact fun z hz ↦ hTC (mem_insert_of_mem _ ⟨z, hz, rfl⟩)
    have hC_open : IsOpen C := by
      refine isOpen_iff.mpr ⟨?_, ?_, ?_⟩
      · apply isOpen_iff_mem_nhds.mpr
        intro z hz
        have hzO' : Space.old z ∈ O' := connectedComponentIn_subset O' _ hz
        obtain ⟨V, ⟨hVo, hzV, hVc⟩, hVO'⟩ :=
          (LocallyConnectedSpace.open_connected_basis z).mem_iff.mp
            ((hO'o.preimage isOpenEmbedding_old.continuous).mem_nhds hzO')
        refine mem_of_superset (hVo.mem_nhds hzV) fun w hw ↦ ?_
        have himg_pre : IsPreconnected (Space.old '' V) :=
          hVc.isPreconnected.image Space.old isOpenEmbedding_old.continuous.continuousOn
        have hcomp_eq : connectedComponentIn O' (Space.old z) = C :=
          (connectedComponentIn_eq hz).symm
        rw [← hcomp_eq]
        exact himg_pre.subset_connectedComponentIn ⟨z, hzV, rfl⟩ (image_subset_iff.mpr hVO')
          ⟨w, hw, rfl⟩
      · intro hposC
        exact ((connectedComponentIn_subset O' _ hposC).2 rfl).elim
      · intro _
        exact ⟨ε, hε, hle, hQ_sub_C⟩
    exact ⟨C, hC_open.mem_nhds (mem_connectedComponentIn hnegO'),
      isPreconnected_connectedComponentIn, (connectedComponentIn_subset O' _).trans
        (sdiff_subset.trans hOU)⟩

/-- Collapse the split origins `posOrigin` and `negOrigin` back to `⟨basePt⟩`. -/
def collapse : Space → HewittBernsteinTPD.Space
  | .old z => z.val
  | .posOrigin => ⟨basePt⟩
  | .negOrigin => ⟨basePt⟩

private theorem continuous_collapse : Continuous collapse := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr ⟨?_, ?_, ?_⟩
  · exact hU.preimage continuous_subtypeVal
  · intro hpos
    obtain ⟨ε, hε, hle, hQp, -⟩ := exists_quads_subset_of_open_nhds_basePt hU hpos
    exact ⟨ε, hε, hle, hQp⟩
  · intro hneg
    obtain ⟨ε, hε, hle, -, hQn⟩ := exists_quads_subset_of_open_nhds_basePt hU hneg
    exact ⟨ε, hε, hle, hQn⟩

/-- `Space` is totally path disconnected: `collapse` sends every path to a constant in the totally
path disconnected space `HewittBernsteinTPD.Space`, confining the path to a finite discrete
fibre. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  let _ : T2Space Space := t2Space
  let _ : TotallyPathDisconnectedSpace HewittBernsteinTPD.Space :=
    HewittBernsteinTPD.totallyPathDisconnectedSpace
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ⟩ := hxy
  have hcol (t : unitInterval) : collapse (γ t) = collapse x := by
    have hjoin : Joined (collapse x) (collapse (γ t)) := by
      refine ⟨{
        toFun := fun s ↦ collapse (γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
          (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩)
        continuous_toFun := continuous_collapse.comp (γ.continuous.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _))
        source' := by simp
        target' := by simp }⟩
    exact (TotallyPathDisconnectedSpace.eq_of_joined _ _ hjoin).symm
  cases x with
  | old zx =>
    have hy : collapse y = zx.val := by
      simpa [collapse] using hcol 1
    cases y with
    | old zy => exact congrArg Space.old (Subtype.ext hy.symm)
    | posOrigin => exact (zx.property hy.symm).elim
    | negOrigin => exact (zx.property hy.symm).elim
  | posOrigin =>
    have hmem (t : unitInterval) : γ t = Space.posOrigin ∨ γ t = Space.negOrigin := by
      have h := hcol t
      cases ht : γ t with
      | old z =>
        rw [ht] at h
        exact (z.property h).elim
      | posOrigin => exact Or.inl rfl
      | negOrigin => exact Or.inr rfl
    let S : Set unitInterval := {t | γ t = Space.posOrigin}
    have hcompl : Sᶜ = {t | γ t = Space.negOrigin} := by
      ext t
      constructor
      · intro h
        exact (hmem t).resolve_left h
      · intro h hpos
        have h1 : γ t = Space.posOrigin := hpos
        have h2 : γ t = Space.negOrigin := h
        exact Space.noConfusion (h1.symm.trans h2)
    have hclopen : IsClopen S :=
      ⟨isClosed_singleton.preimage γ.continuous, by
        rw [← isClosed_compl_iff, hcompl]
        exact isClosed_singleton.preimage γ.continuous⟩
    have huniv : S = univ := hclopen.eq_univ ⟨0, γ.source⟩
    have h1 : (1 : unitInterval) ∈ S := huniv ▸ mem_univ 1
    exact (γ.target.symm.trans h1).symm
  | negOrigin =>
    have hmem (t : unitInterval) : γ t = Space.posOrigin ∨ γ t = Space.negOrigin := by
      have h := hcol t
      cases ht : γ t with
      | old z =>
        rw [ht] at h
        exact (z.property h).elim
      | posOrigin => exact Or.inl rfl
      | negOrigin => exact Or.inr rfl
    let S : Set unitInterval := {t | γ t = Space.negOrigin}
    have hcompl : Sᶜ = {t | γ t = Space.posOrigin} := by
      ext t
      constructor
      · intro h
        exact (hmem t).resolve_right h
      · intro h hneg
        have h1 : γ t = Space.negOrigin := hneg
        have h2 : γ t = Space.posOrigin := h
        exact Space.noConfusion (h1.symm.trans h2)
    have hclopen : IsClopen S :=
      ⟨isClosed_singleton.preimage γ.continuous, by
        rw [← isClosed_compl_iff, hcompl]
        exact isClosed_singleton.preimage γ.continuous⟩
    have huniv : S = univ := hclopen.eq_univ ⟨0, γ.source⟩
    have h1 : (1 : unitInterval) ∈ S := huniv ▸ mem_univ 1
    exact (γ.target.symm.trans h1).symm

end TopologyByExample.SplitOriginHewittBernsteinTPD

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
section _Consolidated_002

/-!
# Four `T₁`, non-Hausdorff, non-locally-connected dispersion-free biconnected spaces

This file settles the four `T₁ ∧ ¬T₂ ∧ ¬LC` dispersion-free biconnected rows in the 28-property
study:

1. `MillerTwoLimit` (under CH): `T₁`, `¬T₂`, `¬LC`, `¬SC`, biconnected, dispersion-free, TPD,
   countably metacompact (`1100000000100000100100000001`).
2. `MillerNyikosTwoLimitBlowUp` (under diamond): `T₁`, `¬T₂`, `¬LC`, `¬SC`, biconnected,
   dispersion-free, TPD, not countably metacompact (`1100000000100000100100000000`).
3. `UltrafilterDoubledRationals` (in ZFC): `T₁`, `¬T₂`, `¬LC`, `SC`, biconnected,
   dispersion-free, TPD, countably metacompact (`1100000000100000101100000001`).
4. `UltrafilterDoubledRudinRationals` (in ZFC): `T₁`, `¬T₂`, `¬LC`, `SC`, biconnected,
   dispersion-free, TPD, not countably metacompact (`1100000000100000101100000000`).

For rows 3 and 4, we introduce the general functor `UltrafilterDoubleSpace U` in ZFC: given any
nonempty `T₁`, totally disconnected space `U` with no isolated points, we form
`ℕ ⊔ U ⊔ U` where `ℕ` is open with the free ultrafilter topology of `Filter.hyperfilter ℕ`, the
first copy `base '' univ` of `U` is open with the topology of `U`, and a basic open neighbourhood
of each duplicate point `dup u` combines a set in `hyperfilter ℕ` on `ℕ` with a deleted
neighbourhood `W \ {u}` in `base '' univ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.T1NonLocallyConnectedBiconnected

/-! ### Row 1: `MillerAttach hCH TwoLimitSequence` (under CH) -/

private theorem millerAttach_t1Space {hCH : continuum.{0} = aleph 1} {D : Type*}
    [TopologicalSpace D] [SeparableSpace D] [T1Space D] :
    T1Space (S2MillerRefinements.MillerAttach hCH D) := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  rw [S2MillerRefinements.MillerAttach.isOpen_iff]
  cases x with
  | old z =>
    refine ⟨?_, fun d _ ↦ ?_⟩
    · have heq : S2MillerRefinements.MillerAttach.old ⁻¹'
          ({S2MillerRefinements.MillerAttach.old z}ᶜ :
            Set (S2MillerRefinements.MillerAttach hCH D)) = {z}ᶜ := by
        ext w
        simp
      rw [heq]
      exact isClosed_singleton.isOpen_compl
    · let ε : ℝ := dist z.val (S2MillerRefinements.millerOffSeedPoint hCH)
      have hε : 0 < ε := dist_pos.mpr z.property
      refine ⟨Set.univ, ε, 1, isOpen_univ, trivial, hε, zero_lt_one, le_rfl, fun w hw ↦ ?_⟩
      cases w with
      | rem _ => simp
      | old v =>
        intro hvz
        have hveq : v = z := by cases hvz; rfl
        subst hveq
        have hlt : dist v.val (S2MillerRefinements.millerOffSeedPoint hCH) < ε :=
          Metric.mem_ball.mp hw.1
        exact lt_irrefl _ hlt
  | rem d₀ =>
    refine ⟨?_, fun d hd ↦ ?_⟩
    · have heq : S2MillerRefinements.MillerAttach.old ⁻¹'
          ({S2MillerRefinements.MillerAttach.rem d₀}ᶜ :
            Set (S2MillerRefinements.MillerAttach hCH D)) = Set.univ := by
        ext w
        simp
      rw [heq]
      exact isOpen_univ
    · have hne : d ≠ d₀ := fun h ↦ hd (congrArg S2MillerRefinements.MillerAttach.rem h)
      refine ⟨{d₀}ᶜ, 1, 1, isClosed_singleton.isOpen_compl, hne, zero_lt_one, zero_lt_one, le_rfl,
        fun w hw ↦ ?_⟩
      cases w with
      | old _ => simp
      | rem d' =>
        intro hEq
        have hd' : d' = d₀ := by cases hEq; rfl
        exact hw hd'

private theorem millerAttach_not_t2Space {hCH : continuum.{0} = aleph 1} {D : Type*}
    [TopologicalSpace D] [SeparableSpace D] (h : ¬T2Space D) :
    ¬T2Space (S2MillerRefinements.MillerAttach hCH D) := fun _ ↦
  h (S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
    (hCH := hCH) (D := D)).isEmbedding.t2Space

/-- Row 1 (`T₁ ∧ ¬T₂ ∧ ¬LC ∧ ¬SC ∧ CM` under CH): Miller attachment of `TwoLimitSequence`. -/
abbrev MillerTwoLimit (hCH : continuum.{0} = aleph 1) : Type :=
  S2MillerRefinements.MillerAttach hCH TwoLimitSequence

namespace MillerTwoLimit

/-- `MillerTwoLimit` is nonempty. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerTwoLimit hCH) :=
  inferInstance

/-- `MillerTwoLimit` is nontrivial. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerTwoLimit hCH) :=
  S2MillerRefinements.MillerAttach.nontrivial

/-- `MillerTwoLimit` is T₁. -/
theorem t1Space (hCH : continuum.{0} = aleph 1) : T1Space (MillerTwoLimit hCH) :=
  millerAttach_t1Space

/-- `MillerTwoLimit` is not Hausdorff. -/
theorem not_t2Space (hCH : continuum.{0} = aleph 1) : ¬T2Space (MillerTwoLimit hCH) :=
  millerAttach_not_t2Space TwoLimitSequence.not_t2Space

/-- `MillerTwoLimit` is biconnected. -/
theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerTwoLimit hCH) :=
  S2MillerRefinements.MillerAttach.biconnectedSpace

/-- `MillerTwoLimit` has no dispersion point. -/
theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerTwoLimit hCH) :=
  S2MillerRefinements.MillerAttach.not_hasDispersionPoint

/-- `MillerTwoLimit` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerTwoLimit hCH) :=
  S2MillerRefinements.MillerAttach.not_stronglyConnectedSpace

/-- `MillerTwoLimit` is countably metacompact. -/
theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerTwoLimit hCH) := by
  let _ : CountablyMetacompactSpace TwoLimitSequence :=
    S2MillerRefinements.countablyMetacompactSpace_of_countable_t1
  exact S2MillerRefinements.MillerAttach.countablyMetacompactSpace

end MillerTwoLimit

/-! ### Row 2: `MillerConeBlowUp` over `NyikosDowker.Space ⊕ TwoLimitSequence` (under diamond) -/

/-- Row 2 (`T₁ ∧ ¬T₂ ∧ ¬LC ∧ ¬SC ∧ ¬CM` under diamond): Miller cone blow-up over
`NyikosDowker.Space hdiam ⊕ TwoLimitSequence`. -/
abbrev MillerNyikosTwoLimitBlowUp (hdiam : OrdinalCombinatorics.Diamond) : Type :=
  MillerConeBlowUp hdiam.continuum_hypothesis (NyikosDowker.Space hdiam ⊕ TwoLimitSequence)

namespace MillerNyikosTwoLimitBlowUp

/-- `MillerNyikosTwoLimitBlowUp` is nonempty. -/
theorem nonempty (hdiam : OrdinalCombinatorics.Diamond) :
    Nonempty (MillerNyikosTwoLimitBlowUp hdiam) := inferInstance

/-- `MillerNyikosTwoLimitBlowUp` is nontrivial. -/
theorem nontrivial (hdiam : OrdinalCombinatorics.Diamond) :
    Nontrivial (MillerNyikosTwoLimitBlowUp hdiam) := inferInstance

/-- `MillerNyikosTwoLimitBlowUp` is T₁. -/
theorem t1Space (hdiam : OrdinalCombinatorics.Diamond) :
    T1Space (MillerNyikosTwoLimitBlowUp hdiam) := inferInstance

/-- `MillerNyikosTwoLimitBlowUp` is not Hausdorff. -/
theorem not_t2Space (hdiam : OrdinalCombinatorics.Diamond) :
    ¬T2Space (MillerNyikosTwoLimitBlowUp hdiam) := by
  intro _
  let _ : T2Space (NyikosDowker.Space hdiam ⊕ TwoLimitSequence) :=
    MillerConeBlowUp.isClosedEmbedding_fibre.isEmbedding.t2Space
  have hinr : IsClosedEmbedding
      (Sum.inr : TwoLimitSequence → NyikosDowker.Space hdiam ⊕ TwoLimitSequence) :=
    IsClosedEmbedding.inr
  exact TwoLimitSequence.not_t2Space hinr.isEmbedding.t2Space

/-- `MillerNyikosTwoLimitBlowUp` is biconnected. -/
theorem biconnectedSpace (hdiam : OrdinalCombinatorics.Diamond) :
    BiconnectedSpace (MillerNyikosTwoLimitBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ TwoLimitSequence) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace

/-- `MillerNyikosTwoLimitBlowUp` has no dispersion point. -/
theorem not_hasDispersionPoint (hdiam : OrdinalCombinatorics.Diamond) :
    ¬HasDispersionPoint (MillerNyikosTwoLimitBlowUp hdiam) :=
  MillerConeBlowUp.not_hasDispersionPoint

/-- `MillerNyikosTwoLimitBlowUp` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬StronglyConnectedSpace (MillerNyikosTwoLimitBlowUp hdiam) :=
  MillerConeBlowUp.not_stronglyConnectedSpace

/-- `MillerNyikosTwoLimitBlowUp` is not countably metacompact. -/
theorem not_countablyMetacompactSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬CountablyMetacompactSpace (MillerNyikosTwoLimitBlowUp hdiam) := by
  refine MillerConeBlowUp.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  have hc : IsClosedEmbedding
      (Sum.inl : NyikosDowker.Space hdiam → NyikosDowker.Space hdiam ⊕ TwoLimitSequence) :=
    IsClosedEmbedding.inl
  exact NyikosDowker.physical_not_countablyMetacompactSpace _ _ hc.countablyMetacompactSpace

end MillerNyikosTwoLimitBlowUp

/-! ### The `UltrafilterDoubleSpace` functor (ZFC) -/

/-- Given a space `U`, `UltrafilterDoubleSpace U` is the disjoint union of `ℕ` (carrying the free
ultrafilter topology of `Filter.hyperfilter ℕ`), a copy `base '' univ` of `U` (open with the
topology of `U`), and a duplicate copy `dup '' univ` of `U` whose neighbourhoods meet `ℕ` in
members of `hyperfilter ℕ` and contain deleted neighbourhoods in `base '' univ`. -/
inductive UltrafilterDoubleSpace (U : Type*) : Type _
  | nat (n : ℕ)
  | base (u : U)
  | dup (u : U)

namespace UltrafilterDoubleSpace

section Core

variable {U : Type*}

/-- `UltrafilterDoubleSpace U` is nonempty. -/
instance instNonempty : Nonempty (UltrafilterDoubleSpace U) := ⟨.nat 0⟩

/-- `UltrafilterDoubleSpace U` is nontrivial. -/
instance instNontrivial : Nontrivial (UltrafilterDoubleSpace U) :=
  ⟨⟨.nat 0, .nat 1, by simp⟩⟩

/-- `UltrafilterDoubleSpace U` is countable whenever `U` is countable. -/
instance instCountable [Countable U] : Countable (UltrafilterDoubleSpace U) := by
  let enc : UltrafilterDoubleSpace U → ℕ ⊕ (U ⊕ U)
    | .nat n => .inl n
    | .base u => .inr (.inl u)
    | .dup u => .inr (.inr u)
  have hinj : Function.Injective enc := by
    rintro (_ | _ | _) (_ | _ | _) h <;> simp_all [enc]
  exact hinj.countable

/-- Membership in `hyperfilter ℕ` excludes finite sets. -/
private theorem notMem_hyperfilter_of_finite {s : Set ℕ} (hs : s.Finite) :
    s ∉ (hyperfilter ℕ : Filter ℕ) := fun h ↦
  (hyperfilter ℕ).compl_notMem_iff.mpr h (hyperfilter_le_cofinite hs.compl_mem_cofinite)

variable [TopologicalSpace U]

/-- The topology on `UltrafilterDoubleSpace U`. -/
instance instTopologicalSpace : TopologicalSpace (UltrafilterDoubleSpace U) where
  IsOpen O :=
    ((nat ⁻¹' O) ∈ (hyperfilter ℕ : Filter ℕ) ∨ nat ⁻¹' O = ∅) ∧
    IsOpen (base ⁻¹' O) ∧
    ∀ u : U, dup u ∈ O →
      (nat ⁻¹' O) ∈ (hyperfilter ℕ : Filter ℕ) ∧
      ∃ W : Set U, IsOpen W ∧ u ∈ W ∧ W \ {u} ⊆ base ⁻¹' O
  isOpen_univ :=
    ⟨Or.inl univ_mem, isOpen_univ, fun u _ ↦
      ⟨univ_mem, Set.univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter O₁ O₂ h₁ h₂ := by
    refine ⟨?_, h₁.2.1.inter h₂.2.1, fun u ⟨hu₁, hu₂⟩ ↦ ?_⟩
    · rcases h₁.1 with h1 | h1 <;> rcases h₂.1 with h2 | h2
      · exact Or.inl (inter_mem h1 h2)
      · exact Or.inr (by rw [preimage_inter, h2, inter_empty])
      · exact Or.inr (by rw [preimage_inter, h1, empty_inter])
      · exact Or.inr (by rw [preimage_inter, h1, empty_inter])
    · obtain ⟨hf1, W₁, hW₁, huW₁, hsub₁⟩ := h₁.2.2 u hu₁
      obtain ⟨hf2, W₂, hW₂, huW₂, hsub₂⟩ := h₂.2.2 u hu₂
      refine ⟨inter_mem hf1 hf2, W₁ ∩ W₂, hW₁.inter hW₂, ⟨huW₁, huW₂⟩, fun v ⟨⟨hv1, hv2⟩, hvu⟩ ↦
        ⟨hsub₁ ⟨hv1, hvu⟩, hsub₂ ⟨hv2, hvu⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, fun u ⟨O, hOS, huO⟩ ↦ ?_⟩
    · by_cases hex : ∃ O ∈ S, nat ⁻¹' O ∈ (hyperfilter ℕ : Filter ℕ)
      · obtain ⟨O, hOS, hOf⟩ := hex
        exact Or.inl (mem_of_superset hOf (preimage_mono (subset_sUnion_of_mem hOS)))
      · push Not at hex
        refine Or.inr ?_
        ext n
        simp only [mem_preimage, mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro O hOS hn
        have hemp : nat ⁻¹' O = ∅ := (hS O hOS).1.resolve_left (hex O hOS)
        exact Set.eq_empty_iff_forall_notMem.mp hemp n hn
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun O hOS ↦ (hS O hOS).2.1
    · obtain ⟨hf, W, hWo, huW, hsub⟩ := (hS O hOS).2.2 u huO
      exact ⟨mem_of_superset hf (preimage_mono (subset_sUnion_of_mem hOS)),
        W, hWo, huW, hsub.trans (preimage_mono (subset_sUnion_of_mem hOS))⟩

/-- Characterisation of open sets in `UltrafilterDoubleSpace U`. -/
theorem isOpen_iff {O : Set (UltrafilterDoubleSpace U)} :
    IsOpen O ↔
      ((nat ⁻¹' O) ∈ (hyperfilter ℕ : Filter ℕ) ∨ nat ⁻¹' O = ∅) ∧
      IsOpen (base ⁻¹' O) ∧
      ∀ u : U, dup u ∈ O →
        (nat ⁻¹' O) ∈ (hyperfilter ℕ : Filter ℕ) ∧
        ∃ W : Set U, IsOpen W ∧ u ∈ W ∧ W \ {u} ⊆ base ⁻¹' O := Iff.rfl

/-- An open set meeting `range nat` has preimage in `hyperfilter ℕ`. -/
theorem nat_preimage_mem_of_isOpen {O : Set (UltrafilterDoubleSpace U)} (hO : IsOpen O)
    {n : ℕ} (hn : nat n ∈ O) : nat ⁻¹' O ∈ (hyperfilter ℕ : Filter ℕ) :=
  (isOpen_iff.mp hO).1.resolve_right (Set.Nonempty.ne_empty ⟨n, hn⟩)

/-- For any `S ∈ hyperfilter ℕ`, `nat '' S` is open in `UltrafilterDoubleSpace U`. -/
theorem isOpen_image_nat {S : Set ℕ} (hS : S ∈ (hyperfilter ℕ : Filter ℕ)) :
    IsOpen (nat '' S : Set (UltrafilterDoubleSpace U)) := by
  refine isOpen_iff.mpr ⟨Or.inl ?_, ?_, fun u ⟨n, _, hn⟩ ↦ by cases hn⟩
  · convert hS using 1
    ext n
    simp
  · have heq : base ⁻¹' (nat '' S : Set (UltrafilterDoubleSpace U)) = ∅ := by
      ext u
      simp
    rw [heq]
    exact isOpen_empty

/-- `range nat` is open in `UltrafilterDoubleSpace U`. -/
theorem isOpen_range_nat : IsOpen (range (nat : ℕ → UltrafilterDoubleSpace U)) := by
  simpa only [image_univ] using isOpen_image_nat (U := U) univ_mem

/-- `base : U → UltrafilterDoubleSpace U` is an open embedding. -/
theorem isOpenEmbedding_base : IsOpenEmbedding (base : U → UltrafilterDoubleSpace U) := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_def.mpr fun _ hO ↦ (isOpen_iff.mp hO).2.1
  · intro u₁ u₂ h; cases h; rfl
  · intro W hW
    refine isOpen_iff.mpr ⟨Or.inr (by ext n; simp), ?_, fun u ⟨v, _, hv⟩ ↦ by cases hv⟩
    convert hW using 1
    ext u
    simp

/-- `UltrafilterDoubleSpace U` is `T₁` whenever `U` is `T₁`. -/
theorem t1Space [T1Space U] : T1Space (UltrafilterDoubleSpace U) := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  rw [isOpen_iff]
  cases x with
  | nat n₀ =>
    have hmem : ({n₀}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (finite_singleton n₀).compl_mem_cofinite
    have hpre : nat ⁻¹' ({nat n₀}ᶜ : Set (UltrafilterDoubleSpace U)) = {n₀}ᶜ := by
      ext n; simp
    refine ⟨Or.inl (hpre ▸ hmem), ?_, fun u _ ↦ ⟨hpre ▸ hmem, Set.univ, isOpen_univ, trivial, ?_⟩⟩
    · have : base ⁻¹' ({nat n₀}ᶜ : Set (UltrafilterDoubleSpace U)) = Set.univ := by ext u; simp
      rw [this]; exact isOpen_univ
    · intro v _; simp
  | base u₀ =>
    have hpre : nat ⁻¹' ({base u₀}ᶜ : Set (UltrafilterDoubleSpace U)) = Set.univ := by
      ext n; simp
    have hb : base ⁻¹' ({base u₀}ᶜ : Set (UltrafilterDoubleSpace U)) = {u₀}ᶜ := by
      ext u; simp
    refine ⟨Or.inl (hpre ▸ univ_mem), hb ▸ isClosed_singleton.isOpen_compl, fun u _ ↦
      ⟨hpre ▸ univ_mem, ?_⟩⟩
    by_cases hu : u = u₀
    · subst hu
      refine ⟨Set.univ, isOpen_univ, trivial, fun v hv ↦ ?_⟩
      rw [hb]
      exact hv.2
    · refine ⟨{u₀}ᶜ, isClosed_singleton.isOpen_compl, hu, fun v hv ↦ ?_⟩
      rw [hb]
      exact hv.1
  | dup u₀ =>
    have hpre : nat ⁻¹' ({dup u₀}ᶜ : Set (UltrafilterDoubleSpace U)) = Set.univ := by
      ext n; simp
    refine ⟨Or.inl (hpre ▸ univ_mem), ?_, fun u _ ↦
      ⟨hpre ▸ univ_mem, Set.univ, isOpen_univ, trivial, fun v _ ↦ by simp⟩⟩
    have : base ⁻¹' ({dup u₀}ᶜ : Set (UltrafilterDoubleSpace U)) = Set.univ := by ext u; simp
    rw [this]; exact isOpen_univ

/-- `UltrafilterDoubleSpace U` is never Hausdorff. -/
theorem not_t2Space : ¬T2Space (UltrafilterDoubleSpace U) := by
  intro _
  obtain ⟨O₁, O₂, hO₁, hO₂, h0, h1, hdisj⟩ :=
    t2_separation (show (nat 0 : UltrafilterDoubleSpace U) ≠ nat 1 by simp)
  have hf1 := nat_preimage_mem_of_isOpen hO₁ h0
  have hf2 := nat_preimage_mem_of_isOpen hO₂ h1
  obtain ⟨m, hm1, hm2⟩ := (hyperfilter ℕ).nonempty_of_mem (inter_mem hf1 hf2)
  exact disjoint_left.mp hdisj hm1 hm2

/-- `UltrafilterDoubleSpace U` is strongly connected whenever `U` has no isolated points. -/
theorem stronglyConnectedSpace (hno : ∀ u : U, ¬IsOpen ({u} : Set U)) :
    StronglyConnectedSpace (UltrafilterDoubleSpace U) := by
  refine ⟨fun f x y ↦ ?_⟩
  have hconst : ∀ z : UltrafilterDoubleSpace U, f z = f (nat 0) := by
    have hnat : ∀ n : ℕ, f (nat n) = f (nat 0) := by
      intro n
      by_contra hne
      obtain ⟨I, J, hIo, hJo, hnI, h0J, hIJ⟩ := t2_separation hne
      have hf1 := nat_preimage_mem_of_isOpen (hIo.preimage f.continuous) hnI
      have hf2 := nat_preimage_mem_of_isOpen (hJo.preimage f.continuous) h0J
      obtain ⟨m, hm1, hm2⟩ := (hyperfilter ℕ).nonempty_of_mem (inter_mem hf1 hf2)
      exact disjoint_left.mp hIJ hm1 hm2
    have hdup : ∀ u : U, f (dup u) = f (nat 0) := by
      intro u
      by_contra hne
      obtain ⟨I, J, hIo, hJo, huI, h0J, hIJ⟩ := t2_separation hne
      have hf := ((isOpen_iff.mp (hIo.preimage f.continuous)).2.2 u huI).1
      obtain ⟨m, hm⟩ := (hyperfilter ℕ).nonempty_of_mem hf
      exact disjoint_left.mp hIJ hm (hnat m ▸ h0J)
    intro z
    cases z with
    | nat n => exact hnat n
    | dup u => exact hdup u
    | base u =>
      rw [← hdup u]
      by_contra hne
      obtain ⟨I, J, hIo, hJo, hbI, hdJ, hIJ⟩ := t2_separation hne
      have hO₁ : IsOpen (f ⁻¹' I) := hIo.preimage f.continuous
      have hO₂ : IsOpen (f ⁻¹' J) := hJo.preimage f.continuous
      have hV₁ : IsOpen (base ⁻¹' (f ⁻¹' I)) := (isOpen_iff.mp hO₁).2.1
      obtain ⟨-, W, hWo, huW, hWsub⟩ := (isOpen_iff.mp hO₂).2.2 u hdJ
      have hVW_open : IsOpen (base ⁻¹' (f ⁻¹' I) ∩ W) := hV₁.inter hWo
      have huVW : u ∈ base ⁻¹' (f ⁻¹' I) ∩ W := ⟨hbI, huW⟩
      have hne_sing : base ⁻¹' (f ⁻¹' I) ∩ W ≠ {u} := fun heq ↦ hno u (heq ▸ hVW_open)
      obtain ⟨v, hvVW, hvu⟩ : ∃ v ∈ base ⁻¹' (f ⁻¹' I) ∩ W, v ≠ u := by
        by_contra hall
        push Not at hall
        apply hne_sing
        ext w
        exact ⟨fun hw ↦ hall w hw, fun hw ↦ hw ▸ huVW⟩
      exact disjoint_left.mp hIJ hvVW.1 (hWsub ⟨hvVW.2, hvu⟩)
  exact (hconst x).trans (hconst y).symm

/-- `UltrafilterDoubleSpace U` is not locally connected whenever `U` is nonempty, totally
disconnected, and has no isolated points. -/
theorem not_locallyConnectedSpace [Nonempty U] [TotallyDisconnectedSpace U]
    (hno : ∀ u : U, ¬IsOpen ({u} : Set U)) :
    ¬LocallyConnectedSpace (UltrafilterDoubleSpace U) := by
  intro hlc
  obtain ⟨u₀⟩ := ‹Nonempty U›
  have hnb : range (base : U → UltrafilterDoubleSpace U) ∈ 𝓝 (base u₀) :=
    isOpenEmbedding_base.isOpen_range.mem_nhds ⟨u₀, rfl⟩
  obtain ⟨O, hOsub, hOo, hu₀O, hOconn⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hlc) (base u₀) _ hnb
  let W : Set U := base ⁻¹' O
  have hWo : IsOpen W := hOo.preimage isOpenEmbedding_base.continuous
  have hu₀W : u₀ ∈ W := hu₀O
  have himg : base '' W = O := image_preimage_eq_of_subset hOsub
  have hWpc : IsPreconnected W :=
    isOpenEmbedding_base.isInducing.isPreconnected_image.mp (himg.symm ▸ hOconn.isPreconnected)
  have hWsub : W.Subsingleton :=
    (isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set U)) W (subset_univ _) hWpc
  have hWeq : W = {u₀} := by
    ext v
    exact ⟨fun hv ↦ hWsub hv hu₀W, fun hv ↦ hv ▸ hu₀W⟩
  exact hno u₀ (hWeq ▸ hWo)

/-- The closed complement `(range nat)ᶜ` in `UltrafilterDoubleSpace U`. -/
abbrev ComplNat (U : Type*) : Type _ :=
  ↥((range (nat : ℕ → UltrafilterDoubleSpace U))ᶜ)

/-- Projection of the closed complement `(range nat)ᶜ` onto `U`. -/
def projCompl : ComplNat U → U
  | ⟨.nat n, h⟩ => (h ⟨n, rfl⟩).elim
  | ⟨.base u, _⟩ => u
  | ⟨.dup u, _⟩ => u

/-- `projCompl` is continuous. -/
theorem continuous_projCompl : Continuous (projCompl (U := U)) := by
  refine continuous_def.mpr fun A hA ↦ ?_
  let O : Set (UltrafilterDoubleSpace U) :=
    {x | match x with | .nat _ => True | .base u => u ∈ A | .dup u => u ∈ A}
  have hOo : IsOpen O := by
    refine isOpen_iff.mpr ⟨Or.inl univ_mem, hA, fun u hu ↦
      ⟨univ_mem, A, hA, hu, fun v hv ↦ hv.1⟩⟩
  have hpre : projCompl ⁻¹' A = Subtype.val ⁻¹' O := by
    ext ⟨x, hx⟩
    cases x with
    | nat n => exact (hx ⟨n, rfl⟩).elim
    | base u => rfl
    | dup u => rfl
  rw [hpre]
  exact hOo.preimage continuous_subtypeVal

/-- The closed complement `(range nat)ᶜ` is totally disconnected whenever `U` is `T₁` and totally
disconnected. -/
theorem isTotallyDisconnected_compl_range_nat [T1Space U] [TotallyDisconnectedSpace U] :
    IsTotallyDisconnected ((range (nat : ℕ → UltrafilterDoubleSpace U))ᶜ) := by
  let _ : T1Space (UltrafilterDoubleSpace U) := t1Space
  intro S hSsub hSpc x hx y hy
  let S' : Set (ComplNat U) := Subtype.val ⁻¹' S
  have hS'img : Subtype.val '' S' = S := by
    ext w
    simp only [S', mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
    exact ⟨fun ⟨_, hw⟩ ↦ hw, fun hw ↦ ⟨hSsub hw, hw⟩⟩
  have hS'pc : IsPreconnected S' :=
    IsInducing.subtypeVal.isPreconnected_image.mp (hS'img.symm ▸ hSpc)
  have hproj_pc : IsPreconnected (projCompl '' S') :=
    hS'pc.image projCompl continuous_projCompl.continuousOn
  have hproj_sub : (projCompl '' S').Subsingleton :=
    (isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set U)) _ (subset_univ _) hproj_pc
  let x' : ComplNat U := ⟨x, hSsub hx⟩
  let y' : ComplNat U := ⟨y, hSsub hy⟩
  have hu : projCompl x' = projCompl y' :=
    hproj_sub (mem_image_of_mem projCompl hx) (mem_image_of_mem projCompl hy)
  cases hx_case : x with
  | nat n => exact (hSsub hx ⟨n, hx_case.symm⟩).elim
  | base u =>
    cases hy_case : y with
    | nat n => exact (hSsub hy ⟨n, hy_case.symm⟩).elim
    | base v =>
      have huv : u = v := by simpa [x', y', hx_case, hy_case, projCompl] using hu
      rw [huv]
    | dup v =>
      have huv : u = v := by simpa [x', y', hx_case, hy_case, projCompl] using hu
      subst huv
      -- Separate `base u` and `dup u` inside `S` by `range base` and `{base u}ᶜ`.
      have hcov : S ⊆ range base ∪ ({base u}ᶜ : Set (UltrafilterDoubleSpace U)) := by
        intro z _
        by_cases hzu : z = base u
        · exact Or.inl ⟨u, hzu.symm⟩
        · exact Or.inr hzu
      obtain ⟨w, hwS, ⟨u', rfl⟩, hwu⟩ := hSpc (range base) ({base u}ᶜ)
        isOpenEmbedding_base.isOpen_range isClosed_singleton.isOpen_compl hcov
        ⟨base u, hx_case ▸ hx, ⟨u, rfl⟩⟩ ⟨dup u, hy_case ▸ hy, by simp⟩
      have hu' : projCompl (⟨base u', hSsub hwS⟩ : ComplNat U) = projCompl x' :=
        hproj_sub (mem_image_of_mem projCompl hwS) (mem_image_of_mem projCompl hx)
      have hu'eq : u' = u := by simpa [x', hx_case, projCompl] using hu'
      exact (hwu (congrArg base hu'eq)).elim
  | dup u =>
    cases hy_case : y with
    | nat n => exact (hSsub hy ⟨n, hy_case.symm⟩).elim
    | dup v =>
      have huv : u = v := by simpa [x', y', hx_case, hy_case, projCompl] using hu
      rw [huv]
    | base v =>
      have huv : u = v := by simpa [x', y', hx_case, hy_case, projCompl] using hu
      subst huv
      have hcov : S ⊆ range base ∪ ({base u}ᶜ : Set (UltrafilterDoubleSpace U)) := by
        intro z _
        by_cases hzu : z = base u
        · exact Or.inl ⟨u, hzu.symm⟩
        · exact Or.inr hzu
      obtain ⟨w, hwS, ⟨u', rfl⟩, hwu⟩ := hSpc (range base) ({base u}ᶜ)
        isOpenEmbedding_base.isOpen_range isClosed_singleton.isOpen_compl hcov
        ⟨base u, hy_case ▸ hy, ⟨u, rfl⟩⟩ ⟨dup u, hx_case ▸ hx, by simp⟩
      have hu' : projCompl (⟨base u', hSsub hwS⟩ : ComplNat U) = projCompl y' :=
        hproj_sub (mem_image_of_mem projCompl hwS) (mem_image_of_mem projCompl hy)
      have hu'eq : u' = u := by simpa [y', hy_case, projCompl] using hu'
      exact (hwu (congrArg base hu'eq)).elim

/-- `UltrafilterDoubleSpace U` is biconnected whenever `U` is `T₁`, totally disconnected, and has
no isolated points. -/
theorem biconnectedSpace [T1Space U] [TotallyDisconnectedSpace U]
    (hno : ∀ u : U, ¬IsOpen ({u} : Set U)) :
    BiconnectedSpace (UltrafilterDoubleSpace U) := by
  let _ : T1Space (UltrafilterDoubleSpace U) := t1Space
  let _ : StronglyConnectedSpace (UltrafilterDoubleSpace U) := stronglyConnectedSpace hno
  let _ : PreconnectedSpace (UltrafilterDoubleSpace U) := inferInstance
  have hmem_of_pc : ∀ {A : Set (UltrafilterDoubleSpace U)},
      IsPreconnected A → ¬A.Subsingleton → nat ⁻¹' A ∈ (hyperfilter ℕ : Filter ℕ) := by
    intro A hApc hAns
    have hmeet : (A ∩ range (nat : ℕ → UltrafilterDoubleSpace U)).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty] at hemp
      have hsub : A ⊆ (range (nat : ℕ → UltrafilterDoubleSpace U))ᶜ :=
        (Set.disjoint_iff_inter_eq_empty.mpr hemp).subset_compl_right
      exact hAns (isTotallyDisconnected_compl_range_nat A hsub hApc)
    obtain ⟨_, hAn, n, rfl⟩ := hmeet
    by_contra hnot
    have hcompl : (nat ⁻¹' A)ᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
      (hyperfilter ℕ).compl_mem_iff_notMem.mpr hnot
    let S : Set ℕ := insert n (nat ⁻¹' A)ᶜ
    have hSf : S ∈ (hyperfilter ℕ : Filter ℕ) := mem_of_superset hcompl (subset_insert _ _)
    have hOo : IsOpen (nat '' S : Set (UltrafilterDoubleSpace U)) := isOpen_image_nat hSf
    obtain ⟨a, haA, han⟩ : ∃ a ∈ A, a ≠ nat n := by
      by_contra hall
      push Not at hall
      exact hAns fun x hx y hy ↦ (hall x hx).trans (hall y hy).symm
    have hcov : A ⊆ (nat '' S : Set (UltrafilterDoubleSpace U)) ∪ {nat n}ᶜ := by
      intro z _
      by_cases hzn : z = nat n
      · exact Or.inl ⟨n, mem_insert _ _, hzn.symm⟩
      · exact Or.inr hzn
    obtain ⟨w, hwA, ⟨m, hmS, rfl⟩, hmn⟩ := hApc (nat '' S) ({nat n}ᶜ) hOo
      isClosed_singleton.isOpen_compl hcov
      ⟨nat n, hAn, ⟨n, mem_insert _ _, rfl⟩⟩ ⟨a, haA, han⟩
    rcases hmS with rfl | hmnot
    · exact hmn rfl
    · exact hmnot hwA
  exact
    { isPreconnected_univ := PreconnectedSpace.isPreconnected_univ
      partition_subsingleton := by
        intro A B hA hB hdisj _
        by_cases hAs : A.Subsingleton
        · exact Or.inl hAs
        by_cases hBs : B.Subsingleton
        · exact Or.inr hBs
        exfalso
        obtain ⟨m, hmA, hmB⟩ :=
          (hyperfilter ℕ).nonempty_of_mem (inter_mem (hmem_of_pc hA hAs) (hmem_of_pc hB hBs))
        exact disjoint_left.mp hdisj hmA hmB }

/-- `UltrafilterDoubleSpace U` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (UltrafilterDoubleSpace U) := by
  intro hdisp
  obtain ⟨p, hp⟩ := hdisp.exists_point
  let S : Set (UltrafilterDoubleSpace U) := range nat \ {p}
  have hSsub : S ⊆ {p}ᶜ := fun _ h ↦ h.2
  have hpre : nat ⁻¹' S ∈ (hyperfilter ℕ : Filter ℕ) := by
    cases p with
    | nat n₀ =>
      have heq : nat ⁻¹' S = {n₀}ᶜ := by ext n; simp [S]
      rw [heq]
      exact hyperfilter_le_cofinite (finite_singleton n₀).compl_mem_cofinite
    | base _ | dup _ =>
      have heq : nat ⁻¹' S = Set.univ := by ext n; simp [S]
      rw [heq]
      exact univ_mem
  have hSpc : IsPreconnected S := by
    intro O₁ O₂ hO₁ hO₂ _ ⟨_, ⟨⟨n₁, rfl⟩, _⟩, hn₁⟩ ⟨_, ⟨⟨n₂, rfl⟩, _⟩, hn₂⟩
    have hf1 := nat_preimage_mem_of_isOpen hO₁ hn₁
    have hf2 := nat_preimage_mem_of_isOpen hO₂ hn₂
    obtain ⟨m, hmS, hm1, hm2⟩ :=
      (hyperfilter ℕ).nonempty_of_mem (inter_mem hpre (inter_mem hf1 hf2))
    exact ⟨nat m, hmS, hm1, hm2⟩
  have hSsub_sing := hp S hSsub hSpc
  obtain ⟨m₁, hm₁⟩ := (hyperfilter ℕ).nonempty_of_mem hpre
  have hpre2 : (nat ⁻¹' S) ∩ {m₁}ᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
    inter_mem hpre (hyperfilter_le_cofinite (finite_singleton m₁).compl_mem_cofinite)
  obtain ⟨m₂, hm₂, hm2ne⟩ := (hyperfilter ℕ).nonempty_of_mem hpre2
  have heq : (nat m₂ : UltrafilterDoubleSpace U) = nat m₁ := hSsub_sing hm₂ hm₁
  exact hm2ne (by cases heq; rfl)

/-- Countable metacompactness passes to continuous retracts. -/
private theorem countablyMetacompactSpace_of_retract {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CountablyMetacompactSpace X]
    {r : X → Y} {i : Y → X} (hr : Continuous r) (hi : Continuous i) (hri : ∀ y, r (i y) = y) :
    CountablyMetacompactSpace Y := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let U' : Set (Set X) := (fun s ↦ r ⁻¹' s) '' U
  have hU'c : U'.Countable := hUc.image _
  have hU'o : ∀ t ∈ U', IsOpen t := by
    rintro _ ⟨s, hs, rfl⟩
    exact (hUo s hs).preimage hr
  have hU'cov : ⋃₀ U' = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp (hU ▸ mem_univ (r x))
    exact mem_sUnion.mpr ⟨r ⁻¹' s, mem_image_of_mem _ hs, hx⟩
  obtain ⟨V, hVo, hVcov, hVfin, hVref⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement U' hU'c hU'o hU'cov
  let W : Set (Set Y) := (fun v ↦ i ⁻¹' v) '' V
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage hi
  · apply eq_univ_of_forall
    intro y
    obtain ⟨v, hvV, hyv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (i y))
    exact mem_sUnion.mpr ⟨i ⁻¹' v, mem_image_of_mem _ hvV, hyv⟩
  · intro y
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    have hsub : Subtype.val '' {w : W | y ∈ (w : Set Y)} ⊆
        (fun v : V ↦ i ⁻¹' (v : Set X)) '' {v : V | i y ∈ (v : Set X)} := by
      rintro _ ⟨⟨w, ⟨v, hvV, rfl⟩⟩, hyw, rfl⟩
      exact ⟨⟨v, hvV⟩, hyw, rfl⟩
    exact ((hVfin (i y)).image _).subset hsub
  · rintro _ ⟨v, hvV, rfl⟩
    obtain ⟨_, ⟨u, huU, rfl⟩, hvu⟩ := hVref v hvV
    refine ⟨u, huU, fun y hy ↦ ?_⟩
    have := hvu hy
    rwa [mem_preimage, hri y] at this

/-- `UltrafilterDoubleSpace U` is not countably metacompact whenever `U` is not countably
metacompact (since `U` is a continuous retract of the closed subspace `(range nat)ᶜ`). -/
theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace U) :
    ¬CountablyMetacompactSpace (UltrafilterDoubleSpace U) := by
  intro _
  have hcl : IsClosed ((range (nat : ℕ → UltrafilterDoubleSpace U))ᶜ) :=
    isOpen_range_nat.isClosed_compl
  let _ : CountablyMetacompactSpace (ComplNat U) :=
    hcl.isClosedEmbedding_subtypeVal.countablyMetacompactSpace
  let sec : U → ComplNat U := fun u ↦ ⟨base u, by simp⟩
  have hsec : Continuous sec := isOpenEmbedding_base.continuous.subtype_mk _
  exact h (countablyMetacompactSpace_of_retract continuous_projCompl hsec (fun _ ↦ rfl))

end Core

end UltrafilterDoubleSpace

/-! ### Row 3: `UltrafilterDoubledRationals` (ZFC) -/

private theorem rat_not_isOpen_singleton (q : ℚ) : ¬IsOpen ({q} : Set ℚ) :=
  fun h ↦ Rationals.not_hasIsolatedPoint ⟨q, h⟩

/-- Row 3 (`T₁ ∧ ¬T₂ ∧ ¬LC ∧ SC ∧ BIC ∧ ¬DP ∧ TPD ∧ CM` in ZFC): ultrafilter-attached doubled
rationals. -/
abbrev UltrafilterDoubledRationals : Type := UltrafilterDoubleSpace ℚ

namespace UltrafilterDoubledRationals

/-- `UltrafilterDoubledRationals` is nonempty. -/
theorem nonempty : Nonempty UltrafilterDoubledRationals := inferInstance

/-- `UltrafilterDoubledRationals` is nontrivial. -/
theorem nontrivial : Nontrivial UltrafilterDoubledRationals := inferInstance

/-- `UltrafilterDoubledRationals` is T₁. -/
theorem t1Space : T1Space UltrafilterDoubledRationals :=
  UltrafilterDoubleSpace.t1Space

/-- `UltrafilterDoubledRationals` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space UltrafilterDoubledRationals :=
  UltrafilterDoubleSpace.not_t2Space

/-- `UltrafilterDoubledRationals` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UltrafilterDoubledRationals :=
  UltrafilterDoubleSpace.not_locallyConnectedSpace rat_not_isOpen_singleton

/-- `UltrafilterDoubledRationals` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace UltrafilterDoubledRationals :=
  UltrafilterDoubleSpace.biconnectedSpace rat_not_isOpen_singleton

/-- `UltrafilterDoubledRationals` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterDoubledRationals :=
  UltrafilterDoubleSpace.not_hasDispersionPoint

/-- `UltrafilterDoubledRationals` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace UltrafilterDoubledRationals :=
  UltrafilterDoubleSpace.stronglyConnectedSpace rat_not_isOpen_singleton

/-- `UltrafilterDoubledRationals` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace UltrafilterDoubledRationals := by
  let _ : T1Space UltrafilterDoubledRationals := t1Space
  exact S2MillerRefinements.countablyMetacompactSpace_of_countable_t1

end UltrafilterDoubledRationals

/-! ### Row 4: `UltrafilterDoubledRudinRationals` (ZFC) -/

private theorem rudin_prod_rat_not_isOpen_singleton (p : RudinDowker.Space × ℚ) :
    ¬IsOpen ({p} : Set (RudinDowker.Space × ℚ)) := by
  intro h
  have hq : IsOpen ({p.2} : Set ℚ) := by
    have heq : (fun q : ℚ ↦ (p.1, q)) ⁻¹' ({p} : Set (RudinDowker.Space × ℚ)) = {p.2} := by
      ext q
      simp [Prod.ext_iff]
    rw [← heq]
    exact h.preimage (continuous_const.prodMk continuous_id)
  exact rat_not_isOpen_singleton p.2 hq

/-- Row 4 (`T₁ ∧ ¬T₂ ∧ ¬LC ∧ SC ∧ BIC ∧ ¬DP ∧ TPD ∧ ¬CM` in ZFC): ultrafilter-attached doubled
product of Rudin's Dowker space and the rationals. -/
abbrev UltrafilterDoubledRudinRationals : Type :=
  UltrafilterDoubleSpace (RudinDowker.Space × ℚ)

namespace UltrafilterDoubledRudinRationals

/-- `UltrafilterDoubledRudinRationals` is nonempty. -/
theorem nonempty : Nonempty UltrafilterDoubledRudinRationals := inferInstance

/-- `UltrafilterDoubledRudinRationals` is nontrivial. -/
theorem nontrivial : Nontrivial UltrafilterDoubledRudinRationals := inferInstance

/-- `UltrafilterDoubledRudinRationals` is T₁. -/
theorem t1Space : T1Space UltrafilterDoubledRudinRationals :=
  UltrafilterDoubleSpace.t1Space

/-- `UltrafilterDoubledRudinRationals` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space UltrafilterDoubledRudinRationals :=
  UltrafilterDoubleSpace.not_t2Space

/-- `UltrafilterDoubledRudinRationals` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UltrafilterDoubledRudinRationals := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact UltrafilterDoubleSpace.not_locallyConnectedSpace rudin_prod_rat_not_isOpen_singleton

/-- `UltrafilterDoubledRudinRationals` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace UltrafilterDoubledRudinRationals := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact UltrafilterDoubleSpace.biconnectedSpace rudin_prod_rat_not_isOpen_singleton

/-- `UltrafilterDoubledRudinRationals` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterDoubledRudinRationals :=
  UltrafilterDoubleSpace.not_hasDispersionPoint

/-- `UltrafilterDoubledRudinRationals` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace UltrafilterDoubledRudinRationals :=
  UltrafilterDoubleSpace.stronglyConnectedSpace rudin_prod_rat_not_isOpen_singleton

/-- `UltrafilterDoubledRudinRationals` is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace UltrafilterDoubledRudinRationals := by
  refine UltrafilterDoubleSpace.not_countablyMetacompactSpace_of_not fun h ↦ ?_
  have hcl : IsClosedEmbedding (fun x : RudinDowker.Space ↦ (x, (0 : ℚ))) := by
    refine ⟨isEmbedding_prodMkLeft (0 : ℚ), ?_⟩
    have hrange : range (fun x : RudinDowker.Space ↦ (x, (0 : ℚ))) = Prod.snd ⁻¹' {(0 : ℚ)} := by
      ext ⟨x, q⟩
      simp [eq_comm]
    rw [hrange]
    exact isClosed_singleton.preimage continuous_snd
  let _ : CountablyMetacompactSpace RudinDowker.Space := hcl.countablyMetacompactSpace
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end UltrafilterDoubledRudinRationals

end TopologyByExample.T1NonLocallyConnectedBiconnected

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.TychonoffCorkscrewBernsteinSpace
section _Consolidated_003

/-!
# The complete Bernstein space over the Tychonoff corkscrew

Applying `CompleteBernsteinSpace` to `TychonoffCorkscrew.Space` yields a ZFC example of a
Hausdorff, regular, countably metacompact, connected, locally connected, totally path disconnected
space that is neither functionally Hausdorff nor completely regular.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The complete Bernstein space over the Tychonoff corkscrew. -/
abbrev TychonoffCorkscrewBernsteinSpace : Type :=
  CompleteBernsteinSpace TychonoffCorkscrew.Space

namespace TychonoffCorkscrewBernsteinSpace

/-- `TychonoffCorkscrewBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is Hausdorff. -/
theorem t2Space : T2Space TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is regular. -/
theorem regularSpace : RegularSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace :
    ¬FunctionallyHausdorffSpace TychonoffCorkscrewBernsteinSpace :=
  CompleteBernsteinSpace.not_functionallyHausdorffSpace_of_not
    TychonoffCorkscrew.not_functionallyHausdorffSpace

/-- `TychonoffCorkscrewBernsteinSpace` is countably metacompact. -/
theorem countablyMetacompactSpace :
    CountablyMetacompactSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : CountablyMetacompactSpace TychonoffCorkscrew.Space :=
    TychonoffCorkscrew.countablyMetacompactSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace TychonoffCorkscrewBernsteinSpace :=
  inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `TychonoffCorkscrewBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace TychonoffCorkscrewBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

end TychonoffCorkscrewBernsteinSpace

end TopologyByExample

end

end _Consolidated_003
