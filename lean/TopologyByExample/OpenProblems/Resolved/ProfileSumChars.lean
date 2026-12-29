/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSumBaire
public import TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable
import Mathlib.Tactic

/-!
# Finding a large oscillation under finitely many constraints

The restriction of the character group to a finite set is totally bounded.
A character with a sufficiently large oscillation near the identity
retains most of this oscillation after division by a nearby representative
from a fixed finite net.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


@[expose] public noncomputable section

open TopologicalSpace Solutions.CompactAbelian

theorem len_le (z : Circle) : len z ≤ 2 := by
  simpa [Circle.norm_coe, one_add_one_eq_two, len] using norm_sub_le (z : ℂ) 1

theorem unit_sq (z : Circle) :
    (z : ℂ).re * (z : ℂ).re + (z : ℂ).im * (z : ℂ).im = 1 := by
  rw [← Complex.normSq_apply, ← Complex.sq_norm, Circle.norm_coe, one_pow]

theorem len_sq (z : Circle) : len z ^ 2 = 2 - 2 * (z : ℂ).re := by
  simp only [len,Complex.sq_norm,Complex.normSq_apply,Complex.sub_re,
    Complex.one_re,Complex.sub_im,Complex.one_im]
  nlinarith [unit_sq z]

theorem large_power {z : Circle} (h : z ≠ 1) : ∃ n : ℕ, 5/4 ≤ len (z ^ n) := by
  by_contra! hn
  apply h
  apply eq_one_of_forall_pow_mem_halfPlane
  intro n _
  change 0 < ((z ^ n : Circle) : ℂ).re
  nlinarith [len_sq (z ^ n), len_pos (z ^ n), hn n]

variable {X : Type} [CommGroup X] [TopologicalSpace X]

theorem approx (F : Finset X) {t : ℝ} (ht : 0 < t) :
    ∃ S : Finset (ContinuousMonoidHom X Circle), ∀ χ : ContinuousMonoidHom X Circle,
      ∃ ψ ∈ S, ∀ x ∈ F, len (χ x / ψ x) < t := by
  let f : ContinuousMonoidHom X Circle → (F → Circle) := fun χ x => χ x
  have hc : IsCompact (closure (range f)) := isClosed_closure.isCompact
  obtain ⟨S,hS⟩ := hc.elim_finite_subcover (fun χ => Metric.ball (f χ) t)
    (fun _ => Metric.isOpen_ball) fun y hy => by
      obtain ⟨_,⟨χ,rfl⟩,hχ⟩ := Metric.mem_closure_iff.mp hy t ht
      exact mem_iUnion.mpr ⟨χ,hχ⟩
  refine ⟨S,fun χ => ?_⟩
  obtain ⟨ψ,hψ,h⟩ := mem_iUnion₂.mp (hS (subset_closure (mem_range_self χ)))
  refine ⟨ψ,hψ,fun x hx => ?_⟩
  rw [len_dist]
  exact lt_of_le_of_lt (dist_le_pi_dist (f χ) (f ψ) ⟨x,hx⟩) h

variable [IsTopologicalGroup X] [CompactSpace X] [T2Space X] [Infinite X]

