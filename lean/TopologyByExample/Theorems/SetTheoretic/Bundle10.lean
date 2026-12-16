/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle10
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle09

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle10`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.MillerConeBlowUpBlocks
section _Consolidated_001

/-!
# Separable totally disconnected building blocks for `MillerConeBlowUp`

This file constructs the separable, totally disconnected spaces used as fibres in
`MillerConeBlowUp` to realise all eight non-countably-metacompact rows in the
Hausdorff dispersion-free biconnected cluster:

* `TopologyByExample.CantorContinuumCube`: the Cantor cube `ℝ → Bool`, which is compact Hausdorff
  (hence normal), zero-dimensional (hence totally disconnected), separable, and not completely
  normal (embedding the Sorgenfrey plane).
* `TopologyByExample.RationalKSpace`: the rational `K`-topology (modifying neighbourhoods of `0`
  by deleting `{1 / (n + 1) | n : ℕ}`), which is countable (hence separable), totally disconnected,
  functionally Hausdorff, and not regular.
* `TopologyByExample.SorgenfreyCorkscrew hCH`: under CH, the double Jones corkscrew over the
  Sorgenfrey plane glued along a non-meagre-in-every-interval partition of the anti-diagonal; it is
  separable, regular, `T₁`, totally disconnected, and not functionally Hausdorff.
* `TopologyByExample.DeletedSorgenfreyCorkscrew hCH`: removing the lower ideal end `.neg` yields
  a separable, regular, functionally Hausdorff, totally disconnected space that is not completely
  regular.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-! ### 1. The Cantor cube `ℝ → Bool` -/

/-- The Cantor cube `ℝ → Bool`, equipped with the product topology. -/
abbrev CantorContinuumCube : Type := ℝ → Bool

namespace CantorContinuumCube

/-- Indicator function of a finite union of rational half-open intervals `[q.1, q.2)`. -/
def ratStep (s : Finset (ℚ × ℚ)) : CantorContinuumCube :=
  fun x ↦ decide (∃ q ∈ s, (q.1 : ℝ) ≤ x ∧ x < (q.2 : ℝ))

/-- The finite unions of rational half-open intervals form a dense family in `ℝ → Bool`. -/
theorem denseRange_ratStep : DenseRange ratStep := by
  rw [denseRange_iff_closure_range]
  ext f
  simp only [mem_univ, iff_true, mem_closure_iff]
  intro U hUo hfU
  obtain ⟨I, V, hprod, hsub⟩ := isOpen_pi_iff.mp hUo f hfU
  classical
  have hsep : ∀ a ∈ I, ∃ q : ℚ × ℚ, (q.1 : ℝ) ≤ a ∧ a < (q.2 : ℝ) ∧
      ∀ b ∈ I, (q.1 : ℝ) ≤ b ∧ b < (q.2 : ℝ) → b = a := by
    intro a haI
    let J := I.erase a
    have hex_lo : ∃ q₁ : ℚ, (q₁ : ℝ) < a ∧ ∀ b ∈ J, b < a → (b : ℝ) < (q₁ : ℝ) := by
      let below := J.filter (fun b ↦ b < a)
      by_cases hne : below.Nonempty
      · let m := below.max' hne
        have hma : m < a := (Finset.mem_filter.mp (Finset.max'_mem below hne)).2
        obtain ⟨q₁, hmq₁, hq₁a⟩ := exists_rat_btwn hma
        refine ⟨q₁, hq₁a, fun b hbJ hba ↦ ?_⟩
        have hbm : b ≤ m := Finset.le_max' below b (Finset.mem_filter.mpr ⟨hbJ, hba⟩)
        exact lt_of_le_of_lt hbm hmq₁
      · obtain ⟨q₁, hq₁a⟩ := exists_rat_lt a
        refine ⟨q₁, hq₁a, fun b hbJ hba ↦ ?_⟩
        exact False.elim (hne ⟨b, Finset.mem_filter.mpr ⟨hbJ, hba⟩⟩)
    have hex_hi : ∃ q₂ : ℚ, a < (q₂ : ℝ) ∧ ∀ b ∈ J, a < b → (q₂ : ℝ) < b := by
      let above := J.filter (fun b ↦ a < b)
      by_cases hne : above.Nonempty
      · let m := above.min' hne
        have ham : a < m := (Finset.mem_filter.mp (Finset.min'_mem above hne)).2
        obtain ⟨q₂, haq₂, hq₂m⟩ := exists_rat_btwn ham
        refine ⟨q₂, haq₂, fun b hbJ hab ↦ ?_⟩
        have hmb : m ≤ b := Finset.min'_le above b (Finset.mem_filter.mpr ⟨hbJ, hab⟩)
        exact lt_of_lt_of_le hq₂m hmb
      · obtain ⟨q₂, haq₂⟩ := exists_rat_gt a
        refine ⟨q₂, haq₂, fun b hbJ hab ↦ ?_⟩
        exact False.elim (hne ⟨b, Finset.mem_filter.mpr ⟨hbJ, hab⟩⟩)
    obtain ⟨q₁, hq₁a, hlo⟩ := hex_lo
    obtain ⟨q₂, haq₂, hhi⟩ := hex_hi
    refine ⟨(q₁, q₂), hq₁a.le, haq₂, fun b hbI ⟨hb1, hb2⟩ ↦ ?_⟩
    by_contra hba
    have hbJ : b ∈ J := Finset.mem_erase.mpr ⟨hba, hbI⟩
    rcases lt_or_gt_of_ne hba with hlt | hgt
    · exact not_lt_of_ge hb1 (hlo b hbJ hlt)
    · exact not_lt_of_ge hb2.le (hhi b hbJ hgt)
  choose q hq using fun (a : I) ↦ hsep a.val a.property
  let s : Finset (ℚ × ℚ) := (I.attach.filter (fun a ↦ f a.val = true)).image q
  refine ⟨ratStep s, hsub ?_, mem_range_self s⟩
  intro a haI
  have hagree : ratStep s a = f a := by
    cases hfa : f a
    · simp only [ratStep, decide_eq_false_iff_not, not_exists, not_and]
      intro r hr hr1 hr2
      obtain ⟨b, hb_filt, rfl⟩ := Finset.mem_image.mp hr
      have hb_true : f b.val = true := (Finset.mem_filter.mp hb_filt).2
      have hab : a = b.val := (hq b).2.2 a haI ⟨hr1, hr2⟩
      rw [hab, hb_true] at hfa
      exact Bool.noConfusion hfa
    · simp only [ratStep, decide_eq_true_eq]
      refine ⟨q ⟨a, haI⟩, ?_, (hq ⟨a, haI⟩).1, (hq ⟨a, haI⟩).2.1⟩
      exact Finset.mem_image.mpr ⟨⟨a, haI⟩,
        Finset.mem_filter.mpr ⟨Finset.mem_attach I ⟨a, haI⟩, hfa⟩, rfl⟩
  rw [hagree]
  exact (hprod a haI).2

/-- `CantorContinuumCube` is separable. -/
instance instSeparableSpace : SeparableSpace CantorContinuumCube :=
  ⟨⟨range ratStep, countable_range ratStep, denseRange_ratStep⟩⟩

/-- Half-line Boolean indicators embedding `SorgenfreyLine` into `SorgenfreyLine → Bool`. -/
def sorgenfreyBoolCoords (x : SorgenfreyLine) : SorgenfreyLine → Bool :=
  fun a ↦ decide (a ≤ x)

theorem continuous_sorgenfreyBoolCoords : Continuous sorgenfreyBoolCoords := by
  classical
  apply continuous_pi
  intro a
  rw [continuous_discrete_rng]
  intro b
  cases b
  · have hpre : (fun x : SorgenfreyLine ↦ sorgenfreyBoolCoords x a) ⁻¹' {false} = Iio a := by
      ext x; simp [sorgenfreyBoolCoords, not_le]
    rw [hpre]
    exact (SorgenfreyLine.isClopen_Iio a).isOpen
  · have hpre : (fun x : SorgenfreyLine ↦ sorgenfreyBoolCoords x a) ⁻¹' {true} = Ici a := by
      ext x; simp [sorgenfreyBoolCoords]
    rw [hpre]
    exact (SorgenfreyLine.isClopen_Ici a).isOpen

theorem isEmbedding_sorgenfreyBoolCoords : IsEmbedding sorgenfreyBoolCoords := by
  classical
  apply IsEmbedding.mk'
  · intro x y h
    have hx := congrFun h x
    have hy := congrFun h y
    simp only [sorgenfreyBoolCoords, le_refl, decide_true] at hx hy
    exact le_antisymm (of_decide_eq_true hx.symm) (of_decide_eq_true hy)
  · intro x
    apply le_antisymm
    · apply (SorgenfreyLine.nhds_basis_Ico x).ge_iff.2
      intro b hb
      let U : Set (SorgenfreyLine → Bool) :=
        ((fun g : SorgenfreyLine → Bool ↦ g x) ⁻¹' {true}) ∩
        ((fun g : SorgenfreyLine → Bool ↦ g b) ⁻¹' {false})
      have hU : IsOpen U :=
        ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply x)).inter
          ((isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply b))
      have hxU : sorgenfreyBoolCoords x ∈ U := by
        simp [U, sorgenfreyBoolCoords, not_le.mpr hb]
      refine Filter.mem_of_superset
        (preimage_mem_comap (m := sorgenfreyBoolCoords) (hU.mem_nhds hxU)) ?_
      intro y hy
      change decide (x ≤ y) = true ∧ decide (b ≤ y) = false at hy
      exact ⟨of_decide_eq_true hy.1, not_le.mp (of_decide_eq_false hy.2)⟩
    · exact map_le_iff_le_comap.mp continuous_sorgenfreyBoolCoords.continuousAt

/-- `SorgenfreyLine × SorgenfreyLine` embeds into `CantorContinuumCube`. -/
theorem exists_isEmbedding_sorgenfreyPlane :
    ∃ f : SorgenfreyLine × SorgenfreyLine → CantorContinuumCube, IsEmbedding f := by
  have hcard : #(SorgenfreyLine ⊕ SorgenfreyLine) = #ℝ := by
    change #(ℝ ⊕ ℝ) = #ℝ
    simp only [mk_sum, lift_uzero, mk_real, continuum_add_self]
  let e : (SorgenfreyLine ⊕ SorgenfreyLine) ≃ ℝ := Classical.choice (Cardinal.eq.mp hcard)
  let H : ((SorgenfreyLine → Bool) × (SorgenfreyLine → Bool)) ≃ₜ CantorContinuumCube :=
    Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
      (Homeomorph.piCongrLeft (Y := fun _ : ℝ ↦ Bool) e)
  exact ⟨H ∘ Prod.map sorgenfreyBoolCoords sorgenfreyBoolCoords,
    H.isEmbedding.comp
      (isEmbedding_sorgenfreyBoolCoords.prodMap isEmbedding_sorgenfreyBoolCoords)⟩

/-- `CantorContinuumCube` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace CantorContinuumCube := by
  intro h
  obtain ⟨f, hf⟩ := exists_isEmbedding_sorgenfreyPlane
  exact SorgenfreyLine.not_normalSpace_prod hf.isInducing.completelyNormalSpace.toNormalSpace

end CantorContinuumCube

/-! ### 2. The rational `K`-topology `RationalKSpace` -/

/-- The rational numbers equipped with the `K`-topology at `0` (deleting `{1 / (n + 1) | n : ℕ}`
from neighbourhoods of `0`). -/
@[ext] structure RationalKSpace : Type where
  /-- The underlying rational number. -/
  val : ℚ

namespace RationalKSpace

/-- The deleted sequence `{1 / (n + 1) | n : ℕ} ⊆ ℚ`. -/
def KSet : Set ℚ := range (fun n : ℕ ↦ (1 : ℚ) / ((n : ℚ) + 1))

theorem zero_notMem_KSet : (0 : ℚ) ∉ KSet := by
  rintro ⟨n, hn⟩
  have hpos : (0 : ℚ) < (1 : ℚ) / ((n : ℚ) + 1) := by positivity
  linarith

theorem val_injective : Function.Injective val := fun _ _ h ↦ RationalKSpace.ext h

instance : Countable RationalKSpace := val_injective.countable
instance : Nonempty RationalKSpace := ⟨⟨0⟩⟩
instance : Nontrivial RationalKSpace := ⟨⟨⟨0⟩, ⟨1⟩, fun h ↦ by cases h⟩⟩

instance instTopologicalSpace : TopologicalSpace RationalKSpace where
  IsOpen U :=
    (∀ x ∈ U, x.val ≠ 0 → ∃ ε : ℝ, 0 < ε ∧ ∀ y : ℚ, |(y : ℝ) - (x.val : ℝ)| < ε → ⟨y⟩ ∈ U) ∧
    (⟨0⟩ ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ y : ℚ, |(y : ℝ)| < ε → y ∉ KSet → ⟨y⟩ ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩,
    fun _ ↦ ⟨1, one_pos, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun x hx hx0 ↦ ?_, fun h0 ↦ ?_⟩
    · obtain ⟨ε₁, hε₁, h1⟩ := hU.1 x hx.1 hx0
      obtain ⟨ε₂, hε₂, h2⟩ := hV.1 x hx.2 hx0
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hy ↦
        ⟨h1 y (hy.trans_le (min_le_left _ _)), h2 y (hy.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨ε₁, hε₁, h1⟩ := hU.2 h0.1
      obtain ⟨ε₂, hε₂, h2⟩ := hV.2 h0.2
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hy hyK ↦
        ⟨h1 y (hy.trans_le (min_le_left _ _)) hyK, h2 y (hy.trans_le (min_le_right _ _)) hyK⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun x hx hx0 ↦ ?_, fun h0 ↦ ?_⟩
    · obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
      obtain ⟨ε, hε, hUε⟩ := (hS U hUS).1 x hxU hx0
      exact ⟨ε, hε, fun y hy ↦ mem_sUnion_of_mem (hUε y hy) hUS⟩
    · obtain ⟨U, hUS, h0U⟩ := mem_sUnion.mp h0
      obtain ⟨ε, hε, hUε⟩ := (hS U hUS).2 h0U
      exact ⟨ε, hε, fun y hy hyK ↦ mem_sUnion_of_mem (hUε y hy hyK) hUS⟩

theorem continuous_val : Continuous (val : RationalKSpace → ℚ) := by
  rw [continuous_def]
  intro U hUo
  refine ⟨fun x hx _ ↦ ?_, fun h0 ↦ ?_⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo x.val hx
    refine ⟨ε, hε, fun y hy ↦ hball ?_⟩
    change dist y x.val < ε
    rwa [Rat.dist_eq]
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo (0 : ℚ) h0
    refine ⟨ε, hε, fun y hy _ ↦ hball ?_⟩
    change dist y (0 : ℚ) < ε
    simpa only [Rat.dist_eq, Rat.cast_zero, sub_zero] using hy

instance instSeparableSpace : SeparableSpace RationalKSpace :=
  ⟨⟨univ, countable_univ, dense_univ⟩⟩

instance instFunctionallyHausdorffSpace : FunctionallyHausdorffSpace RationalKSpace :=
  FunctionallyHausdorffSpace.of_injective_continuous val_injective continuous_val

instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace RationalKSpace :=
  totallyDisconnectedSpace_of_injective continuous_val val_injective

/-- `val ⁻¹' KSet` is closed in `RationalKSpace`. -/
theorem isClosed_KSet : IsClosed (val ⁻¹' KSet) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun x hx hx0 ↦ ?_, fun _ ↦ ⟨1, one_pos, fun _ _ hyK ↦ hyK⟩⟩
  by_cases hxpos : (0 : ℚ) < x.val
  · obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show (0 : ℝ) < (x.val : ℝ) / 2 by positivity)
    let F : Finset ℕ := Finset.range (N + 1)
    have hne : ∀ n ∈ F, (x.val : ℝ) ≠ 1 / ((n : ℝ) + 1) := by
      intro n _ heq
      apply hx
      refine ⟨n, ?_⟩
      change (1 : ℚ) / ((n : ℚ) + 1) = x.val
      have hcast : (((1 : ℚ) / ((n : ℚ) + 1) : ℚ) : ℝ) = (x.val : ℝ) := by
        push_cast; exact heq.symm
      exact Rat.cast_injective hcast
    let dists : Finset ℝ := F.image (fun n : ℕ ↦ |(x.val : ℝ) - 1 / ((n : ℝ) + 1)|)
    let δ := min ((x.val : ℝ) / 2)
      (if hneF : dists.Nonempty then dists.min' hneF else 1)
    have hδ_pos : 0 < δ := by
      refine lt_min (by positivity) ?_
      split_ifs with hneF
      · obtain ⟨n, hnF, hmin⟩ := Finset.mem_image.mp (Finset.min'_mem dists hneF)
        rw [← hmin]
        exact abs_pos.mpr (sub_ne_zero.mpr (hne n hnF))
      · exact one_pos
    refine ⟨δ, hδ_pos, fun y hy ⟨n, hyn⟩ ↦ ?_⟩
    have hyr : (y : ℝ) = 1 / ((n : ℝ) + 1) := by
      have h1 : (1 : ℚ) / ((n : ℚ) + 1) = y := hyn
      rw [← h1]; push_cast; rfl
    by_cases hnN : n ≤ N
    · have hnF : n ∈ F := Finset.mem_range.mpr (Nat.lt_succ_of_le hnN)
      have hmem : |(x.val : ℝ) - 1 / ((n : ℝ) + 1)| ∈ dists :=
        Finset.mem_image.mpr ⟨n, hnF, rfl⟩
      have hneF : dists.Nonempty := ⟨_, hmem⟩
      have hle : δ ≤ |(x.val : ℝ) - 1 / ((n : ℝ) + 1)| := by
        calc δ ≤ if h : dists.Nonempty then dists.min' h else 1 := min_le_right _ _
          _ = dists.min' hneF := dite_eq_left hneF
          _ ≤ |(x.val : ℝ) - 1 / ((n : ℝ) + 1)| := Finset.min'_le dists _ hmem
      rw [hyr, abs_sub_comm] at hy
      linarith
    · push Not at hnN
      have hlt : 1 / ((n : ℝ) + 1) < (x.val : ℝ) / 2 := by
        have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hnN.le 1)
        exact hle.trans_lt hN
      have hδx : δ ≤ (x.val : ℝ) / 2 := min_le_left _ _
      rw [hyr, abs_lt] at hy
      linarith
  · have hxneg : (x.val : ℝ) < 0 := by
      have : x.val < 0 := lt_of_le_of_ne (le_of_not_gt hxpos) hx0
      exact_mod_cast this
    refine ⟨-(x.val : ℝ), by linarith, fun y hy ⟨n, hyn⟩ ↦ ?_⟩
    have hypos : (0 : ℝ) < (y : ℝ) := by
      have h1 : (1 : ℚ) / ((n : ℚ) + 1) = y := hyn
      rw [← h1]; positivity
    rw [abs_lt] at hy
    linarith

/-- `RationalKSpace` is not regular: `⟨0⟩` cannot be separated from the closed set `KSet`. -/
theorem not_regularSpace : ¬RegularSpace RationalKSpace := by
  intro _
  have hmem : (val ⁻¹' KSet)ᶜ ∈ 𝓝 (⟨0⟩ : RationalKSpace) :=
    isClosed_KSet.isOpen_compl.mem_nhds zero_notMem_KSet
  obtain ⟨F, hF_nhds, hFc, hFsub⟩ := exists_mem_nhds_isClosed_subset hmem
  obtain ⟨U, hUF, hUo, h0U⟩ := mem_nhds_iff.mp hF_nhds
  obtain ⟨ε, hε, hUε⟩ := hUo.2 h0U
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  let kn : RationalKSpace := ⟨(1 : ℚ) / ((n : ℚ) + 1)⟩
  have hkn_notF : kn ∈ Fᶜ := fun hF ↦ hFsub hF ⟨n, rfl⟩
  have hkn_ne0 : kn.val ≠ 0 := by dsimp [kn]; positivity
  obtain ⟨δ, hδ, hVδ⟩ := hFc.isOpen_compl.1 kn hkn_notF hkn_ne0
  let gap : ℝ := 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2)
  have hgap_pos : 0 < gap := by
    unfold gap
    have hlt : 1 / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) :=
      one_div_lt_one_div_of_lt (by positivity) (by linarith)
    linarith
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (lt_min hδ hgap_pos)
  let y : ℚ := (1 : ℚ) / ((n : ℚ) + 1) - (1 : ℚ) / ((m : ℚ) + 1)
  have hy_cast : (y : ℝ) = 1 / ((n : ℝ) + 1) - 1 / ((m : ℝ) + 1) := by
    dsimp [y]; push_cast; rfl
  have hy_lt : (y : ℝ) < 1 / ((n : ℝ) + 1) := by
    rw [hy_cast]
    have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
    linarith
  have hy_gt : 1 / ((n : ℝ) + 2) < (y : ℝ) := by
    rw [hy_cast]
    have hlt_gap : 1 / ((m : ℝ) + 1) < gap := lt_of_lt_of_le hm (min_le_right _ _)
    unfold gap at hlt_gap
    linarith
  have hy_notK : y ∉ KSet := by
    rintro ⟨j, hj⟩
    have hjr : (y : ℝ) = 1 / ((j : ℝ) + 1) := by rw [← hj]; push_cast; rfl
    rw [hjr] at hy_lt hy_gt
    have hj1 : (n : ℝ) + 1 < (j : ℝ) + 1 := by
      by_contra hle
      push Not at hle
      have : 1 / ((n : ℝ) + 1) ≤ 1 / ((j : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
    have hj2 : (j : ℝ) + 1 < (n : ℝ) + 2 := by
      by_contra hle
      push Not at hle
      have : 1 / ((j : ℝ) + 1) ≤ 1 / ((n : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
    have hjn1 : n < j := by exact_mod_cast (show (n : ℝ) < (j : ℝ) by linarith)
    have hjn2 : j < n + 1 := by
      exact_mod_cast (show (j : ℝ) < ((n + 1 : ℕ) : ℝ) by push_cast; linarith)
    omega
  have hy_abs : |(y : ℝ)| < ε := by
    have hypos : (0 : ℝ) < (y : ℝ) :=
      (show (0 : ℝ) < 1 / ((n : ℝ) + 2) by positivity).trans hy_gt
    rw [abs_of_pos hypos]
    linarith
  have hyU : (⟨y⟩ : RationalKSpace) ∈ U := hUε y hy_abs hy_notK
  have hy_dist : |(y : ℝ) - (kn.val : ℝ)| < δ := by
    have hkn_cast : (kn.val : ℝ) = 1 / ((n : ℝ) + 1) := by
      dsimp [kn]; push_cast; rfl
    have hsub : (y : ℝ) - (kn.val : ℝ) = -(1 / ((m : ℝ) + 1)) := by
      rw [hy_cast, hkn_cast]
      ring
    rw [hsub, abs_neg, abs_of_pos (by positivity)]
    exact lt_of_lt_of_le hm (min_le_left _ _)
  exact hVδ y hy_dist (hUF hyU)

end RationalKSpace

/-! ### 3. CH-Bernstein non-meagre partition of `ℝ` and Sorgenfrey corkscrews -/

namespace SorgenfreyCorkscrew

/-- Closed nowhere-dense subsets of `ℝ`. -/
abbrev ClosedNWD : Type := { F : Set ℝ // IsClosed F ∧ IsNowhereDense F }

/-- Pairs of a rational open interval and a countable sequence of closed nowhere-dense sets. -/
abbrev MeagreTarget : Type := BernsteinMeagreReservoir.IntervalIndex × (ℕ → ClosedNWD)

/-- The residual subset `Ioo q₁ q₂ \ ⋃ n, F n` associated to a target. -/
def targetSet (t : MeagreTarget) : Set ℝ :=
  Ioo (t.1.val.1 : ℝ) (t.1.val.2 : ℝ) \ ⋃ n, (t.2 n).val

/-- Every countable subset of `ℝ` is meagre. -/
private theorem isMeagre_of_countable_real {S : Set ℝ} (hS : S.Countable) : IsMeagre S := by
  have hsing : ∀ x : ℝ, IsNowhereDense ({x} : Set ℝ) := fun x ↦
    BernsteinMeagreReservoir.nowhereDense_of_closed_totallyDisconnected
      isClosed_singleton (fun _ hs _ _ ha _ hb ↦ (hs ha).trans (hs hb).symm)
  have heq : S = ⋃ x ∈ S, ({x} : Set ℝ) := by ext y; simp
  rw [heq]
  exact isMeagre_biUnion hS fun x _ ↦ (hsing x).isMeagre

/-- Under CH, every residual target set has cardinality continuum. -/
theorem cardinal_targetSet (hCH : continuum.{0} = aleph 1) (t : MeagreTarget) :
    #(targetSet t) = continuum := by
  apply le_antisymm
  · calc #(targetSet t) ≤ #ℝ := mk_subtype_le _
      _ = continuum := mk_real
  · by_contra hlt
    push Not at hlt
    have hlt1 : #(targetSet t) < aleph 1 := hCH ▸ hlt
    have hle0 : #(targetSet t) ≤ ℵ₀ := by
      rw [← Cardinal.succ_aleph0] at hlt1
      exact Order.le_of_lt_succ hlt1
    have hcnt : (targetSet t).Countable := Cardinal.mk_le_aleph0_iff.mp hle0
    have hM1 : IsMeagre (targetSet t) := isMeagre_of_countable_real hcnt
    have hM2 : IsMeagre (⋃ n, (t.2 n).val) :=
      isMeagre_iUnion fun n ↦ (t.2 n).property.2.isMeagre
    have hM : IsMeagre (targetSet t ∪ ⋃ n, (t.2 n).val) := hM1.union hM2
    have hdense : Dense (targetSet t ∪ ⋃ n, (t.2 n).val)ᶜ := dense_of_mem_residual hM
    have hne : (Ioo (t.1.val.1 : ℝ) (t.1.val.2 : ℝ)).Nonempty :=
      nonempty_Ioo.mpr (by exact_mod_cast t.1.property)
    obtain ⟨x, hxnot, hxI⟩ := hdense.exists_mem_open isOpen_Ioo hne
    by_cases hxU : x ∈ ⋃ n, (t.2 n).val
    · exact hxnot (Or.inr hxU)
    · exact hxnot (Or.inl ⟨hxI, hxU⟩)

/-- There are at most continuum many closed nowhere-dense subsets of `ℝ`. -/
private theorem cardinal_closedNWD_le : #ClosedNWD ≤ continuum := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis ℝ
  let _ : Countable B := hBc.to_subtype
  let code : ClosedNWD → Set B := fun F ↦ {b | (b : Set ℝ) ⊆ F.valᶜ}
  have hi : Function.Injective code := by
    intro F G he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff F.property.1.isOpen_compl G.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc #ClosedNWD ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = continuum := two_power_aleph0

/-- There are at most continuum many meagre targets. -/
theorem cardinal_meagreTarget_le : #MeagreTarget ≤ continuum := by
  have hI : #BernsteinMeagreReservoir.IntervalIndex ≤ ℵ₀ := mk_le_aleph0
  have hseq : #(ℕ → ClosedNWD) ≤ continuum := by
    calc #(ℕ → ClosedNWD) = (#ClosedNWD) ^ ℵ₀ := by
          simp only [mk_arrow, mk_nat, lift_uzero]
      _ ≤ continuum ^ ℵ₀ := power_le_power_right cardinal_closedNWD_le
      _ = continuum := continuum_power_aleph0
  calc #MeagreTarget = #BernsteinMeagreReservoir.IntervalIndex * #(ℕ → ClosedNWD) := by
        simp [MeagreTarget, mk_prod]
    _ ≤ ℵ₀ * continuum := mul_le_mul' hI hseq
    _ ≤ continuum * continuum := mul_le_mul' aleph0_lt_continuum.le le_rfl
    _ = continuum := mul_eq_self aleph0_lt_continuum.le

theorem nonempty_meagreTarget : Nonempty MeagreTarget :=
  ⟨⟨⟨(0, 1), by norm_num⟩, fun _ ↦ ⟨∅, isClosed_empty, isNowhereDense_empty⟩⟩⟩

/-- There exists a surjective enumeration of meagre targets along `BernsteinRecursion.Index`. -/
theorem exists_target_enumeration :
    ∃ f : BernsteinRecursion.Index → MeagreTarget, Function.Surjective f := by
  let _ := nonempty_meagreTarget
  have hc : #MeagreTarget ≤ #BernsteinRecursion.Index := by
    rw [BernsteinRecursion.cardinal_index]
    exact cardinal_meagreTarget_le
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Surjective enumeration of meagre targets along `BernsteinRecursion.Index`. -/
def enumTarget : BernsteinRecursion.Index → MeagreTarget :=
  exists_target_enumeration.choose

theorem surjective_enumTarget : Function.Surjective enumTarget :=
  exists_target_enumeration.choose_spec

/-- First half of the CH-Bernstein partition of `ℝ`. -/
def bernA (hCH : continuum.{0} = aleph 1) : Set ℝ :=
  range fun a ↦ (BernsteinRecursion.pairs (fun i ↦ targetSet (enumTarget i))
    (fun i ↦ cardinal_targetSet hCH (enumTarget i)) a).1

/-- Second half of the CH-Bernstein partition of `ℝ`. -/
def bernB (hCH : continuum.{0} = aleph 1) : Set ℝ :=
  range fun a ↦ (BernsteinRecursion.pairs (fun i ↦ targetSet (enumTarget i))
    (fun i ↦ cardinal_targetSet hCH (enumTarget i)) a).2

theorem disjoint_bernA_bernB (hCH : continuum.{0} = aleph 1) :
    Disjoint (bernA hCH) (bernB hCH) :=
  BernsteinRecursion.disjoint_ranges _ _

/-- Neither `bernA hCH ∩ Ioo a b` nor `bernB hCH ∩ Ioo a b` can be covered by countably many
closed nowhere-dense sets. -/
theorem exists_mem_bern_notMem_iUnion (hCH : continuum.{0} = aleph 1)
    {C : Set ℝ} (hC : C = bernA hCH ∨ C = bernB hCH)
    {a b : ℝ} (hab : a < b)
    (F : ℕ → Set ℝ) (hFc : ∀ n, IsClosed (F n)) (hFnwd : ∀ n, IsNowhereDense (F n)) :
    ∃ x ∈ C ∩ Ioo a b, x ∉ ⋃ n, F n := by
  obtain ⟨q₁, haq₁, hq₁b⟩ := exists_rat_btwn hab
  obtain ⟨q₂, hq₁q₂, hq₂b⟩ := exists_rat_btwn hq₁b
  let t : MeagreTarget :=
    (⟨(q₁, q₂), by exact_mod_cast hq₁q₂⟩, fun n ↦ ⟨F n, hFc n, hFnwd n⟩)
  obtain ⟨i, hi⟩ := surjective_enumTarget t
  have hspec := BernsteinRecursion.pairs_spec (fun j ↦ targetSet (enumTarget j))
    (fun j ↦ cardinal_targetSet hCH (enumTarget j)) i
  rcases hC with rfl | rfl
  · have hmem : (BernsteinRecursion.pairs _ _ i).1 ∈ targetSet t := hi ▸ hspec.1
    refine ⟨_, ⟨mem_range_self i, haq₁.trans hmem.1.1, hmem.1.2.trans hq₂b⟩, hmem.2⟩
  · have hmem : (BernsteinRecursion.pairs _ _ i).2 ∈ targetSet t := hi ▸ hspec.2.1
    refine ⟨_, ⟨mem_range_self i, haq₁.trans hmem.1.1, hmem.1.2.trans hq₂b⟩, hmem.2⟩

/-- Point on the anti-diagonal `(x, -x)` in the Sorgenfrey plane. -/
def antiPt (x : ℝ) : SorgenfreyLine × SorgenfreyLine :=
  (SorgenfreyLine.toReal.symm x, SorgenfreyLine.toReal.symm (-x))

/-- Every subset of the anti-diagonal in the Sorgenfrey plane is closed. -/
theorem isClosed_antidiag_subset (S : Set ℝ) :
    IsClosed ({ p : SorgenfreyLine × SorgenfreyLine |
      SorgenfreyLine.toReal p.1 + SorgenfreyLine.toReal p.2 = 0 ∧
      SorgenfreyLine.toReal p.1 ∈ S }) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ hxy
  by_cases hsum : SorgenfreyLine.toReal x + SorgenfreyLine.toReal y = 0
  · let bx : Set SorgenfreyLine :=
      Ico x (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal x + 1))
    let by_ : Set SorgenfreyLine :=
      Ico y (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y + 1))
    have hbx : bx ∈ 𝓝 x := (SorgenfreyLine.isOpen_Ico _ _).mem_nhds
      ⟨le_rfl, by rw [← SorgenfreyLine.toReal_lt_toReal]; simp⟩
    have hby : by_ ∈ 𝓝 y := (SorgenfreyLine.isOpen_Ico _ _).mem_nhds
      ⟨le_rfl, by rw [← SorgenfreyLine.toReal_lt_toReal]; simp⟩
    refine Filter.mem_of_superset (prod_mem_nhds hbx hby) fun ⟨u, v⟩ ⟨hu, hv⟩ ⟨huv, huS⟩ ↦ ?_
    have hux : SorgenfreyLine.toReal x ≤ SorgenfreyLine.toReal u :=
      SorgenfreyLine.toReal_le_toReal.mpr hu.1
    have hvy : SorgenfreyLine.toReal y ≤ SorgenfreyLine.toReal v :=
      SorgenfreyLine.toReal_le_toReal.mpr hv.1
    have hux_eq : SorgenfreyLine.toReal u = SorgenfreyLine.toReal x := by linarith
    exact hxy ⟨hsum, hux_eq ▸ huS⟩
  · have hopen : IsOpen { p : SorgenfreyLine × SorgenfreyLine |
        SorgenfreyLine.toReal p.1 + SorgenfreyLine.toReal p.2 ≠ 0 } :=
      isClosed_singleton.isOpen_compl.preimage
        ((SorgenfreyLine.continuous_toReal.comp continuous_fst).add
          (SorgenfreyLine.continuous_toReal.comp continuous_snd))
    exact Filter.mem_of_superset (hopen.mem_nhds hsum) fun p hp hmem ↦ hp hmem.1

/-- The `DoubleJones.Data` on the Sorgenfrey plane glued along `bernA hCH` and `bernB hCH`
on the anti-diagonal. -/
def gluing (hCH : continuum.{0} = aleph 1) :
    DoubleJones.Data (SorgenfreyLine × SorgenfreyLine) where
  H := { p | SorgenfreyLine.toReal p.1 + SorgenfreyLine.toReal p.2 = 0 ∧
             SorgenfreyLine.toReal p.1 ∈ bernA hCH }
  K := { p | SorgenfreyLine.toReal p.1 + SorgenfreyLine.toReal p.2 = 0 ∧
             SorgenfreyLine.toReal p.1 ∈ bernB hCH }
  closedH := isClosed_antidiag_subset (bernA hCH)
  closedK := isClosed_antidiag_subset (bernB hCH)
  disjoint := by
    rw [disjoint_left]
    intro p hpH hpK
    exact disjoint_left.mp (disjoint_bernA_bernB hCH) hpH.2 hpK.2

end SorgenfreyCorkscrew

/-- The separable Bernstein-Sorgenfrey corkscrew under CH. -/
abbrev SorgenfreyCorkscrew (hCH : continuum.{0} = aleph 1) : Type :=
  DoubleJones.Space (SorgenfreyCorkscrew.gluing hCH)

namespace SorgenfreyCorkscrew

variable {hCH : continuum.{0} = aleph 1}

instance instNonempty : Nonempty (SorgenfreyCorkscrew hCH) := ⟨.pos⟩

instance instNontrivial : Nontrivial (SorgenfreyCorkscrew hCH) :=
  ⟨⟨.neg, .pos, by intro h; cases h⟩⟩

instance instT1Space : T1Space (SorgenfreyCorkscrew hCH) := inferInstance
instance instRegularSpace : RegularSpace (SorgenfreyCorkscrew hCH) := inferInstance

/-- `SorgenfreyCorkscrew hCH` is separable: the rational grid across all integer layers is
countable and dense. -/
instance instSeparableSpace : SeparableSpace (SorgenfreyCorkscrew hCH) := by
  let S : Set (SorgenfreyCorkscrew hCH) :=
    ⋃ (n : ℤ), (gluing hCH).chart n ''
      range (fun q : ℚ × ℚ ↦ ((q.1 : SorgenfreyLine), (q.2 : SorgenfreyLine)))
  refine ⟨⟨S, countable_iUnion fun n ↦ (countable_range _).image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hdense_plane : Dense (range (fun q : ℚ × ℚ ↦
      ((q.1 : SorgenfreyLine), (q.2 : SorgenfreyLine)))) := by
    have heq : range (fun q : ℚ × ℚ ↦ ((q.1 : SorgenfreyLine), (q.2 : SorgenfreyLine))) =
        range ((↑) : ℚ → SorgenfreyLine) ×ˢ range ((↑) : ℚ → SorgenfreyLine) := by
      ext ⟨a, b⟩
      simp [Prod.ext_iff]
    rw [heq]
    exact SorgenfreyLine.denseRange_ratCast.prod SorgenfreyLine.denseRange_ratCast
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨z, rfl⟩ := (gluing hCH).surjective_quotient x
  have hopen := (gluing hCH).isOpen_iff.mp hUo
  cases z with
  | neg =>
    obtain ⟨N, hN⟩ := hopen.2.1 hxU
    exact ⟨(gluing hCH).chart N ((0 : ℚ), (0 : ℚ)), hN N le_rfl _,
      mem_iUnion.mpr ⟨N, _, ⟨(0, 0), rfl⟩, rfl⟩⟩
  | pos =>
    obtain ⟨N, hN⟩ := hopen.2.2 hxU
    exact ⟨(gluing hCH).chart N ((0 : ℚ), (0 : ℚ)), hN N le_rfl _,
      mem_iUnion.mpr ⟨N, _, ⟨(0, 0), rfl⟩, rfl⟩⟩
  | layer n y =>
    obtain ⟨p, hpQ, hpU⟩ := hdense_plane.exists_mem_open (hopen.1 n) ⟨y, hxU⟩
    exact ⟨(gluing hCH).chart n p, hpU, mem_iUnion.mpr ⟨n, p, hpQ, rfl⟩⟩

/-- Helper: shrinking an open neighbourhood of `y` in `ℝₗ × ℝₗ` to a square Sorgenfrey box. -/
private theorem exists_sqBox_subset {y : SorgenfreyLine × SorgenfreyLine}
    {O : Set (SorgenfreyLine × SorgenfreyLine)} (hOo : IsOpen O) (hyO : y ∈ O) :
    ∃ ε : ℝ, 0 < ε ∧
      Ico y.1 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.1 + ε)) ×ˢ
      Ico y.2 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.2 + ε)) ⊆ O := by
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hy₁, hy₂, hprod⟩ := isOpen_prod_iff.mp hOo y.1 y.2 hyO
  obtain ⟨b₁, hb₁, hI₁⟩ := (SorgenfreyLine.nhds_basis_Ico y.1).mem_iff.mp (hU₁o.mem_nhds hy₁)
  obtain ⟨b₂, hb₂, hI₂⟩ := (SorgenfreyLine.nhds_basis_Ico y.2).mem_iff.mp (hU₂o.mem_nhds hy₂)
  let ε := min (SorgenfreyLine.toReal b₁ - SorgenfreyLine.toReal y.1)
               (SorgenfreyLine.toReal b₂ - SorgenfreyLine.toReal y.2)
  have hε : 0 < ε := lt_min
    (sub_pos.mpr (SorgenfreyLine.toReal_lt_toReal.mpr hb₁))
    (sub_pos.mpr (SorgenfreyLine.toReal_lt_toReal.mpr hb₂))
  refine ⟨ε, hε, fun p hp ↦ hprod ⟨hI₁ ⟨hp.1.1, ?_⟩, hI₂ ⟨hp.2.1, ?_⟩⟩⟩
  · rw [← SorgenfreyLine.toReal_lt_toReal]
    have hlt := SorgenfreyLine.toReal_lt_toReal.mpr hp.1.2
    rw [RingEquiv.apply_symm_apply] at hlt
    linarith [min_le_left (SorgenfreyLine.toReal b₁ - SorgenfreyLine.toReal y.1)
      (SorgenfreyLine.toReal b₂ - SorgenfreyLine.toReal y.2)]
  · rw [← SorgenfreyLine.toReal_lt_toReal]
    have hlt := SorgenfreyLine.toReal_lt_toReal.mpr hp.2.2
    rw [RingEquiv.apply_symm_apply] at hlt
    linarith [min_le_right (SorgenfreyLine.toReal b₁ - SorgenfreyLine.toReal y.1)
      (SorgenfreyLine.toReal b₂ - SorgenfreyLine.toReal y.2)]

