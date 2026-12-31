/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.ConeExtension
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# Radial coordinates in the closed unit ball

A sphere parametrization extends over radial segments. The common compact
parameter space includes a separate point for the center, so the result
also covers the zero-dimensional space with empty unit sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Metric

namespace TopologyByExample.PL

open scoped unitInterval

variable {E B X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace B] [TopologicalSpace X]

namespace StarChart

variable (e : B ≃ₜ sphere (0 : E) 1)

/-- Radial interpolation in a real normed space. -/
def ray (p : I × B) : closedBall (0 : E) 1 :=
  ⟨p.1.val • (e p.2).val, mem_closedBall_zero_iff.mpr (by
    rw [norm_smul, Real.norm_of_nonneg p.1.property.1, norm_eq_of_mem_sphere (e p.2), mul_one]
    exact p.1.property.2)⟩

theorem continuous_ray : Continuous (ray e) :=
  Continuous.subtype_mk ((continuous_subtypeVal.comp continuous_fst).smul
    (continuous_subtypeVal.comp (e.continuous.comp continuous_snd))) _

theorem norm_ray (t : I) (x : B) : ‖(ray e (t, x)).val‖ = t.val := by
  change ‖t.val • (e x).val‖ = _
  rw [norm_smul, Real.norm_of_nonneg t.property.1, norm_eq_of_mem_sphere (e x), mul_one]

theorem ray_injective (t : I) (ht : t ≠ 0) :
    Injective fun x ↦ ray e (t, x) := by
  intro x y hxy
  have h : t.val • (e x).val = t.val • (e y).val := congrArg Subtype.val hxy
  have hn : t.val ≠ 0 := fun h ↦ ht (Subtype.ext h)
  apply e.injective
  exact Subtype.ext (by simpa only [inv_smul_smul₀ hn] using congrArg (t.val⁻¹ • ·) h)

theorem exists_ray (x : closedBall (0 : E) 1) (hx : x.val ≠ 0) :
    ∃ t y, ray e (t, y) = x := by
  let t : I := ⟨‖x.val‖, norm_nonneg _, mem_closedBall_zero_iff.mp x.property⟩
  have hn := norm_ne_zero_iff.mpr hx
  let z : sphere (0 : E) 1 := ⟨‖x.val‖⁻¹ • x.val, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg _)), inv_mul_cancel₀ hn])⟩
  refine ⟨t, e.symm z, Subtype.ext ?_⟩
  change ‖x.val‖ • (e (e.symm z)).val = x.val
  rw [e.apply_symm_apply]
  exact smul_inv_smul₀ hn _

end StarChart

open StarChart

/-- Extend a homeomorphism to the unit sphere over a compact family of
radial segments. The extension takes the prescribed radius to the norm. -/
theorem extend_sphere_over_rays [CompactSpace B] [T2Space X]
    (e : B ≃ₜ sphere (0 : E) 1) (c : X) (r : I × B → X) (ρ : X → ℝ)
    (hr : Continuous r) (hc : ρ c = 0) (hn : ∀ t x, ρ (r (t, x)) = t.val)
    (hz : ∀ x, r (0, x) = c) (hi : ∀ t, t ≠ 0 → Injective fun x ↦ r (t, x))
    (ho : ∀ x, x = c ∨ ∃ t b, r (t, b) = x) :
    ∃ f : X ≃ₜ closedBall (0 : E) 1, (∀ x, ‖(f x).val‖ = ρ x) ∧
      ∀ t x, (f (r (t, x))).val = t.val • (e x).val := by
  let o : closedBall (0 : E) 1 := ⟨0, mem_closedBall_self zero_le_one⟩
  let g : Unit ⊕ (I × B) → X := Sum.elim (fun _ ↦ c) r
  let k : Unit ⊕ (I × B) → closedBall (0 : E) 1 := Sum.elim (fun _ ↦ o) (ray e)
  have hg : Surjective g := by
    intro x
    rcases ho x with rfl | ⟨t, b, rfl⟩
    · exact ⟨.inl (), rfl⟩
    · exact ⟨.inr (t, b), rfl⟩
  have hk : Surjective k := by
    intro x
    by_cases h : x.val = 0
    · exact ⟨.inl (), Subtype.ext h.symm⟩
    obtain ⟨t, y, rfl⟩ := exists_ray e x h
    exact ⟨.inr (t, y), rfl⟩
  have hnorm (p) : ‖(k p).val‖ = ρ (g p) := by
    rcases p with _ | ⟨t, b⟩
    · exact norm_zero.trans hc.symm
    · exact (norm_ray e t b).trans (hn t b).symm
  have hz' (x : B) : ray e (0, x) = o :=
    Subtype.ext (zero_smul ℝ (e x).val)
  have he (p q) : g p = g q ↔ k p = k q := by
    by_cases h : ρ (g p) = ρ (g q)
    · rcases p with _ | ⟨t, x⟩ <;> rcases q with _ | ⟨u, y⟩
      · exact iff_of_true rfl rfl
      · have hu : u = 0 := Subtype.ext ((hn u y).symm.trans (h.symm.trans hc))
        subst u
        exact iff_of_true (hz y).symm (hz' y).symm
      · have ht : t = 0 := Subtype.ext ((hn t x).symm.trans (h.trans hc))
        subst t
        exact iff_of_true (hz x) (hz' x)
      have ht : t = u := Subtype.ext ((hn t x).symm.trans (h.trans (hn u y)))
      subst u
      by_cases ht : t = 0
      · subst t
        exact iff_of_true ((hz x).trans (hz y).symm) ((hz' x).trans (hz' y).symm)
      exact (hi t ht).eq_iff.trans (ray_injective e t ht).eq_iff.symm
    refine iff_of_false (fun he ↦ h (congrArg ρ he)) fun he ↦ h ?_
    rw [← hnorm, ← hnorm, he]
  obtain ⟨f, hf⟩ := homeomorph_of_parameters g k
    (continuous_sum_dom.mpr ⟨continuous_const, hr⟩)
    (continuous_sum_dom.mpr ⟨continuous_const, continuous_ray e⟩) hg hk he
  refine ⟨f, fun x ↦ ?_, fun t b ↦ congrArg Subtype.val (hf (.inr (t, b)))⟩
  obtain ⟨p, rfl⟩ := hg x
  rw [hf, hnorm]

end TopologyByExample.PL
