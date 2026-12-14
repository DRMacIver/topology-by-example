/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Simply connected aspherical compact CW-complexes are contractible

We prove Whitehead's theorem for compact (hence finite) simply connected aspherical CW-complexes:
if `X` is a compact CW-complex that is simply connected (`π₁(X) = 0`) and aspherical
(`π_n(X) = 0` for all `n ≥ 2`), then `X` is contractible
(`cw_compact_simplyConnected_aspherical_contractible`) and therefore integrally acyclic
(`cw_compact_simplyConnected_aspherical_acyclic`).

The proof proceeds by finite induction on the `k`-skeleton `X^(k)`:
* On `X^(0)` (a finite discrete set of points), contract each 0-cell to a chosen basepoint `x₀`
  along a path using `PathConnectedSpace X`.
* Given a contraction `H_k : I × X^(k) → X` to `x₀`, for each `(k + 1)`-cell `Φ : D^(k+1) → X`
  the boundary map on `({0} × D^(k+1)) ∪ (I × ∂D^(k+1))` sends `{1} × ∂D^(k+1)` to `x₀`, defining
  an element of `π_{k+1}(X, x₀) = 0`. A null-homotopy rel boundary composed with radial projection
  from `(1, 0)` extends `H_k` continuously over `I × D^(k+1)`.
* Since `X` has finitely many cells (`cw_compact_finiteCells`), gluing over the finitely many
  compact closed cells produces a continuous contraction on `I × X^(k+1)` and, at the top
  dimension, on `I × X`.

## References

* J. H. C. Whitehead, *Combinatorial homotopy. I*, Bull. Amer. Math. Soc. 55 (1949), 213–245.
* A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002), Theorem 4.5.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u

section CubeDiskHelpers

/-- Linear map from the unit cube `Fin n → I` to the closed `ℓ^∞` unit ball `closedBall 0 1`. -/
private def cubeToBall (n : ℕ) (u : Fin n → I) : Fin n → ℝ :=
  fun i ↦ 2 * (u i : ℝ) - 1

private theorem continuous_cubeToBall (n : ℕ) : Continuous (cubeToBall n) :=
  continuous_pi fun i ↦
    (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply i))).sub continuous_const

private theorem cubeToBall_mem_closedBall (n : ℕ) (u : Fin n → I) :
    cubeToBall n u ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
  rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
  intro i
  dsimp only [cubeToBall]
  rw [Real.norm_eq_abs, abs_le]
  have h0 : (0 : ℝ) ≤ (u i : ℝ) := (u i).property.1
  have h1 : (u i : ℝ) ≤ 1 := (u i).property.2
  exact ⟨by linarith, by linarith⟩

