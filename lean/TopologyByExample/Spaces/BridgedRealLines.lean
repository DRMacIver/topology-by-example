/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Set.Card
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.MetricSpace.Basic
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Bridged real lines (alternating lines)

A unified construction `BridgedRealLines ι B leftPt rightPt` starts with a disjoint union
`ι × ℝ` of copies of the real line and adjoins a set `B` of bridge points, where each bridge `b`
joins the left side of `leftPt b` to the right side of `rightPt b`. Every such space is `T₁`,
locally 1-Euclidean, and (whenever `B` is nonempty) non-Hausdorff.

We instantiate three concrete `Type 0` spaces:

1. `DenseBridgedRealLine`: one real line with `2 ^ 𝔠` bridges for every ordered pair of distinct
   rationals. It is `T₁`, non-Hausdorff, locally 1-Euclidean, strongly connected, separable, of
   countable π-weight, and of cardinality `2 ^ 𝔠`.
2. `HugeBridgedRealLines`: `2 ^ (2 ^ 𝔠)` real lines, each densely self-bridged between distinct
   rationals and bridged to a base line. It is `T₁`, non-Hausdorff, locally 1-Euclidean, strongly
   connected, path-connected, not ccc, and of cardinality greater than `2 ^ 𝔠`.
3. `UncountableSumBridgedRealLines`: `ω₁` disjoint copies of the countably densely bridged line.
   It is `T₁`, non-Hausdorff, locally 1-Euclidean, strongly zero-dimensional, meta-Lindelöf, and
   non-separable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample

/-- Disjoint real lines `ι × ℝ` augmented with bridge points `B`, where each bridge `b` joins
a left open ray at `leftPt b` to a right open ray at `rightPt b`. -/
def BridgedRealLines (ι B : Type*) (_leftPt _rightPt : B → ι × ℝ) := (ι × ℝ) ⊕ B

namespace BridgedRealLines

section General

variable {ι B : Type*} {leftPt rightPt : B → ι × ℝ}

/-- Point `(i, x)` on the `i`-th real line. -/
abbrev pt (i : ι) (x : ℝ) : BridgedRealLines ι B leftPt rightPt := Sum.inl (i, x)

/-- Bridge point `b`. -/
abbrev br (b : B) : BridgedRealLines ι B leftPt rightPt := Sum.inr b

/-- Open sets are open on each real line and contain left/right half-open neighbourhoods at every
included bridge point. -/
instance instTopologicalSpace :
    TopologicalSpace (BridgedRealLines ι B leftPt rightPt) where
  IsOpen U :=
    (∀ i : ι, IsOpen {x : ℝ | pt i x ∈ U}) ∧
    (∀ b : B, br b ∈ U →
      ∃ ε : ℝ, 0 < ε ∧
        (∀ x : ℝ, (leftPt b).2 - ε < x → x < (leftPt b).2 → pt (leftPt b).1 x ∈ U) ∧
        (∀ x : ℝ, (rightPt b).2 < x → x < (rightPt b).2 + ε → pt (rightPt b).1 x ∈ U))
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨1, zero_lt_one, fun _ _ _ ↦ trivial,
    fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i ↦ (hU.1 i).inter (hV.1 i), fun b ⟨hbU, hbV⟩ ↦ ?_⟩
    obtain ⟨ε₁, hε₁, hl₁, hr₁⟩ := hU.2 b hbU
    obtain ⟨ε₂, hε₂, hl₂, hr₂⟩ := hV.2 b hbV
    refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun x h1 h2 ↦ ?_, fun x h1 h2 ↦ ?_⟩
    · exact ⟨hl₁ x (by linarith [min_le_left ε₁ ε₂]) h2,
        hl₂ x (by linarith [min_le_right ε₁ ε₂]) h2⟩
    · exact ⟨hr₁ x h1 (by linarith [min_le_left ε₁ ε₂]),
        hr₂ x h1 (by linarith [min_le_right ε₁ ε₂])⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun b hb ↦ ?_⟩
    · have heq : {x : ℝ | pt i x ∈ ⋃₀ S} = ⋃ U ∈ S, {x : ℝ | pt i x ∈ U} := by
        ext x; simp only [mem_ofPred_eq, mem_sUnion, mem_iUnion, exists_prop]
      rw [heq]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1 i
    · obtain ⟨U, hUS, hbU⟩ := hb
      obtain ⟨ε, hε, hl, hr⟩ := (hS U hUS).2 b hbU
      exact ⟨ε, hε, fun x h1 h2 ↦ ⟨U, hUS, hl x h1 h2⟩, fun x h1 h2 ↦ ⟨U, hUS, hr x h1 h2⟩⟩

/-- Every `BridgedRealLines` space is `T₁`. -/
theorem t1Space : T1Space (BridgedRealLines ι B leftPt rightPt) := by
  classical
  refine ⟨fun p ↦ ?_⟩
  rw [← isOpen_compl_iff]
  rcases p with ⟨j, y⟩ | c
  · let S : Set (BridgedRealLines ι B leftPt rightPt) := {pt j y}ᶜ
    change IsOpen S
    refine ⟨fun k ↦ ?_, fun d _ ↦ ?_⟩
    · by_cases hk : k = j
      · subst hk
        have heq : {t : ℝ | pt k t ∈ S} = {y}ᶜ := by
          ext t
          constructor
          · intro ht hty; exact ht (by rw [mem_singleton_iff.mp hty]; rfl)
          · intro ht hEq; exact ht ((Prod.mk.inj (Sum.inl.inj (mem_singleton_iff.mp hEq))).2)
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have heq : {t : ℝ | pt k t ∈ S} = univ := by
          ext t
          exact ⟨fun _ ↦ trivial,
          fun _ hEq ↦ hk (Prod.mk.inj (Sum.inl.inj (mem_singleton_iff.mp hEq))).1⟩
        rw [heq]; exact isOpen_univ
    · let ε₁ : ℝ := if y < (leftPt d).2 then (leftPt d).2 - y else 1
      let ε₂ : ℝ := if (rightPt d).2 < y then y - (rightPt d).2 else 1
      have hε₁ : 0 < ε₁ := by dsimp [ε₁]; split_ifs <;> linarith
      have hε₂ : 0 < ε₂ := by dsimp [ε₂]; split_ifs <;> linarith
      refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun t h1 h2 hEq ↦ ?_, fun t h1 h2 hEq ↦ ?_⟩
      · have hty : t = y := (Prod.mk.inj (Sum.inl.inj (mem_singleton_iff.mp hEq))).2
        subst hty
        have hlt : (leftPt d).2 - ε₁ < t := by linarith [min_le_left ε₁ ε₂]
        by_cases hc : t < (leftPt d).2
        · simp only [ε₁, ite_eq_left hc] at hlt; linarith
        · linarith
      · have hty : t = y := (Prod.mk.inj (Sum.inl.inj (mem_singleton_iff.mp hEq))).2
        subst hty
        have hlt : t < (rightPt d).2 + ε₂ := by linarith [min_le_right ε₁ ε₂]
        by_cases hc : (rightPt d).2 < t
        · simp only [ε₂, ite_eq_left hc] at hlt; linarith
        · linarith
  · let S : Set (BridgedRealLines ι B leftPt rightPt) := {br c}ᶜ
    change IsOpen S
    refine ⟨fun k ↦ ?_, fun _ _ ↦ ?_⟩
    · have heq : {t : ℝ | pt k t ∈ S} = univ := by
        ext t
        exact ⟨fun _ ↦ trivial, fun _ hEq ↦ by cases mem_singleton_iff.mp hEq⟩
      rw [heq]; exact isOpen_univ
    · refine ⟨1, zero_lt_one, fun _ _ _ h ↦ ?_, fun _ _ _ h ↦ ?_⟩
      · have h' := mem_singleton_iff.mp h; cases h'
      · have h' := mem_singleton_iff.mp h; cases h'

/-- Any `BridgedRealLines` space with at least one bridge fails to be Hausdorff. -/
theorem not_t2Space [hB : Nonempty B] : ¬T2Space (BridgedRealLines ι B leftPt rightPt) := by
  intro hT2
  obtain ⟨b⟩ := hB
  have hne : (pt (leftPt b).1 (leftPt b).2 : BridgedRealLines ι B leftPt rightPt) ≠ br b := by
    intro h; cases h
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := @t2_separation _ _ hT2 _ _ hne
  obtain ⟨ε₁, hε₁, hball⟩ := Metric.isOpen_iff.mp (hUo.1 (leftPt b).1) (leftPt b).2 h1
  obtain ⟨ε₂, hε₂, hl, _⟩ := hVo.2 b h2
  let t : ℝ := (leftPt b).2 - min ε₁ ε₂ / 2
  have htU : pt (leftPt b).1 t ∈ U := hball (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    dsimp [t]; constructor <;> linarith [min_le_left ε₁ ε₂, lt_min hε₁ hε₂])
  have htV : pt (leftPt b).1 t ∈ V :=
    hl t (by dsimp [t]; linarith [min_le_right ε₁ ε₂, lt_min hε₁ hε₂])
      (by dsimp [t]; linarith [lt_min hε₁ hε₂])
  exact Set.disjoint_left.mp hdisj htU htV

