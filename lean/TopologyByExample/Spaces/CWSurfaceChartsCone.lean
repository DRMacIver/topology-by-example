/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts

/-!
# Plane charts from cones on circles

A continuous family of embedded circles shrinking to a single point at radius zero
parametrizes a closed disk when the radius can be recovered continuously. Its open
disk gives a plane chart if the positive locus of the complementary radius is exactly
the image of that open disk.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWSurfaceCharts

open Set Metric Topology Function
open scoped unitInterval

private abbrev Disk := closedBall (0 : ℂ) 1

private def polar (p : I × Circle) : Disk :=
  ⟨p.1.val • (p.2 : ℂ), by
    rw [mem_closedBall, dist_zero_right, norm_smul, Real.norm_eq_abs, abs_of_nonneg p.1.property.1,
      Circle.norm_coe, mul_one]
    exact p.1.property.2⟩

private theorem norm_polar (p : I × Circle) : ‖(polar p).val‖ = p.1.val := by
  simp only [polar, norm_smul, Real.norm_eq_abs, abs_of_nonneg p.1.property.1,
    Circle.norm_coe, mul_one]

private theorem polar_quotient : IsQuotientMap polar := by
  have hc : Continuous polar :=
    ((continuous_subtypeVal.comp continuous_fst).smul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  refine hc.isClosedMap.isQuotientMap hc ?_
  rintro ⟨z, hz⟩
  by_cases h : z = 0
  · exact ⟨(0, 1), Subtype.ext (by simp [polar, h])⟩
  have hn : ‖z‖ ≠ 0 := norm_ne_zero_iff.mpr h
  let r : I := ⟨‖z‖, norm_nonneg _, by simpa only [mem_closedBall, dist_zero_right] using hz⟩
  let c : Circle := ⟨‖z‖⁻¹ • z, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_cancel₀ hn])⟩
  exact ⟨(r, c), Subtype.ext (smul_inv_smul₀ hn z)⟩

private theorem polar_eq (p q : I × Circle) :
    polar p = polar q ↔ p.1 = q.1 ∧ (p.1 = 0 ∨ p.2 = q.2) := by
  rcases p with ⟨r, c⟩
  rcases q with ⟨s, d⟩
  constructor
  · intro h
    have hr : r = s := Subtype.ext ((norm_polar (r, c)).symm.trans
      ((congrArg (fun z : Disk ↦ ‖z.val‖) h).trans (norm_polar (s, d))))
    subst s
    refine ⟨rfl, or_iff_not_imp_left.mpr fun hn ↦ ?_⟩
    have hne : r.val ≠ 0 := fun h ↦ hn (Subtype.ext h)
    exact Subtype.ext ((smul_right_injective ℂ hne) (congrArg Subtype.val h))
  · rintro ⟨rfl, h | h⟩
    · change r = 0 at h
      subst r
      exact Subtype.ext (by simp [polar])
    · exact congrArg (fun c ↦ polar (r, c)) h

/-- A cone on a circle with continuous complementary radius and open interior provides
two-dimensional charts on that interior. -/
public theorem cone_chart {X : Type} [TopologicalSpace X] [T2Space X]
    (w : X → ℝ) (hw : Continuous w)
    (f : I × Circle → X) (hf : Continuous f)
    (value : ∀ p, w (f p) = 1 - p.1.val)
    (center : ∀ c d, f (0, c) = f (0, d))
    (separate : ∀ (r : I), 0 < r.val → Injective fun c ↦ f (r, c))
    (cover : ∀ x, 0 < w x → ∃ p, f p = x) (x : X) (hx : 0 < w x) :
    LocalModels.At x (Fin 2 → ℝ) := by
  have fibres (p q : I × Circle) : f p = f q ↔ polar p = polar q := by
    rw [polar_eq]
    rcases p with ⟨r, c⟩
    rcases q with ⟨s, d⟩
    change f (r, c) = f (s, d) ↔ r = s ∧ (r = 0 ∨ c = d)
    constructor
    · intro h
      have he : 1 - r.val = 1 - s.val := by rw [← value (r, c), h, value]
      have hr : r = s := Subtype.ext (by linarith)
      subst s
      refine ⟨rfl, or_iff_not_imp_left.mpr fun hn ↦ ?_⟩
      exact separate r (lt_of_le_of_ne r.property.1 fun h ↦ hn (Subtype.ext h.symm)) h
    · rintro ⟨rfl, rfl | rfl⟩
      · exact center c d
      · rfl
  choose a ha using polar_quotient.surjective
  let g : Disk → X := f ∘ a
  have eq (p : I × Circle) : g (polar p) = f p := (fibres _ _).mpr (ha _)
  have hc : Continuous g := polar_quotient.continuous_iff.mpr
    (show Continuous (g ∘ polar) from (show g ∘ polar = f from funext eq).symm ▸ hf)
  have hi : Injective g := by
    intro z z' h
    exact (ha z).symm.trans (((fibres _ _).mp h).trans (ha z'))
  have hv (z : Disk) : w (g z) = 1 - ‖z.val‖ := by
    obtain ⟨p, rfl⟩ := polar_quotient.surjective z
    rw [eq, value, norm_polar]
  let k : ball (0 : ℂ) 1 → X := g ∘ inclusion ball_subset_closedBall
  have hr : range k = {y | 0 < w y} := by
    ext y
    constructor
    · rintro ⟨z, rfl⟩
      change 0 < w (g _)
      rw [hv, sub_pos]
      simpa only [mem_ball, dist_zero_right] using z.property
    · intro hy
      obtain ⟨p, rfl⟩ := cover y hy
      have h : (polar p).val ∈ ball (0 : ℂ) 1 := by
        rw [mem_ball, dist_zero_right, norm_polar]
        exact sub_pos.mp ((value p) ▸ (show 0 < w (f p) from hy))
      exact ⟨⟨_, h⟩, eq p⟩
  have hk : IsOpenEmbedding k :=
    ⟨(hc.isClosedEmbedding hi).isEmbedding.comp (IsEmbedding.inclusion _),
      hr.symm ▸ isOpen_lt continuous_const hw⟩
  obtain ⟨z, rfl⟩ := (show x ∈ range k by rw [hr]; exact hx)
  have h := LocalModels.At.pull isOpen_ball.isOpenEmbedding_subtypeVal (LocalModels.self z.val)
  exact (h.push hk).change (Complex.equivRealProdCLM.toHomeomorph.trans
    Homeomorph.finTwoArrow.symm)

end TopologyByExample.CWSurfaceCharts
