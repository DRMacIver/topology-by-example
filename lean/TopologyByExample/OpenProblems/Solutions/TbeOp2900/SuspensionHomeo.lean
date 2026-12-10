/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Model
public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.RoundSuspension

/-!
# The signed-coordinate suspension is a sphere

The signed-coordinate parametrization and the round latitude parametrization have the same
fibers. The quotient property identifies their ranges as compact Hausdorff spaces.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology Function
open scoped unitInterval OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- The starting pair of points is the one-point compactification of zero-dimensional
Euclidean space. -/
def baseHomeo : base ≃ₜ OnePoint (Fin 0 → ℝ) := by
  classical
  let b0 : base := ⟨fun _ => 0, Or.inl rfl⟩
  let b1 : base := ⟨fun _ => 1, Or.inr rfl⟩
  have hne : b0 ≠ b1 := fun he =>
    zero_ne_one (α := ℝ) (congrArg (fun x : base => x.val ()) he)
  let f (p : OnePoint (Fin 0 → ℝ)) := p.elim b0 fun _ => b1
  have hf : Bijective f := by
    constructor
    · intro x y h
      induction x using OnePoint.rec <;> induction y using OnePoint.rec
      · rfl
      · exact (hne h).elim
      · exact (hne h.symm).elim
      · congr 1
        apply Subsingleton.elim
    · intro x
      rcases x.prop with h | h
      · exact ⟨∞, Subtype.ext (funext fun i => by cases i; exact h.symm)⟩
      · exact ⟨(0 : Fin 0 → ℝ), Subtype.ext (funext fun i => by cases i; exact h.symm)⟩
  have : Finite (OnePoint (Fin 0 → ℝ)) := inferInstanceAs (Finite (Option (Fin 0 → ℝ)))
  exact ((Equiv.ofBijective f hf).toHomeomorphOfContinuousClosed continuous_of_discreteTopology
    (continuous_of_discreteTopology (f := f)).isClosedMap).symm

private lemma lift_fibers {J : Type} [Finite J] [Nonempty J] {l : ℝ} (hl : 0 < l)
    (t s : I) (x y : J → ℝ) : liftPoint l t x = liftPoint l s y ↔
      t = s ∧ (t = 0 ∨ t = 1 ∨ x = y) := by
  let := Fintype.ofFinite J
  constructor
  · intro he
    have hd : dist (liftPoint l t x) (liftPoint l s y) = 0 := dist_eq_zero.mpr he
    rw [dist_lift] at hd
    have hts : (t : ℝ) = s := sub_eq_zero.mp (abs_eq_zero.mp
      (by linarith [dist_nonneg (x := horizontal l t x) (y := horizontal l s y),
        abs_nonneg ((t : ℝ) - s)]))
    have ht : t = s := Subtype.ext hts
    subst s
    refine ⟨rfl, ?_⟩
    by_cases ht0 : t = 0
    · exact Or.inl ht0
    by_cases ht1 : t = 1
    · exact Or.inr (Or.inl ht1)
    have hp : (0 : I) < t := (show (0 : I) ≤ t from bot_le).lt_of_ne (Ne.symm ht0)
    have hq : t < (1 : I) := (show t ≤ (1 : I) from le_top).lt_of_ne ht1
    have hr : 0 < radius t := lt_min (show (0 : ℝ) < t from hp) (sub_pos.mpr hq)
    have h := same_height l hl.le t x y
    rw [he, dist_self] at h
    have hd₀ := (mul_eq_zero.mp h.symm).resolve_left (mul_pos hl hr).ne'
    exact Or.inr (Or.inr (dist_eq_zero.mp hd₀))
  · rintro ⟨rfl, h | h | h⟩
    · funext k
      simp [h, liftPoint, radius]
    · funext k
      simp [h, liftPoint, radius]
    · rw [h]

/-- Suspending any sphere model in the signed coordinates yields the next sphere. -/
def suspHomeo {J : Type} [Finite J] [Nonempty J] {l : ℝ} (hl : 0 < l)
    {S : Set (J → ℝ)} {n : ℕ} (e : S ≃ₜ OnePoint (Fin n → ℝ)) :
    susp l S ≃ₜ OnePoint (Fin (n + 1) → ℝ) := by
  classical
  let H := e.trans (roundHomeo n)
  let f (p : I × Round n) : susp l S := ⟨liftPoint l p.1 (H.symm p.2).val,
    p.1, (H.symm p.2).val, (H.symm p.2).prop, rfl⟩
  have cf : Continuous f := by
    apply Continuous.subtype_mk
    apply continuous_pi
    rintro ⟨b, j⟩
    change Continuous (fun p : I × Round n =>
      (p.1 : ℝ) + (if b then 1 else -1) * l * radius p.1 * (H.symm p.2).val j)
    have hr : Continuous radius :=
      continuous_subtypeVal.min (continuous_const.sub continuous_subtypeVal)
    exact (continuous_subtypeVal.comp continuous_fst).add <|
      (continuous_const.mul (hr.comp continuous_fst)).mul <|
        (continuous_apply j).comp
          (continuous_subtypeVal.comp (H.symm.continuous.comp continuous_snd))
  have sf : Surjective f := by
    rintro ⟨_, t, x, hx, rfl⟩
    exact ⟨(t, H ⟨x, hx⟩), Subtype.ext (by simp [f])⟩
  have hker (p q : I × Round n) : f p = f q ↔ latitude n p = latitude n q := by
    rw [← Subtype.coe_inj, latitude_eq_iff]
    change liftPoint l _ _ = liftPoint l _ _ ↔ _
    rw [lift_fibers hl]
    simp only [Subtype.coe_inj, H.symm.injective.eq_iff]
  let g := f ∘ surjInv (surjective_latitude n)
  have hgf (p : I × Round n) : g (latitude n p) = f p :=
    (hker ..).mpr (surjInv_eq (surjective_latitude n) _)
  have cg : Continuous g := by
    apply (IsQuotientMap.of_surjective_continuous (surjective_latitude n)
      (continuous_latitude n)).continuous_iff.mpr
    rw [show g ∘ latitude n = f from funext hgf]
    exact cf
  have bg : Bijective g := by
    constructor
    · intro a b hab
      obtain ⟨p, rfl⟩ := surjective_latitude n a
      obtain ⟨q, rfl⟩ := surjective_latitude n b
      exact (hker ..).mp (by simpa only [hgf] using hab)
    · intro y
      obtain ⟨p, rfl⟩ := sf y
      exact ⟨_, hgf p⟩
  exact ((Equiv.ofBijective g bg).toHomeomorphOfContinuousClosed cg cg.isClosedMap).symm.trans
    (roundHomeo (n + 1)).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
