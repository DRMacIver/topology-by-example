/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Basis

/-!
# Finite witnesses for a pointwise function space homeomorphism

Our tests draw on Okunev's method as developed in M. Krupski's paper
*On the t-equivalence relation* (arXiv:1207.6699, §2). We compare with the image of zero,
allowing a homeomorphism that need not preserve zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- A neighborhood of the zero function with the same tolerance on every coordinate. -/
def small (R : Set B) (δ : ℝ) : Set (CpSpace B) :=
  {g | ∀ y ∈ R, |g.val y| < δ}

/-- The origin of a pointwise function space. -/
def zero (B : Type) [TopologicalSpace B] : CpSpace B := ⟨fun _ ↦ 0, continuous_const⟩

/-- A test failing the desired bound at a point of the target. -/
def bad (e : CpSpace B ≃ₜ CpSpace A) (g : CpSpace B) : Set A :=
  {a | 1 < |(e g).val a - (e (zero B)).val a|}

/-- The coordinates in `R` control the reading at `a`. -/
def Witness (e : CpSpace B ≃ₜ CpSpace A) (δ : ℝ) (a : A) (R : Set B) : Prop :=
  ∀ g ∈ small R δ, a ∉ bad e g

variable {e : CpSpace B ≃ₜ CpSpace A} {δ : ℝ} {a : A}

theorem Witness.mono {R S : Set B} (h : Witness e δ a R) (hRS : R ⊆ S) :
    Witness e δ a S := fun g hg ↦ h g fun y hy ↦ hg y (hRS hy)

theorem isOpen_bad (e : CpSpace B ≃ₜ CpSpace A) (g : CpSpace B) : IsOpen (bad e g) :=
  isOpen_lt continuous_const ((e g).property.sub (e (zero B)).property).abs

theorem isOpen_small (R : Finset B) (δ : ℝ) : IsOpen (small (R : Set B) δ) := by
  have h : small (R : Set B) δ = ⋂ y ∈ R, {g : CpSpace B | |g.val y| < δ} := by
    ext g
    simp [small]
  rw [h]
  exact isOpen_biInter_finset fun y _ ↦ isOpen_lt (continuous_eval y).abs continuous_const

/-- Finite coordinates determine membership locally, when exact agreement is available. -/
theorem finite_agreement {U : Set (CpSpace B)} (ho : IsOpen U) {f : CpSpace B} (hf : f ∈ U) :
    ∃ D : Finset B, ∀ g : CpSpace B, (∀ y ∈ D, g.val y = f.val y) → g ∈ U := by
  obtain ⟨D, _, hD, h⟩ := exists_finset_of_isOpen ho hf
  exact ⟨D, fun g hg ↦ h g (fun y hy ↦ (hg y hy).symm ▸ (hD y hy).2)⟩

/-- Every point has a finite witness with a tolerance from a countable family. -/
theorem has_witness (e : CpSpace B ≃ₜ CpSpace A) (a : A) :
    ∃ (m : ℕ) (D : Finset B), Witness e (1 / ((m : ℝ) + 1)) a (↑D) := by
  let U := {g : CpSpace B | |(e g).val a - (e (zero B)).val a| < 1}
  have ho : IsOpen U := isOpen_lt
    (((continuous_eval a).comp e.continuous).sub continuous_const).abs continuous_const
  obtain ⟨D, u, hu, hD⟩ :=
    exists_finset_of_isOpen ho (f := zero B) (by simp [U])
  have h : (⋂ y ∈ D, u y) ∈ 𝓝 (0 : ℝ) :=
    (isOpen_biInter_finset fun y hy ↦ (hu y hy).1).mem_nhds
      (mem_iInter₂.mpr fun y hy ↦ (hu y hy).2)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp h
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hr
  refine ⟨m, D, fun g hg ↦ ?_⟩
  have hgU : g ∈ U := hD g fun y hy ↦ mem_iInter₂.mp (hb (show g.val y ∈ Metric.ball 0 r by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    exact (hg y hy).trans hm)) y hy
  change |(e g).val a - (e (zero B)).val a| < 1 at hgU
  exact not_lt_of_ge hgU.le