/-- Every real line embeds openly into `BridgedRealLines`. -/
theorem isOpenEmbedding_line (i : ι) :
    IsOpenEmbedding (pt i : ℝ → BridgedRealLines ι B leftPt rightPt) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ ?_ ?_
  · rw [continuous_def]
    intro U hUo; exact hUo.1 i
  · intro x y h; exact (Prod.mk.inj (Sum.inl.inj h)).2
  · intro W hWo
    refine ⟨fun j ↦ ?_, fun b hb ↦ ?_⟩
    · by_cases hj : j = i
      · subst hj
        have heq : {x : ℝ | pt j x ∈ (pt j : ℝ → BridgedRealLines ι B leftPt rightPt) '' W} =
            W := by
          ext x
          constructor
          · rintro ⟨t, ht, hEq⟩
            exact (Prod.mk.inj (Sum.inl.inj hEq)).2 ▸ ht
          · intro hx; exact ⟨x, hx, rfl⟩
        rw [heq]; exact hWo
      · have heq : {x : ℝ | pt j x ∈ (pt i : ℝ → BridgedRealLines ι B leftPt rightPt) '' W} =
            ∅ := by
          ext x
          constructor
          · rintro ⟨_, _, hEq⟩
            exact hj (Prod.mk.inj (Sum.inl.inj hEq)).1.symm
          · intro h; exact h.elim
        rw [heq]; exact isOpen_empty
    · obtain ⟨_, _, hEq⟩ := hb; cases hEq

