/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubePush
import TopologyByExample.OpenProblems.Resolved.CubeFace

/-!
# Clearing one coordinate of the Hilbert cube

Let a box be given in the interior of the Hilbert cube. We construct two homeomorphisms of the
product of an interval and the Hilbert cube. The first one changes the first coordinate as little
as we like, and moves the product of the interval and the box off the boundary. The second one moves
this product into the set of all points whose first coordinate is the middle of the interval and
whose other coordinates are not end points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- The first coordinate and the other ones. -/
@[expose] def uncons : Cube ≃ₜ Seg × Cube where
  toFun x := (x 0, fun k ↦ x (k + 1))
  invFun p k := Nat.casesOn k p.1 p.2
  left_inv x := funext fun k ↦ by cases k <;> rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun k ↦ continuous_apply (k + 1))
  continuous_invFun := continuous_pi fun k ↦ by
    cases k with
    | zero => exact continuous_fst
    | succ k => exact (continuous_apply k).comp continuous_snd

/-- Two sequences are mixed to one sequence. -/
private def halves : Cube ≃ₜ Cube × Cube where
  toFun x := (fun k ↦ x (Equiv.natSumNatEquivNat (.inl k)),
    fun k ↦ x (Equiv.natSumNatEquivNat (.inr k)))
  invFun p n := Sum.elim p.1 p.2 (Equiv.natSumNatEquivNat.symm n)
  left_inv x := funext fun n ↦ by
    obtain ⟨m, rfl⟩ := Equiv.natSumNatEquivNat.surjective n
    simp only [Equiv.symm_apply_apply]
    cases m <;> rfl
  right_inv p := by simp only [Equiv.symm_apply_apply, Sum.elim_inl, Sum.elim_inr]
  continuous_toFun := (continuous_pi fun _ ↦ continuous_apply _).prodMk
    (continuous_pi fun _ ↦ continuous_apply _)
  continuous_invFun := continuous_pi fun n ↦ by
    rcases Equiv.natSumNatEquivNat.symm n with k | k
    · exact (continuous_apply k).comp continuous_fst
    · exact (continuous_apply k).comp continuous_snd

/-- Translation of one coordinate. -/
@[expose] noncomputable def addHomeo (t : ℝ) : Seg ≃ₜ Seg where
  toFun := add t
  invFun := add (-t)
  left_inv y := by rw [add_add, neg_add_cancel, add_zero]
  right_inv y := by rw [add_add, add_neg_cancel, add_zero]
  continuous_toFun := continuous_add.comp (.prodMk_right t)
  continuous_invFun := continuous_add.comp (.prodMk_right (-t))

private def flip : Seg ≃ₜ Seg where
  toFun y := ⟨-y, by linarith [y.property.2], by linarith [y.property.1]⟩
  invFun y := ⟨-y, by linarith [y.property.2], by linarith [y.property.1]⟩
  left_inv y := Subtype.ext (neg_neg _)
  right_inv y := Subtype.ext (neg_neg _)
  continuous_toFun := continuous_subtypeVal.neg.subtype_mk _
  continuous_invFun := continuous_subtypeVal.neg.subtype_mk _

