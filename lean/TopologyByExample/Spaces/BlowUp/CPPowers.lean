/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.CPProjective
public import TopologyByExample.Theorems.CupPowerTrace
public import TopologyByExample.Spaces.BlowUp.BlowHom
import Mathlib.Algebra.Order.Ring.GeomSum

/-!
# The traces of self-maps of complex projective spaces

Multiplication of polynomial representatives supplies the two identical
axes needed for cup powers. Doubling the dimension detects all powers
in projective spaces of dyadic dimension. The coordinate inclusions then
give the result in every dimension and for spaces mapping onto the
same homology generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BlowUp.CP

open CupPower ComplexPlane OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- If a class pulls back nontrivially to degree two on a dyadic projective
space, then all its powers through the complex dimension are detected. -/
theorem dyadic (e : SingularHomology ℚ Y 2 →ₗ[ℚ] ℚ) (D : Cap (e.comp (hc 2)) 1) (r : ℕ) :
    ∀ f : C(CP (2 ^ r), Y), (∃ v, e (singularHomologyMap ℚ f 2 v) ≠ 0) →
      ∀ k ≤ 2 ^ r, Nonempty (Detector D f k) := by
  induction r with
  | zero =>
    rw [pow_zero]
    rintro f ⟨v, hv⟩ k hk
    interval_cases k
    · exact ⟨Detector.point D f (pole 1)⟩
    · exact ⟨Detector.first D f v hv⟩
  | succ r ih =>
    rw [pow_succ, mul_two]
    let n := 2 ^ r
    have hn : 0 < n := pow_pos (by decide) r
    rintro f ⟨v, hv⟩ k hk
    let g := f.comp (pad n n)
    have hg : ∃ w, e (singularHomologyMap ℚ g 2 w) ≠ 0 := by
      obtain ⟨w, hw⟩ := (pad_bijective ℚ n n 2 (by decide) (by omega)).surjective v
      refine ⟨w, ?_⟩
      rw [show g = f.comp (pad n n) from rfl, singularHomologyMap_comp,
        CategoryTheory.ConcreteCategory.comp_apply, hw]
      exact hv
    let μ := multiply n n
    have := path_projective n
    have hv₁ := (homology_projective ℚ n).1 1 le_rfl (Or.inl odd_one)
    obtain ⟨F⟩ := exists_cross ℚ (CP n)
    have ha := additiveOnAxes_of_two F (f.comp μ) g hv₁ (pole n)
      (fun x ↦ congrArg f (pole_multiply x)) (fun x ↦ congrArg f (multiply_pole n x)) e
    obtain ⟨a, b, ha', hb', he⟩ : ∃ a b, a ≤ n ∧ b ≤ n ∧ k = a + b :=
      ⟨min k n, k - n, by omega, by omega, by omega⟩
    obtain ⟨x⟩ := ih g hg a ha'
    obtain ⟨y⟩ := ih g hg b hb'
    rw [he]
    exact ⟨Detector.map f μ (x.cross y F (f.comp μ) ha)⟩