set_option linter.longDeclaration false in
/-- Every `BridgedRealLines` space with `leftPt b ≠ rightPt b` is locally 1-Euclidean. -/
theorem locallyOneEuclidean (hne : ∀ b : B, leftPt b ≠ rightPt b) :
    LocalModels.Charts (BridgedRealLines ι B leftPt rightPt) ℝ := by
  classical
  refine ⟨?_⟩
  rintro (⟨i, x⟩ | b)
  · let e : OpenPartialHomeomorph (BridgedRealLines ι B leftPt rightPt) ℝ :=
      { toFun := fun p ↦ match p with | Sum.inl (_, t) => t | Sum.inr _ => 0
        invFun := pt i
        source := range (pt i : ℝ → BridgedRealLines ι B leftPt rightPt)
        target := univ
        map_source' := fun _ _ ↦ trivial
        map_target' := fun t _ ↦ ⟨t, rfl⟩
        left_inv' := by rintro _ ⟨t, rfl⟩; rfl
        right_inv' := fun _ _ ↦ rfl
        open_source := (isOpenEmbedding_line i).isOpen_range
        open_target := isOpen_univ
        continuousOn_toFun := by
          rw [continuousOn_iff_continuous_domRestrict, continuous_def]
          intro W hWo
          rw [isOpen_induced_iff]
          refine ⟨(pt i : ℝ → BridgedRealLines ι B leftPt rightPt) '' W,
            (isOpenEmbedding_line i).isOpenMap _ hWo, ?_⟩
          ext ⟨p, ⟨t, hp⟩⟩
          subst hp
          constructor
          · rintro ⟨s, hs, hEq⟩
            exact (Prod.mk.inj (Sum.inl.inj hEq)).2 ▸ hs
          · intro ht; exact ⟨t, ht, rfl⟩
        continuousOn_invFun := (isOpenEmbedding_line i).continuous.continuousOn }
    exact ⟨e, ⟨x, rfl⟩⟩
  · let a₁ := (leftPt b).2
    let i₁ := (leftPt b).1
    let a₂ := (rightPt b).2
    let i₂ := (rightPt b).1
    let δ : ℝ := if i₁ = i₂ then |a₁ - a₂| / 2 else 1
    have hδ : 0 < δ := by
      dsimp [δ]
      split_ifs with hi
      · have hne2 : a₁ ≠ a₂ := fun ha ↦ hne b (Prod.ext hi ha)
        exact half_pos (abs_pos.mpr (sub_ne_zero.mpr hne2))
      · exact zero_lt_one
    have hdisj_sides : ∀ x y : ℝ, a₁ - δ < x → x < a₁ → a₂ < y → y < a₂ + δ →
        (i₁, x) ≠ (i₂, y) := by
      intro x y hx1 hx2 hy1 hy2 hEq
      have hi : i₁ = i₂ := (Prod.mk.inj hEq).1
      have hxy : x = y := (Prod.mk.inj hEq).2
      have hδeq : δ = |a₁ - a₂| / 2 := ite_eq_left hi
      rw [hxy] at hx1 hx2
      have : |a₁ - a₂| < 2 * δ := by
        rcases le_or_gt a₁ a₂ with hle | hgt
        · rw [abs_of_nonpos (by linarith)]; linarith
        · rw [abs_of_pos (by linarith)]; linarith
      linarith
    let src : Set (BridgedRealLines ι B leftPt rightPt) :=
      {br b} ∪ (pt i₁ : ℝ → BridgedRealLines ι B leftPt rightPt) '' Ioo (a₁ - δ) a₁ ∪
        (pt i₂ : ℝ → BridgedRealLines ι B leftPt rightPt) '' Ioo a₂ (a₂ + δ)
    have hsrc_open : IsOpen src := by
      refine ⟨fun j ↦ ?_, fun d hd ↦ ?_⟩
      · have heq : {x : ℝ | pt j x ∈ src} =
            (if j = i₁ then Ioo (a₁ - δ) a₁ else ∅) ∪
            (if j = i₂ then Ioo a₂ (a₂ + δ) else ∅) := by
          ext x
          simp only [src, mem_ofPred_eq, mem_union, pt, br]
          constructor
          · rintro ((h0 | ⟨t, ht, hEq⟩) | ⟨t, ht, hEq⟩)
            · cases h0
            · have ⟨hj, hx⟩ := Prod.mk.inj (Sum.inl.inj hEq)
              left; simp [hj.symm, hx.symm, ht]
            · have ⟨hj, hx⟩ := Prod.mk.inj (Sum.inl.inj hEq)
              right; simp [hj.symm, hx.symm, ht]
          · rintro (h1 | h2)
            · split_ifs at h1 with hj
              · exact Or.inl (Or.inr ⟨x, h1, by subst hj; rfl⟩)
              · exact h1.elim
            · split_ifs at h2 with hj
              · exact Or.inr ⟨x, h2, by subst hj; rfl⟩
              · exact h2.elim
        rw [heq]
        refine IsOpen.union ?_ ?_ <;> (split_ifs <;> first | exact isOpen_Ioo | exact isOpen_empty)
      · have hdb : d = b := by
          rcases hd with (h | ⟨_, _, h⟩) | ⟨_, _, h⟩
          · exact Sum.inr.inj h
          · cases h
          · cases h
        subst hdb
        exact ⟨δ, hδ, fun x h1 h2 ↦ Or.inl (Or.inr ⟨x, ⟨h1, h2⟩, rfl⟩),
          fun x h1 h2 ↦ Or.inr ⟨x, ⟨h1, h2⟩, rfl⟩⟩
    let toF : BridgedRealLines ι B leftPt rightPt → ℝ := fun p ↦
      match p with
      | Sum.inr _ => 0
      | Sum.inl (j, x) => if j = i₁ ∧ x < a₁ ∧ a₁ - δ < x then x - a₁ else x - a₂
    let invF : ℝ → BridgedRealLines ι B leftPt rightPt := fun t ↦
      if t < 0 then pt i₁ (a₁ + t)
      else if t = 0 then br b
      else pt i₂ (a₂ + t)
    let e : OpenPartialHomeomorph (BridgedRealLines ι B leftPt rightPt) ℝ :=
      { toFun := toF
        invFun := invF
        source := src
        target := Ioo (-δ) δ
        map_source' := by
          rintro p ((rfl | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩)
          · simp [toF, hδ]
          · have : i₁ = i₁ ∧ x < a₁ ∧ a₁ - δ < x := ⟨rfl, hx.2, hx.1⟩
            simp only [toF, ite_eq_left this, mem_Ioo]
            exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
          · have hnot : ¬(i₂ = i₁ ∧ x < a₁ ∧ a₁ - δ < x) := fun ⟨hi, h1, h2⟩ ↦
              hdisj_sides x x h2 h1 hx.1 hx.2 (Prod.ext hi.symm rfl)
            simp only [toF, ite_eq_right hnot, mem_Ioo]
            exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
        map_target' := fun t ht ↦ by
          dsimp only [invF]
          by_cases h1 : t < 0
          · rw [ite_eq_left h1]
            exact Or.inl (Or.inr ⟨a₁ + t, ⟨by linarith [ht.1], by linarith⟩, rfl⟩)
          · rw [ite_eq_right h1]
            by_cases h2 : t = 0
            · rw [ite_eq_left h2]
              exact Or.inl (Or.inl rfl)
            · rw [ite_eq_right h2]
              have hpos : 0 < t := lt_of_le_of_ne (le_of_not_gt h1) (Ne.symm h2)
              exact Or.inr ⟨a₂ + t, ⟨by linarith, by linarith [ht.2]⟩, rfl⟩
        left_inv' := by
          rintro p ((rfl | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩)
          · simp [toF, invF]
          · have hcond : i₁ = i₁ ∧ x < a₁ ∧ a₁ - δ < x := ⟨rfl, hx.2, hx.1⟩
            have hneg : x - a₁ < 0 := by linarith [hx.2]
            change invF (toF (pt i₁ x)) = pt i₁ x
            rw [show toF (pt i₁ x) = x - a₁ from ite_eq_left hcond]
            dsimp only [invF]
            rw [ite_eq_left hneg]
            exact congrArg (pt i₁) (by ring)
          · have hnot : ¬(i₂ = i₁ ∧ x < a₁ ∧ a₁ - δ < x) := fun ⟨hi, h1, h2⟩ ↦
              hdisj_sides x x h2 h1 hx.1 hx.2 (Prod.ext hi.symm rfl)
            change invF (toF (pt i₂ x)) = pt i₂ x
            rw [show toF (pt i₂ x) = x - a₂ from ite_eq_right hnot]
            dsimp only [invF]
            rw [ite_eq_right (show ¬(x - a₂ < 0) by linarith [hx.1]),
              ite_eq_right (show ¬(x - a₂ = 0) by linarith [hx.1])]
            exact congrArg (pt i₂) (by ring)
        right_inv' := fun t ht ↦ by
          dsimp only [invF]
          by_cases h1 : t < 0
          · rw [ite_eq_left h1]
            have hcond : i₁ = i₁ ∧ a₁ + t < a₁ ∧ a₁ - δ < a₁ + t :=
              ⟨rfl, by linarith, by linarith [ht.1]⟩
            simp only [toF, pt, ite_eq_left hcond]; ring
          · rw [ite_eq_right h1]
            by_cases h2 : t = 0
            · rw [ite_eq_left h2]; simp [toF, br, h2]
            · rw [ite_eq_right h2]
              have hpos : 0 < t := lt_of_le_of_ne (le_of_not_gt h1) (Ne.symm h2)
              have hnot : ¬(i₂ = i₁ ∧ a₂ + t < a₁ ∧ a₁ - δ < a₂ + t) := fun ⟨hi, h3, h4⟩ ↦
                hdisj_sides (a₂ + t) (a₂ + t) h4 h3 (by linarith) (by linarith [ht.2])
                  (Prod.ext hi.symm rfl)
              simp only [toF, pt, ite_eq_right hnot]; ring
        open_source := hsrc_open
        open_target := isOpen_Ioo
        continuousOn_toFun := by
          rw [continuousOn_iff_continuous_domRestrict, continuous_def]
          intro W hWo
          rw [isOpen_induced_iff]
          refine ⟨src ∩ toF ⁻¹' W, ⟨fun j ↦ ?_, fun d ⟨hdsrc, hdt⟩ ↦ ?_⟩, ?_⟩
          · have heq : {x : ℝ | pt j x ∈ src ∩ toF ⁻¹' W} =
                (if j = i₁ then Ioo (a₁ - δ) a₁ ∩ (fun x ↦ x - a₁) ⁻¹' W else ∅) ∪
                (if j = i₂ then Ioo a₂ (a₂ + δ) ∩ (fun x ↦ x - a₂) ⁻¹' W else ∅) := by
              ext x; simp only [mem_ofPred_eq, mem_union, pt]
              constructor
              · rintro ⟨(h0 | ⟨t, ht, hEq⟩) | ⟨t, ht, hEq⟩, hxW⟩
                · cases h0
                · have ⟨hj, hx⟩ := Prod.mk.inj (Sum.inl.inj hEq)
                  subst hj hx
                  have hcond : i₁ = i₁ ∧ t < a₁ ∧ a₁ - δ < t := ⟨rfl, ht.2, ht.1⟩
                  left; simp only [ite_true, mem_inter_iff, mem_preimage]
                  refine ⟨ht, ?_⟩
                  change toF (pt i₁ t) ∈ W at hxW
                  rwa [show toF (pt i₁ t) = t - a₁ from ite_eq_left hcond] at hxW
                · have ⟨hj, hx⟩ := Prod.mk.inj (Sum.inl.inj hEq)
                  subst hj hx
                  have hnot : ¬(i₂ = i₁ ∧ t < a₁ ∧ a₁ - δ < t) := fun ⟨hi, h1, h2⟩ ↦
                    hdisj_sides t t h2 h1 ht.1 ht.2 (Prod.ext hi.symm rfl)
                  right; simp only [ite_true, mem_inter_iff, mem_preimage]
                  refine ⟨ht, ?_⟩
                  change toF (pt i₂ t) ∈ W at hxW
                  rwa [show toF (pt i₂ t) = t - a₂ from ite_eq_right hnot] at hxW
              · rintro (h1 | h2)
                · split_ifs at h1 with hj
                  · subst hj
                    have hcond : i₁ = i₁ ∧ x < a₁ ∧ a₁ - δ < x := ⟨rfl, h1.1.2, h1.1.1⟩
                    refine ⟨Or.inl (Or.inr ⟨x, h1.1, rfl⟩), ?_⟩
                    change toF (pt i₁ x) ∈ W
                    rw [show toF (pt i₁ x) = x - a₁ from ite_eq_left hcond]
                    exact h1.2
                  · exact h1.elim
                · split_ifs at h2 with hj
                  · subst hj
                    have hnot : ¬(i₂ = i₁ ∧ x < a₁ ∧ a₁ - δ < x) := fun ⟨hi, h3, h4⟩ ↦
                      hdisj_sides x x h4 h3 h2.1.1 h2.1.2 (Prod.ext hi.symm rfl)
                    refine ⟨Or.inr ⟨x, h2.1, rfl⟩, ?_⟩
                    change toF (pt i₂ x) ∈ W
                    rw [show toF (pt i₂ x) = x - a₂ from ite_eq_right hnot]
                    exact h2.2
                  · exact h2.elim
            rw [heq]
            refine IsOpen.union ?_ ?_ <;> (split_ifs <;> first
              | exact isOpen_Ioo.inter (hWo.preimage (by fun_prop))
              | exact isOpen_empty)
          · have hdb : d = b := by
              rcases hdsrc with (h | ⟨_, _, h⟩) | ⟨_, _, h⟩
              · exact Sum.inr.inj h
              · cases h
              · cases h
            subst hdb
            have h0W : (0 : ℝ) ∈ W := by simpa [toF] using hdt
            obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo 0 h0W
            refine ⟨min ε δ, lt_min hε hδ, fun x h1 h2 ↦ ?_, fun x h1 h2 ↦ ?_⟩
            · have hxI : x ∈ Ioo (a₁ - δ) a₁ := ⟨by linarith [min_le_right ε δ], h2⟩
              have hcond : i₁ = i₁ ∧ x < a₁ ∧ a₁ - δ < x := ⟨rfl, hxI.2, hxI.1⟩
              refine ⟨Or.inl (Or.inr ⟨x, hxI, rfl⟩), ?_⟩
              change toF (pt i₁ x) ∈ W
              rw [show toF (pt i₁ x) = x - a₁ from ite_eq_left hcond]
              exact hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]
                              exact ⟨by linarith [min_le_left ε δ], by linarith⟩)
            · have hxI : x ∈ Ioo a₂ (a₂ + δ) := ⟨h1, by linarith [min_le_right ε δ]⟩
              have hnot : ¬(i₂ = i₁ ∧ x < a₁ ∧ a₁ - δ < x) := fun ⟨hi, h3, h4⟩ ↦
                hdisj_sides x x h4 h3 hxI.1 hxI.2 (Prod.ext hi.symm rfl)
              refine ⟨Or.inr ⟨x, hxI, rfl⟩, ?_⟩
              change toF (pt i₂ x) ∈ W
              rw [show toF (pt i₂ x) = x - a₂ from ite_eq_right hnot]
              exact hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]
                              exact ⟨by linarith, by linarith [min_le_left ε δ]⟩)
          · ext ⟨p, hp⟩; simp
        continuousOn_invFun := by
          rw [continuousOn_iff_continuous_domRestrict, continuous_def]
          intro U hUo
          rw [isOpen_iff_forall_mem_open]
          rintro ⟨t, ht⟩ htU
          change invF t ∈ U at htU
          dsimp only [invF] at htU
          by_cases h1 : t < 0
          · rw [ite_eq_left h1] at htU
            obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo.1 i₁) (a₁ + t) htU
            refine ⟨{s : Ioo (-δ) δ | |s.val - t| < min ε (-t)}, ?_,
              isOpen_lt (by fun_prop) continuous_const, ?_⟩
            · intro s hs
              change |s.val - t| < min ε (-t) at hs
              have hs_neg : s.val < 0 := by linarith [(abs_lt.mp hs).2, min_le_right ε (-t)]
              change invF s.val ∈ U
              simp only [invF, ite_eq_left hs_neg]
              exact hball (by rw [Metric.mem_ball, Real.dist_eq]
                              have hdist : |a₁ + s.val - (a₁ + t)| = |s.val - t| := by ring_nf
                              rw [hdist]
                              exact lt_of_lt_of_le hs (min_le_left ε (-t)))
            · change |t - t| < min ε (-t)
              rw [sub_self, abs_zero]
              exact lt_min hε (by linarith)
          · rw [ite_eq_right h1] at htU
            by_cases h2 : t = 0
            · rw [ite_eq_left h2] at htU
              subst h2
              obtain ⟨ε, hε, hl, hr⟩ := hUo.2 b htU
              refine ⟨{s : Ioo (-δ) δ | |s.val| < ε}, ?_,
                isOpen_lt (by fun_prop) continuous_const, by change |(0 : ℝ)| < ε; simpa using hε⟩
              intro s hs
              change |s.val| < ε at hs
              change invF s.val ∈ U
              dsimp only [invF]
              by_cases hs1 : s.val < 0
              · rw [ite_eq_left hs1]
                exact hl (a₁ + s.val) (by linarith [(abs_lt.mp hs).1]) (by linarith)
              · rw [ite_eq_right hs1]
                by_cases hs2 : s.val = 0
                · rw [ite_eq_left hs2]; exact htU
                · rw [ite_eq_right hs2]
                  have hpos : 0 < s.val := lt_of_le_of_ne (le_of_not_gt hs1) (Ne.symm hs2)
                  exact hr (a₂ + s.val) (by linarith) (by linarith [(abs_lt.mp hs).2])
            · rw [ite_eq_right h2] at htU
              have hpos : 0 < t := lt_of_le_of_ne (le_of_not_gt h1) (Ne.symm h2)
              obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo.1 i₂) (a₂ + t) htU
              refine ⟨{s : Ioo (-δ) δ | |s.val - t| < min ε t}, ?_,
                isOpen_lt (by fun_prop) continuous_const, ?_⟩
              · intro s hs
                change |s.val - t| < min ε t at hs
                have hs_pos : 0 < s.val := by linarith [(abs_lt.mp hs).1, min_le_right ε t]
                change invF s.val ∈ U
                simp only [invF, ite_eq_right (show ¬(s.val < 0) by linarith),
                  ite_eq_right (show ¬(s.val = 0) by linarith)]
                exact hball (by rw [Metric.mem_ball, Real.dist_eq]
                                have hdist : |a₂ + s.val - (a₂ + t)| = |s.val - t| := by ring_nf
                                rw [hdist]
                                exact lt_of_lt_of_le hs (min_le_left ε t))
              · change |t - t| < min ε t
                rw [sub_self, abs_zero]
                exact lt_min hε hpos }
    exact ⟨e, Or.inl (Or.inl rfl)⟩

