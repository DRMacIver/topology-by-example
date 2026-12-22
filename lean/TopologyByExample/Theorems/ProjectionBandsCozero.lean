/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBandsSize
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Spaces.Sphere

/-!
# Cozero complements on the star with bands

On each arm take a function detecting the open exterior and bound its
absolute value by height. The height bound gives continuity at the hub.
The nonzero part still meets every open patch of the exterior because
positive heights are dense. Use the punctured sphere for the other part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Bands

open WedgeAt Space

variable {X : Type} [TopologicalSpace X] {a : OmegaOne → Arm X} {s : Tag.S}

private def assemble (a : OmegaOne → Arm X) (f : OmegaOne → X → ℝ) : Space a → ℝ
  | hub => 0
  | pt i y => min ((a i).h y.val) |f i y.val|

private theorem eval_arm (f : OmegaOne → X → ℝ) (i : OmegaOne) (x : X) :
    assemble a f (arm i x) = min ((a i).h x) |f i x| := by
  by_cases h : x = (a i).o
  · subst x
    rw [arm_root, height_root, min_eq_left (abs_nonneg _)]
    rfl
  rw [arm_ne _ h]
  rfl

private theorem assemble_cont {f : OmegaOne → X → ℝ} (hf : ∀ i, Continuous (f i)) :
    Continuous (assemble a f) := by
  refine continuous_def.mpr fun V hv ↦ ⟨fun i ↦ ?_, fun h ↦ ?_⟩
  · have he : assemble a f ∘ arm i = fun x ↦ min ((a i).h x) |f i x| :=
      funext (eval_arm f i)
    change IsOpen ((assemble a f ∘ arm i) ⁻¹' V)
    rw [he]
    exact hv.preimage ((a i).ch.min (hf i).abs)
  obtain ⟨d, hd, hs⟩ := Metric.isOpen_iff.mp hv 0 h
  refine ⟨d, hd, Classical.arbitrary OmegaOne, ∅, finite_empty, ?_⟩
  rintro (_ | ⟨i, x⟩) hx
  · exact h
  have hlo : (a i).h x.val < d :=
    Or.elim hx (fun hr ↦ ((a i).hr _).trans_lt hr) (fun h ↦ h.1)
  apply hs
  change dist (min ((a i).h x.val) |f i x.val|) 0 < d
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (le_min ((a i).hn _) (abs_nonneg _))]
  exact lt_of_le_of_lt (min_le_left _ _) hlo