/-- Surjectivity onto a projective generator of degree 2k suffices to
relate the two traces whenever both source groups are lines. -/
theorem trace_of_map [Nonempty X] {n k : ℕ} (p : C(X, CP n)) (hk : 1 ≤ k) (hn : k ≤ n)
    (hp : Function.Surjective (singularHomologyMap ℚ p (2 * k)))
    (h₂ : Module.finrank ℚ (SingularHomology ℚ X 2) = 1)
    (h : Module.finrank ℚ (SingularHomology ℚ X (2 * k)) = 1)
    (f : C(X, X)) : tr f (2 * k) = tr f 2 ^ k := by
  have hle : n ≤ 2 ^ n := (Nat.lt_two_pow_self (n := n)).le
  obtain ⟨i, hi⟩ := exists_inclusion ℚ hle
  obtain ⟨l⟩ := (homology_projective ℚ (2 ^ n)).2 1 le_rfl (by omega)
  let e : SingularHomology ℚ (CP (2 ^ n)) 2 →ₗ[ℚ] ℚ := l.toLinearMap
  let a := e.comp (hc 2)
  have ha (w) : a (bd w) = 0 := by rw [show a = e.comp (hc 2) from rfl,
    LinearMap.comp_apply, hc_bd, map_zero]
  have hs (w) : a (parity w) = (-1 : ℚ) ^ 2 * a w := by
    rw [neg_one_sq, one_mul, show a = e.comp (hc 2) from rfl, LinearMap.comp_apply,
      parity_two]
    rfl
  have hcap := exists_cap a ha 2 hs (pole (2 ^ n))
  rw [neg_one_sq] at hcap
  obtain ⟨D⟩ := hcap
  have h₁ : ∃ v, e (singularHomologyMap ℚ (ContinuousMap.id _) 2 v) ≠ 0 := by
    refine ⟨l.symm 1, ?_⟩
    rw [singularHomologyMap_id]
    exact (l.apply_symm_apply (1 : ℚ)).trans_ne one_ne_zero
  obtain ⟨d⟩ := dyadic e D n (ContinuousMap.id _) h₁ k (by omega)
  obtain ⟨d'⟩ := d.lift i (hi _ (by omega) (by omega)).surjective
  obtain ⟨d''⟩ := d'.lift p hp
  exact trace_of_detector d'' h₂ h f

/-- A map onto the generators of projective homology determines the
full Lefschetz number of any self-map of the source. -/
theorem number_of_map [PathConnectedSpace X] {n : ℕ} (p : C(X, CP n))
    (hp : ∀ k, 1 ≤ k → k ≤ n → Function.Surjective (singularHomologyMap ℚ p (2 * k)))
    (h : ∀ k, 1 ≤ k → k ≤ n → Module.finrank ℚ (SingularHomology ℚ X (2 * k)) = 1)
    (hv : ∀ j, 1 ≤ j → (Odd j ∨ 2 * n < j) → Subsingleton (SingularHomology ℚ X j))
    (f : C(X, X)) : Lefschetz.number f = ∑ k ∈ Finset.range (n + 1), tr f 2 ^ k :=
  number_of_traces hv f fun k hk hn ↦ trace_of_map p hk hn (hp k hk hn)
    (h 1 le_rfl (by omega)) (h k hk hn) f

/-- The trace of a projective-space self-map in every positive even degree. -/
theorem trace {n k : ℕ} (f : C(CP n, CP n)) (hk : 1 ≤ k) (hn : k ≤ n) :
    tr f (2 * k) = tr f 2 ^ k := by
  have := path_projective n
  have hr (j : ℕ) (hj : 1 ≤ j) (hd : j ≤ n) :
      Module.finrank ℚ (SingularHomology ℚ (CP n) (2 * j)) = 1 :=
    ((homology_projective ℚ n).2 j hj hd).some.finrank_eq.trans (Module.finrank_self ℚ)
  exact trace_of_map (ContinuousMap.id _) hk hn
    (by rw [singularHomologyMap_id]; exact Function.surjective_id)
    (hr 1 le_rfl (by omega)) (hr k hk hn) f

/-- The projective-space Lefschetz number as a geometric sum. -/
theorem number {n : ℕ} (f : C(CP n, CP n)) :
    Lefschetz.number f = ∑ k ∈ Finset.range (n + 1), tr f 2 ^ k := by
  have := path_projective n
  exact number_of_traces (homology_projective ℚ n).1 f fun _ ↦ trace f

/-- The Lefschetz number is positive in even complex dimension. -/
theorem number_pos {n : ℕ} (hn : Even n) (f : C(CP n, CP n)) : 0 < Lefschetz.number f := by
  rw [number]
  exact (hn.add_odd odd_one).geom_sum_pos

end TopologyByExample.BlowUp.CP