/-- Every ordinary point `chart n y` has a clopen neighbourhood inside `SorgenfreyCorkscrew hCH`
avoiding both ideal ends and any other specified point `w`. -/
theorem exists_clopen_avoiding (n : ℤ) (y : SorgenfreyLine × SorgenfreyLine)
    (w : SorgenfreyCorkscrew hCH) (hw : w ≠ (gluing hCH).chart n y) :
    ∃ U : Set (SorgenfreyCorkscrew hCH), IsClopen U ∧ (gluing hCH).chart n y ∈ U ∧
      w ∉ U ∧ DoubleJones.Space.neg ∉ U ∧ DoubleJones.Space.pos ∉ U := by
  have hex1 : ∃ ε₁ : ℝ, 0 < ε₁ ∧
      ∀ p ∈ Ico y.1 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.1 + ε₁)) ×ˢ
            Ico y.2 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.2 + ε₁)),
        p ≠ y → p ∉ (gluing hCH).H ∧ p ∉ (gluing hCH).K := by
    by_cases hsum : SorgenfreyLine.toReal y.1 + SorgenfreyLine.toReal y.2 = 0
    · refine ⟨1, one_pos, fun ⟨u, v⟩ ⟨hu, hv⟩ hne ↦ ?_⟩
      have hux := SorgenfreyLine.toReal_le_toReal.mpr hu.1
      have hvy := SorgenfreyLine.toReal_le_toReal.mpr hv.1
      have hsum_ne : SorgenfreyLine.toReal u + SorgenfreyLine.toReal v ≠ 0 := by
        intro h0
        apply hne
        ext
        · exact SorgenfreyLine.toReal.injective (by linarith)
        · exact SorgenfreyLine.toReal.injective (by linarith)
      exact ⟨fun hH ↦ hsum_ne hH.1, fun hK ↦ hsum_ne hK.1⟩
    · have hopen : IsOpen { p : SorgenfreyLine × SorgenfreyLine |
          SorgenfreyLine.toReal p.1 + SorgenfreyLine.toReal p.2 ≠ 0 } :=
        isClosed_singleton.isOpen_compl.preimage
          ((SorgenfreyLine.continuous_toReal.comp continuous_fst).add
            (SorgenfreyLine.continuous_toReal.comp continuous_snd))
      obtain ⟨ε₁, hε₁, hsub⟩ := exists_sqBox_subset hopen hsum
      exact ⟨ε₁, hε₁, fun p hp _ ↦ ⟨fun hH ↦ hsub hp hH.1, fun hK ↦ hsub hp hK.1⟩⟩
  have hex_m : ∀ m : ℤ, ∃ εm : ℝ, 0 < εm ∧
      ((gluing hCH).chart m y = (gluing hCH).chart n y →
        ∀ p ∈ Ico y.1 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.1 + εm)) ×ˢ
              Ico y.2 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.2 + εm)),
          (gluing hCH).chart m p ≠ w) := by
    intro m
    by_cases hm : (gluing hCH).chart m y = (gluing hCH).chart n y
    · have hopen : IsOpen ((gluing hCH).chart m ⁻¹' {w}ᶜ) :=
        isClosed_singleton.isOpen_compl.preimage ((gluing hCH).continuous_chart m)
      have hy_mem : y ∈ (gluing hCH).chart m ⁻¹' {w}ᶜ := by
        change (gluing hCH).chart m y ≠ w
        rw [hm]
        exact hw.symm
      obtain ⟨εm, hεm, hsub⟩ := exists_sqBox_subset hopen hy_mem
      exact ⟨εm, hεm, fun _ p hp ↦ hsub hp⟩
    · exact ⟨1, one_pos, fun h ↦ (hm h).elim⟩
  obtain ⟨ε₁, hε₁, h1⟩ := hex1
  obtain ⟨εL, hεL, hL⟩ := hex_m (n - 1)
  obtain ⟨εC, hεC, hC⟩ := hex_m n
  obtain ⟨εR, hεR, hR⟩ := hex_m (n + 1)
  let ε := min (min ε₁ εL) (min εC εR)
  have hε : 0 < ε := lt_min (lt_min hε₁ hεL) (lt_min hεC hεR)
  let B : Set (SorgenfreyLine × SorgenfreyLine) :=
    Ico y.1 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.1 + ε)) ×ˢ
    Ico y.2 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.2 + ε))
  have hB_clop : IsClopen B :=
    (SorgenfreyLine.isClopen_Ico _ _).prod (SorgenfreyLine.isClopen_Ico _ _)
  have hyB : y ∈ B :=
    ⟨⟨le_rfl, by rw [← SorgenfreyLine.toReal_lt_toReal, RingEquiv.apply_symm_apply]; linarith⟩,
     ⟨le_rfl, by rw [← SorgenfreyLine.toReal_lt_toReal, RingEquiv.apply_symm_apply]; linarith⟩⟩
  have hsub_box : ∀ r : ℝ, ε ≤ r →
      B ⊆ Ico y.1 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.1 + r)) ×ˢ
          Ico y.2 (SorgenfreyLine.toReal.symm (SorgenfreyLine.toReal y.2 + r)) := by
    intro r hr p ⟨hp1, hp2⟩
    refine ⟨⟨hp1.1, ?_⟩, ⟨hp2.1, ?_⟩⟩
    · rw [← SorgenfreyLine.toReal_lt_toReal, RingEquiv.apply_symm_apply]
      have hlt := SorgenfreyLine.toReal_lt_toReal.mpr hp1.2
      rw [RingEquiv.apply_symm_apply] at hlt
      linarith
    · rw [← SorgenfreyLine.toReal_lt_toReal, RingEquiv.apply_symm_apply]
      have hlt := SorgenfreyLine.toReal_lt_toReal.mpr hp2.2
      rw [RingEquiv.apply_symm_apply] at hlt
      linarith
  have hB_avoid_HK : ∀ p ∈ B, p ≠ y → p ∉ (gluing hCH).H ∧ p ∉ (gluing hCH).K :=
    fun p hp hne ↦ h1 p (hsub_box ε₁ ((min_le_left _ _).trans (min_le_left _ _)) hp) hne
  classical
  let M : Finset ℤ := (Finset.Icc (n - 1) (n + 1)).filter
    (fun m ↦ (gluing hCH).chart m y = (gluing hCH).chart n y)
  have hM_iff : ∀ m : ℤ, m ∈ M ↔ (gluing hCH).chart m y = (gluing hCH).chart n y := by
    intro m
    simp only [M, Finset.mem_filter, Finset.mem_Icc, and_iff_right_iff_imp]
    intro hm
    exact (gluing hCH).nearby (DoubleJones.Space.point.inj hm).1.symm
  let U : Set (SorgenfreyCorkscrew hCH) := ⋃ m ∈ M, (gluing hCH).chart m '' B
  refine ⟨U, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · exact isClosed_biUnion_finset fun m _ ↦
      ((gluing hCH).closedEmbedding_chart m).isClosedMap B hB_clop.isClosed
  · rw [(gluing hCH).isOpen_iff]
    refine ⟨fun k ↦ ?_, ?_, ?_⟩
    · by_cases hk : k ∈ M
      · have hpre : (gluing hCH).chart k ⁻¹' U = B := by
          ext p
          constructor
          · intro hp
            obtain ⟨m, _, q, hqB, heq⟩ := mem_iUnion₂.mp hp
            have hpq : q = p := (DoubleJones.Space.point.inj heq).2
            exact hpq ▸ hqB
          · intro hpB
            exact mem_iUnion₂.mpr ⟨k, hk, p, hpB, rfl⟩
        rw [hpre]
        exact hB_clop.isOpen
      · have hpre : (gluing hCH).chart k ⁻¹' U = ∅ := by
          ext p
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          intro hp
          obtain ⟨m, hm, q, hqB, heq⟩ := mem_iUnion₂.mp hp
          obtain ⟨hslot, rfl⟩ := DoubleJones.Space.point.inj heq
          by_cases hqy : q = y
          · subst hqy
            apply hk
            rw [hM_iff]
            exact heq.symm.trans ((hM_iff m).mp hm)
          · have hnot := hB_avoid_HK q hqB hqy
            simp only [DoubleJones.Data.slot, hnot.1, hnot.2, ↓reduceIte] at hslot
            subst hslot
            exact hk hm
        rw [hpre]
        exact isOpen_empty
    · intro hneg
      obtain ⟨_, _, _, _, h⟩ := mem_iUnion₂.mp hneg
      cases h
    · intro hpos
      obtain ⟨_, _, _, _, h⟩ := mem_iUnion₂.mp hpos
      cases h
  · exact mem_iUnion₂.mpr ⟨n, (hM_iff n).mpr rfl, y, hyB, rfl⟩
  · intro hwU
    obtain ⟨m, hm, p, hpB, hpw⟩ := mem_iUnion₂.mp hwU
    have hm_eq := (hM_iff m).mp hm
    have hm_Icc : n - 1 ≤ m ∧ m ≤ n + 1 :=
      (gluing hCH).nearby (DoubleJones.Space.point.inj hm_eq).1.symm
    have hcases : m = n - 1 ∨ m = n ∨ m = n + 1 := by omega
    rcases hcases with rfl | rfl | rfl
    · exact hL hm_eq p (hsub_box εL ((min_le_left _ _).trans (min_le_right _ _)) hpB) hpw
    · exact hC hm_eq p (hsub_box εC ((min_le_right _ _).trans (min_le_left _ _)) hpB) hpw
    · exact hR hm_eq p (hsub_box εR ((min_le_right _ _).trans (min_le_right _ _)) hpB) hpw
  · intro hneg
    obtain ⟨_, _, _, _, h⟩ := mem_iUnion₂.mp hneg
    cases h
  · intro hpos
    obtain ⟨_, _, _, _, h⟩ := mem_iUnion₂.mp hpos
    cases h

