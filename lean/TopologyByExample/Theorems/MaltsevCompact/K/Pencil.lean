/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Fibre
public import TopologyByExample.Theorems.MaltsevCompact.K.RecurrenceUnique

/-!
# Uniform estimates for families of regular pencils

A family of linear polynomials on the circle has a constant and a
weight-one coefficient. Assume it is pointwise invertible. A compactness
argument bounds periodic solutions uniformly over all parameters and all
periods, using only uniqueness for the homogeneous two-sided recurrence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

instance Rep.proper (V : Rep G) : ProperSpace V := FiniteDimensional.proper ℂ V

/-- A family of linear polynomials invertible on the equator. -/
structure Pencil (χ : G →* Circle) (E F : Bundle X) where
  /-- Constant coefficient. -/
  A : E.Arrow F
  /-- Linear coefficient. -/
  B : (E.twist χ).Arrow F
  rank : ∀ x, E.rank x = F.rank x
  regular : ∀ (x : X) (z : ℂ), ‖z‖ = 1 → ∀ v, E.p x v = v →
    A.a x v + z • B.a x v = 0 → v = 0

namespace Pencil

variable (L : Pencil χ E F)

theorem zero (x : X) (u : ℤ → E.V) (hu : ∀ i, E.p x (u i) = u i)
    (hb : ∃ R : ℝ, ∀ i, ‖u i‖ ≤ R)
    (he : ∀ i, L.A.a x (u i) + L.B.a x (u (i + 1)) = 0) : ∀ i, u i = 0 := by
  let A := (L.A.a x).toLinearMap.comp (E.fibre x).subtype
  let B := (L.B.a x).toLinearMap.comp (E.fibre x).subtype
  have h : Recurrence.Regular A B :=
    fun z hz v hv ↦ Subtype.ext (L.regular x z hz _ (Bundle.fixed v) hv)
  exact fun i ↦ congrArg Subtype.val (Recurrence.homogeneous h
    (u := fun i ↦ ⟨u i, hu i⟩) hb he i)

/-- Pointwise control of the residual for a bounded sequence attaining
norm one. The lower bound is uniform over the base. -/
theorem lower_bound : ∃ ε : ℝ, 0 < ε ∧ ∀ (x : X) (u : ℤ → E.V),
    (∀ i, E.p x (u i) = u i) → (∀ i, ‖u i‖ ≤ 1) → ‖u 0‖ = 1 →
    ∃ i, ε < ‖L.A.a x (u i) + L.B.a x (u (i + 1))‖ := by
  let D := X × (ℤ → E.V)
  let S := (univ : Set X) ×ˢ {u : ℤ → E.V | ∀ i, u i ∈ Metric.closedBall 0 1} ∩
    (⋂ i, {p : D | E.p p.1 (p.2 i) = p.2 i}) ∩ {p : D | ‖p.2 0‖ = 1}
  have ev (i : ℤ) : Continuous (fun p : D ↦ p.2 i) :=
    (continuous_apply i).comp continuous_snd
  have hs : IsCompact S :=
    ((isCompact_univ.prod (isCompact_pi_infinite (fun _ ↦ isCompact_closedBall _ _))).inter_right
      (isClosed_iInter fun i ↦ isClosed_eq
        ((E.cont.comp continuous_fst).clm_apply (ev i)) (ev i))).inter_right
        (isClosed_eq (ev 0).norm continuous_const)
  let R := fun (p : D) (i : ℤ) ↦ ‖L.A.a p.1 (p.2 i) + L.B.a p.1 (p.2 (i + 1))‖
  let U := fun ε : Ioi (0 : ℝ) ↦ ⋃ i, {p | ε.val < R p i}
  have ho (ε) : IsOpen (U ε) := isOpen_iUnion fun i ↦ isOpen_lt continuous_const
    (((L.A.cont.comp continuous_fst).clm_apply (ev i)).add
      ((L.B.cont.comp continuous_fst).clm_apply (ev (i + 1)))).norm
  have hm (a b : Ioi (0 : ℝ)) (hab : a ≤ b) : U b ⊆ U a :=
    iUnion_mono fun _ _ h ↦ lt_of_le_of_lt (show (a : ℝ) ≤ b from hab) h
  have hd : Directed (· ⊆ ·) U := fun a b ↦
    ⟨min a b, hm _ _ (min_le_left _ _), hm _ _ (min_le_right _ _)⟩
  have hc : S ⊆ ⋃ ε, U ε := by
    rintro ⟨x, u⟩ ⟨⟨⟨-, hb⟩, hu⟩, h₀⟩
    have hn : ∃ i, 0 < R (x, u) i := by
      by_contra! h
      have he := L.zero x u (mem_iInter.mp hu)
        ⟨1, fun i ↦ by simpa [Metric.mem_closedBall] using hb i⟩
        (fun i ↦ norm_le_zero_iff.mp (h i)) 0
      exact one_ne_zero ((show ‖u 0‖ = 1 from h₀).symm.trans (by rw [he, norm_zero]))
    obtain ⟨i, hi⟩ := hn
    obtain ⟨ε, hε, h⟩ := exists_between hi
    exact mem_iUnion.mpr ⟨⟨ε, hε⟩, mem_iUnion.mpr ⟨i, h⟩⟩
  obtain ⟨ε, hε⟩ := hs.elim_directed_cover U ho hc hd
  exact ⟨ε, ε.property, fun x u hu hb h₀ ↦ mem_iUnion.mp
    (hε (a := (x, u)) ⟨⟨⟨mem_univ _, fun i ↦ by simpa [Metric.mem_closedBall] using hb i⟩,
      mem_iInter.mpr hu⟩, h₀⟩)⟩

/-- A bound on the solution of a periodic recurrence. -/
theorem periodic_bound : ∃ ε : ℝ, 0 < ε ∧ ∀ (x : X) (u : ℤ → E.V) (M : ℝ),
    0 ≤ M → (∀ i, E.p x (u i) = u i) → (∃ j, ∀ i, ‖u i‖ ≤ ‖u j‖) →
    (∀ i, ‖L.A.a x (u i) + L.B.a x (u (i + 1))‖ ≤ M) → ∀ i, ‖u i‖ ≤ M / ε := by
  obtain ⟨ε, hε, h⟩ := L.lower_bound
  refine ⟨ε, hε, ?_⟩
  rintro x u M hM hu ⟨j, hj⟩ he i
  refine (hj i).trans ?_
  by_contra! hn
  have hp : 0 < ‖u j‖ := (div_nonneg hM hε.le).trans_lt hn
  let c : ℂ := (‖u j‖ : ℂ)⁻¹
  have hc : ‖c‖ = ‖u j‖⁻¹ := by simp [c]
  let v := fun i ↦ c • u (j + i)
  have hv (k) : ‖v k‖ ≤ 1 := by
    rw [show v k = _ from rfl, norm_smul, hc, inv_mul_le_iff₀ hp, mul_one]
    exact hj _
  have h₀ : ‖v 0‖ = 1 := by simp [v, norm_smul, hc, hp.ne']
  obtain ⟨k, hk⟩ := h x v (fun k ↦ by simp [v, hu]) hv h₀
  simp only [v, ← add_assoc, map_smul, ← smul_add, norm_smul, hc] at hk
  exact (not_le.mpr ((div_lt_iff₀ hε).mp hn))
    ((he (j + k)).trans' ((lt_inv_mul_iff₀ hp).mp hk).le)

end Pencil

end TopologyByExample.MaltsevCompact.K
