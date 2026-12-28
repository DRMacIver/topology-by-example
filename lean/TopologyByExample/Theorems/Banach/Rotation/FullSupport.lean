/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Detection
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# No nontrivial norm-splitting projections on a transitive non-Hilbert space

Baire category supplies a vector of full support for a commuting family of
splitting projections. Transitivity transports it into any nontrivial kernel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [CompleteSpace E] [TopologicalSpace.SeparableSpace E] {p : ℝ}

open TopologicalSpace

/-- A vector annihilated by no nonzero splitting projection. -/
theorem Splits.exists_full_support (hp : 0 < p)
    (hc : ∀ P Q : E →ₗ[ℝ] E, Splits (energy p) P → Splits (energy p) Q →
      ∀ u, P (Q u) = Q (P u)) :
    ∃ x : E, ∀ P : E →ₗ[ℝ] E, Splits (energy p) P → P x = 0 → ∀ y, P y = 0 := by
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen
    (fun n ↦ isOpen_detecting hp (denseSeq E n))
    (fun n ↦ dense_detecting hp hc (denseSeq E n))).nonempty
  refine ⟨x, fun P hP hPx y ↦ ?_⟩
  by_contra hn
  let z := (2 / ‖P y‖) • y
  have he : ‖P z‖ = 2 := by
    rw [show P z = (2 / ‖P y‖) • P y from map_smul _ _ _, norm_smul,
      Real.norm_of_nonneg (by positivity), div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hn)]
  obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq E) z 1 zero_lt_one
  rw [dist_eq_norm] at hn
  have hl := (hP.contract hp (z - denseSeq E n)).trans_lt hn
  rw [map_sub] at hl
  obtain ⟨d, hd, h⟩ := mem_iInter.mp hx n
  have hv : 1 ≤ ‖P (denseSeq E n)‖ := by
    linarith [norm_sub_norm_le (P z) (P (denseSeq E n))]
  have hh := h P hP hv
  rw [hPx, norm_zero] at hh
  exact hd.not_ge hh

/-- A nontrivial splitting of a transitive separable Banach space forces
the norm to come from an inner product. -/
theorem SphereTransitive.innerProductSpaceable_of_split (ht : SphereTransitive E)
    (hp : 0 < p) {P : E →ₗ[ℝ] E} (hP : Splits (energy p) P) {v : E}
    (h₀ : P v ≠ 0) (h₁ : P v ≠ v) : InnerProductSpaceable E := by
  by_contra he
  obtain ⟨x, hx⟩ := Splits.exists_full_support hp
    (fun _ _ h k ↦ Splits.commute_of_transitive ht he hp h k)
  let y := v - P v
  have hy : y ≠ 0 := sub_ne_zero.mpr (Ne.symm h₁)
  have hpy : P y = 0 := (map_sub _ _ _).trans (sub_eq_zero.mpr (hP.idem v).symm)
  have heq : ‖x‖ = ‖(‖x‖ / ‖y‖) • y‖ := by
    rw [norm_smul, Real.norm_of_nonneg (by positivity),
      div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hy)]
  obtain ⟨g, hg⟩ := ht.move heq
  have hv := hx _ (hP.conjugate g) (by
    change g.symm (P (g x)) = 0
    rw [hg, map_smul, hpy, smul_zero, map_zero]) (g.symm v)
  change g.symm (P (g (g.symm v))) = 0 at hv
  rw [g.apply_symm_apply] at hv
  exact h₀ (g.symm.injective (hv.trans (map_zero g.symm).symm))

end TopologyByExample.Banach.Rotation