/-- `SorgenfreyCorkscrew hCH` is totally disconnected. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace (SorgenfreyCorkscrew hCH) := by
  refine ⟨fun S _ hSc x hx y hy ↦ ?_⟩
  by_contra hxy
  have hnot_ordinary : ∀ (n : ℤ) (p : SorgenfreyLine × SorgenfreyLine),
      (gluing hCH).chart n p ∉ S := by
    intro n p hpS
    obtain ⟨w, hwS, hne⟩ : ∃ w ∈ S, w ≠ (gluing hCH).chart n p := by
      by_cases hxe : x = (gluing hCH).chart n p
      · exact ⟨y, hy, fun h ↦ hxy (hxe.trans h.symm)⟩
      · exact ⟨x, hx, hxe⟩
    obtain ⟨U, hUclop, hpU, hwU, _, _⟩ := exists_clopen_avoiding n p w hne
    rcases isPreconnected_iff_subset_of_disjoint_closed.mp hSc U Uᶜ hUclop.isClosed
        hUclop.compl.isClosed (by simp) (by simp) with hSU | hSUc
    · exact hwU (hSU hwS)
    · exact hSUc hpS hpU
  have hS_sub : S ⊆
      ({DoubleJones.Space.neg, DoubleJones.Space.pos} : Set (SorgenfreyCorkscrew hCH)) := by
    intro z hzS
    obtain ⟨raw, rfl⟩ := (gluing hCH).surjective_quotient z
    cases raw with
    | neg => exact Or.inl rfl
    | pos => exact Or.inr rfl
    | layer n p => exact (hnot_ordinary n p hzS).elim
  have hfin : S.Finite := (Set.toFinite _).subset hS_sub
  exact hxy (hSc.isDiscrete_iff_subsingleton.mp hfin.isDiscrete hx hy)