private theorem cubeToBall_mem_sphere_iff (n : ℕ) (u : Fin n → I) :
    cubeToBall n u ∈ Metric.sphere (0 : Fin n → ℝ) 1 ↔ u ∈ Cube.boundary (Fin n) := by
  rw [mem_sphere_zero_iff_norm, Cube.boundary]
  have hle : ‖cubeToBall n u‖ ≤ 1 :=
    mem_closedBall_zero_iff.mp (cubeToBall_mem_closedBall n u)
  constructor
  · intro hnorm
    by_contra hnot
    have hlt : ‖cubeToBall n u‖ < 1 := (pi_norm_lt_iff zero_lt_one).mpr fun i ↦ by
      have hi0 : u i ≠ 0 := fun h ↦ hnot ⟨i, Or.inl h⟩
      have hi1 : u i ≠ 1 := fun h ↦ hnot ⟨i, Or.inr h⟩
      have h0 : (0 : ℝ) < (u i : ℝ) :=
        lt_of_le_of_ne (u i).property.1 (fun h ↦ hi0 (Subtype.ext h.symm))
      have h1 : (u i : ℝ) < 1 :=
        lt_of_le_of_ne (u i).property.2 (fun h ↦ hi1 (Subtype.ext h))
      dsimp only [cubeToBall]
      rw [Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith, by linarith⟩
    linarith
  · rintro ⟨i, hi | hi⟩
    · refine le_antisymm hle ?_
      calc (1 : ℝ) = |2 * (u i : ℝ) - 1| := by rw [hi]; norm_num
        _ = ‖cubeToBall n u i‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖cubeToBall n u‖ := norm_le_pi_norm _ i
    · refine le_antisymm hle ?_
      calc (1 : ℝ) = |2 * (u i : ℝ) - 1| := by rw [hi]; norm_num
        _ = ‖cubeToBall n u i‖ := (Real.norm_eq_abs _).symm
        _ ≤ ‖cubeToBall n u‖ := norm_le_pi_norm _ i

/-- Clamped inverse from `Fin n → ℝ` back to `Fin n → I`. -/
private def ballToCube (n : ℕ) (v : Fin n → ℝ) : Fin n → I :=
  fun i ↦ ⟨max 0 (min 1 ((v i + 1) / 2)), le_max_left _ _,
    max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_ballToCube (n : ℕ) : Continuous (ballToCube n) :=
  continuous_pi fun i ↦
    (continuous_const.max (continuous_const.min
      (((continuous_apply i).add continuous_const).div_const 2))).subtype_mk _

private theorem cubeToBall_ballToCube {n : ℕ} {v : Fin n → ℝ}
    (hv : v ∈ Metric.closedBall (0 : Fin n → ℝ) 1) :
    cubeToBall n (ballToCube n v) = v := by
  ext i
  have hi : |v i| ≤ 1 := by
    simpa [Real.norm_eq_abs] using (norm_le_pi_norm v i).trans (mem_closedBall_zero_iff.mp hv)
  rcases abs_le.mp hi with ⟨h1, h2⟩
  simp only [cubeToBall, ballToCube]
  rw [min_eq_right (by linarith), max_eq_right (by linarith)]
  ring

private theorem ballToCube_mem_boundary_of_sphere {n : ℕ} {v : Fin n → ℝ}
    (hv : v ∈ Metric.sphere (0 : Fin n → ℝ) 1) :
    ballToCube n v ∈ Cube.boundary (Fin n) := by
  rw [← cubeToBall_mem_sphere_iff n, cubeToBall_ballToCube (Metric.sphere_subset_closedBall hv)]
  exact hv

end CubeDiskHelpers

section NullHomotopyFromPi

variable {X : Type u} [TopologicalSpace X]

/-- In a simply connected aspherical space, every `n`-loop (`n ≥ 1`) is homotopic rel boundary
to the constant loop. -/
private theorem genLoop_homotopic_const [SimplyConnectedSpace X] [AsphericalSpace X]
    (x₀ : X) (n : ℕ) (hn : 1 ≤ n) (f : GenLoop (Fin n) X x₀) :
    GenLoop.Homotopic f GenLoop.const := by
  by_cases h2 : 2 ≤ n
  · have hsub : Subsingleton (HomotopyGroup.Pi n X x₀) := AsphericalSpace.out x₀ n h2
    exact Quotient.exact (@Subsingleton.elim (HomotopyGroup.Pi n X x₀) hsub
      (Quotient.mk _ f) (Quotient.mk _ GenLoop.const))
  · have hn1 : n = 1 := by omega
    subst hn1
    let γ : Path x₀ x₀ :=
      { toFun := fun t ↦ f.val (fun _ ↦ t)
        continuous_toFun := f.val.continuous.comp (continuous_pi fun _ ↦ continuous_id)
        source' := f.property _ ⟨0, Or.inl rfl⟩
        target' := f.property _ ⟨0, Or.inr rfl⟩ }
    have hγ : γ.Homotopic (Path.refl x₀) := SimplyConnectedSpace.paths_homotopic γ (Path.refl x₀)
    obtain ⟨H⟩ := hγ
    refine ⟨{
      toContinuousMap := ⟨fun p ↦ H (p.1, p.2 0),
        H.continuous.comp (continuous_fst.prodMk ((continuous_apply 0).comp continuous_snd))⟩
      map_zero_left := fun u ↦ by
        have h : H (0, u 0) = γ (u 0) := H.map_zero_left (u 0)
        change H (0, u 0) = f.val u
        rw [h]
        change f.val (fun _ ↦ u 0) = f.val u
        congr 1; ext i; fin_cases i; rfl
      map_one_left := fun u ↦ H.map_one_left (u 0)
      prop' := fun t u hu ↦ by
        have hfu : f.val u = x₀ := f.property u hu
        obtain ⟨i, hi | hi⟩ := hu
        · have hu0 : u 0 = 0 := by fin_cases i; exact hi
          change H (t, u 0) = f.val u
          rw [hu0, hfu]
          exact (H.prop' t 0 (Or.inl rfl)).trans γ.source
        · have hu0 : u 0 = 1 := by fin_cases i; exact hi
          change H (t, u 0) = f.val u
          rw [hu0, hfu]
          exact (H.prop' t 1 (Or.inr rfl)).trans γ.target }⟩

/-- Unfold the bottom face `{0} × D^n` and side walls `I × ∂D^n` onto `D^n`. -/
private def unfoldBox (n : ℕ) (v : Fin n → ℝ) : I × (Fin n → ℝ) :=
  if ‖v‖ ≤ 1 / 2 then
    (0, (2 : ℝ) • v)
  else
    (⟨min 1 (max 0 (2 * ‖v‖ - 1)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩,
      (‖v‖⁻¹ : ℝ) • v)

private theorem unfoldBox_side_smul (n : ℕ) (t : I) {v : Fin n → ℝ}
    (hv : v ∈ Metric.sphere (0 : Fin n → ℝ) 1) :
    unfoldBox n ((((t : ℝ) + 1) / 2) • v) = (t, v) := by
  have hv1 : ‖v‖ = 1 := mem_sphere_zero_iff_norm.mp hv
  have hc_pos : 0 < ((t : ℝ) + 1) / 2 := by linarith [t.property.1]
  have hnorm : ‖(((t : ℝ) + 1) / 2) • v‖ = ((t : ℝ) + 1) / 2 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hc_pos, hv1, mul_one]
  by_cases ht0 : (t : ℝ) = 0
  · have hle : ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by rw [hnorm, ht0]; norm_num
    simp only [unfoldBox, hle, ↓reduceIte]
    apply Prod.ext
    · ext; exact ht0.symm
    · rw [ht0, smul_smul]; norm_num
  · have hgt : ¬ ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
      rw [hnorm]; push Not
      have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      linarith
    simp only [unfoldBox, hgt, ↓reduceIte]
    apply Prod.ext
    · ext
      have h2 : 2 * ‖(((t : ℝ) + 1) / 2) • v‖ - 1 = (t : ℝ) := by rw [hnorm]; ring
      change min 1 (max 0 (2 * ‖(((t : ℝ) + 1) / 2) • v‖ - 1)) = (t : ℝ)
      rw [h2, max_eq_right t.property.1, min_eq_right t.property.2]
    · change (‖(((t : ℝ) + 1) / 2) • v‖⁻¹ : ℝ) • ((((t : ℝ) + 1) / 2) • v) = v
      rw [hnorm, smul_smul, inv_mul_cancel₀ hc_pos.ne', one_smul]

/-- Assemble the boundary map on `D^n` from `g₀` on `{0} × D^n` and `gS` on `I × ∂D^n`. -/
private def assembleBoundary (n : ℕ) (g₀ : (Fin n → ℝ) → X) (gS : I × (Fin n → ℝ) → X)
    (v : Fin n → ℝ) : X :=
  if ‖v‖ ≤ 1 / 2 then g₀ ((2 : ℝ) • v) else gS (unfoldBox n v)

private theorem continuousOn_assembleBoundary (n : ℕ)
    (g₀ : (Fin n → ℝ) → X) (hg₀ : ContinuousOn g₀ (Metric.closedBall 0 1))
    (gS : I × (Fin n → ℝ) → X)
    (hgS : ContinuousOn gS (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1))
    (h0 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (0, v) = g₀ v) :
    ContinuousOn (assembleBoundary n g₀ gS) (Metric.closedBall 0 1) := by
  let D1 := Metric.closedBall (0 : Fin n → ℝ) 1 ∩ {v | ‖v‖ ≤ 1 / 2}
  let D2 := Metric.closedBall (0 : Fin n → ℝ) 1 ∩ {v | 1 / 2 ≤ ‖v‖}
  have hD1_cl : IsClosed D1 :=
    isClosed_closedBall.inter (isClosed_le continuous_norm continuous_const)
  have hD2_cl : IsClosed D2 :=
    isClosed_closedBall.inter (isClosed_le continuous_const continuous_norm)
  have hf1 : ContinuousOn (fun v ↦ g₀ ((2 : ℝ) • v)) D1 :=
    hg₀.comp (continuous_const_smul (2 : ℝ)).continuousOn fun v hv ↦ by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
      have : ‖v‖ ≤ 1 / 2 := hv.2
      linarith
  let u2 : (Fin n → ℝ) → I × (Fin n → ℝ) := fun v ↦
    (⟨min 1 (max 0 (2 * ‖v‖ - 1)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩,
      (‖v‖⁻¹ : ℝ) • v)
  have hu2_cont : ContinuousOn u2 D2 := by
    refine ContinuousOn.prodMk ?_ ?_
    · exact ((continuous_const.min (continuous_const.max
        ((continuous_const.mul continuous_norm).sub continuous_const))).subtype_mk _).continuousOn
    · exact (continuous_norm.continuousOn.inv₀ (fun v hv ↦ by
        have : (1 / 2 : ℝ) ≤ ‖v‖ := hv.2; linarith)).smul continuousOn_id
  have hu2_maps : MapsTo u2 D2 (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1) := fun v hv ↦ by
    have hpos : 0 < ‖v‖ := by have : (1 / 2 : ℝ) ≤ ‖v‖ := hv.2; linarith
    refine ⟨mem_univ _, ?_⟩
    simp only [u2, mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
  have hf2 : ContinuousOn (fun v ↦ gS (u2 v)) D2 := hgS.comp hu2_cont hu2_maps
  have hcov : Metric.closedBall (0 : Fin n → ℝ) 1 = D1 ∪ D2 := by
    ext v; simp only [D1, D2, mem_union, mem_inter_iff, mem_ofPred_eq]
    constructor
    · intro hv
      rcases le_total ‖v‖ (1 / 2) with h | h
      · exact Or.inl ⟨hv, h⟩
      · exact Or.inr ⟨hv, h⟩
    · rintro (⟨hv, _⟩ | ⟨hv, _⟩) <;> exact hv
  rw [hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hD1_cl hD2_cl
  · exact hf1.congr fun v hv ↦ by
      have hle : ‖v‖ ≤ 1 / 2 := hv.2
      simp only [assembleBoundary, hle, ↓reduceIte]
  · exact hf2.congr fun v hv ↦ by
      unfold assembleBoundary
      by_cases hle : ‖v‖ ≤ 1 / 2
      · simp only [hle, ↓reduceIte]
        have hn_eq : ‖v‖ = 1 / 2 := le_antisymm hle hv.2
        have hu_eq : u2 v = (0, (2 : ℝ) • v) := by
          apply Prod.ext
          · ext; simp [u2, hn_eq]
          · simp only [u2, hn_eq]; norm_num
        have hsph : (2 : ℝ) • v ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
          rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num),
            hn_eq]; norm_num
        change g₀ ((2 : ℝ) • v) = gS (u2 v)
        rw [hu_eq, h0 _ hsph]
      · simp only [hle, ↓reduceIte, unfoldBox, u2]

/-- Radial scale `λ(t, v) = max (1 - t) ‖v‖` from the top center `(1, 0)`. -/
private def radLam (n : ℕ) (p : I × (Fin n → ℝ)) : ℝ :=
  max (1 - (p.1 : ℝ)) ‖p.2‖

private theorem continuous_radLam (n : ℕ) : Continuous (radLam n) :=
  (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).max
    (continuous_norm.comp continuous_snd)

private theorem radLam_nonneg (n : ℕ) (p : I × (Fin n → ℝ)) : 0 ≤ radLam n p :=
  le_max_of_le_right (norm_nonneg p.2)

/-- Radial parameter `s(t, v) = clamp(1 - λ(t, v)) ∈ I`. -/
private def radS (n : ℕ) (p : I × (Fin n → ℝ)) : I :=
  ⟨max 0 (min 1 (1 - radLam n p)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_radS (n : ℕ) : Continuous (radS n) :=
  (continuous_const.max (continuous_const.min
    (continuous_const.sub (continuous_radLam n)))).subtype_mk _

/-- Radial projection from `(1, 0)` onto `D^n` via the inverse of `unfoldBox`. -/
private def radU (n : ℕ) (p : I × (Fin n → ℝ)) : Fin n → ℝ :=
  if radLam n p = 0 then 0
  else if ‖p.2‖ ≤ 1 - (p.1 : ℝ) then
    ((2 * (1 - (p.1 : ℝ)))⁻¹ : ℝ) • p.2
  else
    (((2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) : ℝ) • p.2

private theorem continuousOn_radU (n : ℕ) :
    ContinuousOn (radU n) {p : I × (Fin n → ℝ) | radLam n p ≠ 0} := by
  let P1 := {p : I × (Fin n → ℝ) | radLam n p ≠ 0 ∧ ‖p.2‖ ≤ 1 - (p.1 : ℝ)}
  let P2 := {p : I × (Fin n → ℝ) | radLam n p ≠ 0 ∧ 1 - (p.1 : ℝ) ≤ ‖p.2‖}
  let A1 : I × (Fin n → ℝ) → Fin n → ℝ := fun p ↦ ((2 * (1 - (p.1 : ℝ)))⁻¹ : ℝ) • p.2
  let A2 : I × (Fin n → ℝ) → Fin n → ℝ := fun p ↦
    (((2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) : ℝ) • p.2
  have hA1 : ContinuousOn A1 P1 := by
    have hc1 : Continuous (fun p : I × (Fin n → ℝ) ↦ 2 * (1 - (p.1 : ℝ))) :=
      continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp continuous_fst))
    have hc1_inv : ContinuousOn (fun p : I × (Fin n → ℝ) ↦ (2 * (1 - (p.1 : ℝ)))⁻¹) P1 :=
      hc1.continuousOn.inv₀ fun p hp ↦ by
        have hpos : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp.1)
        have : 0 < 1 - (p.1 : ℝ) := by simpa [radLam, max_eq_left hp.2] using hpos
        linarith
    exact hc1_inv.smul continuousOn_snd
  have hA2 : ContinuousOn A2 P2 := by
    have hnorm_ne : ∀ p ∈ P2, ‖p.2‖ ≠ 0 := fun p hp ↦ by
      have hpos : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp.1)
      have : 0 < ‖p.2‖ := by simpa [radLam, max_eq_right hp.2] using hpos
      exact this.ne'
    have h1t : Continuous (fun p : I × (Fin n → ℝ) ↦ 1 - (p.1 : ℝ)) :=
      continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
    have hnp : Continuous (fun p : I × (Fin n → ℝ) ↦ ‖p.2‖) :=
      continuous_norm.comp continuous_snd
    have hc2 : ContinuousOn
        (fun p : I × (Fin n → ℝ) ↦ (2 - (1 - (p.1 : ℝ)) / ‖p.2‖) / (2 * ‖p.2‖)) P2 :=
      (continuousOn_const.sub (h1t.continuousOn.div hnp.continuousOn hnorm_ne)).div
        (continuous_const.mul hnp).continuousOn
        (fun p hp ↦ mul_ne_zero (by norm_num) (hnorm_ne p hp))
    exact hc2.smul continuousOn_snd
  have hagree : ∀ p ∈ P1 ∩ P2, A1 p = A2 p := fun p ⟨hp1, hp2⟩ ↦ by
    have heq : ‖p.2‖ = 1 - (p.1 : ℝ) := le_antisymm hp1.2 hp2.2
    have hpos : 0 < ‖p.2‖ := by
      have : 0 < radLam n p := lt_of_le_of_ne (radLam_nonneg n p) (Ne.symm hp1.1)
      simpa [radLam, max_eq_right hp2.2] using this
    have hne : 1 - (p.1 : ℝ) ≠ 0 := heq ▸ hpos.ne'
    simp only [A1, A2, heq, div_self hne]
    congr 1; field_simp [hne]; ring
  have hcov : {q : I × (Fin n → ℝ) | radLam n q ≠ 0} = P1 ∪ P2 := by
    ext q; simp only [P1, P2, mem_union, mem_ofPred_eq]
    constructor
    · intro hq
      rcases le_total ‖q.2‖ (1 - (q.1 : ℝ)) with h | h
      · exact Or.inl ⟨hq, h⟩
      · exact Or.inr ⟨hq, h⟩
    · rintro (⟨hq, _⟩ | ⟨hq, _⟩) <;> exact hq
  rw [hcov]
  intro p hp
  have h1_at : p ∈ P1 → ContinuousWithinAt (radU n) P1 p := fun hp1 ↦
    (hA1 p hp1).congr (fun q hq ↦ by simp [radU, hq.1, hq.2, A1]) (by simp [radU, hp1.1, hp1.2, A1])
  have h2_at : p ∈ P2 → ContinuousWithinAt (radU n) P2 p := fun hp2 ↦
    (hA2 p hp2).congr
      (fun q hq ↦ by
        by_cases hq1 : ‖q.2‖ ≤ 1 - (q.1 : ℝ)
        · rw [show radU n q = A1 q by simp [radU, hq.1, hq1, A1]]
          exact hagree q ⟨⟨hq.1, hq1⟩, hq⟩
        · simp [radU, hq.1, hq1, A2])
      (by
        by_cases hp1 : ‖p.2‖ ≤ 1 - (p.1 : ℝ)
        · rw [show radU n p = A1 p by simp [radU, hp2.1, hp1, A1]]
          exact hagree p ⟨⟨hp2.1, hp1⟩, hp2⟩
        · simp [radU, hp2.1, hp1, A2])
  rcases hp with hp1 | hp2
  · by_cases hp2 : p ∈ P2
    · exact (h1_at hp1).union (h2_at hp2)
    · have hlt : ‖p.2‖ < 1 - (p.1 : ℝ) := lt_of_le_of_ne hp1.2 fun heq ↦ hp2 ⟨hp1.1, heq.ge⟩
      have hopen : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ ‖q.2‖ < 1 - (q.1 : ℝ)} :=
        (isOpen_ne.preimage (continuous_radLam n)).inter
          (isOpen_lt (continuous_norm.comp continuous_snd)
            (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)))
      have hsub : {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ ‖q.2‖ < 1 - (q.1 : ℝ)} ⊆ P1 :=
        fun q hq ↦ ⟨hq.1, hq.2.le⟩
      exact (((h1_at hp1).mono hsub).continuousAt (hopen.mem_nhds ⟨hp1.1, hlt⟩)).continuousWithinAt
  · by_cases hp1 : p ∈ P1
    · exact (h1_at hp1).union (h2_at hp2)
    · have hlt : 1 - (p.1 : ℝ) < ‖p.2‖ := lt_of_le_of_ne hp2.2 fun heq ↦ hp1 ⟨hp2.1, heq.ge⟩
      have hopen : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ 1 - (q.1 : ℝ) < ‖q.2‖} :=
        (isOpen_ne.preimage (continuous_radLam n)).inter
          (isOpen_lt (continuous_const.sub (continuous_subtypeVal.comp continuous_fst))
            (continuous_norm.comp continuous_snd))
      have hsub : {q : I × (Fin n → ℝ) | radLam n q ≠ 0 ∧ 1 - (q.1 : ℝ) < ‖q.2‖} ⊆ P2 :=
        fun q hq ↦ ⟨hq.1, hq.2.le⟩
      exact (((h2_at hp2).mono hsub).continuousAt (hopen.mem_nhds ⟨hp2.1, hlt⟩)).continuousWithinAt

/-- **Radial-cone cell extension lemma:** if `X` is simply connected and aspherical, `n ≥ 1`,
and `g₀, gS` agree on `{0} × ∂D^n` with `gS (1, ·) = x₀`, then there is a continuous homotopy
`G : I × D^n → X` extending `g₀` at `t = 0`, `x₀` at `t = 1`, and `gS` on `I × ∂D^n`. -/
private theorem exists_cell_homotopy_extension [SimplyConnectedSpace X] [AsphericalSpace X]
    (x₀ : X) (n : ℕ) (hn : 1 ≤ n)
    (g₀ : (Fin n → ℝ) → X) (hg₀ : ContinuousOn g₀ (Metric.closedBall 0 1))
    (gS : I × (Fin n → ℝ) → X)
    (hgS : ContinuousOn gS (univ ×ˢ Metric.sphere (0 : Fin n → ℝ) 1))
    (h0 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (0, v) = g₀ v)
    (h1 : ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, gS (1, v) = x₀) :
    ∃ G : I × (Fin n → ℝ) → X,
      ContinuousOn G (univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1) ∧
      (∀ v ∈ Metric.closedBall (0 : Fin n → ℝ) 1, G (0, v) = g₀ v) ∧
      (∀ v ∈ Metric.closedBall (0 : Fin n → ℝ) 1, G (1, v) = x₀) ∧
      (∀ (t : I), ∀ v ∈ Metric.sphere (0 : Fin n → ℝ) 1, G (t, v) = gS (t, v)) := by
  let B := assembleBoundary n g₀ gS
  have hB_cont : ContinuousOn B (Metric.closedBall 0 1) :=
    continuousOn_assembleBoundary n g₀ hg₀ gS hgS h0
  let loop : GenLoop (Fin n) X x₀ :=
    ⟨⟨fun u ↦ B (cubeToBall n u),
      hB_cont.comp_continuous (continuous_cubeToBall n) (cubeToBall_mem_closedBall n)⟩,
     fun u hu ↦ by
       have hsph : cubeToBall n u ∈ Metric.sphere (0 : Fin n → ℝ) 1 :=
         (cubeToBall_mem_sphere_iff n u).mpr hu
       have hn1 : ‖cubeToBall n u‖ = 1 := mem_sphere_zero_iff_norm.mp hsph
       have hnot : ¬ ‖cubeToBall n u‖ ≤ 1 / 2 := by rw [hn1]; norm_num
       change assembleBoundary n g₀ gS (cubeToBall n u) = x₀
       simp only [assembleBoundary, hnot, ↓reduceIte]
       have huf : unfoldBox n (cubeToBall n u) = (1, cubeToBall n u) := by
         simp only [unfoldBox, hnot, ↓reduceIte]
         apply Prod.ext
         · ext; change min 1 (max 0 (2 * ‖cubeToBall n u‖ - 1)) = 1; rw [hn1]; norm_num
         · change (‖cubeToBall n u‖⁻¹ : ℝ) • cubeToBall n u = cubeToBall n u
           rw [hn1, inv_one, one_smul]
       rw [huf]
       exact h1 _ hsph⟩
  obtain ⟨H⟩ := genLoop_homotopic_const x₀ n hn loop
  let G : I × (Fin n → ℝ) → X := fun p ↦ H (radS n p, ballToCube n (radU n p))
  have hG_cont : ContinuousOn G (univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1) := by
    intro p _
    by_cases h0' : radLam n p = 0
    · rw [ContinuousWithinAt]
      have hs1 : radS n p = 1 := by ext; simp [radS, h0']
      have hGp : G p = x₀ := by
        change H (radS n p, ballToCube n (radU n p)) = x₀
        rw [hs1]; exact H.map_one_left _
      rw [hGp]
      intro V hV
      obtain ⟨W, U, hW_open, _, h1W, hUuniv, hWU_sub⟩ :=
        generalized_tube_lemma isCompact_singleton isCompact_univ
          (isOpen_interior.preimage H.continuous) fun q hq ↦ by
            have hq1 : q.1 = 1 := hq.1
            change H (q.1, q.2) ∈ interior V
            rw [hq1]
            have hH1 : H (1, q.2) = x₀ := H.map_one_left q.2
            rw [hH1]
            exact mem_interior_iff_mem_nhds.mpr hV
      have hmem : radS n ⁻¹' W ∈ 𝓝 p :=
        (hW_open.preimage (continuous_radS n)).mem_nhds
          (by rw [mem_preimage, hs1]; exact h1W (mem_singleton 1))
      change G ⁻¹' V ∈ 𝓝[univ ×ˢ Metric.closedBall (0 : Fin n → ℝ) 1] p
      refine Filter.mem_of_superset (nhdsWithin_le_nhds hmem) fun q hq ↦ ?_
      exact interior_subset (s := V) (hWU_sub (a := (radS n q, ballToCube n (radU n q)))
        ⟨hq, hUuniv (mem_univ _)⟩)
    · have hopen_nz : IsOpen {q : I × (Fin n → ℝ) | radLam n q ≠ 0} :=
        isOpen_ne.preimage (continuous_radLam n)
      exact (H.continuous.continuousAt.comp
        ((continuous_radS n).continuousAt.prodMk
          ((continuous_ballToCube n).continuousAt.comp
            ((continuousOn_radU n).continuousAt (hopen_nz.mem_nhds h0'))))).continuousWithinAt
  refine ⟨G, hG_cont, ?_, ?_, ?_⟩
  · intro v hv
    have hv_le : ‖v‖ ≤ 1 := mem_closedBall_zero_iff.mp hv
    have hlam1 : radLam n (0, v) = 1 := by
      simp only [radLam, Icc.coe_zero, sub_zero]
      exact max_eq_left hv_le
    have hs0 : radS n (0, v) = 0 := by ext; simp [radS, hlam1]
    have hu : radU n (0, v) = (1 / 2 : ℝ) • v := by
      have hle : ‖v‖ ≤ 1 - ((0 : I) : ℝ) := by simpa using hv_le
      simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hle]
      congr 1; norm_num
    change H (radS n (0, v), ballToCube n (radU n (0, v))) = g₀ v
    rw [hs0, hu]
    have hH0 : H (0, ballToCube n ((1 / 2 : ℝ) • v)) =
        loop.val (ballToCube n ((1 / 2 : ℝ) • v)) := H.map_zero_left _
    rw [hH0]
    change B (cubeToBall n (ballToCube n ((1 / 2 : ℝ) • v))) = g₀ v
    have hhalf_mem : (1 / 2 : ℝ) • v ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]
      linarith
    rw [cubeToBall_ballToCube hhalf_mem]
    have hle : ‖(1 / 2 : ℝ) • v‖ ≤ 1 / 2 := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by norm_num)]; linarith
    simp only [B, assembleBoundary, hle, ↓reduceIte, smul_smul]
    norm_num
  · intro v _
    by_cases hv0 : v = 0
    · subst hv0
      have hlam0 : radLam n (1, (0 : Fin n → ℝ)) = 0 := by simp [radLam]
      have hs1 : radS n (1, (0 : Fin n → ℝ)) = 1 := by ext; simp [radS, hlam0]
      change H (radS n (1, 0), _) = x₀
      rw [hs1]
      exact H.map_one_left _
    · have hpos : 0 < ‖v‖ := norm_pos_iff.mpr hv0
      have hlam_eq : radLam n (1, v) = ‖v‖ := by simp [radLam]
      have hnot : ¬ ‖v‖ ≤ 1 - ((1 : I) : ℝ) := by simpa using hv0
      have hu : radU n (1, v) = (‖v‖⁻¹ : ℝ) • v := by
        simp only [radU, hlam_eq, hpos.ne', ↓reduceIte, hnot]
        congr 1; simp only [Icc.coe_one, sub_self, zero_div, sub_zero]
        have hne : ‖v‖ ≠ 0 := hpos.ne'
        field_simp [hne]
      have hsph : radU n (1, v) ∈ Metric.sphere (0 : Fin n → ℝ) 1 := by
        rw [hu, mem_sphere_zero_iff_norm, norm_smul, Real.norm_eq_abs,
          abs_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
      exact (H.prop' (radS n (1, v)) (ballToCube n (radU n (1, v)))
        (ballToCube_mem_boundary_of_sphere hsph)).trans
        (loop.property _ (ballToCube_mem_boundary_of_sphere hsph))
  · intro t v hv
    have hv1 : ‖v‖ = 1 := mem_sphere_zero_iff_norm.mp hv
    have hlam1 : radLam n (t, v) = 1 := by
      simp only [radLam, hv1]
      exact max_eq_right (by linarith [t.property.1])
    have hs0 : radS n (t, v) = 0 := by ext; simp [radS, hlam1]
    have hu : radU n (t, v) = (((t : ℝ) + 1) / 2) • v := by
      by_cases ht0 : (t : ℝ) = 0
      · have hle : ‖v‖ ≤ 1 - (t : ℝ) := by rw [hv1, ht0]; norm_num
        simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hle]
        congr 1; rw [ht0]; norm_num
      · have hnot : ¬ ‖v‖ ≤ 1 - (t : ℝ) := by
          rw [hv1]; push Not
          have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
          linarith
        simp only [radU, hlam1, one_ne_zero, ↓reduceIte, hnot]
        congr 1; rw [hv1]; ring
    change H (radS n (t, v), ballToCube n (radU n (t, v))) = gS (t, v)
    rw [hs0, hu]
    have hH0 : H (0, ballToCube n ((((t : ℝ) + 1) / 2) • v)) =
        loop.val (ballToCube n ((((t : ℝ) + 1) / 2) • v)) := H.map_zero_left _
    rw [hH0]
    have hmem : (((t : ℝ) + 1) / 2) • v ∈ Metric.closedBall (0 : Fin n → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs,
        abs_of_nonneg (by linarith [t.property.1]), hv1, mul_one]
      linarith [t.property.2]
    change B (cubeToBall n (ballToCube n ((((t : ℝ) + 1) / 2) • v))) = gS (t, v)
    rw [cubeToBall_ballToCube hmem]
    by_cases ht0 : (t : ℝ) = 0
    · have hle : ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [t.property.1]), hv1,
          ht0]; norm_num
      have hB : B ((((t : ℝ) + 1) / 2) • v) = g₀ ((2 : ℝ) • ((((t : ℝ) + 1) / 2) • v)) := by
        simp only [B, assembleBoundary, hle, ↓reduceIte]
      rw [hB, smul_smul, ht0]
      have ht_eq : t = 0 := Subtype.ext ht0
      rw [ht_eq, h0 v hv]
      norm_num
    · have hnot : ¬ ‖(((t : ℝ) + 1) / 2) • v‖ ≤ 1 / 2 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [t.property.1]), hv1, mul_one]
        push Not
        have : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
        linarith
      have hB : B ((((t : ℝ) + 1) / 2) • v) = gS (unfoldBox n ((((t : ℝ) + 1) / 2) • v)) := by
        simp only [B, assembleBoundary, hnot, ↓reduceIte]
      rw [hB, unfoldBox_side_smul n t hv]

end NullHomotopyFromPi

section SkeletonContraction

variable {X : Type u} [TopologicalSpace X]

/-- Finite closed pasting lemma for `ContinuousOn`. -/
private theorem continuousOn_biUnion_of_finite {α β γ : Type*} [TopologicalSpace α]
    [TopologicalSpace β] {f : α → β} {s : Set γ} (hs : s.Finite) {t : γ → Set α}
    (hcl : ∀ i ∈ s, IsClosed (t i)) (hcont : ∀ i ∈ s, ContinuousOn f (t i)) :
    ContinuousOn f (⋃ i ∈ s, t i) := by
  classical
  induction s, hs using Set.Finite.induction_on with
  | empty => simp
  | @insert a s' ha hs' ih =>
    rw [Set.biUnion_insert]
    exact ContinuousOn.union_of_isClosed
      (hcont a (mem_insert a s'))
      (ih (fun i hi ↦ hcl i (mem_insert_of_mem a hi)) (fun i hi ↦ hcont i (mem_insert_of_mem a hi)))
      (hcl a (mem_insert a s'))
      (hs'.isClosed_biUnion fun i hi ↦ hcl i (mem_insert_of_mem a hi))

/-- The `k`-skeleton of a CW-complex on `univ : Set X`. -/
private def skeleton [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) : Set X :=
  ⋃ (m ≤ k) (i : hCW.cell m), cwClosedCell m i

private theorem isClosed_skeleton [T2Space X] [CompactSpace X]
    [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) :
    IsClosed (skeleton (X := X) k) := by
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfin_m : (Set.Iic k).Finite := Set.finite_Iic k
  have heq : skeleton (X := X) k =
      ⋃ m ∈ Set.Iic k, ⋃ i : hCW.cell m, cwClosedCell m i := by
    ext x; simp [skeleton]
  rw [heq]
  refine hfin_m.isClosed_biUnion fun m _ ↦ ?_
  have hfi : Finite (hCW.cell m) :=
    Finite.of_injective (fun i : hCW.cell m ↦ (⟨m, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa using h
  exact isClosed_iUnion_of_finite fun i ↦
    Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)

private theorem cellFrontier_subset_skeleton
    [hCW : Topology.CWComplex (Set.univ : Set X)] (k : ℕ) (i : hCW.cell (k + 1)) :
    hCW.map (k + 1) i '' Metric.sphere 0 1 ⊆ skeleton (X := X) k := by
  obtain ⟨Iset, hI⟩ := hCW.mapsTo' (k + 1) i
  rintro _ ⟨v, hv, rfl⟩
  have hmem := hI hv
  simp only [mem_iUnion] at hmem
  obtain ⟨m, hm, j, _, hxj⟩ := hmem
  exact mem_iUnion₂.mpr ⟨m, Nat.lt_succ_iff.mp hm, mem_iUnion.mpr ⟨j, hxj⟩⟩

/-- Every closed `m`-cell is covered by open cells of dimension `≤ m`. -/
private theorem closedCell_subset_iUnion_openCell_le
    [hCW : Topology.CWComplex (Set.univ : Set X)] :
    ∀ (m : ℕ) (i : hCW.cell m),
      cwClosedCell m i ⊆ ⋃ (r ≤ m) (l : hCW.cell r), cwOpenCell r l := by
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    rintro i _ ⟨v, hv, rfl⟩
    by_cases hball : v ∈ Metric.ball (0 : Fin m → ℝ) 1
    · exact mem_iUnion₂.mpr ⟨m, le_rfl, mem_iUnion.mpr ⟨i, ⟨v, hball, rfl⟩⟩⟩
    · have hsph : v ∈ Metric.sphere (0 : Fin m → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      obtain ⟨Iset, hI⟩ := hCW.mapsTo' m i
      have hmem := hI hsph
      simp only [mem_iUnion] at hmem
      obtain ⟨r, hr, j, _, hxj⟩ := hmem
      have hih := ih r hr j hxj
      simp only [mem_iUnion] at hih
      obtain ⟨r', hr', l, hxl⟩ := hih
      exact mem_iUnion₂.mpr ⟨r', hr'.trans hr.le, mem_iUnion.mpr ⟨l, hxl⟩⟩

/-- Base case: contracting the finite 0-skeleton `X^(0)` to `x₀`. -/
private theorem exists_skeleton_contraction_zero [T2Space X] [CompactSpace X]
    [PathConnectedSpace X] [hCW : Topology.CWComplex (Set.univ : Set X)] (x₀ : X) :
    ∃ H : I × X → X,
      ContinuousOn H (univ ×ˢ skeleton (X := X) 0) ∧
      (∀ x ∈ skeleton (X := X) 0, H (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) 0, H (1, x) = x₀) := by
  classical
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfi : Finite (hCW.cell 0) :=
    Finite.of_injective (fun i : hCW.cell 0 ↦ (⟨0, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa using h
  let γ (x : X) : Path x x₀ := PathConnectedSpace.somePath x x₀
  refine ⟨fun p ↦ γ p.2 p.1, ?_, fun x _ ↦ (γ x).source, fun x _ ↦ (γ x).target⟩
  have hsk0_fin : (skeleton (X := X) 0).Finite := by
    have heq : skeleton (X := X) 0 = ⋃ i : hCW.cell 0, {hCW.map 0 i 0} := by
      ext x
      simp only [skeleton, cwClosedCell, Topology.RelCWComplex.closedCell, Nat.le_zero,
        iUnion_iUnion_eq_left, mem_iUnion, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨i, v, _, rfl⟩
        refine ⟨i, congrArg (hCW.map 0 i) ?_⟩
        ext j; exact j.elim0
      · rintro ⟨i, rfl⟩
        exact ⟨i, 0, Metric.mem_closedBall_self zero_le_one, rfl⟩
    rw [heq]
    exact Set.finite_iUnion fun _ ↦ Set.finite_singleton _
  rw [show (univ : Set I) ×ˢ skeleton (X := X) 0 = ⋃ x ∈ skeleton (X := X) 0, univ ×ˢ {x} by
    ext ⟨t, y⟩; simp]
  refine continuousOn_biUnion_of_finite hsk0_fin
    (fun x _ ↦ isClosed_univ.prod isClosed_singleton) fun x _ ↦ ?_
  exact ((γ x).continuous.comp continuous_fst).continuousOn.congr fun ⟨t, y⟩ hy ↦ by
    have hyx : y = x := hy.2
    subst hyx; rfl

/-- Inductive step: extending a contraction from `X^(k)` to `X^(k + 1)`. -/
private theorem exists_skeleton_contraction_succ [T2Space X] [CompactSpace X]
    [SimplyConnectedSpace X] [AsphericalSpace X]
    [hCW : Topology.CWComplex (Set.univ : Set X)] (x₀ : X) (k : ℕ)
    (H : I × X → X)
    (hH_cont : ContinuousOn H (univ ×ˢ skeleton (X := X) k))
    (hH0 : ∀ x ∈ skeleton (X := X) k, H (0, x) = x)
    (hH1 : ∀ x ∈ skeleton (X := X) k, H (1, x) = x₀) :
    ∃ H' : I × X → X,
      ContinuousOn H' (univ ×ˢ skeleton (X := X) (k + 1)) ∧
      (∀ x ∈ skeleton (X := X) (k + 1), H' (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) (k + 1), H' (1, x) = x₀) := by
  classical
  have hcell_ext : ∀ i : hCW.cell (k + 1),
      ∃ G : I × (Fin (k + 1) → ℝ) → X,
        ContinuousOn G (univ ×ˢ Metric.closedBall 0 1) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (0, v) = hCW.map (k + 1) i v) ∧
        (∀ v ∈ Metric.closedBall 0 1, G (1, v) = x₀) ∧
        (∀ (t : I), ∀ v ∈ Metric.sphere 0 1, G (t, v) = H (t, hCW.map (k + 1) i v)) := fun i ↦ by
    refine exists_cell_homotopy_extension x₀ (k + 1) (Nat.succ_pos k)
      (hCW.map (k + 1) i) (hCW.continuousOn (k + 1) i)
      (fun p ↦ H (p.1, hCW.map (k + 1) i p.2)) ?_ ?_ ?_
    · refine hH_cont.comp
        (continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd
          (fun p hp ↦ Metric.sphere_subset_closedBall hp.2))) ?_
      rintro ⟨t, v⟩ ⟨_, hv⟩
      exact ⟨mem_univ t, cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩⟩
    · intro v hv
      exact hH0 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
    · intro v hv
      exact hH1 _ (cellFrontier_subset_skeleton k i ⟨v, hv, rfl⟩)
  choose G hG_cont hG0 hG1 hGS using hcell_ext
  let H' : I × X → X := fun p ↦
    if p.2 ∈ skeleton (X := X) k then H p
    else if h : ∃ i : hCW.cell (k + 1), p.2 ∈ cwOpenCell (k + 1) i then
      G h.choose (p.1, (hCW.map (k + 1) h.choose).symm p.2)
    else x₀
  have hdisj_sk : ∀ (i : hCW.cell (k + 1)) (x : X),
      x ∈ cwOpenCell (k + 1) i → x ∉ skeleton (X := X) k := by
    intro i x hxi hsk
    simp only [skeleton, mem_iUnion] at hsk
    obtain ⟨m, hm, j, hxj⟩ := hsk
    have hcov := closedCell_subset_iUnion_openCell_le m j hxj
    simp only [mem_iUnion] at hcov
    obtain ⟨r, hr, l, hxl⟩ := hcov
    have hne : (⟨k + 1, i⟩ : Σ n, hCW.cell n) ≠ ⟨r, l⟩ := by
      intro heq
      have : k + 1 = r := congrArg Sigma.fst heq
      omega
    exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne) hxi hxl
  have hH'_cell : ∀ (i : hCW.cell (k + 1)) (t : I) (v : Fin (k + 1) → ℝ),
      v ∈ Metric.closedBall 0 1 → H' (t, hCW.map (k + 1) i v) = G i (t, v) := by
    intro i t v hv
    by_cases hball : v ∈ Metric.ball (0 : Fin (k + 1) → ℝ) 1
    · have hopen : hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) i := ⟨v, hball, rfl⟩
      have hnot_sk : hCW.map (k + 1) i v ∉ skeleton (X := X) k := hdisj_sk i _ hopen
      have hex : ∃ j : hCW.cell (k + 1), hCW.map (k + 1) i v ∈ cwOpenCell (k + 1) j := ⟨i, hopen⟩
      have huniq : hex.choose = i := by
        by_contra hne
        have hne' : (⟨k + 1, hex.choose⟩ : Σ n, hCW.cell n) ≠ ⟨k + 1, i⟩ := fun h ↦
          hne (eq_of_heq (Sigma.mk.inj h).2)
        exact Set.disjoint_left.mp (hCW.pairwiseDisjoint' (mem_univ _) (mem_univ _) hne')
          hex.choose_spec hopen
      simp only [H', hnot_sk, ↓reduceIte, hex, ↓reduceDIte, huniq]
      have hv_src : v ∈ (hCW.map (k + 1) i).source := by rw [hCW.source_eq]; exact hball
      rw [(hCW.map (k + 1) i).left_inv hv_src]
    · have hsph : v ∈ Metric.sphere (0 : Fin (k + 1) → ℝ) 1 := by
        rw [Metric.mem_sphere, dist_zero_right]
        rw [Metric.mem_ball, dist_zero_right, not_lt] at hball
        exact le_antisymm (mem_closedBall_zero_iff.mp hv) hball
      have hsk : hCW.map (k + 1) i v ∈ skeleton (X := X) k :=
        cellFrontier_subset_skeleton k i ⟨v, hsph, rfl⟩
      simp only [H', hsk, ↓reduceIte]
      exact (hGS i t v hsph).symm
  have hH'_cont_cell : ∀ i : hCW.cell (k + 1),
      ContinuousOn H' (univ ×ˢ cwClosedCell (k + 1) i) := by
    intro i
    let Φ : (I × (Fin (k + 1) → ℝ)) → I × X := fun p ↦ (p.1, hCW.map (k + 1) i p.2)
    have hΦ_cont : ContinuousOn Φ (univ ×ˢ Metric.closedBall 0 1) :=
      continuousOn_fst.prodMk ((hCW.continuousOn (k + 1) i).comp continuousOn_snd fun _ hp ↦ hp.2)
    have hcomp_dom : IsCompact ((univ : Set I) ×ˢ Metric.closedBall (0 : Fin (k + 1) → ℝ) 1) :=
      isCompact_univ.prod (isCompact_closedBall 0 1)
    rw [continuousOn_iff_isClosed]
    intro F hF
    let S := Φ '' ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F)
    have hpre : (univ ×ˢ cwClosedCell (k + 1) i) ∩ H' ⁻¹' F = S := by
      ext ⟨t, x⟩
      constructor
      · rintro ⟨⟨_, ⟨v, hv, rfl⟩⟩, hxF⟩
        refine ⟨(t, v), ⟨⟨mem_univ t, hv⟩, ?_⟩, rfl⟩
        change G i (t, v) ∈ F
        rw [← hH'_cell i t v hv]
        exact hxF
      · rintro ⟨⟨t', v⟩, ⟨⟨_, hv⟩, hvF⟩, hteq⟩
        rcases Prod.mk.inj hteq with ⟨rfl, rfl⟩
        refine ⟨⟨mem_univ t', ⟨v, hv, rfl⟩⟩, ?_⟩
        change H' (t', hCW.map (k + 1) i v) ∈ F
        rw [hH'_cell i t' v hv]
        exact hvF
    refine ⟨S, ?_, ?_⟩
    · have hsub_comp : IsCompact ((univ ×ˢ Metric.closedBall 0 1) ∩ (G i) ⁻¹' F) :=
        hcomp_dom.of_isClosed_subset
          ((hG_cont i).preimage_isClosed_of_isClosed (isClosed_univ.prod isClosed_closedBall) hF)
          inter_subset_left
      exact (hsub_comp.image_of_continuousOn (hΦ_cont.mono inter_subset_left)).isClosed
    · rw [← hpre]
      ext p
      simp [and_comm]
  have hfin : Finite (Σ n, hCW.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  have hfi : Finite (hCW.cell (k + 1)) :=
    Finite.of_injective (fun i : hCW.cell (k + 1) ↦ (⟨k + 1, i⟩ : Σ n, hCW.cell n))
      fun _ _ h ↦ by simpa using h
  have hsk_eq : skeleton (X := X) (k + 1) =
      skeleton (X := X) k ∪ ⋃ i : hCW.cell (k + 1), cwClosedCell (k + 1) i := by
    ext x
    simp only [skeleton, mem_union, mem_iUnion]
    constructor
    · rintro ⟨m, hm, i, hxi⟩
      rcases Nat.lt_or_eq_of_le hm with hlt | rfl
      · exact Or.inl ⟨m, Nat.lt_succ_iff.mp hlt, i, hxi⟩
      · exact Or.inr ⟨i, hxi⟩
    · rintro (⟨m, hm, i, hxi⟩ | ⟨i, hxi⟩)
      · exact ⟨m, hm.trans (Nat.le_succ k), i, hxi⟩
      · exact ⟨k + 1, le_rfl, i, hxi⟩
  refine ⟨H', ?_, ?_, ?_⟩
  · rw [hsk_eq, Set.prod_union, Set.prod_iUnion]
    refine ContinuousOn.union_of_isClosed ?_ ?_
      (isClosed_univ.prod (isClosed_skeleton k))
      (isClosed_iUnion_of_finite fun i ↦ isClosed_univ.prod
        (Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)))
    · exact hH_cont.congr fun p hp ↦ by simp [H', hp.2]
    · rw [← biUnion_univ]
      exact continuousOn_biUnion_of_finite Set.finite_univ
        (fun i _ ↦ isClosed_univ.prod
          (Topology.RelCWComplex.isClosed_closedCell (C := (Set.univ : Set X)) (D := ∅)))
        fun i _ ↦ hH'_cont_cell i
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH0 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (0, hCW.map (k + 1) i v) = hCW.map (k + 1) i v
      rw [hH'_cell i 0 v hv, hG0 i v hv]
  · intro x hx
    rw [hsk_eq] at hx
    rcases hx with hxk | hx_cell
    · simp only [H', hxk, ↓reduceIte]; exact hH1 x hxk
    · obtain ⟨i, v, hv, rfl⟩ := mem_iUnion.mp hx_cell
      change H' (1, hCW.map (k + 1) i v) = x₀
      rw [hH'_cell i 1 v hv, hG1 i v hv]

/-- **Whitehead's theorem for compact simply connected aspherical CW-complexes:**
every compact, simply connected, aspherical CW-complex is contractible. -/
theorem cw_compact_simplyConnected_aspherical_contractible
    [hCW : CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    ContractibleSpace X := by
  have : T2Space X := hCW.t2
  obtain ⟨cw⟩ := hCW.cw
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  have hfin : Finite (Σ n, cw.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp (cw_compact_finiteCells (X := X))
  let : Fintype (Σ n, cw.cell n) := Fintype.ofFinite _
  let N : ℕ := Finset.univ.sup (fun p : Σ n, cw.cell n ↦ p.1)
  have hsk_univ : skeleton (X := X) N = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ (univ : Set X) := mem_univ x
    rw [← cw.union'] at hx
    obtain ⟨m, i, hxi⟩ := mem_iUnion₂.mp hx
    have hm : m ≤ N := Finset.le_sup (f := fun p : Σ n, cw.cell n ↦ p.1)
      (Finset.mem_univ ⟨m, i⟩)
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨i, hxi⟩⟩
  have hind : ∀ k : ℕ, ∃ H : I × X → X,
      ContinuousOn H (univ ×ˢ skeleton (X := X) k) ∧
      (∀ x ∈ skeleton (X := X) k, H (0, x) = x) ∧
      (∀ x ∈ skeleton (X := X) k, H (1, x) = x₀) := by
    intro k
    induction k with
    | zero => exact exists_skeleton_contraction_zero x₀
    | succ k ih =>
      obtain ⟨H, hHc, hH0, hH1⟩ := ih
      exact exists_skeleton_contraction_succ x₀ k H hHc hH0 hH1
  obtain ⟨H, hHc, hH0, hH1⟩ := hind N
  rw [hsk_univ, univ_prod_univ, continuousOn_univ] at hHc
  exact ⟨⟨{
    toFun := ContinuousMap.const X ()
    invFun := ContinuousMap.const Unit x₀
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ H (σ p.1, p.2),
        hHc.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)⟩
      map_zero_left := fun x ↦ by
        simp only [ContinuousMap.comp_apply, ContinuousMap.const_apply, unitInterval.symm_zero]
        exact hH1 x (by rw [hsk_univ]; exact mem_univ x)
      map_one_left := fun x ↦ by
        simp only [ContinuousMap.id_apply, unitInterval.symm_one]
        exact hH0 x (by rw [hsk_univ]; exact mem_univ x) }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- Every compact, simply connected, aspherical CW-complex is integrally acyclic. -/
theorem cw_compact_simplyConnected_aspherical_acyclic
    [CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    AcyclicSpace X :=
  have : ContractibleSpace X := cw_compact_simplyConnected_aspherical_contractible
  contractible_acyclic

end SkeletonContraction

end TopologyByExample.CWComplexes
