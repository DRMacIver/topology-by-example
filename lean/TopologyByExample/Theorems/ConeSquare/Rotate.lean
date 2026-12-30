/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Bounds
public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeTurn

/-!
# Rotating the two vanishing cube factors

Keep the prescribed initial coordinates in the first of two infinite
blocks of each cube. Rotate this block against the second block of the
opposite cube. Each rotation is a quarter-turn at height zero and is the
identity above a chosen positive threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare.Taper

open Banach.HomeomorphismGroup

/-- Split each cube into two blocks and cross the second blocks. -/
def blocks (n : ℕ) : Q × Q ≃ₜ (Q × Q) × Q × Q :=
  ((splitPair n).prodCongr (splitPair n)).trans {
    toFun z := ((z.1.1, z.2.2), z.2.1, z.1.2)
    invFun z := ((z.1.1, z.2.2), z.2.1, z.1.2)
    left_inv _ := rfl
    right_inv _ := rfl }

/-- Full rotation at height zero, tapering to zero at the threshold. -/
def phase {δ : ℝ} (hδ : 0 < δ) (s : I) : I :=
  ⟨max 0 (1 - (s : ℝ) / δ), le_max_left _ _,
    max_le zero_le_one (sub_le_self _ (div_nonneg s.property.1 hδ.le))⟩

private theorem continuous_phase {δ : ℝ} (hδ : 0 < δ) : Continuous (phase hδ) := by
  unfold phase
  fun_prop

private theorem phase_zero {δ : ℝ} (hδ : 0 < δ) : phase hδ 0 = 1 := by
  apply Subtype.ext
  change max 0 (1 - 0 / δ) = 1
  rw [zero_div, sub_zero, max_eq_right zero_le_one]

private theorem phase_high {δ : ℝ} {s : I} (hδ : 0 < δ) (hs : δ ≤ (s : ℝ)) :
    phase hδ s = 0 := by
  apply Subtype.ext
  exact max_eq_left (sub_nonpos.mpr ((one_le_div hδ).mpr hs))

/-- The crossed rotation on the two cube coordinates. -/
def rotate (n : ℕ) {δ : ℝ} (hδ : 0 < δ) (a b : I) : Q × Q ≃ₜ Q × Q :=
  (blocks n).trans (((turnPair (phase hδ a)).prodCongr
    (turnPair (phase hδ b))).trans (blocks n).symm)

private theorem turn {X : Type*} [TopologicalSpace X] {a : X → I} {b : X → Q × Q}
    (ha : Continuous a) (hb : Continuous b) :
    Continuous (fun x ↦ turnPair (a x) (b x)) := by
  have h := continuous_turnPair.comp (ha.prodMk hb)
  exact h

/-- Both rotations depend continuously on their respective heights. -/
theorem continuous_rotate (n : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    Continuous (fun z : I × I × Q × Q ↦ rotate n hδ z.1 z.2.1 z.2.2) := by
  have hc : Continuous (fun z : I × I × Q × Q ↦ blocks n z.2.2) :=
    (blocks n).continuous.comp continuous_snd.snd
  have ha := turn ((continuous_phase hδ).comp continuous_fst) hc.fst
  have hb := turn ((continuous_phase hδ).comp continuous_snd.fst) hc.snd
  have h := (blocks n).symm.continuous.comp (ha.prodMk hb)
  exact h

variable {n i : ℕ} {δ : ℝ} {a b : I}

private theorem blocks_rotate (n : ℕ) (hδ : 0 < δ) (a b : I) (z : Q × Q) :
    blocks n (rotate n hδ a b z) =
      (turnPair (phase hδ a) (blocks n z).1, turnPair (phase hδ b) (blocks n z).2) :=
  (blocks n).apply_symm_apply _

private theorem fst_apply (hδ : 0 < δ) (a b : I) (z : Q × Q) (hi : i < n) :
    (rotate n hδ a b z).1 i = (turnPair (phase hδ a) (blocks n z).1).1 i := by
  have he (w : Q × Q) : (blocks n w).1.1 i = w.1 i := split_apply hi w.1
  rw [← he, blocks_rotate]

private theorem snd_apply (hδ : 0 < δ) (a b : I) (z : Q × Q) (hi : i < n) :
    (rotate n hδ a b z).2 i = (turnPair (phase hδ b) (blocks n z).2).1 i := by
  have he (w : Q × Q) : (blocks n w).2.1 i = w.2 i := split_apply hi w.2
  rw [← he, blocks_rotate]

/-- At a large first height the first prefix stays in place. -/
theorem rotate_fst (n : ℕ) (hδ : 0 < δ) (ha : δ ≤ (a : ℝ)) (b : I) (q : Q × Q) :
    Agree n (rotate n hδ a b q).1 q.1 := by
  intro i hi
  rw [fst_apply hδ _ _ _ hi, phase_high hδ ha, turnPair_zero]
  exact split_apply hi q.1

/-- At a large second height the second prefix stays in place. -/
theorem rotate_snd (n : ℕ) (hδ : 0 < δ) (hb : δ ≤ (b : ℝ)) (a : I) (q : Q × Q) :
    Agree n (rotate n hδ a b q).2 q.2 := by
  intro i hi
  rw [snd_apply hδ _ _ _ hi, phase_high hδ hb, turnPair_zero]
  exact split_apply hi q.2

/-- Away from the joint zero set two points with identical projections
have identical prefixes after the rotation. -/
theorem rotate_fibres (n : ℕ) (hδ : 0 < δ) (q r : Q × Q)
    (h : δ ≤ max (a : ℝ) (b : ℝ))
    (hx : a = 0 ∨ q.1 = r.1) (hy : b = 0 ∨ q.2 = r.2) :
    Agree n (rotate n hδ a b q).1 (rotate n hδ a b r).1 ∧
      Agree n (rotate n hδ a b q).2 (rotate n hδ a b r).2 := by
  rcases hx with rfl | hq
  · have hb : δ ≤ (b : ℝ) := (le_max_iff.mp h).resolve_left hδ.not_ge
    have he := hy.resolve_left (unitInterval.coe_pos.mp (hδ.trans_le hb)).ne'
    refine ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · rw [fst_apply hδ _ _ _ hi, fst_apply hδ _ _ _ hi, phase_zero,
        turnPair_one, turnPair_one]
      exact congrArg (fun w : Q ↦ unitInterval.symm ((splitPair n w).2 i)) he
    · rw [rotate_snd n hδ hb 0 q i hi, rotate_snd n hδ hb 0 r i hi, he]
  rcases hy with rfl | hr
  · have ha : δ ≤ (a : ℝ) := (le_max_iff.mp h).resolve_right hδ.not_ge
    refine ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · rw [rotate_fst n hδ ha 0 q i hi, rotate_fst n hδ ha 0 r i hi, hq]
    · rw [snd_apply hδ _ _ _ hi, snd_apply hδ _ _ _ hi, phase_zero,
        turnPair_one, turnPair_one]
      exact congrArg (fun w : Q ↦ unitInterval.symm ((splitPair n w).2 i)) hq
  rw [Prod.ext hq hr]
  exact ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩

end TopologyByExample.ConeSquare.Taper