theorem oscillation (F : Finset X) {U : Set X} (hu : U ∈ 𝓝 (1 : X))
    {t : ℝ} (ht : 0 < t) : ∃ (χ : ContinuousMonoidHom X Circle) (x : X),
    x ∈ U ∧ 1 ≤ len (χ x) ∧ ∀ y ∈ F, len (χ y) < t := by
  obtain ⟨S,hS⟩ := approx F ht
  have ha : ∀ᶠ x in 𝓝 (1 : X), ∀ ψ ∈ S, len (ψ x) ≤ 1/4 :=
    (eventually_all_finset _).mpr fun ψ _ =>
      ((continuous_len.comp ψ.continuous).tendsto _).eventually_le_const
        (by simp [len_one])
  obtain ⟨x,hx,hψ,hx₁⟩ : ∃ x ∈ U, (∀ ψ ∈ S, len (ψ x) ≤ 1/4) ∧ x ≠ 1 := by
    by_contra! he
    have ho : IsOpen ({1} : Set X) := by
      rw [isOpen_iff_mem_nhds]
      rintro x (rfl : x = 1)
      exact mem_of_superset (inter_mem hu ha) (fun x hx => he x hx.1 hx.2)
    have := discreteTopology_of_isOpen_singleton_one ho
    exact (Set.infinite_univ (α := X)) (isCompact_iff_finite.mp isCompact_univ)
  obtain ⟨χ,hχ⟩ := charsSeparate_of_compact X x hx₁
  obtain ⟨n,hn⟩ := large_power hχ
  obtain ⟨ψ,hψ',hψ''⟩ := hS (χ ^ n)
  refine ⟨χ ^ n / ψ, x, hx, ?_, hψ''⟩
  change 1 ≤ len ((χ ^ n) x / ψ x)
  have h := len_mul ((χ ^ n) x / ψ x) (ψ x)
  rw [div_mul_cancel, ContinuousMonoidHom.pow_apply] at h
  rw [ContinuousMonoidHom.pow_apply]
  linarith [hψ _ hψ']

theorem r_anti : Antitone r :=
  antitone_nat_of_succ_le fun n => (sub_pos.mp (err_pos n)).le

theorem r_le (n) : r n ≤ 1 := by
  simpa [r] using r_anti (Nat.zero_le n)

/-- Index of the scale assigned to a position by unpairing. -/
def label (n : ℕ) := n.unpair.1

/-- A scale sequence taking each harmonic value infinitely often. -/
def scale (n) := r (label n)

/-- Supply of characters at a given choice of weights. -/
def Supply (X : Type) [CommGroup X] [TopologicalSpace X] (w : ℕ → ℝ) : Prop :=
  ∀ (n : ℕ) (F : Finset X) (U : Set X), U ∈ 𝓝 (1 : X) →
    ∃ (χ : ContinuousMonoidHom X Circle) (x : X), x ∈ U ∧
      w n * len (χ x) ∈ Icc (scale n) (2 * scale n) ∧
      ∀ y ∈ F, w n * len (χ y) ≤ err n

theorem supply_scale : Supply X scale := by
  intro n F U hu
  obtain ⟨χ,x,hx,h,h'⟩ := oscillation F hu (err_pos n)
  have hs : 0 < scale n := r_pos _
  refine ⟨χ,x,hx, ⟨le_mul_of_one_le_right hs.le h, ?_⟩, fun y hy => ?_⟩
  · rw [mul_comm]
    exact mul_le_mul_of_nonneg_right (len_le _) hs.le
  exact (mul_le_of_le_one_left (len_pos _) (show scale n ≤ 1 from r_le _)).trans (h' y hy).le

theorem supply_one [LocallyConnectedSpace X] : Supply X (fun _ => 1) := by
  intro n F U hu
  obtain ⟨V,hv,hv',hvu⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace X) _ _ hu
  obtain ⟨χ,x,hx,h,h'⟩ := oscillation F hv (err_pos n)
  have hs : 0 < scale n := r_pos _
  obtain ⟨y,hy,he⟩ := hv'.intermediate_value (mem_of_mem_nhds hv) hx
    (continuous_len.comp χ.continuous).continuousOn
    (show scale n ∈ Icc (len (χ 1)) (len (χ x)) from
      ⟨by rw [map_one,len_one]; exact hs.le, (r_le _).trans h⟩)
  change len (χ y) = scale n at he
  refine ⟨χ,y,hvu hy,?_,fun z hz => ?_⟩
  · rw [one_mul,he]
    exact ⟨le_rfl,by linarith⟩
  rw [one_mul]
  exact (h' _ hz).le

end

end TopologyByExample.OpenProblems.Resolved.SummableTests
