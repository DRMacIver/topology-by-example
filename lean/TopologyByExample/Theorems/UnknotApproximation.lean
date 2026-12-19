/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotControl
public import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# Approximate extension on Z-sets of the Hilbert cube

Move the Z-set away from a fresh coordinate face. A change of scale then puts
it in an arbitrarily thin band near a face where a finite-coordinate motion
approximates the prescribed map. A Tietze extension, clipped to a small
neighbourhood of the identity on the controlled coordinates, lets us start
from a map defined only on the Z-set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set unitInterval Function Filter Topology

namespace TopologyByExample.Unknot

private theorem interval_power {n : ℕ} (hn : n ≠ 0) :
    ∃ h : I ≃ₜ I, ∀ x : I, (h x : ℝ) = (x : ℝ) ^ n := by
  let f := fun x : I ↦ (⟨(x : ℝ) ^ n, pow_nonneg x.property.1 n,
    pow_le_one₀ x.property.1 x.property.2⟩ : I)
  have hb : Bijective f := by
    constructor
    · intro x y hxy
      apply Subtype.ext
      exact (pow_left_inj₀ x.property.1 y.property.1 hn).mp (congrArg Subtype.val hxy)
    · intro y
      have hy : (y : ℝ) ∈ Icc ((0 : ℝ) ^ n) (1 ^ n) := by
        rw [zero_pow hn, one_pow]
        exact y.property
      obtain ⟨x, hx, he⟩ := intermediate_value_Icc zero_le_one
        (f := fun x : ℝ ↦ x ^ n) (by fun_prop) hy
      exact ⟨⟨x, hx⟩, Subtype.ext he⟩
  have hf : Continuous f := by unfold f; fun_prop
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hb) hf, fun _ ↦ rfl⟩