/-- Baire propagation across a single Sorgenfrey plane copy: if `f (antiPt x) ≤ c` on
`C ∩ Ioo a b` where `C ∈ {bernA hCH, bernB hCH}`, then for every `ε > 0` there is a nonempty
open subinterval `Ioo a' b' ⊆ Ioo a b` where `f (antiPt y) ≤ c + ε` for all `y ∈ Ioo a' b'`. -/
theorem baire_step {f : C(SorgenfreyLine × SorgenfreyLine, ℝ)}
    {C : Set ℝ} (hC : C = bernA hCH ∨ C = bernB hCH)
    {a b c ε : ℝ} (hab : a < b) (hε : 0 < ε)
    (hbound : ∀ x ∈ C ∩ Ioo a b, f (antiPt x) ≤ c) :
    ∃ a' b' : ℝ, a ≤ a' ∧ a' < b' ∧ b' ≤ b ∧ ∀ y ∈ Ioo a' b', f (antiPt y) ≤ c + ε := by
  let E : ℕ → Set ℝ := fun n ↦
    { x ∈ C ∩ Ioo a b |
      ∀ u v : ℝ, x ≤ u → u < x + 1 / ((n : ℝ) + 1) →
        -x ≤ v → v < -x + 1 / ((n : ℝ) + 1) →
        f (SorgenfreyLine.toReal.symm u, SorgenfreyLine.toReal.symm v) < c + ε }
  have hcov : C ∩ Ioo a b ⊆ ⋃ n, E n := by
    intro x hx
    have hlt : f (antiPt x) < c + ε := lt_of_le_of_lt (hbound x hx) (by linarith)
    have hopen : IsOpen (f ⁻¹' Iio (c + ε)) := isOpen_Iio.preimage f.continuous
    obtain ⟨δ, hδ, hbox⟩ := exists_sqBox_subset hopen hlt
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
    refine mem_iUnion.mpr ⟨n, hx, fun u v hu1 hu2 hv1 hv2 ↦ ?_⟩
    apply hbox
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · rw [← SorgenfreyLine.toReal_le_toReal]; simpa [antiPt] using hu1
    · rw [← SorgenfreyLine.toReal_lt_toReal]
      simp only [antiPt, RingEquiv.apply_symm_apply]
      linarith
    · rw [← SorgenfreyLine.toReal_le_toReal]; simpa [antiPt] using hv1
    · rw [← SorgenfreyLine.toReal_lt_toReal]
      simp only [antiPt, RingEquiv.apply_symm_apply]
      linarith
  have hex_n : ∃ n : ℕ, ¬IsNowhereDense (closure (E n)) := by
    by_contra hall
    push Not at hall
    obtain ⟨x, hx, hxnot⟩ := exists_mem_bern_notMem_iUnion hCH hC hab
      (fun n ↦ closure (E n)) (fun _ ↦ isClosed_closure) hall
    obtain ⟨n, hxn⟩ := mem_iUnion.mp (hcov hx)
    exact hxnot (mem_iUnion.mpr ⟨n, subset_closure hxn⟩)
  obtain ⟨n, hn⟩ := hex_n
  rw [IsNowhereDense, closure_closure] at hn
  obtain ⟨z, hzint⟩ := Set.ne_empty_iff_nonempty.mp hn
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp isOpen_interior z hzint
  have hball_sub : Metric.ball z r ⊆ closure (E n) := hball.trans interior_subset
  obtain ⟨w, hwball, hwE⟩ := mem_closure_iff.mp (hball_sub (Metric.mem_ball_self hr))
    (Metric.ball z r) Metric.isOpen_ball (Metric.mem_ball_self hr)
  have hw_inter : w ∈ Metric.ball z r ∩ Ioo a b := ⟨hwball, hwE.1.2⟩
  obtain ⟨s, hs, hsball⟩ := Metric.isOpen_iff.mp (Metric.isOpen_ball.inter isOpen_Ioo) w hw_inter
  refine ⟨w - s / 2, w + s / 2, ?_, by linarith, ?_, fun y hy ↦ ?_⟩
  · have hmem : w - s / 2 ∈ Metric.ball w s := by
      rw [Metric.mem_ball, Real.dist_eq]; simp [abs_of_pos (half_pos hs)]; linarith
    exact (hsball hmem).2.1.le
  · have hmem : w + s / 2 ∈ Metric.ball w s := by
      rw [Metric.mem_ball, Real.dist_eq]; simp [abs_of_pos (half_pos hs)]; linarith
    exact (hsball hmem).2.2.le
  · by_contra hgt
    push Not at hgt
    have hopen : IsOpen (f ⁻¹' Ioi (c + ε)) := isOpen_Ioi.preimage f.continuous
    obtain ⟨δ, hδ, hbox⟩ := exists_sqBox_subset hopen hgt
    let step := min (min (y - (w - s / 2)) (1 / ((n : ℝ) + 1))) δ
    have hstep : 0 < step := lt_min (lt_min (sub_pos.mpr hy.1) (by positivity)) hδ
    let y' := y - step / 2
    have hy'_mem : y' ∈ Metric.ball w s := by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have hle1 : step ≤ y - (w - s / 2) := (min_le_left _ _).trans (min_le_left _ _)
      dsimp [y']
      constructor <;> linarith [hy.1, hy.2]
    have hy'_cl : y' ∈ closure (E n) := hball_sub (hsball hy'_mem).1
    have hy'_in : y' ∈ Ioo (y - step) y := ⟨by dsimp [y']; linarith, by dsimp [y']; linarith⟩
    obtain ⟨x, hxI, hxE⟩ := mem_closure_iff.mp hy'_cl (Ioo (y - step) y) isOpen_Ioo hy'_in
    have hle_n : step ≤ 1 / ((n : ℝ) + 1) := (min_le_left _ _).trans (min_le_right _ _)
    have hle_δ : step ≤ δ := min_le_right _ _
    have hlt1 : f (SorgenfreyLine.toReal.symm y, SorgenfreyLine.toReal.symm (-x)) < c + ε :=
      hxE.2 y (-x) hxI.2.le (by linarith [hxI.1]) le_rfl (by linarith [hxI.1])
    have hgt1 : c + ε < f (SorgenfreyLine.toReal.symm y, SorgenfreyLine.toReal.symm (-x)) := by
      apply hbox
      refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
      · rw [← SorgenfreyLine.toReal_le_toReal]; simp [antiPt]
      · rw [← SorgenfreyLine.toReal_lt_toReal]
        simp only [antiPt, RingEquiv.apply_symm_apply]
        linarith
      · rw [← SorgenfreyLine.toReal_le_toReal]
        simp only [antiPt, RingEquiv.apply_symm_apply]
        linarith [hxI.2]
      · rw [← SorgenfreyLine.toReal_lt_toReal]
        simp only [antiPt, RingEquiv.apply_symm_apply]
        linarith [hxI.1]
    linarith

/-- Induction stepping down `k` layers from `N` to `N - k` in `SorgenfreyCorkscrew hCH`. -/
theorem baire_descent {X : Type*} [TopologicalSpace X]
    (chart_fn : ℤ → SorgenfreyLine × SorgenfreyLine → X)
    (hcont : ∀ n, Continuous (chart_fn n))
    (hglueH : ∀ n : ℤ, ∀ x ∈ bernA hCH,
      chart_fn (2 * n) (antiPt x) = chart_fn (2 * n + 1) (antiPt x))
    (hglueK : ∀ n : ℤ, ∀ x ∈ bernB hCH,
      chart_fn (2 * n - 1) (antiPt x) = chart_fn (2 * n) (antiPt x))
    (f : C(X, ℝ)) (N : ℤ) (k : ℕ) {c ε : ℝ} (hε : 0 < ε)
    (hstart : ∀ x ∈ Ioo (0 : ℝ) 1, f (chart_fn N (antiPt x)) ≤ c) :
    ∃ a b : ℝ, a < b ∧ ∀ x ∈ Ioo a b, f (chart_fn (N - k) (antiPt x)) ≤ c + (k : ℝ) * ε := by
  induction k with
  | zero =>
    exact ⟨0, 1, zero_lt_one, by simpa using hstart⟩
  | succ k ih =>
    obtain ⟨a, b, hab, hbound⟩ := ih
    let m : ℤ := N - k
    have hstep_sub : N - ((k + 1 : ℕ) : ℤ) = m - 1 := by omega
    rw [hstep_sub]
    let fm : C(SorgenfreyLine × SorgenfreyLine, ℝ) :=
      ⟨f ∘ chart_fn (m - 1), f.continuous.comp (hcont (m - 1))⟩
    rcases Int.even_or_odd m with ⟨r, hr⟩ | ⟨r, hr⟩
    · have hm_eq : m = 2 * r := by omega
      have hm1_eq : m - 1 = 2 * r - 1 := by omega
      have hB : ∀ x ∈ bernB hCH ∩ Ioo a b, fm (antiPt x) ≤ c + (k : ℝ) * ε := by
        intro x ⟨hxB, hxI⟩
        change f (chart_fn (m - 1) (antiPt x)) ≤ c + (k : ℝ) * ε
        rw [hm1_eq, hglueK r x hxB, ← hm_eq]
        exact hbound x hxI
      obtain ⟨a', b', _, ha'b', _, hres⟩ := baire_step (hCH := hCH) (f := fm)
        (Or.inr rfl) hab hε hB
      refine ⟨a', b', ha'b', fun x hx ↦ ?_⟩
      have h : f (chart_fn (m - 1) (antiPt x)) ≤ c + (k : ℝ) * ε + ε := hres x hx
      push_cast
      linarith
    · have hm_eq : m = 2 * r + 1 := by omega
      have hm1_eq : m - 1 = 2 * r := by omega
      have hA : ∀ x ∈ bernA hCH ∩ Ioo a b, fm (antiPt x) ≤ c + (k : ℝ) * ε := by
        intro x ⟨hxA, hxI⟩
        change f (chart_fn (m - 1) (antiPt x)) ≤ c + (k : ℝ) * ε
        rw [hm1_eq, hglueH r x hxA, ← hm_eq]
        exact hbound x hxI
      obtain ⟨a', b', _, ha'b', _, hres⟩ := baire_step (hCH := hCH) (f := fm)
        (Or.inl rfl) hab hε hA
      refine ⟨a', b', ha'b', fun x hx ↦ ?_⟩
      have h : f (chart_fn (m - 1) (antiPt x)) ≤ c + (k : ℝ) * ε + ε := hres x hx
      push_cast
      linarith

theorem chart_glueH (n : ℤ) (x : ℝ) (hx : x ∈ bernA hCH) :
    (gluing hCH).chart (2 * n) (antiPt x) = (gluing hCH).chart (2 * n + 1) (antiPt x) := by
  have hH : antiPt x ∈ (gluing hCH).H := by
    refine ⟨?_, ?_⟩
    · simp [antiPt]
    · simpa [antiPt] using hx
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, hH, ↓reduceIte]
  congr 1
  omega

theorem chart_glueK (n : ℤ) (x : ℝ) (hx : x ∈ bernB hCH) :
    (gluing hCH).chart (2 * n - 1) (antiPt x) = (gluing hCH).chart (2 * n) (antiPt x) := by
  have hK : antiPt x ∈ (gluing hCH).K := by
    refine ⟨?_, ?_⟩
    · simp [antiPt]
    · simpa [antiPt] using hx
  have hnotH : antiPt x ∉ (gluing hCH).H := disjoint_right.mp (gluing hCH).disjoint hK
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, hnotH, hK, ↓reduceIte]
  congr 1
  omega

/-- Every continuous real function on `SorgenfreyCorkscrew hCH` takes the same value at `.neg`
and `.pos`. -/
theorem eq_at_ends (f : C(SorgenfreyCorkscrew hCH, ℝ)) :
    f DoubleJones.Space.neg = f DoubleJones.Space.pos := by
  by_contra hne
  wlog hlt : f DoubleJones.Space.pos < f DoubleJones.Space.neg generalizing f
  · have hlt' : (-f) DoubleJones.Space.pos < (-f) DoubleJones.Space.neg := by
      have hgt : f DoubleJones.Space.neg < f DoubleJones.Space.pos :=
        lt_of_le_of_ne (le_of_not_gt hlt) hne
      simp [hgt]
    exact this (-f) (by simp [hne]) hlt'
  let d := f DoubleJones.Space.neg - f DoubleJones.Space.pos
  have hd : 0 < d := sub_pos.mpr hlt
  have hopen_pos : IsOpen (f ⁻¹' Iio (f DoubleJones.Space.pos + d / 4)) :=
    isOpen_Iio.preimage f.continuous
  have hopen_neg : IsOpen (f ⁻¹' Ioi (f DoubleJones.Space.neg - d / 4)) :=
    isOpen_Ioi.preimage f.continuous
  obtain ⟨N₂, hN₂⟩ := ((gluing hCH).isOpen_iff.mp hopen_pos).2.2 (by change f .pos < _; linarith)
  obtain ⟨N₁, hN₁⟩ := ((gluing hCH).isOpen_iff.mp hopen_neg).2.1 (by change _ < f .neg; linarith)
  let hi : ℤ := max N₂ (N₁ + 1)
  let k : ℕ := (hi - N₁).toNat
  have hk_eq : hi - (k : ℤ) = N₁ := by
    have hge : 0 ≤ hi - N₁ := by omega
    dsimp [k]
    omega
  let ε : ℝ := d / (4 * ((k : ℝ) + 1))
  have hε : 0 < ε := by positivity
  obtain ⟨a, b, hab, hbound⟩ := baire_descent (hCH := hCH) (gluing hCH).chart
    (gluing hCH).continuous_chart (chart_glueH (hCH := hCH)) (chart_glueK (hCH := hCH))
    f hi k hε (fun x _ ↦ (hN₂ hi (le_max_left _ _) (antiPt x)).le)
  obtain ⟨x, hx⟩ := nonempty_Ioo.mpr hab
  have h1 := hbound x hx
  rw [hk_eq] at h1
  have h2 : f DoubleJones.Space.neg - d / 4 < f ((gluing hCH).chart N₁ (antiPt x)) :=
    hN₁ N₁ le_rfl (antiPt x)
  have hkε : (k : ℝ) * ε < d / 4 := by
    dsimp [ε]
    have hpos : (0 : ℝ) < (k : ℝ) + 1 := by positivity
    have hlt1 : (k : ℝ) / ((k : ℝ) + 1) < 1 := (div_lt_one hpos).mpr (by linarith)
    calc (k : ℝ) * (d / (4 * ((k : ℝ) + 1))) = (d / 4) * ((k : ℝ) / ((k : ℝ) + 1)) := by
          field_simp
      _ < (d / 4) * 1 := mul_lt_mul_of_pos_left hlt1 (by positivity)
      _ = d / 4 := mul_one _
  linarith

/-- `SorgenfreyCorkscrew hCH` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace (SorgenfreyCorkscrew hCH) := by
  intro hfh
  obtain ⟨f, hfne⟩ :=
    (functionallyHausdorffSpace_iff_real.mp hfh) DoubleJones.Space.neg DoubleJones.Space.pos
      (by intro h; cases h)
  exact hfne (eq_at_ends f)

end SorgenfreyCorkscrew

/-! ### 4. The deleted Bernstein-Sorgenfrey corkscrew `DeletedSorgenfreyCorkscrew` -/

/-- The open complement of `.neg` in `SorgenfreyCorkscrew hCH`. -/
abbrev DeletedSorgenfreyCorkscrew (hCH : continuum.{0} = aleph 1) : Type :=
  ↥({(DoubleJones.Space.neg : SorgenfreyCorkscrew hCH)}ᶜ : Set _)

namespace DeletedSorgenfreyCorkscrew

variable {hCH : continuum.{0} = aleph 1}

/-- The upper ideal end `.pos`. -/
def pos : DeletedSorgenfreyCorkscrew hCH := ⟨.pos, by intro h; cases h⟩

/-- Inclusion of an integer level into `DeletedSorgenfreyCorkscrew hCH`. -/
def chart (n : ℤ) (y : SorgenfreyLine × SorgenfreyLine) : DeletedSorgenfreyCorkscrew hCH :=
  ⟨(SorgenfreyCorkscrew.gluing hCH).chart n y, by simp [DoubleJones.Data.chart]⟩

instance instNonempty : Nonempty (DeletedSorgenfreyCorkscrew hCH) := ⟨pos⟩

instance instNontrivial : Nontrivial (DeletedSorgenfreyCorkscrew hCH) :=
  ⟨⟨pos, chart 0 ((0 : ℚ), (0 : ℚ)), fun h ↦ by cases congrArg Subtype.val h⟩⟩

instance instT1Space : T1Space (DeletedSorgenfreyCorkscrew hCH) := inferInstance
instance instRegularSpace : RegularSpace (DeletedSorgenfreyCorkscrew hCH) := inferInstance
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace (DeletedSorgenfreyCorkscrew hCH) :=
  inferInstance

/-- `DeletedSorgenfreyCorkscrew hCH` is separable. -/
instance instSeparableSpace : SeparableSpace (DeletedSorgenfreyCorkscrew hCH) := by
  let S : Set (DeletedSorgenfreyCorkscrew hCH) :=
    ⋃ (n : ℤ), chart (hCH := hCH) n ''
      range (fun q : ℚ × ℚ ↦ ((q.1 : SorgenfreyLine), (q.2 : SorgenfreyLine)))
  refine ⟨⟨S, countable_iUnion fun n ↦ (countable_range _).image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hdense_plane : Dense (range (fun q : ℚ × ℚ ↦
      ((q.1 : SorgenfreyLine), (q.2 : SorgenfreyLine)))) := by
    have heq : range (fun q : ℚ × ℚ ↦ ((q.1 : SorgenfreyLine), (q.2 : SorgenfreyLine))) =
        range ((↑) : ℚ → SorgenfreyLine) ×ˢ range ((↑) : ℚ → SorgenfreyLine) := by
      ext ⟨a, b⟩
      simp [Prod.ext_iff]
    rw [heq]
    exact SorgenfreyLine.denseRange_ratCast.prod SorgenfreyLine.denseRange_ratCast
  have hW_open : IsOpen (Subtype.val '' U) :=
    isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap U hUo
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨z, hz⟩ := (SorgenfreyCorkscrew.gluing hCH).surjective_quotient x.val
  have hopen := (SorgenfreyCorkscrew.gluing hCH).isOpen_iff.mp hW_open
  cases z with
  | neg => exact (x.property hz.symm).elim
  | pos =>
    have hpos_mem : (DoubleJones.Space.pos : SorgenfreyCorkscrew hCH) ∈ Subtype.val '' U :=
      ⟨x, hxU, hz.symm⟩
    obtain ⟨N, hN⟩ := hopen.2.2 hpos_mem
    obtain ⟨w, hwU, hweq⟩ := hN N le_rfl ((0 : ℚ), (0 : ℚ))
    have hwc : w = chart N ((0 : ℚ), (0 : ℚ)) := Subtype.ext hweq
    exact ⟨w, hwU, hwc ▸ mem_iUnion.mpr ⟨N, _, ⟨(0, 0), rfl⟩, rfl⟩⟩
  | layer n y =>
    have hy_mem : y ∈ (SorgenfreyCorkscrew.gluing hCH).chart n ⁻¹' (Subtype.val '' U) :=
      ⟨x, hxU, hz.symm⟩
    obtain ⟨p, hpQ, hpW⟩ := hdense_plane.exists_mem_open (hopen.1 n) ⟨y, hy_mem⟩
    obtain ⟨w, hwU, hweq⟩ := hpW
    have hwc : w = chart n p := Subtype.ext hweq
    exact ⟨w, hwU, hwc ▸ mem_iUnion.mpr ⟨n, p, hpQ, rfl⟩⟩

/-- `DeletedSorgenfreyCorkscrew hCH` is functionally Hausdorff: every ordinary point has a clopen
neighbourhood avoiding any other point. -/
instance instFunctionallyHausdorffSpace :
    FunctionallyHausdorffSpace (DeletedSorgenfreyCorkscrew hCH) := by
  rw [functionallyHausdorffSpace_iff_real]
  intro x y hxy
  have aux : ∀ a b : DeletedSorgenfreyCorkscrew hCH, a ≠ b → a ≠ pos →
      ∃ f : C(DeletedSorgenfreyCorkscrew hCH, ℝ), f a ≠ f b := by
    intro a b hab ha_pos
    obtain ⟨raw, hraw⟩ := (SorgenfreyCorkscrew.gluing hCH).surjective_quotient a.val
    cases raw with
    | neg => exact (a.property hraw.symm).elim
    | pos => exact (ha_pos (Subtype.ext hraw.symm)).elim
    | layer n p =>
      have ha_eq : (SorgenfreyCorkscrew.gluing hCH).chart n p = a.val := hraw
      have hba : b.val ≠ (SorgenfreyCorkscrew.gluing hCH).chart n p := by
        rw [ha_eq]
        exact fun h ↦ hab (Subtype.ext h.symm)
      obtain ⟨U, hUclop, haU, hbU, _, _⟩ :=
        SorgenfreyCorkscrew.exists_clopen_avoiding n p b.val hba
      let V : Set (DeletedSorgenfreyCorkscrew hCH) := Subtype.val ⁻¹' U
      have hVclop : IsClopen V := hUclop.preimage continuous_subtypeVal
      classical
      let f : C(DeletedSorgenfreyCorkscrew hCH, ℝ) :=
        ⟨V.indicator (fun _ ↦ (1 : ℝ)), hVclop.continuous_indicator continuous_const⟩
      refine ⟨f, ?_⟩
      have haV : a ∈ V := by change a.val ∈ U; rwa [← ha_eq]
      have hfa : f a = 1 := by
        change V.indicator (fun _ ↦ (1 : ℝ)) a = 1
        exact Set.indicator_of_mem haV _
      have hfb : f b = 0 := by
        change V.indicator (fun _ ↦ (1 : ℝ)) b = 0
        exact Set.indicator_of_notMem hbU (fun _ ↦ (1 : ℝ))
      rw [hfa, hfb]
      norm_num
  by_cases hx : x = pos
  · have hy : y ≠ pos := fun h ↦ hxy (hx.trans h.symm)
    obtain ⟨f, hf⟩ := aux y x hxy.symm hy
    exact ⟨f, hf.symm⟩
  · exact aux x y hxy hx

/-- `DeletedSorgenfreyCorkscrew hCH` is not completely regular. -/
theorem not_completelyRegularSpace :
    ¬CompletelyRegularSpace (DeletedSorgenfreyCorkscrew hCH) := by
  classical
  intro hcr
  obtain ⟨U, V, hUo, hVo, hnegU, hposV, hUV⟩ := t2_separation
    (show (DoubleJones.Space.neg : SorgenfreyCorkscrew hCH) ≠ .pos by intro h; cases h)
  obtain ⟨f, hfcont, hfpos, hfout⟩ := hcr.completely_regular_isOpen pos
    (Subtype.val ⁻¹' V) (hVo.preimage continuous_subtypeVal) hposV
  let F : SorgenfreyCorkscrew hCH → ℝ := fun z ↦
    if hz : z = .neg then 1 else (f ⟨z, hz⟩ : ℝ)
  have hFcont : Continuous F := by
    rw [continuous_iff_continuousAt]
    intro z
    by_cases hz : z = .neg
    · subst hz
      have hev : F =ᶠ[𝓝 DoubleJones.Space.neg] fun _ ↦ (1 : ℝ) := by
        refine Filter.mem_of_superset (hUo.mem_nhds hnegU) fun w hwU ↦ ?_
        dsimp [F]
        split_ifs with hwn
        · rfl
        · have hwV : (⟨w, hwn⟩ : DeletedSorgenfreyCorkscrew hCH) ∉ Subtype.val ⁻¹' V :=
            fun h ↦ disjoint_left.mp hUV hwU h
          simp [hfout hwV]
      exact continuousAt_const.congr hev.symm
    · have hopen_compl : IsOpen ({(DoubleJones.Space.neg : SorgenfreyCorkscrew hCH)}ᶜ : Set _) :=
        isClosed_singleton.isOpen_compl
      have hcontOn :
          ContinuousOn F ({(DoubleJones.Space.neg : SorgenfreyCorkscrew hCH)}ᶜ : Set _) := by
        rw [continuousOn_iff_continuous_domRestrict]
        have heq : ({(DoubleJones.Space.neg : SorgenfreyCorkscrew hCH)}ᶜ : Set _).domRestrict F =
            fun w : DeletedSorgenfreyCorkscrew hCH ↦ (f w : ℝ) := by
          funext w
          change F w.val = (f w : ℝ)
          have hwne : w.val ≠ DoubleJones.Space.neg := w.property
          dsimp [F]
          rw [dite_eq_right hwne]
        rw [heq]
        exact continuous_subtypeVal.comp hfcont
      exact hcontOn.continuousAt (hopen_compl.mem_nhds hz)
  have heq := SorgenfreyCorkscrew.eq_at_ends ⟨F, hFcont⟩
  have hFneg : F DoubleJones.Space.neg = 1 := by simp [F]
  have hFpos : F DoubleJones.Space.pos = 0 := by
    have hne : (DoubleJones.Space.pos : SorgenfreyCorkscrew hCH) ≠ .neg := by intro h; cases h
    dsimp [F]
    rw [dite_eq_right hne]
    change (f pos : ℝ) = 0
    simp [hfpos]
  change F DoubleJones.Space.neg = F DoubleJones.Space.pos at heq
  rw [hFneg, hFpos] at heq
  norm_num at heq

end DeletedSorgenfreyCorkscrew

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerFreshPoints
section _Consolidated_002

/-!
# Fresh points on closed connected separators of the Miller continuum

Countably many one-sided isolated Cantor coordinates are discarded with the
occupied composants. At a remaining point of a separator, boundary bumping
gives a local subcontinuum. A vertical piece has uncountably many heights;
a piece crossing fibres projects onto an interval, where the Cantor-coordinate
Baire argument avoids the previous curves and occupied composants together.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology Filter

namespace TopologyByExample.MillerTheory

/-- A composant is preconnected, since all its defining continua contain its base point. -/
theorem isPreconnected_composant {X : Type*} [TopologicalSpace X] (x : X) :
    IsPreconnected (composant x) := by
  apply isPreconnected_of_forall x
  rintro y ⟨K, hKc, hK, hKp, hx, hy⟩
  exact ⟨K, fun z hz ↦ ⟨K, hKc, hK, hKp, hx, hz⟩, hx, hy, hK⟩

end TopologyByExample.MillerTheory

namespace TopologyByExample.MillerPlane

/-- Cantor coordinates isolated from at least one side within the Cantor set. -/
def exceptionalCoordinates : Set cantorSet :=
  {x | 𝓝[cantorSet ∩ Ioi (x : ℝ)] (x : ℝ) = ⊥ ∨
    𝓝[cantorSet ∩ Iio (x : ℝ)] (x : ℝ) = ⊥}

/-- There are only countably many exceptional coordinates. -/
theorem countable_exceptionalCoordinates : exceptionalCoordinates.Countable := by
  have h := (countable_setOfPred_isolated_right_within (s := cantorSet)).union
    (countable_setOfPred_isolated_left_within (s := cantorSet))
  apply (h.preimage Subtype.val_injective).mono
  intro x hx
  exact hx.elim (fun h ↦ Or.inl ⟨x.property, h⟩) (fun h ↦ Or.inr ⟨x.property, h⟩)

/-- A nonexceptional coordinate has a Cantor point strictly before every larger coordinate. -/
theorem exists_cantor_between_right {x : cantorSet} (hx : x ∉ exceptionalCoordinates)
    {y : ℝ} (hxy : (x : ℝ) < y) : ∃ z : cantorSet, (z : ℝ) ∈ Ioo (x : ℝ) y := by
  have hn : (𝓝[cantorSet ∩ Ioi (x : ℝ)] (x : ℝ)).NeBot :=
    ⟨fun h ↦ hx (Or.inl h)⟩
  obtain ⟨z, hz, hzy⟩ := hn.nonempty_of_mem (inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hxy)))
  exact ⟨⟨z, hz.1⟩, hz.2, hzy⟩

/-- A nonexceptional coordinate has a Cantor point strictly after every smaller coordinate. -/
theorem exists_cantor_between_left {x : cantorSet} (hx : x ∉ exceptionalCoordinates)
    {y : ℝ} (hyx : y < (x : ℝ)) : ∃ z : cantorSet, (z : ℝ) ∈ Ioo y (x : ℝ) := by
  have hn : (𝓝[cantorSet ∩ Iio (x : ℝ)] (x : ℝ)).NeBot :=
    ⟨fun h ↦ hx (Or.inr h)⟩
  obtain ⟨z, hz, hyz⟩ := hn.nonempty_of_mem (inter_mem self_mem_nhdsWithin
    (mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hyx)))
  exact ⟨⟨z, hz.1⟩, hyz, hz.2⟩

/-- A separator of the continuum meets a composant avoiding any countable list. -/
theorem exists_separator_point_avoiding_composants {B : Set (ℝ × ℝ)}
    (hB : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    {D : Set carrier} (hD : D.Countable) :
    ∃ p : carrier, p.val ∈ B ∧ ∀ q ∈ D, p ∉ composant q := by
  obtain ⟨q, _, hq⟩ := indecomposable_carrier.exists_new_composant hD
    isOpen_univ Set.univ_nonempty
  obtain ⟨p, hpB, hpq⟩ := hB.inter_nonempty (MillerTheory.isPreconnected_composant q)
    (dense_composant q)
  exact ⟨p, hpB, fun z hz hpz ↦ hq z hz
    (indecomposable_carrier.mem_composant_trans hpz (mem_composant_symm hpq))⟩

/-- A separator of the actual continuum cannot be a singleton, even as a plane set. -/
theorem not_subsingleton_of_separating_carrier {B : Set (ℝ × ℝ)}
    (hB : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B)) :
    ¬ B.Subsingleton := by
  obtain ⟨p, hpB, _⟩ := exists_separator_point_avoiding_composants hB countable_empty
  obtain ⟨q, hqB, hq⟩ := exists_separator_point_avoiding_composants hB (countable_singleton p)
  intro hs
  have he : q = p := Subtype.ext (hs hqB hpB)
  exact hq p (mem_singleton p) (he ▸ mem_composant_self p)

/-- A horizontal open Cantor window in a connected projection permits simultaneous avoidance. -/
theorem exists_fresh_point_over_window {ι : Type*} [Countable ι]
    {B : Set (ℝ × ℝ)} {J : ι → Set (ℝ × ℝ)}
    (hJ : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B})
    {D : Set carrier} (hD : D.Countable) {R : Set (ℝ × ℝ)} (hRB : R ⊆ B)
    (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {U : Set cantorSet} (hU : IsOpen U) (hUne : U.Nonempty)
    (hUR : ∀ x ∈ U, (x : ℝ) ∈ Prod.fst '' R) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ ∀ q ∈ D, p ∉ composant q := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have hm := (isMeagre_iUnion hJ).union (isMeagre_stripProjection_composants hD)
  obtain ⟨x, hx, hxU⟩ := (dense_of_mem_residual hm).exists_mem_open hU hUne
  obtain ⟨p, hpR, hpx⟩ := hUR x hxU
  have hpK : p ∈ carrier := by
    have h := mem_carrier_vertical x ⟨p.2, hRy p hpR⟩
    simpa [← hpx] using h
  refine ⟨⟨p, hpK⟩, hRB hpR, ?_, ?_⟩
  · intro n hpn
    exact hx (Or.inl (mem_iUnion.mpr ⟨n, p.2, by simpa [← hpx] using hpn, by
      simpa [← hpx] using hRB hpR⟩))
  · intro q hq hpq
    apply hx
    right
    refine ⟨(x, ⟨p.2, hRy p hpR⟩), ?_, rfl⟩
    refine mem_iUnion.mpr ⟨q, mem_iUnion.mpr ⟨hq, ?_⟩⟩
    have he : verticalPoint x ⟨p.2, hRy p hpR⟩ = ⟨p, hpK⟩ := by
      apply Subtype.ext
      simp [verticalPoint, ← hpx]
    change verticalPoint x ⟨p.2, hRy p hpR⟩ ∈ composant q
    exact he.symm ▸ hpq

/-- A nontrivial vertical piece has a point avoiding countably many thin curves. -/
theorem exists_fresh_point_vertical {ι : Type*} [Countable ι]
    {x : cantorSet} {y : VerticalHeight}
    {D : Set carrier} (hD : ∀ q ∈ D, verticalPoint x y ∉ composant q)
    {R : Set (ℝ × ℝ)} (hRc : IsPreconnected R) (hRn : ¬R.Subsingleton)
    (hRx : ∀ p ∈ R, p.1 = (x : ℝ)) (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {J : ι → Set (ℝ × ℝ)} (hJ : ∀ n, {t : ℝ | ((x : ℝ), t) ∈ J n}.Countable) :
    ∃ p : carrier, p.val ∈ R ∧ (∀ n, p.val ∉ J n) ∧ ∀ q ∈ D, p ∉ composant q := by
  have hunc : ¬(Prod.snd '' R).Countable := by
    intro hc
    have hs := hc.isTotallyDisconnected _ subset_rfl
      (hRc.image Prod.snd continuous_snd.continuousOn)
    exact hRn (fun u hu v hv ↦ Prod.ext ((hRx u hu).trans (hRx v hv).symm)
      (hs (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)))
  have hcnt := countable_iUnion hJ
  obtain ⟨t, ⟨p, hpR, hpt⟩, ht⟩ := not_subset.mp (show
      ¬ Prod.snd '' R ⊆ ⋃ n, {t : ℝ | ((x : ℝ), t) ∈ J n} from
    fun h ↦ hunc (hcnt.mono h))
  have hpK : p ∈ carrier := by
    simpa [← hRx p hpR] using mem_carrier_vertical x ⟨p.2, hRy p hpR⟩
  have he : (⟨p, hpK⟩ : carrier) = verticalPoint x ⟨p.2, hRy p hpR⟩ := by
    apply Subtype.ext
    simp [verticalPoint, ← hRx p hpR]
  refine ⟨⟨p, hpK⟩, hpR, ?_, ?_⟩
  · intro n hpn
    apply ht
    exact mem_iUnion.mpr ⟨n, by simpa [← hpt, ← hRx p hpR] using hpn⟩
  · intro q hq hpq
    rw [he] at hpq
    exact hD q hq (vertical_fibre_saturated hpq y)

/-- Actual fresh-point selection on a closed connected separator, for a countable curve history. -/
theorem exists_fresh_point {ι : Type*} [Countable ι]
    {B : Set (ℝ × ℝ)} (hBc : IsClosed B)
    (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    {J : ι → Set (ℝ × ℝ)}
    (hJy : ∀ n p, p ∈ J n → p.2 ∈ Ioo (-1 : ℝ) 1)
    (hJf : ∀ n (x : cantorSet), {y : ℝ | ((x : ℝ), y) ∈ J n}.Countable)
    (hJb : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B})
    {D : Set carrier} (hD : D.Countable) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ ∀ q ∈ D, p ∉ composant q := by
  let E := (fun x : cantorSet ↦ verticalPoint x ⟨0, by norm_num⟩) '' exceptionalCoordinates
  have hE : E.Countable := countable_exceptionalCoordinates.image _
  obtain ⟨p, hpB, hp⟩ := exists_separator_point_avoiding_composants hBs (hD.union hE)
  have hpD : ∀ q ∈ D, p ∉ composant q := fun q hq ↦ hp q (Or.inl hq)
  by_cases hpy : p.val.2 ∈ Ioo (-1 : ℝ) 1
  swap
  · exact ⟨p, hpB, fun n hn ↦ hpy (hJy n p.val hn), hpD⟩
  let x : cantorSet := ⟨p.val.1, fst_mem_cantorSet p.property ⟨hpy.1.le, hpy.2.le⟩⟩
  let y : VerticalHeight := ⟨p.val.2, hpy.1.le, hpy.2.le⟩
  have hpxy : p = verticalPoint x y := Subtype.ext (Prod.eta p.val).symm
  have hx : x ∉ exceptionalCoordinates := by
    intro hxE
    exact hp _ (Or.inr ⟨x, hxE, rfl⟩)
      (hpxy ▸ verticalPoint_mem_composant x ⟨0, by norm_num⟩ y)
  obtain ⟨R, hpR, hRB, _, hRc, hRn⟩ := MillerTheory.exists_local_subcontinuum hBc hBp
    (not_subsingleton_of_separating_carrier hBs) hpB
    ((isOpen_Ioo.preimage continuous_snd).mem_nhds hpy)
  have hRy : ∀ z ∈ R, z.2 ∈ Icc (-1 : ℝ) 1 :=
    fun z hz ↦ ⟨(hRB hz).2.1.le, (hRB hz).2.2.le⟩
  by_cases hRx : ∀ z ∈ R, z.1 = (x : ℝ)
  · obtain ⟨q, hqR, hqJ, hqD⟩ := exists_fresh_point_vertical
      (x := x) (y := y) (hpxy ▸ hpD) hRc hRn hRx hRy (fun n ↦ hJf n x)
    exact ⟨q, (hRB hqR).1, hqJ, hqD⟩
  push Not at hRx
  obtain ⟨q, hqR, hqx⟩ := hRx
  have hi := (hRc.image Prod.fst continuous_fst.continuousOn).ordConnected
  have hxR : (x : ℝ) ∈ Prod.fst '' R := mem_image_of_mem _ hpR
  rcases lt_or_gt_of_ne hqx with hqx | hxq
  · obtain ⟨z, hz⟩ := exists_cantor_between_left hx hqx
    apply exists_fresh_point_over_window hJb hD (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out (mem_image_of_mem _ hqR) hxR ⟨hz.1.le, hz.2.le⟩
  · obtain ⟨z, hz⟩ := exists_cantor_between_right hx hxq
    apply exists_fresh_point_over_window hJb hD (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out hxR (mem_image_of_mem _ hqR) ⟨hz.1.le, hz.2.le⟩

end TopologyByExample.MillerPlane

end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MillerStageCurves
section _Consolidated_003

/-!
# Constructed local curves and the actual Miller stage extension

A countable subset locally dense in a region of the actual continuum supplies the traces
for each compact Cantor window. The resulting curves separate the continuum,
have continuum many retained fibres and avoid a prescribed countable set.
Their trace properties discharge the hypotheses of the fresh-point theorem
for every closed connected separator missing the fixed dense set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology Cardinal

namespace TopologyByExample.MillerPlane

open MillerGraphs

/-- A constructed graph curve with dense traces in the specified plane set. -/
structure LocalCurve (Δ : Set (ℝ × ℝ)) where
  /-- The left cap longitude. -/
  left : ℝ
  /-- The right cap longitude. -/
  right : ℝ
  /-- The lower graph. -/
  lower : C(ℝ, ℝ)
  /-- The upper graph. -/
  upper : C(ℝ, ℝ)
  /-- The two graphs are strictly separated. -/
  separated : ∀ x, lower x < upper x
  /-- No retained fibre meets the left cap. -/
  leftOutside : left ∉ cantorSet
  /-- No retained fibre meets the right cap. -/
  rightOutside : right ∉ cantorSet
  /-- The horizontal window contains a Cantor coordinate. -/
  windowNonempty : (cantorWindow left right).Nonempty
  /-- The whole curve lies in the open retained height band. -/
  height : ∀ p ∈ graphCurve lower upper separated left right, p.2 ∈ Ioo (-1 : ℝ) 1
  /-- The lower graph has dense exact trace in the prescribed set. -/
  lowerTrace : Dense {x : cantorWindow left right | ((x : ℝ), lower x) ∈ Δ}
  /-- The upper graph has dense exact trace in the prescribed set. -/
  upperTrace : Dense {x : cantorWindow left right | ((x : ℝ), upper x) ∈ Δ}

namespace LocalCurve

variable {Δ : Set (ℝ × ℝ)}

/-- The literal plane curve determined by the two graphs and caps. -/
def curve (J : LocalCurve Δ) : Set (ℝ × ℝ) :=
  graphCurve J.lower J.upper J.separated J.left J.right

/-- The literal curve is compact. -/
theorem isCompact_curve (J : LocalCurve Δ) : IsCompact J.curve :=
  isCompact_graphCurve _ _ _ _ _

/-- The curve separates the actual continuum. -/
theorem separating_carrier (J : LocalCurve Δ) :
    MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) := by
  obtain ⟨x, hx⟩ := J.windowNonempty
  have hxi := cantorWindow_subset_Ioo J.leftOutside J.rightOutside hx
  apply separatingSet_graphCurve_carrier _ _ _ ⟨x, hx.1⟩ hxi
  · exact (J.height _ (lower_mem_graphCurve _ _ _ hx.2)).1
  · exact (J.height _ (upper_mem_graphCurve _ _ _ hx.2)).2

/-- The window has continuum many retained vertical fibres. -/
theorem cardinal_window (J : LocalCurve Δ) : #(cantorWindow J.left J.right) = 𝔠 :=
  cardinal_cantorWindow J.leftOutside J.rightOutside J.windowNonempty

/-- Each retained fibre has at most two intersections with the curve. -/
theorem countable_fibre (J : LocalCurve Δ) (x : cantorSet) :
    {y : ℝ | ((x : ℝ), y) ∈ J.curve}.Countable := by
  apply ((countable_singleton (J.upper x)).insert (J.lower x)).mono
  intro y hy
  have h := ((mem_graphCurve_iff_of_ne_caps J.lower J.upper J.separated
    (fun he : (x : ℝ) = J.left ↦ J.leftOutside (he ▸ x.property))
    (fun he : (x : ℝ) = J.right ↦ J.rightOutside (he ▸ x.property))).mp hy).2
  exact h.elim (fun h ↦ Or.inl h) (fun h ↦ Or.inr h)

/-- A closed set missing the fixed trace set has nowhere-dense curve-intersection projection. -/
theorem nowhereDense_projection (J : LocalCurve Δ) {B : Set (ℝ × ℝ)}
    (hB : IsClosed B) (hBΔ : Disjoint B Δ) :
    IsNowhereDense {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J.curve ∩ B} :=
  isNowhereDense_global_curve_projection J.leftOutside J.rightOutside
    ((fun p : cantorWindow J.left J.right × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' Δ)
    J.lower J.upper J.separated J.lowerTrace J.upperTrace hB
    (fun _ hp hb ↦ hBΔ.notMem_of_mem_left hb hp)

/-- Enlarging the prescribed trace set preserves the constructed geometric data. -/
def mono {Δ' : Set (ℝ × ℝ)} (J : LocalCurve Δ) (h : Δ ⊆ Δ') : LocalCurve Δ' where
  left := J.left
  right := J.right
  lower := J.lower
  upper := J.upper
  separated := J.separated
  leftOutside := J.leftOutside
  rightOutside := J.rightOutside
  windowNonempty := J.windowNonempty
  height := J.height
  lowerTrace := J.lowerTrace.mono (fun _ hx ↦ h hx)
  upperTrace := J.upperTrace.mono (fun _ hx ↦ h hx)

/-- Enlarging the trace set leaves the literal curve unchanged. -/
@[simp] theorem curve_mono {Δ' : Set (ℝ × ℝ)} (J : LocalCurve Δ) (h : Δ ⊆ Δ') :
    (J.mono h).curve = J.curve := rfl

end LocalCurve

/-- Inclusion of an exterior-endpoint window into Cantor space is open embedded. -/
theorem isOpenEmbedding_cantorWindow {a b : ℝ} (ha : a ∉ cantorSet) (hb : b ∉ cantorSet) :
    Topology.IsOpenEmbedding (fun x : cantorWindow a b ↦ (⟨x, x.property.1⟩ : cantorSet)) := by
  let j : cantorWindow a b → cantorSet := fun x ↦ ⟨x, x.property.1⟩
  have hj : Topology.IsEmbedding j := Topology.IsEmbedding.of_comp
    (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal Topology.IsEmbedding.subtypeVal
  refine ⟨hj, ?_⟩
  have he : range j = (Subtype.val : cantorSet → ℝ) ⁻¹' Ioo a b := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact cantorWindow_subset_Ioo ha hb y.property
    · intro hx
      exact ⟨⟨x, x.property, hx.1.le, hx.2.le⟩, rfl⟩
  rw [he]
  exact isOpen_Ioo.preimage continuous_subtypeVal

/-- Local density in the actual carrier supplies the prescribed traces in a smaller window. -/
theorem local_trace_in_window {δ : Set carrier} {a b l r c d : ℝ}
    (ha : a ∉ cantorSet) (hb : b ∉ cantorSet)
    (hC : cantorWindow a b ⊆ Ioo l r) (hc : -1 ≤ c) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    {p : cantorWindow a b × ℝ | p.2 ∈ Ioo c d} ⊆
      closure ((fun p : cantorWindow a b × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) '' δ)) := by
  let j : cantorWindow a b → cantorSet := fun x ↦ ⟨x, x.property.1⟩
  let f : cantorWindow a b × OpenVerticalHeight → carrier :=
    openVerticalPoint ∘ Prod.map j id
  have hf : IsOpenMap f := isOpenEmbedding_openVerticalPoint.isOpenMap.comp
    ((isOpenEmbedding_cantorWindow ha hb).isOpenMap.prodMap (Homeomorph.refl _).isOpenMap)
  let e : cantorWindow a b × OpenVerticalHeight → cantorWindow a b × ℝ :=
    Prod.map id Subtype.val
  have he : Continuous e := continuous_id.prodMap continuous_subtypeVal
  intro p hp
  let z : cantorWindow a b × OpenVerticalHeight :=
    (p.1, ⟨p.2, lt_of_le_of_lt hc hp.1, lt_of_lt_of_le hp.2 hd⟩)
  have hz : f z ∈ closure δ := hδ (f z) ⟨hC p.1.property, hp⟩
  have hm := mem_closure_image he.continuousAt (hf.preimage_closure_subset_closure_preimage hz)
  apply closure_mono (s := e '' (f ⁻¹' δ)) _ hm
  rintro q ⟨z, hz, rfl⟩
  exact ⟨f z, hz, rfl⟩

/-- Construct an actual local curve inside any prescribed rectangle meeting a retained fibre. -/
theorem exists_localCurve {δ : Set carrier} (hδc : δ.Countable)
    {H : Set (ℝ × ℝ)} (hH : H.Countable)
    (hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) H)
    (x : cantorSet) {l r c d : ℝ} (hl : l < (x : ℝ)) (hr : (x : ℝ) < r)
    (hc : -1 ≤ c) (hcd : c < d) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    ∃ J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' δ),
      Disjoint J.curve H ∧ J.curve ⊆ Ioo l r ×ˢ Ioo c d := by
  obtain ⟨a, b, hla, hax, hxb, hbr, ha, hb, haH, hbH, hxC⟩ :=
    exists_cantorWindow x.property hl hr (hH.image Prod.fst)
  let C := cantorWindow a b
  let Δ := (Subtype.val : carrier → ℝ × ℝ) '' δ
  let T := (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' Δ
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_cantorWindow a b)
  let : ZeroDimensionalSpace C := zeroDimensionalSpace_cantorWindow a b
  have hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T := by
    intro p hp
    exact local_trace_in_window ha hb (fun z hz ↦
      ⟨hla.trans_le hz.2.1, hz.2.2.trans_lt hbr⟩) hc hd hδ hp
  obtain ⟨F, G, hfg, _, _, _, hJH, hJsub, _, hF, hG⟩ :=
    exists_avoiding_local_curve (isCompact_cantorWindow a b).isClosed ⟨x, hxC⟩
      inter_subset_left T ((hδc.image Subtype.val).preimage (injective_stripInclusion C))
      H hH (fun p hp ↦ hδH.notMem_of_mem_left hp) (hax.trans hxb) hcd
      (cantorWindow_subset_Ioo ha hb) haH hbH hc hd hT
  let J : LocalCurve Δ := ⟨a, b, F, G, hfg, ha, hb, ⟨x, hxC⟩,
    fun p hp ↦ ⟨lt_of_le_of_lt hc (hJsub hp).2.1, lt_of_lt_of_le (hJsub hp).2.2 hd⟩,
    hF, hG⟩
  refine ⟨J, hJH, fun p hp ↦ ?_⟩
  have h := hJsub hp
  exact ⟨⟨hla.trans_le h.1.1, h.1.2.trans_lt hbr⟩, h.2⟩

/-- The concrete curve data discharge every geometric hypothesis of fresh-point selection. -/
theorem exists_fresh_point_of_localCurves {ι : Type*} [Countable ι]
    {Δ B : Set (ℝ × ℝ)}
    (hBc : IsClosed B) (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    (hBΔ : Disjoint B Δ) (J : ι → LocalCurve Δ) {D : Set carrier} (hD : D.Countable) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ (J n).curve) ∧
      ∀ q ∈ D, p ∉ composant q :=
  exists_fresh_point hBc hBp hBs (fun n ↦ (J n).height)
    (fun n ↦ (J n).countable_fibre) (fun n ↦ ((J n).nowhereDense_projection hBc hBΔ).isMeagre) hD

/-- One actual Miller stage: a fresh separator point and a new curve avoiding all chosen points. -/
theorem exists_stage_extension {ι : Type*} [Countable ι] {Δ B : Set (ℝ × ℝ)}
    (hBc : IsClosed B) (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    (hBΔ : Disjoint B Δ) (history : ι → LocalCurve Δ)
    {D : Set carrier} (hD : D.Countable) {δ : Set carrier} (hδc : δ.Countable)
    (hδΔ : (Subtype.val : carrier → ℝ × ℝ) '' δ ⊆ Δ)
    {H : Set (ℝ × ℝ)} (hH : H.Countable)
    (hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) H)
    (x : cantorSet) {l r c d : ℝ} (hl : l < (x : ℝ)) (hr : (x : ℝ) < r)
    (hc : -1 ≤ c) (hcd : c < d) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    ∃ (p : carrier) (J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' δ)),
      p.val ∈ B ∧ (∀ i, p.val ∉ (history i).curve) ∧
        (∀ q ∈ D, p ∉ composant q) ∧ Disjoint J.curve (insert p.val H) ∧
        J.curve ⊆ Ioo l r ×ˢ Ioo c d := by
  obtain ⟨p, hpB, hpJ, hpD⟩ :=
    exists_fresh_point_of_localCurves hBc hBp hBs hBΔ history hD
  have hdis : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) (insert p.val H) := by
    apply disjoint_left.mpr
    intro q hq hqH
    rcases hqH with rfl | hqH
    · exact hBΔ.notMem_of_mem_left hpB (hδΔ hq)
    · exact hδH.notMem_of_mem_left hq hqH
  obtain ⟨J, hJH, hJr⟩ := exists_localCurve hδc (hH.insert p.val) hdis x hl hr hc hcd hd hδ
  exact ⟨p, J, hpB, hpJ, hpD, hJH, hJr⟩

end TopologyByExample.MillerPlane

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerCHRecursion
section _Consolidated_004

/-!
# The CH transfinite recursion for Miller's biconnected set

Under the continuum hypothesis, we enumerate both the closed connected planar
separators of `MillerPlane.carrier` disjoint from a fixed countable dense seed
and the locally dense trace subsets of that seed along `OmegaOne`. A simultaneous
transfinite recursion using `MillerPlane.exists_stage_extension` selects a fresh
point in each separator (in pairwise distinct composants and avoiding all earlier
curves) together with a local curve whose trace in the final set is contained in
the corresponding trace subset.

The resulting planar subspace is dense in `carrier`, meets every composant
countably, is connected by the global connected-separator criterion, has a
non-two-colourable family of separating curves (hence is biconnected), has no
dispersion point, and is not completely metrizable.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MillerCH

open MillerPlane

/-- A fixed countable dense seed in the planar Miller continuum. -/
def seed : Set carrier :=
  (TopologicalSpace.exists_countable_dense carrier).choose

/-- The fixed seed is countable. -/
theorem seed_countable : seed.Countable :=
  (TopologicalSpace.exists_countable_dense carrier).choose_spec.1

/-- The fixed seed is dense in the planar continuum. -/
theorem seed_dense : Dense seed :=
  (TopologicalSpace.exists_countable_dense carrier).choose_spec.2

/-- The image of the fixed seed in the ambient plane. -/
def seedPlane : Set (ℝ × ℝ) :=
  (Subtype.val : carrier → ℝ × ℝ) '' seed

/-- The ambient plane image of the seed is countable. -/
theorem seedPlane_countable : seedPlane.Countable :=
  seed_countable.image Subtype.val

/-- Closed connected planar sets whose trace separates the carrier and that miss the seed. -/
def GoodSeparator : Type :=
  {B : Set (ℝ × ℝ) // IsClosed B ∧ IsPreconnected B ∧
    MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B) ∧
    Disjoint B seedPlane}

/-- A horizontal line missing the countable seed provides a good separator. -/
theorem nonempty_goodSeparator : Nonempty GoodSeparator := by
  have hcnt : (Prod.snd '' seedPlane).Countable := seedPlane_countable.image Prod.snd
  obtain ⟨y₀, hy₀_not, hy₀_mem⟩ := (hcnt.dense_compl (𝕜 := ℝ)).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr (by norm_num : (-1 : ℝ) < 1))
  let B : Set (ℝ × ℝ) := {p : ℝ × ℝ | p.2 = y₀}
  have hBc : IsClosed B := isClosed_eq continuous_snd continuous_const
  have hBp : IsPreconnected B := by
    have hrange : range (fun x : ℝ ↦ (x, y₀)) = B := by
      ext ⟨x, y⟩
      simp [B, eq_comm]
    rw [← hrange, ← image_univ]
    exact isPreconnected_univ.image _ (continuous_id.prodMk continuous_const).continuousOn
  have hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B) := by
    refine ⟨{p : carrier | p.val.2 < y₀}, {p : carrier | y₀ < p.val.2},
      isOpen_Iio.preimage (continuous_snd.comp continuous_subtypeVal),
      isOpen_Ioi.preimage (continuous_snd.comp continuous_subtypeVal),
      disjoint_left.mpr (fun p (h1 : p.val.2 < y₀) (h2 : y₀ < p.val.2) ↦ not_lt_of_gt h1 h2),
      ⟨verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨-1, by norm_num⟩, hy₀_mem.1⟩,
      ⟨verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨1, by norm_num⟩, hy₀_mem.2⟩, ?_⟩
    ext p
    simp only [mem_union, mem_ofPred_eq, mem_compl_iff, mem_preimage, B]
    exact ne_iff_lt_or_gt.symm
  have hBdis : Disjoint B seedPlane := by
    rw [disjoint_left]
    intro p hpB hpS
    exact hy₀_not ⟨p, hpS, hpB⟩
  exact ⟨⟨B, hBc, hBp, hBs, hBdis⟩⟩

/-- There are at most continuum many closed planar sets, hence at most continuum many
good separators. -/
theorem cardinal_goodSeparator : #GoodSeparator ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis (ℝ × ℝ)
  have : Countable B := hBc.to_subtype
  let code : GoodSeparator → Set B := fun F ↦ {b | (b : Set (ℝ × ℝ)) ⊆ F.valᶜ}
  have hi : Function.Injective code := by
    intro F G he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff F.property.1.isOpen_compl G.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #GoodSeparator ≤ #(Set B) := Cardinal.mk_le_of_injective hi
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Under CH, the good separators admit an `OmegaOne`-indexed enumeration. -/
theorem exists_separator_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ enumSep : OmegaOne → GoodSeparator, Function.Surjective enumSep := by
  have := nonempty_goodSeparator
  have hc : #GoodSeparator ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_goodSeparator
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- A subset of the carrier is locally dense in some strip rectangle meeting a Cantor fibre. -/
def IsLocallyDenseInStrip (δ : Set carrier) : Prop :=
  ∃ (x : cantorSet) (l r c d : ℝ), l < (x : ℝ) ∧ (x : ℝ) < r ∧
    -1 ≤ c ∧ c < d ∧ d ≤ 1 ∧
    ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ

/-- Trace subsets of the fixed seed that are locally dense in some strip rectangle. -/
def GoodTrace : Type :=
  {δ : Set carrier // δ ⊆ seed ∧ IsLocallyDenseInStrip δ}

/-- The whole seed is a good trace. -/
theorem nonempty_goodTrace : Nonempty GoodTrace := by
  refine ⟨⟨seed, Subset.rfl, ⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · intro p _
    exact seed_dense p

/-- There are at most continuum many good trace subsets of the countable seed. -/
theorem cardinal_goodTrace : #GoodTrace ≤ 𝔠 := by
  have : Countable seed := seed_countable.to_subtype
  let code : GoodTrace → Set seed := fun δ ↦ (Subtype.val : seed → carrier) ⁻¹' δ.val
  have hi : Function.Injective code := by
    intro δ₁ δ₂ he
    apply Subtype.ext
    ext p
    constructor
    · intro hp
      have hmem : (⟨p, δ₁.property.1 hp⟩ : seed) ∈ code δ₁ := hp
      rw [he] at hmem
      exact hmem
    · intro hp
      have hmem : (⟨p, δ₂.property.1 hp⟩ : seed) ∈ code δ₂ := hp
      rw [← he] at hmem
      exact hmem
  calc
    #GoodTrace ≤ #(Set seed) := Cardinal.mk_le_of_injective hi
    _ = 2 ^ #seed := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- Under CH, the good trace subsets admit an `OmegaOne`-indexed enumeration. -/
theorem exists_trace_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ enumTrace : OmegaOne → GoodTrace, Function.Surjective enumTrace := by
  have := nonempty_goodTrace
  have hc : #GoodTrace ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_goodTrace
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Output of one stage of the simultaneous CH recursion. -/
structure StagePair where
  /-- The fresh point chosen in the stage's separator. -/
  point : carrier
  /-- The local curve chosen for the stage's trace subset, promoted to `seedPlane`. -/
  curve : LocalCurve seedPlane
  /-- The chosen point lies outside the fixed seed. -/
  point_notMem_seed : point ∉ seed

/-- One transfinite stage selects a fresh point and a curve avoiding all earlier
points and the complement of the stage's trace subset inside the seed. -/
theorem exists_stage_step (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (a : OmegaOne)
    (old : ∀ b, b < a → StagePair) :
    ∃ out : StagePair,
      out.point.val ∈ (enumSep a).val ∧
      (∀ b (hb : b < a), out.point.val ∉ (old b hb).curve.curve) ∧
      (∀ b (hb : b < a), out.point ∉ composant (old b hb).point) ∧
      Disjoint out.curve.curve (insert out.point.val
        ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
          range (fun b : Iio a ↦ (old b.val b.property).point.val))) := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let B := enumSep a
  let δ := enumTrace a
  let history : Iio a → LocalCurve seedPlane := fun b ↦ (old b.val b.property).curve
  let D : Set carrier := range (fun b : Iio a ↦ (old b.val b.property).point)
  have hD : D.Countable := countable_range _
  have hδc : δ.val.Countable := seed_countable.mono δ.property.1
  have hδΔ : (Subtype.val : carrier → ℝ × ℝ) '' δ.val ⊆ seedPlane := image_mono δ.property.1
  let H : Set (ℝ × ℝ) :=
    (Subtype.val : carrier → ℝ × ℝ) '' (seed \ δ.val) ∪
      range (fun b : Iio a ↦ (old b.val b.property).point.val)
  have hH : H.Countable :=
    ((seed_countable.mono sdiff_subset).image _).union (countable_range _)
  have hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ.val) H := by
    rw [disjoint_left]
    rintro _ ⟨q, hqδ, rfl⟩ (⟨r, ⟨_, hrnot⟩, hreq⟩ | ⟨b, hbeq⟩)
    · exact hrnot (Subtype.val_injective hreq ▸ hqδ)
    · exact (old b.val b.property).point_notMem_seed
        (Subtype.val_injective hbeq ▸ δ.property.1 hqδ)
  obtain ⟨x, l, r, c, d, hl, hr, hc, hcd, hd, hδdense⟩ := δ.property.2
  obtain ⟨p, J, hpB, hpJ, hpD, hJH, _⟩ :=
    exists_stage_extension B.property.1 B.property.2.1 B.property.2.2.1 B.property.2.2.2
      history hD hδc hδΔ hH hδH x hl hr hc hcd hd hδdense
  have hp_notMem_seed : p ∉ seed := by
    intro hpS
    exact B.property.2.2.2.notMem_of_mem_left hpB (mem_image_of_mem _ hpS)
  refine ⟨⟨p, J.mono hδΔ, hp_notMem_seed⟩, hpB, ?_, ?_, ?_⟩
  · intro b hb
    exact hpJ ⟨b, hb⟩
  · intro b hb
    exact hpD (old b hb).point ⟨⟨b, hb⟩, rfl⟩
  · simpa only [LocalCurve.curve_mono] using hJH

/-- The transfinite sequence of selected points and local curves. -/
def stages (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace) :
    OmegaOne → StagePair :=
  wellFounded_lt.fix fun a old ↦ (exists_stage_step enumSep enumTrace a old).choose

/-- Specification of the transfinite sequence at every countable ordinal stage. -/
theorem stages_spec (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace)
    (a : OmegaOne) :
    (stages enumSep enumTrace a).point.val ∈ (enumSep a).val ∧
      (∀ b < a, (stages enumSep enumTrace a).point.val ∉
        (stages enumSep enumTrace b).curve.curve) ∧
      (∀ b < a, (stages enumSep enumTrace a).point ∉
        composant (stages enumSep enumTrace b).point) ∧
      Disjoint (stages enumSep enumTrace a).curve.curve
        (insert (stages enumSep enumTrace a).point.val
          ((Subtype.val : carrier → ℝ × ℝ) '' (seed \ (enumTrace a).val) ∪
            range (fun b : Iio a ↦ (stages enumSep enumTrace b.val).point.val))) := by
  rw [stages, WellFounded.fix_eq]
  exact (exists_stage_step enumSep enumTrace a (fun b _ ↦ stages enumSep enumTrace b)).choose_spec

/-- The Miller subset built from fixed enumerations of separators and trace subsets. -/
def millerSetOf (enumSep : OmegaOne → GoodSeparator) (enumTrace : OmegaOne → GoodTrace) :
    Set carrier :=
  seed ∪ range (fun a ↦ (stages enumSep enumTrace a).point)

/-- The selected stage points are pairwise distinct. -/
theorem stages_point_injective (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) :
    Function.Injective (fun a ↦ (stages enumSep enumTrace a).point) := by
  intro a b he
  dsimp only at he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim ((stages_spec enumSep enumTrace b).2.2.1 a h
      (he ▸ mem_composant_self _))
  · exact h
  · exact False.elim ((stages_spec enumSep enumTrace a).2.2.1 b h
      (he.symm ▸ mem_composant_self _))

/-- The constructed subset is dense in the planar continuum. -/
theorem dense_millerSetOf (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) :
    Dense (millerSetOf enumSep enumTrace) :=
  seed_dense.mono subset_union_left

/-- The constructed subset is nontrivial (in fact uncountable). -/
theorem nontrivial_millerSetOf (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) :
    Nontrivial (millerSetOf enumSep enumTrace) := by
  have hunc : ¬Countable (millerSetOf enumSep enumTrace) := by
    intro hcnt
    let f : OmegaOne → millerSetOf enumSep enumTrace :=
      fun a ↦ ⟨(stages enumSep enumTrace a).point, Or.inr (mem_range_self a)⟩
    have hf : Function.Injective f := fun a b h ↦
      stages_point_injective enumSep enumTrace (congrArg Subtype.val h)
    have hO : Countable OmegaOne := Function.Injective.countable hf
    have hlt : aleph0 < #OmegaOne := by
      rw [OrdinalCardinalities.omegaOne]
      exact aleph0_lt_aleph_one
    exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hO)
  by_contra h
  have : Subsingleton (millerSetOf enumSep enumTrace) := not_nontrivial_iff_subsingleton.mp h
  exact hunc inferInstance

/-- The constructed subset meets every composant of the planar continuum in a countable set. -/
theorem countable_composant_inter_millerSetOf (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (q : carrier) :
    (millerSetOf enumSep enumTrace ∩ composant q).Countable := by
  rw [millerSetOf, union_inter_distrib_right]
  refine (seed_countable.mono inter_subset_left).union ?_
  apply Set.Subsingleton.countable
  rintro p₁ ⟨⟨a, rfl⟩, hp₁⟩ p₂ ⟨⟨b, rfl⟩, hp₂⟩
  rcases lt_trichotomy a b with h | rfl | h
  · exact False.elim ((stages_spec enumSep enumTrace b).2.2.1 a h
      (indecomposable_carrier.mem_composant_trans (mem_composant_symm hp₁) hp₂))
  · rfl
  · exact False.elim ((stages_spec enumSep enumTrace a).2.2.1 b h
      (indecomposable_carrier.mem_composant_trans (mem_composant_symm hp₂) hp₁))

/-- Surjectivity of the separator enumeration makes the constructed subset connected. -/
theorem isPreconnected_millerSetOf (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (hSep : Function.Surjective enumSep) :
    IsPreconnected (millerSetOf enumSep enumTrace) := by
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B seedPlane
  · obtain ⟨a, ha⟩ := hSep ⟨B, hBc, hBp, hBs, hdis⟩
    have hpB : (stages enumSep enumTrace a).point.val ∈ B := by
      have h := (stages_spec enumSep enumTrace a).1
      rwa [ha] at h
    exact ⟨(stages enumSep enumTrace a).point, Or.inr (mem_range_self a), hpB⟩
  · rw [not_disjoint_iff] at hdis
    obtain ⟨_, hpB, p, hpS, rfl⟩ := hdis
    exact ⟨p, Or.inl hpS, hpB⟩

/-- Every point of the constructed set lying on the `a`-th curve belongs to the `a`-th trace. -/
theorem mem_trace_of_mem_curve (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace) (a : OmegaOne) {p : carrier}
    (hpM : p ∈ millerSetOf enumSep enumTrace)
    (hpJ : p.val ∈ (stages enumSep enumTrace a).curve.curve) :
    p ∈ (enumTrace a).val := by
  have hdis := (stages_spec enumSep enumTrace a).2.2.2
  rcases hpM with hpS | ⟨b, rfl⟩
  · by_contra hpnot
    exact hdis.notMem_of_mem_left hpJ (Or.inr (Or.inl (mem_image_of_mem _ ⟨hpS, hpnot⟩)))
  · rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact False.elim (hdis.notMem_of_mem_left hpJ (Or.inr (Or.inr ⟨⟨b, hlt⟩, rfl⟩)))
    · exact False.elim (hdis.notMem_of_mem_left hpJ (Or.inl rfl))
    · exact False.elim ((stages_spec enumSep enumTrace b).2.1 a hgt hpJ)

/-- Any two-colouring of the seed has at least one colour locally dense in a strip rectangle. -/
theorem exists_locallyDense_of_seed_partition (D₁ : Set carrier) (hD₁ : D₁ ⊆ seed) :
    IsLocallyDenseInStrip D₁ ∨ IsLocallyDenseInStrip (seed \ D₁) := by
  have hunion : closure D₁ ∪ closure (seed \ D₁) = Set.univ := by
    rw [← closure_union, union_sdiff_cancel hD₁, seed_dense.closure_eq]
  let W : Set carrier := {p : carrier | p.val.2 ∈ Ioo (-1 : ℝ) 1}
  have hWopen : IsOpen W :=
    isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal)
  by_cases hW : W ⊆ closure D₁
  · left
    refine ⟨⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1, by norm_num, by norm_num, by norm_num,
      by norm_num, by norm_num, fun p hp ↦ hW hp.2⟩
  · right
    obtain ⟨q, hqW, hqnot⟩ := not_subset.mp hW
    have hVopen : IsOpen (W \ closure D₁) := hWopen.sdiff isClosed_closure
    obtain ⟨O, hOopen, hOeq⟩ := isOpen_induced_iff.mp hVopen
    have hqO : q.val ∈ O := by
      have : q ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ ⟨hqW, hqnot⟩
      exact this
    obtain ⟨ε₀, hε₀, hε₀O⟩ := Metric.isOpen_iff.mp hOopen q.val hqO
    set ε : ℝ := min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) / 2
    have hq1 : -1 < q.val.2 := hqW.1
    have hq2 : q.val.2 < 1 := hqW.2
    have hε_pos : 0 < ε := by
      have : 0 < min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) :=
        lt_min hε₀ (lt_min (by linarith) (by linarith))
      dsimp [ε]
      linarith
    have hε_lt : ε < ε₀ := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ ε₀ := min_le_left _ _
      dsimp [ε]
      linarith
    have hε_lo : -1 ≤ q.val.2 - ε := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ q.val.2 - (-1) :=
        (min_le_right _ _).trans (min_le_left _ _)
      dsimp [ε]
      linarith
    have hε_hi : q.val.2 + ε ≤ 1 := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ 1 - q.val.2 :=
        (min_le_right _ _).trans (min_le_right _ _)
      dsimp [ε]
      linarith
    let x : cantorSet := ⟨q.val.1, fst_mem_cantorSet q.property ⟨hq1.le, hq2.le⟩⟩
    refine ⟨x, q.val.1 - ε, q.val.1 + ε, q.val.2 - ε, q.val.2 + ε,
      by dsimp [x]; linarith, by dsimp [x]; linarith, hε_lo, by linarith, hε_hi, ?_⟩
    intro p hp
    have hpball : p.val ∈ Metric.ball q.val ε₀ := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      constructor
      · rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hp.1.1, hp.1.2]
      · rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hp.2.1, hp.2.2]
    have hpV : p ∈ W \ closure D₁ := hOeq ▸ hε₀O hpball
    have hmem : p ∈ closure D₁ ∪ closure (seed \ D₁) := hunion ▸ mem_univ p
    exact hmem.resolve_left hpV.2

