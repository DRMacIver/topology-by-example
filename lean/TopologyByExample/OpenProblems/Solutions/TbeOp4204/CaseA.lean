/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4204.Construction

/-!
# A disc with a spiral: closed sets containing the centre

If the nonempty closed set `F` contains the centre of the disc, rotate the disc by the speed and
advance the spiral by the speed. The resulting map is a continuous bijection of `X` (rotations are
injective and onto each circle; advancing is strictly increasing and onto `[0, ∞)` because
`G 0 = s 0 = 0`), so it is monotone, and its fixed points are exactly the points of speed `0`,
together with the centre, which lies in `F`.

We also record the criterion for monotonicity used in both cases: a continuous surjection
`X → X` whose fibres are subsingletons or circles of the disc is monotone.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-- A continuous surjection whose fibres are subsingletons or circles of the disc is monotone. -/
theorem isMonotoneMap_of {f : X → X} (hc : Continuous f) (hs : Function.Surjective f)
    (hfib : ∀ y, (f ⁻¹' {y}).Subsingleton ∨ ∃ r ∈ Icc (0 : ℝ) 1, f ⁻¹' {y} = circleSet r) :
    IsMonotoneMap f := by
  refine ⟨hc, hs, fun y ↦ ?_⟩
  rcases hfib y with h | ⟨r, hr, h⟩
  · obtain ⟨x, hx⟩ := hs y
    exact ⟨⟨x, hx⟩, h.isPreconnected⟩
  · rw [h]; exact isConnected_circleSet hr

section general

variable {F : Set X} {Δ : X → E}

theorem fX_gX (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 ≤ t) : fX hΔ (gX t) = gX (G F t) :=
  Subtype.ext (by rw [fX_val, fE_gX hΔ ht, gX_val (G_nonneg ht)])

theorem fX_disc_val (hΔ : DiscData F Δ) {p : X} (hp : (p : E).2 = 0) : (fX hΔ p : E) = Δ p := by
  rw [fX_val, fE_disc hp]

/-- A spiral point `γ t`, `t > 0`, is fixed iff its speed vanishes. -/
theorem fX_gX_eq_iff (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 < t) :
    fX hΔ (gX t) = gX t ↔ spd F (gX t) = 0 := by
  rw [fX_gX hΔ ht.le]
  constructor
  · intro h
    have := gX_injOn (mem_Ici.2 (G_nonneg ht.le)) (mem_Ici.2 ht.le) h
    unfold G at this; linarith
  · intro h; congr 1; unfold G; rw [h, add_zero]

/-- The image of a spiral point `γ t`, `t > 0`, is not in the disc. -/
theorem fX_gX_snd_pos (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 < t) : 0 < (fX hΔ (gX t) : E).2 := by
  rw [fX_gX hΔ ht.le]; exact gX_snd_pos (lt_of_lt_of_le ht (le_G t))

end general

section caseA

variable (F : Set X)

/-- The rotation of the disc by the speed. -/
def DeltaA (p : X) : E := ((p : E).1 * cis (spd F p), 0)

variable {F}

theorem discDataA (hc : c0 ∈ F) (hF : IsClosed F) (hne : F.Nonempty) : DiscData F (DeltaA F) where
  cont := by
    unfold DeltaA
    exact ((continuous_fst.comp continuous_subtypeVal).mul
      (continuous_cis.comp (continuous_spd F))).prodMk continuous_const
  centre := by
    rw [(spd_eq_zero_iff hF hne c0).2 hc]
    simp [DeltaA, c0, gam_zero]
  boundary _ _ _ := rfl
  mem p _ := Or.inl ⟨by
    change ‖(p : E).1 * cis (spd F p)‖ ≤ 1
    rw [norm_mul, norm_cis, mul_one]; exact norm_le_one p, rfl⟩

variable (hc : c0 ∈ F) (hF : IsClosed F) (hne : F.Nonempty)
include hc hF hne

theorem fixed_caseA : {p : X | fX (discDataA hc hF hne) p = p} = F := by
  ext p
  simp only [mem_ofPred_eq]
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · have key : fX (discDataA hc hF hne) p = p ↔ (p : E).1 * cis (spd F p) = (p : E).1 := by
      constructor
      · intro h
        have := congrArg (fun q : X ↦ (q : E).1) h
        simpa [fX_disc_val _ hp, DeltaA] using this
      · intro h
        refine Subtype.ext (Prod.ext ?_ ?_)
        · rw [fX_disc_val _ hp]; exact h
        · rw [fX_disc_val _ hp, hp]; rfl
    rw [key]
    constructor
    · intro h
      by_cases hz : (p : E).1 = 0
      · have : p = c0 := Subtype.ext (Prod.ext hz hp)
        rw [this]; exact hc
      · have h1 : cis (spd F p) = 1 := by
          have := mul_left_cancel₀ hz (h.trans (mul_one _).symm)
          exact this
        refine (spd_eq_zero_iff hF hne p).1 (eq_zero_of_cis_eq_one (spd_nonneg F p) ?_ h1)
        have := spd_le_half hne p; have := Real.two_le_pi; linarith
    · intro h
      rw [(spd_eq_zero_iff hF hne p).2 h, cis_zero, mul_one]
  · rw [fX_gX_eq_iff _ ht, spd_eq_zero_iff hF hne]

theorem injective_caseA : Function.Injective (fX (discDataA hc hF hne)) := by
  intro p q h
  have hv : (fX (discDataA hc hF hne) p : E) = fX (discDataA hc hF hne) q := congrArg _ h
  rcases cases_point p with hp | ⟨t, ht, rfl⟩ <;> rcases cases_point q with hq | ⟨u, hu, rfl⟩
  · rw [fX_disc_val _ hp, fX_disc_val _ hq] at hv
    exact rot_inj hp hq (congrArg Prod.fst hv)
  · have h1 := fX_gX_snd_pos (discDataA hc hF hne) hu
    rw [← hv, fX_disc_val _ hp] at h1
    exact absurd h1 (lt_irrefl 0)
  · have h1 := fX_gX_snd_pos (discDataA hc hF hne) ht
    rw [hv, fX_disc_val _ hq] at h1
    exact absurd h1 (lt_irrefl 0)
  · rw [fX_gX _ ht.le, fX_gX _ hu.le] at h
    have := gX_injOn (mem_Ici.2 (G_nonneg ht.le)) (mem_Ici.2 (G_nonneg hu.le)) h
    rw [G_injOn (mem_Ici.2 ht.le) (mem_Ici.2 hu.le) this]

theorem surjective_caseA : Function.Surjective (fX (discDataA hc hF hne)) := by
  intro y
  rcases cases_point y with hy | ⟨τ, hτ, rfl⟩
  · obtain ⟨p, hp, -, hpy⟩ := rot_surj hne ⟨norm_nonneg _, norm_le_one y⟩ (y : E).1 rfl
    refine ⟨p, Subtype.ext (Prod.ext ?_ ?_)⟩
    · rw [fX_disc_val _ hp]; exact hpy
    · rw [fX_disc_val _ hp, hy]; rfl
  · have h0 : G F 0 ≤ τ := by
      rw [G_zero, (spd_eq_zero_iff hF hne c0).2 hc]; exact hτ.le
    obtain ⟨t, ht, -, hGt⟩ := exists_G_eq h0
    exact ⟨gX t, by rw [fX_gX _ ht, hGt]⟩

theorem isMonotoneMap_caseA : IsMonotoneMap (fX (discDataA hc hF hne)) :=
  isMonotoneMap_of (continuous_fX _) (surjective_caseA hc hF hne)
    (fun _ ↦ Or.inl (fun _ ha _ hb ↦ injective_caseA hc hF hne (ha.trans hb.symm)))

end caseA

end TopologyByExample.OpenProblems.Solutions.TbeOp4204