/-- If every ordered pair of distinct rationals on line `i` is joined by a bridge, then every
continuous real-valued function is constant on line `i`. -/
theorem constant_on_line_of_dense_bridges
    (i : ι) (hbr : ∀ q₁ q₂ : ℚ, q₁ ≠ q₂ →
      ∃ b : B, leftPt b = (i, (q₁ : ℝ)) ∧ rightPt b = (i, (q₂ : ℝ)))
    (f : BridgedRealLines ι B leftPt rightPt → ℝ) (hf : Continuous f) :
    ∀ x y : ℝ, f (pt i x) = f (pt i y) := by
  have hline_cont : Continuous (fun x : ℝ ↦ f (pt i x)) :=
    hf.comp (isOpenEmbedding_line i).continuous
  have hrat_eq : ∀ q₁ q₂ : ℚ, f (pt i q₁) = f (pt i q₂) := by
    intro q₁ q₂
    by_cases hq : q₁ = q₂
    · subst hq; rfl
    · obtain ⟨b, hl, hr⟩ := hbr q₁ q₂ hq
      have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop
          (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
      have hcl : ∀ (z c : ℝ),
          Tendsto (fun n : ℕ ↦ pt i (z + c / ((n : ℝ) + 1)) :
            ℕ → BridgedRealLines ι B leftPt rightPt) atTop (𝓝 (pt i z)) := fun z c ↦ by
        refine (isOpenEmbedding_line i).continuous.continuousAt.tendsto.comp ?_
        have hc : Tendsto (fun n : ℕ ↦ c / ((n : ℝ) + 1)) atTop (𝓝 0) :=
          tendsto_const_nhds.div_atTop
            (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
        simpa using (tendsto_const_nhds (x := z)).add hc
      have hleft_b : Tendsto (fun n : ℕ ↦ f (pt i ((q₁ : ℝ) - 1 / ((n : ℝ) + 1))))
          atTop (𝓝 (f (br b))) := by
        refine hf.continuousAt.tendsto.comp ?_
        rw [tendsto_nhds]
        intro U hUo hbU
        obtain ⟨δ, hδ, hbl, _⟩ := hUo.2 b hbU
        filter_upwards [h0.eventually (gt_mem_nhds hδ)] with n hn
        rw [hl] at hbl
        exact hbl ((q₁ : ℝ) - 1 / ((n : ℝ) + 1)) (by linarith) (by
          have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
          linarith)
      have hright_b : Tendsto (fun n : ℕ ↦ f (pt i ((q₂ : ℝ) + 1 / ((n : ℝ) + 1))))
          atTop (𝓝 (f (br b))) := by
        refine hf.continuousAt.tendsto.comp ?_
        rw [tendsto_nhds]
        intro U hUo hbU
        obtain ⟨δ, hδ, _, hbr_u⟩ := hUo.2 b hbU
        filter_upwards [h0.eventually (gt_mem_nhds hδ)] with n hn
        rw [hr] at hbr_u
        exact hbr_u ((q₂ : ℝ) + 1 / ((n : ℝ) + 1)) (by
          have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
          linarith) (by linarith)
      have h1 : f (pt i q₁) = f (br b) := by
        have hcomp : Tendsto (fun n : ℕ ↦ f (pt i ((q₁ : ℝ) - 1 / ((n : ℝ) + 1))))
            atTop (𝓝 (f (pt i q₁))) := by
          simpa [Function.comp_def, sub_eq_add_neg, neg_div] using
            (hf.continuousAt (x := pt i q₁)).tendsto.comp (hcl q₁ (-1))
        exact tendsto_nhds_unique hcomp hleft_b
      have h2 : f (pt i q₂) = f (br b) := by
        have hcomp : Tendsto (fun n : ℕ ↦ f (pt i ((q₂ : ℝ) + 1 / ((n : ℝ) + 1))))
            atTop (𝓝 (f (pt i q₂))) :=
          (hf.continuousAt (x := pt i q₂)).tendsto.comp (hcl q₂ 1)
        exact tendsto_nhds_unique hcomp hright_b
      exact h1.trans h2.symm
  intro x y
  have hconst : ∀ z : ℝ, f (pt i z) = f (pt i (0 : ℚ)) := fun z ↦ by
    have hcl : z ∈ closure (range ((↑) : ℚ → ℝ)) := Rat.denseRange_cast z
    exact closure_minimal (fun r hr ↦ by obtain ⟨q, rfl⟩ := hr; exact hrat_eq q 0)
      (isClosed_eq hline_cont continuous_const) hcl
  exact (hconst x).trans (hconst y).symm

/-- Every bridge point lies in the closure of `leftPt b`, so any continuous real function equals
`f (pt (leftPt b).1 (leftPt b).2)` at `br b`. -/
theorem eq_leftPt_of_continuous
    (f : BridgedRealLines ι B leftPt rightPt → ℝ) (hf : Continuous f) (b : B) :
    f (br b) = f (pt (leftPt b).1 (leftPt b).2) := by
  have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  have hleft_b : Tendsto (fun n : ℕ ↦ f (pt (leftPt b).1 ((leftPt b).2 - 1 / ((n : ℝ) + 1))))
      atTop (𝓝 (f (br b))) := by
    refine hf.continuousAt.tendsto.comp ?_
    rw [tendsto_nhds]
    intro U hUo hbU
    obtain ⟨δ, hδ, hbl, _⟩ := hUo.2 b hbU
    filter_upwards [h0.eventually (gt_mem_nhds hδ)] with n hn
    exact hbl ((leftPt b).2 - 1 / ((n : ℝ) + 1)) (by linarith) (by
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith)
  have hleft_l : Tendsto (fun n : ℕ ↦ f (pt (leftPt b).1 ((leftPt b).2 - 1 / ((n : ℝ) + 1))))
      atTop (𝓝 (f (pt (leftPt b).1 (leftPt b).2))) := by
    have hg : Continuous (fun x : ℝ ↦ f (pt (leftPt b).1 x)) :=
      hf.comp (isOpenEmbedding_line (leftPt b).1).continuous
    refine hg.continuousAt.tendsto.comp ?_
    simpa using (tendsto_const_nhds (x := (leftPt b).2)).sub h0
  exact tendsto_nhds_unique hleft_b hleft_l

end General

/-! ### 1. `DenseBridgedRealLine` (`denseglue` & `gluepower`) -/

namespace DenseBridgedRealLine

/-- Bridge index set for `DenseBridgedRealLine`. -/
abbrev Bridge : Type := {p : ℚ × ℚ // p.1 ≠ p.2} × Set ℝ

/-- Left attachment point of a bridge in `DenseBridgedRealLine`. -/
def lp (b : Bridge) : Unit × ℝ := ((), b.1.val.1)
/-- Right attachment point of a bridge in `DenseBridgedRealLine`. -/
def rp (b : Bridge) : Unit × ℝ := ((), b.1.val.2)

/-- One real line with `2 ^ 𝔠` bridges for every ordered pair of distinct rationals. -/
abbrev Space : Type := BridgedRealLines Unit Bridge lp rp

theorem nonempty : Nonempty Space := ⟨pt () 0⟩

theorem nontrivial : Nontrivial Space := ⟨pt () 0, pt () 1, fun h ↦ by
  have := (Prod.mk.inj (Sum.inl.inj h)).2; norm_num at this⟩

theorem t1Space : T1Space Space := BridgedRealLines.t1Space

theorem not_t2Space : ¬T2Space Space := by
  have : Nonempty Bridge := ⟨(⟨(0, 1), by norm_num⟩, ∅)⟩
  exact BridgedRealLines.not_t2Space

theorem locallyOneEuclidean : LocalModels.Charts Space ℝ :=
  BridgedRealLines.locallyOneEuclidean fun b h ↦ b.1.property (by
    have := (Prod.mk.inj h).2; exact_mod_cast this)

theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  have hline : ∀ x y : ℝ, f (pt () x) = f (pt () y) :=
    BridgedRealLines.constant_on_line_of_dense_bridges ()
      (fun q₁ q₂ hq ↦ ⟨(⟨(q₁, q₂), hq⟩, ∅), rfl, rfl⟩) f f.continuous
  have hval : ∀ p : Space, f p = f (pt () 0) := by
    rintro (⟨⟨⟩, x⟩ | b)
    · exact hline x 0
    · rw [BridgedRealLines.eq_leftPt_of_continuous f f.continuous b]
      exact hline b.1.val.1 0
  intro p q; exact (hval p).trans (hval q).symm

theorem separableSpace : SeparableSpace Space := by
  refine ⟨⟨(fun q : ℚ ↦ (pt () q : Space)) '' univ, countable_univ.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U hUo ⟨p, hpU⟩
  rcases p with ⟨⟨⟩, x⟩ | b
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo.1 ()) x hpU
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x - ε < x + ε by linarith)
    exact ⟨pt () q,
      hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]; exact ⟨by linarith, by linarith⟩),
      ⟨q, trivial, rfl⟩⟩
  · obtain ⟨ε, hε, hl, _⟩ := hUo.2 b hpU
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show (b.1.val.1 : ℝ) - ε < b.1.val.1 by linarith)
    exact ⟨pt () q, hl q h1 h2, ⟨q, trivial, rfl⟩⟩