/-- The family of constructed curve traces in the final set is separating and lacks property B. -/
theorem biconnected_millerSetOf (enumSep : OmegaOne → GoodSeparator)
    (enumTrace : OmegaOne → GoodTrace)
    (hSep : Function.Surjective enumSep)
    (hTrace : Function.Surjective enumTrace) :
    BiconnectedSpace (millerSetOf enumSep enumTrace) ∧
      ¬HasDispersionPoint (millerSetOf enumSep enumTrace) := by
  let M := millerSetOf enumSep enumTrace
  have hMd : Dense M := dense_millerSetOf enumSep enumTrace
  have hMc : IsPreconnected M := isPreconnected_millerSetOf enumSep enumTrace hSep
  have hMcomp : ∀ q : carrier, (M ∩ composant q).Countable :=
    countable_composant_inter_millerSetOf enumSep enumTrace
  have : WidelyConnectedSpace M :=
    widelyConnectedSpace_of_countable_composant_intersections hMc hMcomp
  have : Nontrivial M := nontrivial_millerSetOf enumSep enumTrace
  let sepFamily : Set (Set M) :=
    range fun a : OmegaOne ↦
      (Subtype.val : M → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages enumSep enumTrace a).curve.curve)
  have hsep : ∀ S ∈ sepFamily, MillerTheory.SeparatingSet S := by
    rintro _ ⟨a, rfl⟩
    exact (stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype hMd
  have hnotB : ¬MillerTheory.HasPropertyB sepFamily := by
    rintro ⟨Q, hQ⟩
    let D₁ : Set carrier := {p : carrier | ∃ hp : p ∈ seed, (⟨p, Or.inl hp⟩ : M) ∈ Q}
    have hD₁ : D₁ ⊆ seed := fun _ ⟨hp, _⟩ ↦ hp
    rcases exists_locallyDense_of_seed_partition D₁ hD₁ with hloc₁ | hloc₂
    · obtain ⟨a, ha⟩ := hTrace ⟨D₁, hD₁, hloc₁⟩
      let S : Set M := (Subtype.val : M → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages enumSep enumTrace a).curve.curve)
      obtain ⟨z, hzS, hzQ⟩ := (hQ S ⟨a, rfl⟩).2
      have hzD₁ : z.val ∈ D₁ := by
        have h := mem_trace_of_mem_curve enumSep enumTrace a z.property hzS
        rwa [ha] at h
      obtain ⟨hpS, hpQ⟩ := hzD₁
      have heq : (⟨z.val, Or.inl hpS⟩ : M) = z := Subtype.ext rfl
      exact hzQ (heq ▸ hpQ)
    · obtain ⟨a, ha⟩ := hTrace ⟨seed \ D₁, sdiff_subset, hloc₂⟩
      let S : Set M := (Subtype.val : M → carrier) ⁻¹'
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (stages enumSep enumTrace a).curve.curve)
      obtain ⟨z, hzS, hzQ⟩ := (hQ S ⟨a, rfl⟩).1
      have hzD₂ : z.val ∈ seed \ D₁ := by
        have h := mem_trace_of_mem_curve enumSep enumTrace a z.property hzS
        rwa [ha] at h
      exact hzD₂.2 ⟨hzD₂.1, by simpa using hzQ⟩
  exact MillerTheory.biconnected_no_dispersion sepFamily hsep hnotB