/-- The first coordinate can be moved off the boundary by a small homeomorphism. -/
theorem exists_clear {η : ℝ} (hη : 0 < η) (M : ℕ → ℝ) : ∃ Θ : Seg × Cube ≃ₜ Seg × Cube,
    (∀ p, |((Θ p).1 : ℝ) - p.1| ≤ η) ∧ ∀ (p : Seg × Cube) (r : ℕ → ℝ), (∀ k, |r k| ≤ M k) →
      (∀ k, p.2 k = add (r k) mid) → Inner (Θ p).1 ∧ ∀ k, Inner ((Θ p).2 k) := by
  obtain ⟨V, hV, hV'⟩ := exists_upper (half_pos hη)
  choose t ht using fun k ↦ exists_large (M k)
  let W : Seg × Cube ≃ₜ Seg × Cube := V.trans uncons
  let S : Cube ≃ₜ Cube := .piCongrRight fun k ↦ addHomeo (t k)
  -- `(b, (p, q)) ↦ ((b, p), q) ↦ ((b', p'), q) ↦ (p', (-b', q)) ↦ (p', (b'', q'))`
  let Θ : Seg × Cube ≃ₜ Seg × (Cube × Cube) :=
    ((Homeomorph.refl Seg).prodCongr (S.trans halves)).trans <|
    (Homeomorph.prodAssoc _ _ _).symm.trans <| (W.prodCongr (.refl Cube)).trans <|
    ((flip.prodCongr (.refl Cube)).prodCongr (.refl Cube)).trans <|
    (Homeomorph.prodAssoc _ _ _).trans <|
    ((Homeomorph.refl Seg).prodCongr (Homeomorph.prodComm _ _)).trans <|
    (Homeomorph.prodAssoc _ _ _).symm.trans <| (W.prodCongr (.refl Cube)).trans <|
    ((flip.prodCongr (.refl Cube)).prodCongr (.refl Cube)).trans (Homeomorph.prodAssoc _ _ _)
  let P (p : Seg × Cube) : Cube := (halves (S p.2)).1
  let R (p : Seg × Cube) : Cube := (halves (S p.2)).2
  let y (p : Seg × Cube) : Cube := V (p.1, P p)
  let z (p : Seg × Cube) : Cube := V (flip (y p 0), R p)
  have hΘ (p : Seg × Cube) : Θ p = (flip (z p 0), (fun k ↦ z p (k + 1), fun k ↦ y p (k + 1))) :=
    rfl
  refine ⟨Θ.trans ((Homeomorph.refl Seg).prodCongr halves.symm), fun p ↦ ?_, fun p r hr hp ↦ ?_⟩
  · change |((Θ p).1 : ℝ) - p.1| ≤ η
    rw [hΘ]
    change |-(z p 0 : ℝ) - p.1| ≤ η
    have h1 : |(y p 0 : ℝ) - p.1| ≤ η / 2 := hV (p.1, P p)
    have h2 : |(z p 0 : ℝ) - -(y p 0 : ℝ)| ≤ η / 2 := hV (flip (y p 0), R p)
    have h1 := abs_le.1 h1
    have h2 := abs_le.1 h2
    exact abs_le.2 ⟨by linarith, by linarith⟩
  · have hS (k : ℕ) : (1 / 2 : ℝ) < S p.2 k := by
      change (1 / 2 : ℝ) < add (t k) (p.2 k)
      rw [hp]
      exact ht k _ (hr k)
    obtain ⟨h1, h2, -⟩ := hV' (p.1, P p) fun k ↦ hS _
    have h3 : (-1 : ℝ) < flip (y p 0) := by
      change (-1 : ℝ) < -(y p 0 : ℝ)
      linarith [show (y p 0 : ℝ) < 1 from h1 0]
    obtain ⟨h4, h5, h6⟩ := hV' (flip (y p 0), R p) fun k ↦ hS _
    have h6 : (-1 : ℝ) < z p 0 := h6 h3
    have h7 : (z p 0 : ℝ) < 1 := h4 0
    refine ⟨?_, fun k ↦ ?_⟩
    · change Inner (Θ p).1
      rw [hΘ]
      exact abs_lt.2 ⟨by change (-1 : ℝ) < -(z p 0 : ℝ); linarith,
        by change -(z p 0 : ℝ) < 1; linarith⟩
    · change Inner (halves.symm (Θ p).2 k)
      rw [hΘ]
      obtain ⟨m, rfl⟩ := Equiv.natSumNatEquivNat.surjective k
      change Inner (Sum.elim (fun k ↦ z p (k + 1)) (fun k ↦ y p (k + 1)) _)
      rw [Equiv.symm_apply_apply]
      cases m with
      | inl k => exact abs_lt.2 ⟨h5 k, h4 (k + 1)⟩
      | inr k => exact abs_lt.2 ⟨h2 k, h1 (k + 1)⟩

/-- The product of an interval and a box can be moved into the interior of a hyperplane. -/
theorem exists_block (M : ℕ → ℝ) : ∃ Θ : Seg × Cube ≃ₜ Seg × Cube,
    ∀ (p : Seg × Cube) (r : ℕ → ℝ), (∀ k, |r k| ≤ M k) → (∀ k, p.2 k = add (r k) mid) →
      (Θ p).1 = mid ∧ ∀ k, Inner ((Θ p).2 k) := by
  obtain ⟨Φ, -, hΦ⟩ := exists_clear one_pos M
  let j : Seg × (ℕ → ℝ) → Seg × Cube := fun q ↦ (q.1, fun k ↦ add (q.2 k) mid)
  have hj : Continuous j := continuous_fst.prodMk (continuous_pi fun k ↦
    continuous_add.comp (f := fun q : Seg × (ℕ → ℝ) ↦ (q.2 k, mid))
      (((continuous_apply k).comp continuous_snd).prodMk continuous_const))
  let B : Set (ℕ → ℝ) := univ.pi fun k ↦ Icc (-M k) (M k)
  have hB : IsCompact ((univ : Set Seg) ×ˢ B) :=
    isCompact_univ.prod (isCompact_univ_pi fun _ ↦ isCompact_Icc)
  have hin : ∀ q ∈ (univ : Set Seg) ×ˢ B, ∀ k, Inner (uncons.symm (Φ (j q)) k) := by
    intro q hq k
    obtain ⟨h1, h2⟩ := hΦ (j q) q.2 (fun k ↦ abs_le.2 (hq.2 k trivial)) fun k ↦ rfl
    cases k with
    | zero => exact h1
    | succ k => exact h2 k
  choose M' hM' using fun k ↦ exists_bound hB (y := fun q ↦ uncons.symm (Φ (j q)) k)
    ((continuous_apply k).comp (uncons.symm.continuous.comp (Φ.continuous.comp hj)))
    fun q hq ↦ hin q hq k
  obtain ⟨Ψ, hΨ⟩ := exists_push M'
  refine ⟨Φ.trans (uncons.symm.trans Ψ), fun p r hr hp ↦ ?_⟩
  have h1 : p = j (p.1, r) := Prod.ext rfl (funext hp)
  have h2 : (p.1, r) ∈ (univ : Set Seg) ×ˢ B := ⟨trivial, fun k _ ↦ abs_le.1 (hr k)⟩
  choose s hs hs' using fun k ↦ hM' k _ h2
  have h3 := hΨ (uncons.symm (Φ (j (p.1, r)))) s hs hs'
  rwa [← h1] at h3

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