theorem countablePiWeight : CountablePiWeight Space := by
  let B : Set (Set Space) :=
    (fun p : ℚ × ℚ ↦ (pt () : ℝ → Space) '' Ioo (p.1 : ℝ) p.2) '' {p : ℚ × ℚ | p.1 < p.2}
  refine ⟨⟨B, ⟨?_, ?_⟩, (Set.to_countable _).image _⟩⟩
  · rintro _ ⟨⟨q₁, q₂⟩, hq, rfl⟩
    have hlt : (q₁ : ℝ) < q₂ := by exact_mod_cast hq
    exact ⟨(isOpenEmbedding_line ()).isOpenMap _ isOpen_Ioo,
      ⟨pt () (((q₁ : ℝ) + q₂) / 2), ((q₁ : ℝ) + q₂) / 2,
        ⟨by linarith, by linarith⟩, rfl⟩⟩
  · rintro U hUo ⟨p, hpU⟩
    rcases p with ⟨⟨⟩, x⟩ | b
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo.1 ()) x hpU
      obtain ⟨q₁, h1l, h1r⟩ := exists_rat_btwn (show x - ε < x by linarith)
      obtain ⟨q₂, h2l, h2r⟩ := exists_rat_btwn (show x < x + ε by linarith)
      have hq : q₁ < q₂ := by exact_mod_cast h1r.trans h2l
      refine ⟨(pt () : ℝ → Space) '' Ioo (q₁ : ℝ) q₂, ⟨(q₁, q₂), hq, rfl⟩, ?_⟩
      rintro _ ⟨t, ht, rfl⟩
      exact hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]
                      exact ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    · obtain ⟨ε, hε, hl, _⟩ := hUo.2 b hpU
      obtain ⟨q₁, h1l, h1r⟩ := exists_rat_btwn (show (b.1.val.1 : ℝ) - ε < b.1.val.1 by linarith)
      obtain ⟨q₂, h2l, h2r⟩ := exists_rat_btwn (show (q₁ : ℝ) < b.1.val.1 by linarith)
      have hq : q₁ < q₂ := by exact_mod_cast h2l
      refine ⟨(pt () : ℝ → Space) '' Ioo (q₁ : ℝ) q₂, ⟨(q₁, q₂), hq, rfl⟩, ?_⟩
      rintro _ ⟨t, ht, rfl⟩
      exact hl t (by change (b.1.val.1 : ℝ) - ε < t; linarith [h1l, ht.1])
        (by change t < (b.1.val.1 : ℝ); linarith [h2r, ht.2])