private theorem dense_part [MetrizableSpace X] (V : Set (Space a)) (hv : IsOpen V) :
    ∃ U : Set (Space a), IsCozero U ∧ U ⊆ V ∧ V ⊆ closure U ∧ hub ∉ U := by
  choose f hf he using fun i ↦
    isZeroSet_of_closed_perfectlyNormal ((hv.preimage (continuous_arm i)).isClosed_compl)
  let U := (assemble a f ⁻¹' {0})ᶜ
  have hu : IsCozero U := ⟨_, assemble_cont hf, (compl_compl _).symm⟩
  have eq (i : OmegaOne) (x : X) :
      arm i x ∈ U ↔ 0 < (a i).h x ∧ arm i x ∈ V := by
    have hz : f i x = 0 ↔ arm i x ∉ V := Set.ext_iff.mp (he i) x
    change assemble a f (arm i x) ≠ 0 ↔ _
    have hp : min ((a i).h x) |f i x| ≠ 0 ↔ 0 < min ((a i).h x) |f i x| :=
      ⟨fun h ↦ lt_of_le_of_ne (le_min ((a i).hn _) (abs_nonneg _)) (Ne.symm h), fun h ↦ h.ne'⟩
    rw [eval_arm, hp, lt_min_iff, abs_pos, Ne, hz, not_not]
  refine ⟨U, hu, ?_, ?_, fun h ↦ h rfl⟩
  · rintro (_ | ⟨i, x⟩) hx
    · exact (hx rfl).elim
    rw [← arm_ne i x.prop] at hx ⊢
    exact ((eq _ _).mp hx).2
  intro z hz
  obtain ⟨i, y, rfl⟩ : ∃ i y, arm i y = z := by
    cases z with
    | hub => exact ⟨Classical.arbitrary OmegaOne, _, arm_root _⟩
    | pt i y => exact ⟨i, y.val, arm_ne i y.prop⟩
  have hm : MapsTo (arm i) ({x | 0 < (a i).h x} ∩ (arm i ⁻¹' V)) U :=
    fun x h ↦ (eq i x).mpr h
  apply hm.closure (continuous_arm i)
  exact mem_closure_iff.mpr fun W hw hy ↦ by
    obtain ⟨x, ⟨h1, h2⟩, h3⟩ := (a i).dense.inter_open_nonempty _
      (hw.inter (hv.preimage (continuous_arm i))) ⟨y, hy, hz⟩
    exact ⟨x, h1, h3, h2⟩

local notation "W" => WedgeAt Tag.S (Space a) s hub

/-- The cozero sets constructed separately on the two summands glue at zero. -/
theorem cozero [MetrizableSpace X] : CozeroComplementedSpace W := by
  have := CWManifolds.sphere_simplyConnected
  have : Nontrivial Tag.S := Sphere.nontrivial
  constructor
  intro U _
  let V := (closure U)ᶜ
  have hv : IsOpen V := isClosed_closure.isOpen_compl
  let A := (inl ⁻¹' V) \ {s}
  have ha : IsOpen A := (hv.preimage WedgeAt.continuous_inl).sdiff isClosed_singleton
  have hA : IsCozero A := isZeroSet_of_closed_perfectlyNormal ha.isClosed_compl
  obtain ⟨B, hB, hb, hc, h0⟩ := dense_part _ (hv.preimage WedgeAt.continuous_inr)
  let L : Set W := retractLeft ⁻¹' A
  let R : Set W := retractRight ⁻¹' B
  have hh : IsCozero (L ∪ R) := by
    rw [← sUnion_pair]
    apply isCozero_sUnion (countable_singleton _ |>.insert _)
    rintro _ (rfl | h)
    · exact hA.preimage continuous_retractLeft
    rw [mem_singleton_iff] at h
    subst h
    exact hB.preimage continuous_retractRight
  have sub : L ∪ R ⊆ V := by
    intro z hz
    rcases Tag.parts z with ⟨x, rfl⟩ | ⟨x, rfl⟩
    · rcases hz with hl | hr
      · change retractLeft (inl x : W) ∈ A at hl
        rw [retractLeft_inl] at hl
        exact hl.1
      exact (h0 (by simpa only [R, mem_preimage, retractRight_inl] using hr)).elim
    rcases hz with hl | hr
    · have h : s ∈ A := by simpa only [L, mem_preimage, retractLeft_inr] using hl
      exact (h.2 rfl).elim
    exact hb (by simpa only [R, mem_preimage, retractRight_inr] using hr)
  refine ⟨_, hh, disjoint_left.mpr (fun _ hu hw ↦ sub hw (subset_closure hu)), fun z ↦ ?_⟩
  rw [closure_union]
  by_cases h : z ∈ closure U
  · exact .inl h
  right
  rcases Tag.parts z with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · have hm : MapsTo (inl : Tag.S → W) A (L ∪ R) := by
      intro y hy
      exact .inl (by simpa only [L, mem_preimage, retractLeft_inl] using hy)
    apply hm.closure WedgeAt.continuous_inl
    apply mem_closure_iff.mpr
    intro O ho hx
    obtain ⟨y, ⟨hy, hm⟩, h'⟩ := (dense_compl_singleton s).inter_open_nonempty _
      (ho.inter (hv.preimage WedgeAt.continuous_inl)) ⟨x, hx, h⟩
    exact ⟨y, hy, hm, h'⟩
  have hm : MapsTo (inr : Space a → W) B (L ∪ R) := by
    intro y hy
    exact .inr (by simpa only [R, mem_preimage, retractRight_inr] using hy)
  exact hm.closure WedgeAt.continuous_inr (hc h)

end TopologyByExample.IndependentProjection.Bands