private theorem compress {A : Set Cube} (hA : IsCompact A) {k : ℕ}
    (hk : ∀ x ∈ A, x k ≠ 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ h : Cube ≃ₜ Cube, (∀ x i, i ≠ k → h x i = x i) ∧ ∀ x ∈ A, (h x k : ℝ) < ε := by
  rcases A.eq_empty_or_nonempty with rfl | hne
  · exact ⟨Homeomorph.refl _, by simp⟩
  obtain ⟨p, hp, hm⟩ := hA.exists_isMaxOn hne
    (f := fun x : Cube ↦ 1 - (x k : ℝ)) (by fun_prop)
  have hpk : 0 < (p k : ℝ) := lt_of_le_of_ne (p k).property.1
    (Ne.symm (coe_ne_zero.mpr (hk _ hp)))
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one (sub_nonneg.mpr (p k).property.2)
    (sub_lt_self _ hpk)
  obtain ⟨n, hn, hn'⟩ := ((eventually_gt_atTop 0).and (ht.eventually (gt_mem_nhds hε))).exists
  obtain ⟨g, hg⟩ := interval_power hn.ne'
  let e := fun i : ℕ ↦ if i = k then symmHomeomorph.trans g else Homeomorph.refl I
  refine ⟨Homeomorph.piCongrRight e, fun x i hi ↦ ?_, fun x hx ↦ ?_⟩
  · change e i (x i) = x i
    simp [e, hi]
  · change (e k (x k) : ℝ) < ε
    simp only [e, ite_true, Homeomorph.trans_apply, hg]
    exact (pow_le_pow_left₀ (sub_nonneg.mpr (x k).property.2) (hm hx) _).trans_lt hn'

/-- Any small self-map of the cube can be approximated arbitrarily well on a Z-set
by a homeomorphism of controlled size. -/
theorem IsZSet.approximate {A : Set Cube} (hA : IsZSet A)
    {D : Finset ℕ} {δ : ℝ} (hδ : 0 < δ)
    {F : Cube → Cube} (hF : Continuous F) (hm : ∀ x, Close D (δ / 2) (F x) x)
    (E : Finset ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : Cube ≃ₜ Cube, (∀ x, Close D δ (g x) x) ∧ ∀ x ∈ A, Close E ε (g x) (F x) := by
  have hε₃ : 0 < ε / 3 := by positivity
  obtain ⟨B, hB, ht⟩ := approximate_on_face hF (E := D ∪ E) Finset.subset_union_left hm hε₃
  obtain ⟨C, ρ, hρ, hC⟩ := continuous_control hF E hε₃
  obtain ⟨k, hk, f, hf, hfk⟩ := hA.off_face (B ∪ C) (lt_min (half_pos hδ) hρ)
  have hkB : k ∉ B := fun h ↦ hk (Finset.mem_union_left _ h)
  have hkC : k ∉ C := fun h ↦ hk (Finset.mem_union_right _ h)
  have hD : D ⊆ B := Finset.subset_union_left.trans hB
  have hkD : k ∉ D := fun h ↦ hkB (hD h)
  obtain ⟨t, ht₀, ht₁⟩ := ht k hkB
  obtain ⟨J, θ, hθ, hJ⟩ := continuous_control t.continuous E hε₃
  have hfk' : ∀ x ∈ f '' A, x k ≠ 0 := by
    rintro _ ⟨x, hx, rfl⟩
    exact hfk x hx
  obtain ⟨u, hu, hu'⟩ := compress (hA.1.isCompact.image f.continuous) hfk' hθ
  refine ⟨(f.trans u).trans t, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · have h₁ : Close D (δ / 2) (u (f x)) x := by
      intro i hi
      rw [hu _ i (ne_of_mem_of_not_mem hi hkD)]
      exact (hf x i (Finset.mem_union_left _ (hD hi))).trans_le (min_le_left _ _)
    simpa only [Homeomorph.trans_apply, add_halves] using (ht₀ _).trans h₁
  · let y := update (u (f x)) k (0 : I)
    have hy : Close J θ (u (f x)) y := by
      intro i _
      by_cases hi : i = k
      · subst i
        simpa only [y, update_self, Set.Icc.coe_zero, sub_zero,
          abs_of_nonneg (u (f x) k).property.1] using hu' _ (mem_image_of_mem f hx)
      · simpa only [y, update_of_ne hi, sub_self, abs_zero]
    have hyx : Close C ρ y x := by
      intro i hi
      have hin := ne_of_mem_of_not_mem hi hkC
      rw [show y i = f x i by simp only [y, update_of_ne hin, hu _ i hin]]
      exact (hf x i (Finset.mem_union_right _ hi)).trans_le (min_le_right _ _)
    have hty := (ht₁ y (update_self _ _ _)).mono Finset.subset_union_right le_rfl
    exact (((hJ _ _ hy).trans hty).trans (hC _ _ hyx)).mono (Finset.Subset.refl _) (by linarith)

variable {K : Type*} [TopologicalSpace K] {e g : K → Cube} {D : Finset ℕ} {δ : ℝ}

/-- Extend a map of a closed subspace by extending each coordinate displacement
and projecting back to the interval. -/
theorem extend_close (he : IsClosedEmbedding e) (hg : Continuous g) (hδ : 0 < δ)
    (hm : ∀ x, Close D (δ / 4) (g x) (e x)) :
    ∃ F : Cube → Cube, Continuous F ∧ (∀ x, F (e x) = g x) ∧
      ∀ x, Close D (δ / 2) (F x) x := by
  let b := fun i : ℕ ↦ if i ∈ D then δ / 4 else 1
  have hb (i) : 0 ≤ b i := by unfold b; split <;> positivity
  have hext (i) : ∃ d : C(Cube, ℝ), (∀ y, |d y| ≤ b i) ∧
      ∀ x, d (e x) = (g x i : ℝ) - e x i := by
    let f : C(K, ℝ) := ⟨fun x ↦ (g x i : ℝ) - e x i, by
      have := he.continuous
      fun_prop⟩
    have hf (x) : f x ∈ Icc (-(b i)) (b i) := by
      apply abs_le.mp
      by_cases hi : i ∈ D
      · rw [show b i = δ / 4 from ite_eq_left hi]
        exact (hm x i hi).le
      rw [show b i = 1 from ite_eq_right hi]
      change |(g x i : ℝ) - e x i| ≤ 1
      rw [abs_le]
      constructor <;> linarith [(g x i).property.1, (e x i).property.1,
        (g x i).property.2, (e x i).property.2]
    obtain ⟨d, hd, hd'⟩ := f.exists_extension_forall_mem_of_isClosedEmbedding hf
      (nonempty_Icc.mpr (neg_le_self (hb i))) he
    exact ⟨d, fun y ↦ abs_le.mpr (hd y), fun x ↦ congrFun hd' x⟩
  choose d hd hd' using hext
  let F : Cube → Cube := fun y i ↦ projIcc 0 1 zero_le_one ((y i : ℝ) + d i y)
  have hF : Continuous F := by
    apply continuous_pi
    intro i
    unfold F
    apply continuous_projIcc.comp
    fun_prop
  refine ⟨F, hF, fun x ↦ ?_, fun y i hi ↦ ?_⟩
  · funext i
    simp only [F, hd', add_sub_cancel, projIcc_val]
  · have h := abs_projIcc_sub_projIcc (zero_le_one : (0 : ℝ) ≤ 1)
      (c := (y i : ℝ) + d i y) (d := (y i : ℝ))
    rw [projIcc_val, add_sub_cancel_left] at h
    have hbi : b i < δ / 2 := by rw [show b i = δ / 4 from ite_eq_left hi]; linarith
    exact (h.trans (hd i y)).trans_lt hbi

/-- Approximate extension for any sufficiently small map on a Z-set. The map on
the source need not be injective. -/
theorem approximate_extension (he : IsClosedEmbedding e) (hz : IsZSet (range e))
    (hg : Continuous g) (hδ : 0 < δ) (hm : ∀ x, Close D (δ / 4) (g x) (e x))
    (E : Finset ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ h : Cube ≃ₜ Cube, (∀ x, Close D δ (h x) x) ∧
      ∀ x, Close E ε (h (e x)) (g x) := by
  obtain ⟨F, hF, hFe, hFm⟩ := extend_close he hg hδ hm
  obtain ⟨h, hh, hh'⟩ := hz.approximate hδ hF hFm E hε
  exact ⟨h, hh, fun x ↦ by simpa only [hFe] using hh' _ (mem_range_self x)⟩

end TopologyByExample.Unknot