/-- A finite set and a closed set it misses can be separated by a continuous real function. -/
theorem cutoff [T35Space B] (D : Finset B) (U : Set B) (hU : IsOpen U) (hD : ↑D ⊆ U) :
    ∃ v : B → ℝ, Continuous v ∧ (∀ x, v x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ D, v x = 0) ∧
      ∀ x ∉ U, v x = 1 := by
  choose! f hf h0 h1 using fun d (hd : d ∈ D) ↦
    CompletelyRegularSpace.completely_regular_isOpen d U hU (hD hd)
  refine ⟨fun x ↦ ∏ d ∈ D, (f d x : ℝ),
    continuous_finsetProd _ fun d hd ↦ continuous_subtypeVal.comp (hf d hd), ?_, ?_, ?_⟩
  · intro x
    exact ⟨Finset.prod_nonneg fun d _ ↦ (f d x).property.1,
      Finset.prod_le_one₀ (fun d _ ↦ (f d x).property.1) fun d _ ↦ (f d x).property.2⟩
  · intro x hx
    exact Finset.prod_eq_zero hx (by simp [h0 x hx])
  · intro x hx
    exact Finset.prod_eq_one fun d hd ↦ by simp [h1 d hd (show x ∈ Uᶜ from hx)]

/-- For a fixed finite set of input readings there is a finite set of target points
outside whose arbitrary open neighborhood a single test can be made to fail. -/
theorem finite_control [T35Space A] (e : CpSpace B ≃ₜ CpSpace A) (hδ : 0 < δ)
    (R : Finset B) :
    ∃ D : Finset A, ∀ U : Set A, IsOpen U → ↑D ⊆ U →
      ∃ g ∈ small (R : Set B) δ, ∀ b ∉ U, b ∈ bad e g := by
  obtain ⟨D, hD⟩ := finite_agreement (e.isOpenMap _ (isOpen_small R δ))
    (show e (zero B) ∈ e '' small (R : Set B) δ from
      ⟨zero B, fun _ _ ↦ by simpa [zero] using hδ, rfl⟩)
  refine ⟨D, fun U hU hDU ↦ ?_⟩
  obtain ⟨v, hv, _, hz, ho⟩ := cutoff D U hU hDU
  let g : CpSpace A := ⟨fun x ↦ (e (zero B)).val x + 2 * v x,
    (e (zero B)).property.add (continuous_const.mul hv)⟩
  obtain ⟨f, hf, hfg⟩ := hD g (fun x hx ↦ by simp [g, hz x hx])
  refine ⟨f, hf, fun b hb ↦ ?_⟩
  change 1 < |(e f).val b - (e (zero B)).val b|
  rw [hfg]
  simp [g, ho b hb]

/-- At a failed test, one can force a reading in any prescribed neighborhood of
a finite set of extra coordinates. -/
theorem force_extra [T35Space B] (hδ : 0 < δ) {R : Finset B}
    (hR : ¬ Witness e δ a (↑R)) :
    ∃ J : Finset B, Disjoint J R ∧ ∀ W : Set B, IsOpen W → ↑J ⊆ W →
      ∃ g : CpSpace B, a ∈ bad e g ∧ ∀ b ∉ W, |g.val b| < δ := by
  classical
  unfold Witness at hR
  push Not at hR
  obtain ⟨f, hf, hfa⟩ := hR
  have ho : IsOpen {g : CpSpace B | a ∈ bad e g} := isOpen_lt continuous_const
    (((continuous_eval a).comp e.continuous).sub continuous_const).abs
  obtain ⟨D, hd⟩ := finite_agreement ho (f := f) hfa
  refine ⟨D \ R, Finset.disjoint_left.mpr (fun _ h ↦ (Finset.mem_sdiff.mp h).2), fun W hW hDW ↦ ?_⟩
  let U := W ∪ {z | |f.val z| < δ}
  obtain ⟨v, hv, vb, h0, h1⟩ := cutoff D U
    (hW.union (isOpen_lt f.property.abs continuous_const)) (by
      intro z hz
      by_cases h : z ∈ R
      · exact Or.inr (hf z h)
      · exact Or.inl (hDW (Finset.mem_sdiff.mpr ⟨hz, h⟩)))
  let g : CpSpace B := ⟨fun x ↦ f.val x * (1 - v x), f.property.mul (continuous_const.sub hv)⟩
  refine ⟨g, hd g (fun x hx ↦ by simp [g, h0 x hx]), fun b hb ↦ ?_⟩
  by_cases h : |f.val b| < δ
  · change |f.val b * (1 - v b)| < δ
    rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr (vb b).2)]
    exact lt_of_le_of_lt (mul_le_of_le_one_right (abs_nonneg _) (sub_le_self _ (vb b).1)) h
  · have hn : b ∉ U := fun h' ↦ h (h'.resolve_left hb)
    simpa [g, h1 b hn] using hδ

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843