theorem cardinality_eq_two_pow_continuum : #Space = 2 ^ 𝔠 := by
  apply le_antisymm
  · have hsum : #Space = #(Unit × ℝ) + #Bridge := by
      change #((Unit × ℝ) ⊕ Bridge) = _
      simp only [Cardinal.mk_sum, Cardinal.lift_id]
    rw [hsum]
    have h1 : #(Unit × ℝ) = 𝔠 := by simp [Cardinal.mk_real]
    have h2 : #Bridge ≤ 2 ^ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_set, Cardinal.mk_real]
      have hq : #{p : ℚ × ℚ // p.1 ≠ p.2} ≤ ℵ₀ := Cardinal.mk_le_aleph0
      have hc : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
        Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
      calc #{p : ℚ × ℚ // p.1 ≠ p.2} * 2 ^ 𝔠
          ≤ ℵ₀ * 2 ^ 𝔠 := mul_le_mul_left hq _
        _ = 2 ^ 𝔠 := by
            rw [Cardinal.mul_eq_max le_rfl hc]
            exact max_eq_right hc
    rw [h1]
    calc 𝔠 + #Bridge ≤ 2 ^ 𝔠 + 2 ^ 𝔠 := add_le_add (Cardinal.cantor 𝔠).le h2
      _ = 2 ^ 𝔠 := Cardinal.add_eq_self (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
  · have hinj : Injective (fun S : Set ℝ ↦ (br (⟨(0, 1), by norm_num⟩, S) : Space)) :=
      fun _ _ h ↦ (Prod.mk.inj (Sum.inr.inj h)).2
    calc (2 : Cardinal.{0}) ^ 𝔠 = #(Set ℝ) := by rw [Cardinal.mk_set, Cardinal.mk_real]
      _ ≤ #Space := Cardinal.mk_le_of_injective hinj

end DenseBridgedRealLine

/-! ### 2. `HugeBridgedRealLines` (`hugeglue`) -/

namespace HugeBridgedRealLines

/-- Line index set of cardinality greater than `2 ^ 𝔠` for `HugeBridgedRealLines`. -/
abbrev ι : Type := SizeTwoGapResolutions.DiscreteSuperContinuum

/-- Chosen base line index in `HugeBridgedRealLines`. -/
noncomputable def baseIdx : ι :=
  let _ : Uncountable ι := SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  Classical.arbitrary ι

/-- Bridge index set for `HugeBridgedRealLines`. -/
abbrev Bridge : Type := (ι × {p : ℚ × ℚ // p.1 ≠ p.2}) ⊕ ι

/-- Left attachment point of a bridge in `HugeBridgedRealLines`. -/
noncomputable def lp : Bridge → ι × ℝ
  | Sum.inl (i, p) => (i, p.val.1)
  | Sum.inr _ => (baseIdx, 0)

/-- Right attachment point of a bridge in `HugeBridgedRealLines`. -/
def rp : Bridge → ι × ℝ
  | Sum.inl (i, p) => (i, p.val.2)
  | Sum.inr i => (i, 1)

/-- `DiscreteSuperContinuum`-many densely bridged real lines joined to a base line. -/
abbrev Space : Type := BridgedRealLines ι Bridge lp rp

theorem nonempty : Nonempty Space := ⟨pt baseIdx 0⟩

theorem nontrivial : Nontrivial Space := ⟨pt baseIdx 0, pt baseIdx 1, fun h ↦ by
  have := (Prod.mk.inj (Sum.inl.inj h)).2; norm_num at this⟩

theorem t1Space : T1Space Space := BridgedRealLines.t1Space

theorem not_t2Space : ¬T2Space Space := by
  have : Nonempty Bridge := ⟨Sum.inr baseIdx⟩
  exact BridgedRealLines.not_t2Space

theorem locallyOneEuclidean : LocalModels.Charts Space ℝ :=
  BridgedRealLines.locallyOneEuclidean fun b h ↦ by
    cases b with
    | inl ip =>
      exact ip.2.property (by have := (Prod.mk.inj h).2; exact_mod_cast this)
    | inr i =>
      have := (Prod.mk.inj h).2
      norm_num at this

theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  have hline : ∀ i : ι, ∀ x y : ℝ, f (pt i x) = f (pt i y) := fun i ↦
    BridgedRealLines.constant_on_line_of_dense_bridges i
      (fun q₁ q₂ hq ↦ ⟨Sum.inl (i, ⟨(q₁, q₂), hq⟩), rfl, rfl⟩) f f.continuous
  have hjoin : ∀ i : ι, f (pt i 1) = f (pt baseIdx 0) := fun i ↦ by
    have hleft : f (br (Sum.inr i) : Space) = f (pt baseIdx 0) :=
      BridgedRealLines.eq_leftPt_of_continuous f f.continuous (Sum.inr i)
    have hright : Tendsto (fun n : ℕ ↦ f (pt i ((1 : ℝ) + 1 / ((n : ℝ) + 1))))
        atTop (𝓝 (f (br (Sum.inr i) : Space))) := by
      refine f.continuous.continuousAt.tendsto.comp ?_
      rw [tendsto_nhds]; intro U hUo hbU
      obtain ⟨δ, hδ, _, hbr⟩ := hUo.2 (Sum.inr i) hbU
      filter_upwards [h0.eventually (gt_mem_nhds hδ)] with n hn
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      exact hbr (1 + 1 / ((n : ℝ) + 1))
        (show (1 : ℝ) < 1 + 1 / ((n : ℝ) + 1) by linarith)
        (show 1 + 1 / ((n : ℝ) + 1) < (1 : ℝ) + δ by linarith)
    have hright2 : Tendsto (fun n : ℕ ↦ f (pt i ((1 : ℝ) + 1 / ((n : ℝ) + 1))))
        atTop (𝓝 (f (pt i 1))) := by
      have hg : Continuous (fun x : ℝ ↦ f (pt i x)) :=
        f.continuous.comp (isOpenEmbedding_line i).continuous
      refine hg.continuousAt.tendsto.comp ?_
      simpa using (tendsto_const_nhds (x := (1 : ℝ))).add h0
    exact (tendsto_nhds_unique hright2 hright).trans hleft
  have hval : ∀ p : Space, f p = f (pt baseIdx 0) := by
    rintro (⟨i, x⟩ | b)
    · exact (hline i x 1).trans (hjoin i)
    · rw [BridgedRealLines.eq_leftPt_of_continuous f f.continuous b]
      cases b with
      | inl ip => exact (hline ip.1 ip.2.val.1 1).trans (hjoin ip.1)
      | inr _ => rfl
  intro p q; exact (hval p).trans (hval q).symm

theorem pathConnectedSpace : PathConnectedSpace Space := by
  have hbase_line : ∀ (i : ι) (x y : ℝ), Joined (pt i x : Space) (pt i y) :=
    fun i x y ↦ by
      refine ⟨⟨fun t : unitInterval ↦ pt i ((1 - (t : ℝ)) * x + (t : ℝ) * y),
        (isOpenEmbedding_line i).continuous.comp (by fun_prop)⟩, by simp, by simp⟩
  have hjoin_br : ∀ b : Bridge, Joined (pt (lp b).1 ((lp b).2 - 1) : Space) (br b) := fun b ↦ by
    let g : unitInterval → Space := fun t ↦
      if t.val = 1 then br b else pt (lp b).1 ((lp b).2 - (1 - t.val))
    refine ⟨⟨g, ?_⟩, ?_, ?_⟩
    · rw [continuous_def]; intro U hUo
      rw [isOpen_iff_forall_mem_open]
      intro t htU
      by_cases ht1 : t.val = 1
      · have hbu : br b ∈ U := by
          change g t ∈ U at htU; dsimp only [g] at htU; rwa [ite_eq_left ht1] at htU
        obtain ⟨ε, hε, hl, _⟩ := hUo.2 b hbu
        refine ⟨{s : unitInterval | 1 - ε < s.val}, fun s hs ↦ ?_,
          isOpen_lt continuous_const continuous_subtypeVal, by dsimp; linarith⟩
        change 1 - ε < s.val at hs
        change g s ∈ U; dsimp only [g]
        by_cases hs1 : s.val = 1
        · rw [ite_eq_left hs1]; exact hbu
        · rw [ite_eq_right hs1]
          have hlt : s.val < 1 := lt_of_le_of_ne s.property.2 hs1
          exact hl ((lp b).2 - (1 - s.val)) (by linarith) (by linarith)
      · have hlu : pt (lp b).1 ((lp b).2 - (1 - t.val)) ∈ U := by
          change g t ∈ U at htU; dsimp only [g] at htU; rwa [ite_eq_right ht1] at htU
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo.1 (lp b).1) _ hlu
        have hlt1 : t.val < 1 := lt_of_le_of_ne t.property.2 ht1
        refine ⟨{s : unitInterval | |s.val - t.val| < min ε (1 - t.val)}, fun s hs ↦ ?_,
          isOpen_lt (by fun_prop) continuous_const, ?_⟩
        · change |s.val - t.val| < min ε (1 - t.val) at hs
          have hs1 : s.val < 1 := by linarith [(abs_lt.mp hs).2, min_le_right ε (1 - t.val)]
          change g s ∈ U; simp only [g, ite_eq_right (ne_of_lt hs1)]
          exact hball (by rw [Metric.mem_ball, Real.dist_eq]
                          have hdist : |(lp b).2 - (1 - s.val) - ((lp b).2 - (1 - t.val))| =
                            |s.val - t.val| := by ring_nf
                          rw [hdist]
                          exact lt_of_lt_of_le hs (min_le_left ε (1 - t.val)))
        · change |t.val - t.val| < min ε (1 - t.val)
          rw [sub_self, abs_zero]
          exact lt_min hε (by linarith)
    · dsimp only [g]; rw [ite_eq_right (show ¬(((0 : unitInterval) : ℝ) = 1) by norm_num)]; simp
    · dsimp only [g]; simp
  have hjoin_r : ∀ b : Bridge, Joined (br b : Space) (pt (rp b).1 ((rp b).2 + 1)) := fun b ↦ by
    let g : unitInterval → Space := fun t ↦
      if t.val = 0 then br b else pt (rp b).1 ((rp b).2 + t.val)
    refine ⟨⟨g, ?_⟩, ?_, ?_⟩
    · rw [continuous_def]; intro U hUo
      rw [isOpen_iff_forall_mem_open]
      intro t htU
      by_cases ht0 : t.val = 0
      · have hbu : br b ∈ U := by
          change g t ∈ U at htU; dsimp only [g] at htU; rwa [ite_eq_left ht0] at htU
        obtain ⟨ε, hε, _, hr⟩ := hUo.2 b hbu
        refine ⟨{s : unitInterval | s.val < ε}, fun s hs ↦ ?_,
          isOpen_lt continuous_subtypeVal continuous_const, by dsimp; linarith⟩
        change s.val < ε at hs
        change g s ∈ U; dsimp only [g]
        by_cases hs0 : s.val = 0
        · rw [ite_eq_left hs0]; exact hbu
        · rw [ite_eq_right hs0]
          have hpos : 0 < s.val := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
          exact hr ((rp b).2 + s.val) (by linarith) (by linarith)
      · have hru : pt (rp b).1 ((rp b).2 + t.val) ∈ U := by
          change g t ∈ U at htU; dsimp only [g] at htU; rwa [ite_eq_right ht0] at htU
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hUo.1 (rp b).1) _ hru
        have hpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        refine ⟨{s : unitInterval | |s.val - t.val| < min ε t.val}, fun s hs ↦ ?_,
          isOpen_lt (by fun_prop) continuous_const, ?_⟩
        · change |s.val - t.val| < min ε t.val at hs
          have hs0 : 0 < s.val := by linarith [(abs_lt.mp hs).1, min_le_right ε t.val]
          change g s ∈ U; simp only [g, ite_eq_right (ne_of_gt hs0)]
          exact hball (by rw [Metric.mem_ball, Real.dist_eq]
                          have hdist : |(rp b).2 + s.val - ((rp b).2 + t.val)| =
                            |s.val - t.val| := by ring_nf
                          rw [hdist]
                          exact lt_of_lt_of_le hs (min_le_left ε t.val))
        · change |t.val - t.val| < min ε t.val
          rw [sub_self, abs_zero]
          exact lt_min hε hpos
    · dsimp only [g]; simp
    · dsimp only [g]; rw [ite_eq_right (show ¬(((1 : unitInterval) : ℝ) = 0) by norm_num)]; simp
  have hto_base : ∀ p : Space, Joined p (pt baseIdx 0) := by
    rintro (⟨i, x⟩ | b)
    · exact (hbase_line i x ((rp (Sum.inr i)).2 + 1)).trans
        ((hjoin_r (Sum.inr i)).symm.trans ((hjoin_br (Sum.inr i)).symm.trans
          (hbase_line baseIdx (0 - 1) 0)))
    · have h1 : Joined (br b : Space) (pt (lp b).1 ((lp b).2 - 1)) := (hjoin_br b).symm
      cases b with
      | inl ip =>
        exact h1.trans ((hbase_line ip.1 (ip.2.val.1 - 1) ((rp (Sum.inr ip.1)).2 + 1)).trans
          ((hjoin_r (Sum.inr ip.1)).symm.trans ((hjoin_br (Sum.inr ip.1)).symm.trans
            (hbase_line baseIdx (0 - 1) 0))))
      | inr _ =>
        exact h1.trans (hbase_line baseIdx (0 - 1) 0)
  exact ⟨⟨pt baseIdx 0⟩, fun p q ↦ (hto_base p).trans (hto_base q).symm⟩

theorem not_ccc :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  intro hccc
  let U (i : ι) : Set Space := range (pt i : ℝ → Space)
  have hUo : ∀ i : ι, IsOpen (U i) := fun i ↦ (isOpenEmbedding_line i).isOpen_range
  have hUne : ∀ i : ι, (U i).Nonempty := fun i ↦ ⟨pt i 0, 0, rfl⟩
  have hUinj : Injective U := fun i j hEq ↦ by
    have hmem : pt i 0 ∈ U j := hEq ▸ ⟨0, rfl⟩
    obtain ⟨y, hy⟩ := hmem
    exact (Prod.mk.inj (Sum.inl.inj hy)).1.symm
  have hdisj : (range U).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact Set.disjoint_left.mpr fun _ ⟨x, hx⟩ ⟨y, hy⟩ ↦
      hne (congrArg U (Prod.mk.inj (Sum.inl.inj (hx.trans hy.symm))).1)
  have hct : (range U).Countable := hccc (range U)
    (by rintro _ ⟨i, rfl⟩; exact ⟨hUo i, hUne i⟩) hdisj
  have : Countable (range U) := hct.to_subtype
  exact SizeTwoGapResolutions.discreteSuperContinuum_uncountable.not_countable
    (Function.Injective.countable (f := fun i : ι ↦ (⟨U i, i, rfl⟩ : range U))
      fun i j h ↦ hUinj (congrArg Subtype.val h))

theorem not_card_le_two_pow_continuum : ¬(#Space ≤ 2 ^ 𝔠) := fun h ↦
  SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
    ((Cardinal.mk_le_of_injective (f := fun i : ι ↦ (pt i 0 : Space))
      fun _ _ hEq ↦ (Prod.mk.inj (Sum.inl.inj hEq)).1).trans h)

end HugeBridgedRealLines

/-! ### 3. `UncountableSumBridgedRealLines` (`sumlines`) -/

namespace UncountableSumBridgedRealLines

/-- Bridge index set for `UncountableSumBridgedRealLines`. -/
abbrev Bridge : Type := OmegaOne × {p : ℚ × ℚ // p.1 ≠ p.2}

/-- Left attachment point of a bridge in `UncountableSumBridgedRealLines`. -/
def lp (b : Bridge) : OmegaOne × ℝ := (b.1, b.2.val.1)
/-- Right attachment point of a bridge in `UncountableSumBridgedRealLines`. -/
def rp (b : Bridge) : OmegaOne × ℝ := (b.1, b.2.val.2)

/-- Disjoint sum of `ω₁` copies of the countably densely bridged real line. -/
abbrev Space : Type := BridgedRealLines OmegaOne Bridge lp rp

theorem nonempty : Nonempty Space := ⟨pt ⊥ 0⟩

theorem nontrivial : Nontrivial Space := ⟨pt ⊥ 0, pt ⊥ 1, fun h ↦ by
  have := (Prod.mk.inj (Sum.inl.inj h)).2; norm_num at this⟩

theorem t1Space : T1Space Space := BridgedRealLines.t1Space

theorem not_t2Space : ¬T2Space Space := by
  have : Nonempty Bridge := ⟨(⊥, ⟨(0, 1), by norm_num⟩)⟩
  exact BridgedRealLines.not_t2Space

theorem locallyOneEuclidean : LocalModels.Charts Space ℝ :=
  BridgedRealLines.locallyOneEuclidean fun b h ↦
    b.2.property (by have := (Prod.mk.inj h).2; exact_mod_cast this)

/-- The `i`-th open component (line `i` together with its bridges). -/
def comp (i : OmegaOne) : Set Space :=
  {p | match p with | Sum.inl (j, _) => j = i | Sum.inr b => b.1 = i}

theorem isOpen_comp (i : OmegaOne) : IsOpen (comp i) := by
  refine ⟨fun j ↦ ?_, fun b hb ↦ ?_⟩
  · by_cases hj : j = i
    · subst hj
      have heq : {x : ℝ | pt j x ∈ comp j} = univ := by
        ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ rfl⟩
      rw [heq]; exact isOpen_univ
    · have heq : {x : ℝ | pt j x ∈ comp i} = ∅ := by
        ext x; exact ⟨fun h ↦ hj h, False.elim⟩
      rw [heq]; exact isOpen_empty
  · exact ⟨1, zero_lt_one, fun _ _ _ ↦ hb, fun _ _ _ ↦ hb⟩

theorem isClopen_comp (i : OmegaOne) : IsClopen (comp i) := by
  refine ⟨?_, isOpen_comp i⟩
  rw [← isOpen_compl_iff]
  have heq : (comp i)ᶜ = ⋃ j ∈ ({j : OmegaOne | j ≠ i}), comp j := by
    ext p; simp only [mem_compl_iff, mem_iUnion, mem_ofPred_eq, comp]
    rcases p with ⟨j, x⟩ | b
    · exact ⟨fun h ↦ ⟨j, h, rfl⟩, fun ⟨k, hk, hjk⟩ hji ↦ hk (hjk.symm.trans hji)⟩
    · exact ⟨fun h ↦ ⟨b.1, h, rfl⟩, fun ⟨k, hk, hbk⟩ hbi ↦ hk (hbk.symm.trans hbi)⟩
  rw [heq]; exact isOpen_biUnion fun j _ ↦ isOpen_comp j

theorem stronglyZeroDimensionalSpace : StronglyZeroDimensionalSpace Space := by
  refine ⟨fun A B ⟨f, hf, hA⟩ ⟨g, hg, hB⟩ hAB ↦ ?_⟩
  have hconst_f : ∀ i : OmegaOne, ∀ p ∈ comp i, f p = f (pt i 0) := fun i p hp ↦ by
    have hline := BridgedRealLines.constant_on_line_of_dense_bridges i
      (fun q₁ q₂ hq ↦ ⟨(i, ⟨(q₁, q₂), hq⟩), rfl, rfl⟩) f hf
    rcases p with ⟨j, x⟩ | b
    · change j = i at hp; subst hp; exact hline x 0
    · change b.1 = i at hp
      rw [BridgedRealLines.eq_leftPt_of_continuous f hf b]
      change f (pt b.1 b.2.val.1) = f (pt i 0)
      rw [hp]; exact hline b.2.val.1 0
  let U : Set Space := ⋃ i ∈ ({i : OmegaOne | f (pt i 0) = 0}), comp i
  have hUo : IsOpen U := isOpen_biUnion fun i _ ↦ isOpen_comp i
  have hUcl : IsClosed U := by
    rw [← isOpen_compl_iff]
    have heq : Uᶜ = ⋃ i ∈ ({i : OmegaOne | f (pt i 0) ≠ 0}), comp i := by
      ext p; simp only [U, mem_compl_iff, mem_iUnion, mem_ofPred_eq, not_exists]
      rcases p with ⟨j, x⟩ | b
      · constructor
        · intro h; exact ⟨j, fun hf0 ↦ h j hf0 rfl, rfl⟩
        · rintro ⟨k, hk, hjk⟩ i hi hji
          change j = i at hji; change j = k at hjk
          exact hk (by rwa [← hjk, hji])
      · constructor
        · intro h; exact ⟨b.1, fun hf0 ↦ h b.1 hf0 rfl, rfl⟩
        · rintro ⟨k, hk, hbk⟩ i hi hbi
          change b.1 = i at hbi; change b.1 = k at hbk
          exact hk (by rwa [← hbk, hbi])
    rw [heq]; exact isOpen_biUnion fun i _ ↦ isOpen_comp i
  refine ⟨U, ⟨hUcl, hUo⟩, fun p hp ↦ ?_, fun p hp hpu ↦ ?_⟩
  · have hfp : f p = 0 := by rw [← hA] at hp; exact hp
    rcases p with ⟨j, x⟩ | b
    · exact mem_iUnion₂.mpr ⟨j, (hconst_f j (pt j x) rfl).symm.trans hfp, rfl⟩
    · exact mem_iUnion₂.mpr ⟨b.1, (hconst_f b.1 (br b) rfl).symm.trans hfp, rfl⟩
  · obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp hpu
    have hfi : f (pt i 0) = 0 := hi
    have hA_mem : p ∈ A := by
      rw [← hA]; exact (hconst_f i p hpi).trans hfi
    exact Set.disjoint_left.mp hAB hA_mem hp

theorem metaLindelofSpace : MetaLindelofSpace Space := by
  have hcomp_lind : ∀ i : OmegaOne, IsLindelof (comp i) := fun i ↦ by
    have hline_l : IsLindelof (range (pt i : ℝ → Space)) := by
      have : LindelofSpace ℝ := inferInstance
      simpa [Set.image_univ] using isLindelof_univ.image (isOpenEmbedding_line i).continuous
    let brSet : Set Space := range fun q : {p : ℚ × ℚ // p.1 ≠ p.2} ↦ br (i, q)
    have hbr_c : brSet.Countable := countable_range _
    have heq : comp i = range (pt i : ℝ → Space) ∪ brSet := by
      ext p; rcases p with ⟨j, x⟩ | ⟨j, q⟩
      · constructor
        · intro h; change j = i at h; subst h; exact Or.inl ⟨x, rfl⟩
        · rintro (⟨y, hy⟩ | ⟨y, hy⟩)
          · exact (Prod.mk.inj (Sum.inl.inj hy)).1.symm
          · cases hy
      · constructor
        · intro h; change j = i at h; subst h; exact Or.inr ⟨q, rfl⟩
        · rintro (⟨y, hy⟩ | ⟨y, hy⟩)
          · cases hy
          · exact (Prod.mk.inj (Sum.inr.inj hy)).1.symm
    rw [heq]
    exact hline_l.union hbr_c.isLindelof
  refine ⟨fun c hc hcov ↦ ?_⟩
  have hpiece : ∀ i : OmegaOne, ∃ V : Set (Set Space),
      (∀ v ∈ V, IsOpen v) ∧ comp i ⊆ ⋃₀ V ∧ V.Countable ∧
      (∀ v ∈ V, v ⊆ comp i) ∧ (∀ v ∈ V, ∃ u ∈ c, v ⊆ u) := by
    intro i
    obtain ⟨t, htct, htcov⟩ := (hcomp_lind i).elim_countable_subcover
      (fun u : c ↦ u.val) (fun u ↦ hc u.val u.property) (by
        intro p _
        obtain ⟨u, huc, hpu⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ p)
        exact mem_iUnion.mpr ⟨⟨u, huc⟩, hpu⟩)
    refine ⟨(fun u : c ↦ u.val ∩ comp i) '' t, ?_, ?_, htct.image _, ?_, ?_⟩
    · rintro _ ⟨u, _, rfl⟩; exact (hc u.val u.property).inter (isOpen_comp i)
    · intro p hp
      obtain ⟨u, hut, hpu⟩ := mem_iUnion₂.mp (htcov hp)
      exact mem_sUnion.mpr ⟨u.val ∩ comp i, ⟨u, hut, rfl⟩, hpu, hp⟩
    · rintro _ ⟨u, _, rfl⟩; exact inter_subset_right
    · rintro _ ⟨u, _, rfl⟩; exact ⟨u.val, u.property, inter_subset_left⟩
  choose V hVo hVcov hVct hVsub hVref using hpiece
  let W : Set (Set Space) := ⋃ i : OmegaOne, V i
  refine ⟨fun _ ↦ W, fun _ ↦ ⟨?_, ?_, ?_⟩, fun p ↦ ?_⟩
  · rintro v hv; obtain ⟨i, hvi⟩ := mem_iUnion.mp hv; exact hVo i v hvi
  · ext p; simp only [W, mem_sUnion, mem_iUnion, mem_univ, iff_true]
    rcases p with ⟨i, x⟩ | ⟨i, q⟩
    · obtain ⟨v, hvi, hpv⟩ := mem_sUnion.mp (hVcov i (show pt i x ∈ comp i from rfl))
      exact ⟨v, ⟨i, hvi⟩, hpv⟩
    · obtain ⟨v, hvi, hpv⟩ := mem_sUnion.mp (hVcov i (show br (i, q) ∈ comp i from rfl))
      exact ⟨v, ⟨i, hvi⟩, hpv⟩
  · rintro v hv; obtain ⟨i, hvi⟩ := mem_iUnion.mp hv; exact hVref i v hvi
  · have hidx : ∃ i : OmegaOne, p ∈ comp i := by
      rcases p with ⟨i, _⟩ | ⟨i, _⟩ <;> exact ⟨i, rfl⟩
    obtain ⟨i, hpi⟩ := hidx
    refine (hVct i).mono ?_
    rintro v ⟨hv, hpv⟩
    obtain ⟨j, hvj⟩ := mem_iUnion.mp hv
    have hji : j = i := by
      have hpj : p ∈ comp j := hVsub j v hvj hpv
      rcases p with ⟨k, _⟩ | ⟨k, _⟩
      · exact (show k = j from hpj).symm.trans (show k = i from hpi)
      · exact (show k = j from hpj).symm.trans (show k = i from hpi)
    exact hji ▸ hvj

theorem not_separableSpace : ¬SeparableSpace Space := by
  intro hsep
  obtain ⟨D, hDc, hDdense⟩ := hsep.exists_countable_dense
  let f : OmegaOne → Space := fun i ↦ (hDdense.inter_open_nonempty (comp i) (isOpen_comp i)
    ⟨pt i 0, rfl⟩).choose
  have hfD : ∀ i : OmegaOne, f i ∈ D := fun i ↦
    (hDdense.inter_open_nonempty (comp i) (isOpen_comp i) ⟨pt i 0, rfl⟩).choose_spec.2
  have hfc : ∀ i : OmegaOne, f i ∈ comp i := fun i ↦
    (hDdense.inter_open_nonempty (comp i) (isOpen_comp i) ⟨pt i 0, rfl⟩).choose_spec.1
  have hfinj : Injective f := fun i j hEq ↦ by
    have h1 := hfc i
    have h2 := hEq ▸ hfc j
    rcases hfi : f i with ⟨k, _⟩ | ⟨k, _⟩ <;> rw [hfi] at h1 h2
    · exact h1.symm.trans h2
    · exact h1.symm.trans h2
  have : Countable D := hDc.to_subtype
  have hΩ_ct : Countable OmegaOne :=
    Function.Injective.countable (f := fun i : OmegaOne ↦ (⟨f i, hfD i⟩ : D))
      fun i j h ↦ hfinj (congrArg Subtype.val h)
  have hlt : ℵ₀ < #OmegaOne := by
    change ℵ₀ < #(Ordinal.omega 1).ToType
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph0_lt_aleph_one
  exact not_le_of_gt hlt Cardinal.mk_le_aleph0

end UncountableSumBridgedRealLines

end BridgedRealLines

end TopologyByExample
