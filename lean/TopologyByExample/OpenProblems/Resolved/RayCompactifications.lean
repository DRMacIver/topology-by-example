/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.RayWords
import TopologyByExample.OpenProblems.Resolved.RaySpaces
import Mathlib.Topology.MetricSpace.Kuratowski
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Tactic

/-!
# Uncountably many compactifications of the ray with a given remainder

Every metric continuum `X` is the remainder of uncountably many pairwise non-homeomorphic metric
compactifications of `[0, ∞)`. The ray runs along loops through finer and finer nets of `X`, and
after the `n`-th of these it runs `x n` times along a loop in a part of `X` on which a function
`φ` is at most `1 / 2`. The answer was given by V. Martínez-de-la-Vega and P. Minc (*Uncountable
families of metric compactifications of the ray*, Topology and its Applications 173 (2014),
28–31); the proof here does not follow that paper, which was not consulted.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace

open scoped NNReal

namespace TopologyByExample.OpenProblems.Resolved.RayCompactifications

open RayWords RaySpaces

/-- A family of paths around a copy of `X` such that for countably many of them there is another
one with a different pattern of values of a continuous function. -/
private theorem exists_paths (X : Type) [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    [Nontrivial X] : ∃ (E : Type) (_ : MetricSpace E) (P : Set E) (γ : (ℕ → ℕ) → ℝ≥0 → E)
      (F : E → ℝ), P.Nontrivial ∧ Nonempty (P ≃ₜ X) ∧ (∀ x, Winds P (γ x)) ∧ Continuous F ∧
      ∀ z : ℕ → ℕ → ℕ, ∃ x, ∀ n, ¬ ∃ θ : ℝ≥0 ≃o ℝ≥0, ∀ t,
        |F (γ (z n) (θ t)) - F (γ x t)| ≤ 1 / 16 := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let κ := kuratowskiEmbedding X
  have hκ : Isometry κ := kuratowskiEmbedding.isometry X
  have hD : 0 < dist a b := dist_pos.2 hab
  let F (q : lp (fun _ : ℕ ↦ ℝ) ⊤) : ℝ := dist q (κ a) / dist a b
  have hF : Continuous F := (continuous_id.dist continuous_const).div_const _
  have hF' (q r) : |F q - F r| ≤ dist q r / dist a b := by
    rw [← sub_div, abs_div, abs_of_pos hD]
    exact div_le_div_of_nonneg_right (abs_dist_sub_le _ _ _) hD.le
  obtain ⟨p, hp1, hp2, hp3, hp4⟩ := exists_sequences (φ := F ∘ κ) (hF.comp hκ.continuous)
    (a := a) (b := b) (by simp [F]) (by
      change dist (κ b) (κ a) / _ = 1
      rw [hκ.dist_eq, dist_comm, div_self hD.ne']) (η := dist a b / 32) (by positivity)
  choose γ hγ1 hγ2 hγ3 using fun x ↦ exists_path (κ ∘ p x)
  simp only [Function.comp, hκ.dist_eq] at hγ3
  refine ⟨_, inferInstance, range κ, γ, F, ⟨κ a, ⟨a, rfl⟩, κ b, ⟨b, rfl⟩, hκ.injective.ne hab⟩,
    ⟨hκ.isEmbedding.toHomeomorph.symm⟩, fun x ↦ ⟨hγ1 x, isCompact_range hκ.continuous,
      range_nonempty _, ?_, ?_⟩, hF, fun z ↦ ?_⟩
  · refine squeeze_zero (fun _ ↦ Metric.infDist_nonneg) (fun t ↦
      (Metric.infDist_le_dist_of_mem (mem_range_self (p x ⌊t⌋₊))).trans (hγ3 x t)) ?_
    exact (hp2 x).comp tendsto_nat_floor_atTop
  · rintro _ ⟨q, rfl⟩ δ hδ
    refine frequently_atTop.2 fun s ↦ ?_
    obtain ⟨m, hm⟩ := exists_nat_ge s
    obtain ⟨k, hk, hk'⟩ := frequently_atTop.1 (hp3 x q δ hδ) m
    refine ⟨k, hm.trans (by exact_mod_cast hk), ?_⟩
    rw [hγ2]; change dist (κ _) (κ _) < δ
    rwa [hκ.dist_eq]
  · obtain ⟨x, hx⟩ := hp4 z
    have hnear (y : ℕ → ℕ) (t : ℝ≥0) : |F (γ y t) - F (κ (p y ⌊t⌋₊))| ≤ 1 / 32 := by
      refine (hF' _ _).trans ((div_le_iff₀ hD).2 ?_)
      linarith [hγ3 y t, hp1 y ⌊t⌋₊]
    refine ⟨x, fun n ⟨θ, hθ⟩ ↦ hx n ⟨θ, fun t ↦ ?_⟩⟩
    have h1 := abs_le.1 (hθ t)
    have h2 := abs_le.1 (hnear x t)
    have h3 := abs_le.1 (hnear (z n) (θ t))
    exact abs_le.2 ⟨by simp only [Function.comp]; linarith [h1.1, h2.1, h3.2],
      by simp only [Function.comp]; linarith [h1.2, h2.2, h3.1]⟩

/-- Every metric continuum is the remainder of uncountably many pairwise non-homeomorphic metric
compactifications of `[0, ∞)`. -/
public theorem op1210 :
    Opit2Ch18To37.IllanesUncountableRayCompactificationsWithPrescribedRemainder := by
  intro X _ hX
  obtain ⟨⟨hnt, hcs, hcon, -⟩, hmet⟩ := hX
  let _ : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨E, _, P, γ, F, hP, ⟨hPX⟩, W, hF, hdiag⟩ := exists_paths X
  let Y (x : ℕ → ℕ) : Type := space P (γ x)
  have hYc (x) : CompactSpace (Y x) := isCompact_iff_compactSpace.1 (W x).isCompact_space
  let s : Setoid (ℕ → ℕ) := ⟨fun x y ↦ Nonempty (Y x ≃ₜ Y y), fun x ↦ ⟨.refl _⟩,
    fun ⟨h⟩ ↦ ⟨h.symm⟩, fun ⟨h⟩ ⟨k⟩ ↦ ⟨h.trans k⟩⟩
  refine ⟨Quotient s, fun i ↦ Y i.out, fun i ↦ inferInstance, fun hι ↦ ?_, fun i ↦ ?_,
    fun i j hij h ↦ hij ?_⟩
  · -- countably many types would leave no room for a further pattern
    let G (x : ℕ → ℕ) : C(Y x, ℝ) := ⟨fun y ↦ F y.val.1, by fun_prop⟩
    let g (i : Quotient s) (j : ℕ) : C(Y i.out, ℝ) := denseSeq _ j
    let A (x : ℕ → ℕ) (c : Quotient s × ℕ) : Prop :=
      ∃ h : Y x ≃ₜ Y c.1.out, ∀ y, |G x y - g c.1 c.2 (h y)| < 1 / 32
    have hA (x : ℕ → ℕ) : ∃ c, A x c := by
      obtain ⟨h⟩ : Nonempty (Y x ≃ₜ Y (Quotient.mk s x).out) :=
        Setoid.symm (Quotient.mk_out (s := s) x)
      obtain ⟨j, hj⟩ := (denseRange_denseSeq C(Y (Quotient.mk s x).out, ℝ)).exists_dist_lt
        ((G x).comp ⟨h.symm, h.symm.continuous⟩) (show (0 : ℝ) < 1 / 32 by norm_num)
      refine ⟨(Quotient.mk s x, j), h, fun y ↦ ?_⟩
      have := (ContinuousMap.dist_apply_le_dist (h y)).trans_lt hj
      rw [Real.dist_eq] at this
      simpa using this
    have : Nonempty (Quotient s) := ⟨Quotient.mk s 0⟩
    obtain ⟨ν, hν⟩ := exists_surjective_nat (Quotient s × ℕ)
    classical
    let z (n : ℕ) : ℕ → ℕ := if h : ∃ x, A x (ν n) then h.choose else 0
    obtain ⟨x, hx⟩ := hdiag z
    obtain ⟨c, hc⟩ := hA x
    obtain ⟨n, rfl⟩ := hν c
    have hz : A (z n) (ν n) := by
      have h : ∃ x, A x (ν n) := ⟨x, hc⟩
      simp only [z, dite_eq_left h]
      exact h.choose_spec
    obtain ⟨h, hh⟩ := hc
    obtain ⟨k, hk⟩ := hz
    obtain ⟨θ, hθ⟩ := exists_orderIso (W x) (W (z n)) hP hP (h.trans k.symm)
    refine hx n ⟨θ, fun t ↦ ?_⟩
    have h1 := abs_lt.1 (hh (toSpace P (γ x) t))
    have h2 := hk (toSpace P (γ (z n)) (θ t))
    rw [← hθ t, Homeomorph.trans_apply, k.apply_symm_apply] at h2
    have h3 : G (z n) (k.symm (h (toSpace P (γ x) t))) = F (γ (z n) (θ t)) := by
      rw [← Homeomorph.trans_apply, hθ t]; rfl
    rw [h3] at h2
    have h4 : G x (toSpace P (γ x) t) = F (γ x t) := rfl
    rw [h4] at h1
    have h2 := abs_lt.1 h2
    exact abs_le.2 ⟨by linarith [h1.2, h2.1], by linarith [h1.1, h2.2]⟩
  · have hcn : ConnectedSpace (Y i.out) := (W i.out).connectedSpace
    have hnt : Nontrivial (Y i.out) := (W i.out).isEmbedding_toSpace.injective.nontrivial
    let φ : Ici (0 : ℝ) ≃ₜ ℝ≥0 :=
      { toFun := fun t ↦ ⟨t.val, t.property⟩
        invFun := fun t ↦ ⟨t.val, t.property⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
    have hr : range (toSpace P (γ i.out) ∘ φ) = range (toSpace P (γ i.out)) :=
      φ.surjective.range_comp _
    refine ⟨⟨⟨hnt, hYc _, hcn, inferInstance⟩, inferInstance⟩, toSpace P (γ i.out) ∘ φ,
      (W i.out).isEmbedding_toSpace.comp φ.isEmbedding, ?_, ?_, ?_⟩
    · rw [hr]; exact (W i.out).dense_range
    · rw [hr]; exact Winds.isOpen_range
    · rw [hr]
      obtain ⟨e⟩ := Winds.nonempty_homeomorph (P := P) (γ := γ i.out)
      exact ⟨e.trans hPX⟩
  · rw [← i.out_eq, ← j.out_eq]
    exact Quotient.sound h

end TopologyByExample.OpenProblems.Resolved.RayCompactifications