/-- The CH-constructed Miller biconnected subset of `MillerPlane.carrier`. -/
def constructedSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  millerSetOf (exists_separator_enumeration hCH).choose (exists_trace_enumeration hCH).choose

/-- The CH-constructed Miller subset is dense in `carrier`. -/
theorem dense_constructedSet (hCH : continuum.{0} = aleph 1) : Dense (constructedSet hCH) :=
  dense_millerSetOf _ _

/-- The CH-constructed Miller subset meets every composant in a countable set. -/
theorem countable_composant_inter_constructedSet (hCH : continuum.{0} = aleph 1) (q : carrier) :
    (constructedSet hCH ∩ composant q).Countable :=
  countable_composant_inter_millerSetOf _ _ q

/-- The CH-constructed Miller subset is nontrivial. -/
theorem nontrivial_constructedSet (hCH : continuum.{0} = aleph 1) :
    Nontrivial (constructedSet hCH) :=
  nontrivial_millerSetOf _ _

/-- The CH-constructed Miller subset is connected. -/
theorem isPreconnected_constructedSet (hCH : continuum.{0} = aleph 1) :
    IsPreconnected (constructedSet hCH) :=
  isPreconnected_millerSetOf _ _ (exists_separator_enumeration hCH).choose_spec

/-- The CH-constructed Miller subset is widely connected. -/
theorem widelyConnectedSpace_constructedSet (hCH : continuum.{0} = aleph 1) :
    WidelyConnectedSpace (constructedSet hCH) :=
  widelyConnectedSpace_of_countable_composant_intersections
    (isPreconnected_constructedSet hCH) (countable_composant_inter_constructedSet hCH)

/-- The CH-constructed Miller subset is biconnected and has no dispersion point. -/
theorem biconnected_no_dispersion_constructedSet (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (constructedSet hCH) ∧ ¬HasDispersionPoint (constructedSet hCH) :=
  biconnected_millerSetOf _ _ (exists_separator_enumeration hCH).choose_spec
    (exists_trace_enumeration hCH).choose_spec

/-- The CH-constructed Miller subset is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace_constructedSet (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace (constructedSet hCH) :=
  not_isCompletelyMetrizableSpace_of_dense_countable_composant_intersections
    (dense_constructedSet hCH) (countable_composant_inter_constructedSet hCH)

end TopologyByExample.MillerCH

end
end

end _Consolidated_004
