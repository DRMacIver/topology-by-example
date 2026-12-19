/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.ComplexPlane
import all TopologyByExample.Theorems.Consolidated.ComplexPlane
import all TopologyByExample.Theorems.Consolidated.HSpaceObstruction

/-!
# The trace of a square detected by two homologous axes

A map from a product to a space of the rational homology type of the complex projective
plane can detect a cup square even when the restrictions to the two axes are distinct.
It suffices that they induce the same surjection on second rational homology.
The square then evaluates to two on a suitable product, giving the Lefschetz number
of every self-map of the target.

The proofs adapt the axes and degree calculations of `ComplexPlane` by Lucas Wiman,
written by Codex under his direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.SquareTrace

open ComplexPlane OpenProblems.Solutions.HSpaceObstruction CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The first axis through the basepoint. -/
@[expose] def alongFirst (o : X) : C(X, X × X) :=
  ⟨fun x ↦ (x, o), continuous_id.prodMk continuous_const⟩

/-- The second axis through the basepoint. -/
@[expose] def alongSecond (o : X) : C(X, X × X) :=
  ⟨fun x ↦ (o, x), continuous_const.prodMk continuous_id⟩

variable [PathConnectedSpace X]

private theorem axes_homology (hv : Subsingleton (SingularHomology ℚ X 1))
    (F : Cross ℚ X) (μ : C(X × X, Y)) (o : X)
    (he : singularHomologyMap ℚ (μ.comp (alongSecond o)) 2 =
      singularHomologyMap ℚ (μ.comp (alongFirst o)) 2)
    (x y : Total ℚ X) (hx : bd x = 0) (hy : bd y = 0) :
    hc 2 (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug y • hc 2 (push (μ.comp (alongFirst o)) x) +
        aug x • hc 2 (push (μ.comp (alongFirst o)) y) := by
  let i := μ.comp (alongFirst o)
  let j := μ.comp (alongSecond o)
  let g := ContinuousMap.id X
  let c := ContinuousMap.const X o
  let a := (hc 2).comp (push (K := ℚ) μ)
  have left (u : Total ℚ X) (hu : bd u = 0) :
      a (F.app g g (pt o) u) = hc 2 (push i u) := by
    let w := F.app g g (pt o) u
    have hw : bd w = 0 := by simp [w, F.boundary, diff_apply, hu]
    have hnat : w = push (Target.both.map c g) (F.app c g (pt o) u) := by
      simpa [w, g, c, pt] using F.nat g g c g (pt o) u
    have hpush : push μ w = push j (push ContinuousMap.snd w) := by
      simp only [hnat, push_push]
      rfl
    change hc 2 (push μ w) = _
    rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero]), hc_push _ i _ hu,
      show hc 2 (push ContinuousMap.snd w) = hc 2 u by
        simpa only [aug_pt, one_smul, w, g] using hc_projectedRight F 2 (pt o) u (bd_pt _) hu,
      show singularHomologyMap ℚ j 2 = singularHomologyMap ℚ i 2 from he]
  have right (u : Total ℚ X) (hu : bd u = 0) :
      a (F.app g g u (pt o)) = hc 2 (push i u) := by
    let w := F.app g g u (pt o)
    have hw : bd w = 0 := by simp [w, F.boundary, diff_apply, hu]
    have hnat : w = push (Target.both.map g c) (F.app g c u (pt o)) := by
      simpa [w, g, c, pt] using F.nat g g g c u (pt o)
    have hpush : push μ w = push i (push ContinuousMap.fst w) := by
      simp only [hnat, push_push]
      rfl
    change hc 2 (push μ w) = _
    rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero]), hc_push _ i _ hu,
      show hc 2 (push ContinuousMap.fst w) = hc 2 u by
        simpa only [aug_pt, one_smul, w, g] using hc_projectedLeft F 2 u (pt o) hu (bd_pt _)]
  let X' := x - aug x • pt o
  let Y' := y - aug y • pt o
  have hx' : bd X' = 0 := by simp only [map_sub, hx, map_smul, bd_pt, smul_zero, sub_self, X']
  have hy' : bd Y' = 0 := by simp only [map_sub, hy, map_smul, bd_pt, smul_zero, sub_self, Y']
  have h : a (F.app g g X' Y') = 0 := by
    rw [LinearMap.comp_apply, hc_push _ _ _ (by simp [F.boundary, diff_apply, hx', hy'])]
    have hz := reduced_product hv F X' Y' hx' hy' (by simp [X']) (by simp [Y'])
    rw [show hc 2 (F.app g g X' Y') = 0 from hz, map_zero]
  have hp : hc 2 (push i (pt o : Total ℚ X)) = 0 := by
    rw [← hc_inc_proj]
    simp only [pt, push_gen, ContinuousMap.comp_const, proj_gen_of_ne (by decide : 0 ≠ 2), map_zero]
  simp only [X', Y', map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
    left _ hy, left _ (bd_pt _), right _ hx, hp, smul_zero, sub_zero] at h
  rw [sub_sub, sub_eq_zero] at h
  exact h.trans (add_comm _ _)

/-- An extension over the product detects the square of a degree-two generator. -/
theorem trace_square_of_axes (h₁ : Subsingleton (SingularHomology ℚ X 1))
    (h₂ : Module.finrank ℚ (SingularHomology ℚ Y 2) = 1)
    (h₄ : Module.finrank ℚ (SingularHomology ℚ Y 4) = 1)
    (μ : C(X × X, Y)) (o : X)
    (hi : Function.Surjective (singularHomologyMap ℚ (μ.comp (alongFirst o)) 2))
    (he : singularHomologyMap ℚ (μ.comp (alongSecond o)) 2 =
      singularHomologyMap ℚ (μ.comp (alongFirst o)) 2)
    (f : C(Y, Y)) : tr f 4 = (tr f 2) ^ 2 := by
  let i := μ.comp (alongFirst o)
  obtain ⟨e⟩ := Module.nonempty_linearEquiv_of_finrank_eq_one h₂
  obtain ⟨v, hv⟩ := hi (e 1)
  let a : Total ℚ Y →ₗ[ℚ] ℚ := e.symm.toLinearMap.comp (hc 2)
  have ha (w) : a (bd w) = 0 := by simp only [LinearMap.coe_comp, LinearEquiv.coe_toLinearMap,
      Function.comp_apply, hc_bd, map_zero, a]
  have heven (w) : a (parity w) = (-1 : ℚ) ^ 2 * a w := by simp only [LinearMap.coe_comp,
      LinearEquiv.coe_toLinearMap, Function.comp_apply, parity_two, even_two, Even.neg_pow,
      one_pow, one_mul, a]
  have hcap := exists_cap a ha 2 heven (i o)
  rw [neg_one_sq] at hcap
  obtain ⟨D⟩ := hcap
  let b := a.comp (D.app (ContinuousMap.id Y))
  have hb (w) : b (bd w) = 0 := by
    rw [LinearMap.comp_apply, ← one_smul ℚ (D.app _ _), ← D.boundary, ha]
  let z := rep 2 v
  have hz : bd z = 0 := bd_rep _ _
  have hz₂ : part 2 z = z := inc_proj_rep 2 v
  have hz₀ : aug z = 0 := by rw [← hz₂, aug_part_succ]
  have hpair : a (push i z) = 1 := by
    simp only [a, LinearMap.comp_apply, hc_push _ _ _ hz, LinearEquiv.coe_toLinearMap, i]
    rw [show hc 2 z = v from hc_rep 2 v, hv, e.symm_apply_apply]
  obtain ⟨F⟩ := exists_cross ℚ X
  let j := ContinuousMap.id X
  let w := F.app j j z z
  have hw : bd w = 0 := by simp only [F.boundary, diff_apply, hz, map_zero, LinearMap.zero_apply,
      add_zero, w]
  have hw₄ : part 4 w = w := F.degree j j 2 2 z z hz₂ hz₂
  have sq (g : C(X × X, Y)) (hg : singularHomologyMap ℚ (g.comp (alongSecond o)) 2 =
      singularHomologyMap ℚ (g.comp (alongFirst o)) 2) :
      b (push g w) = 2 * (a (push (g.comp (alongFirst o)) z)) ^ 2 := by
    refine square_pairing D F g (g.comp (alongFirst o)) ha ?_ z hz hz₀
    intro x y hx hy
    simp only [a, LinearMap.comp_apply, axes_homology h₁ F g o hg x y hx hy, map_add, map_smul,
      smul_eq_mul]
  have hw₂ : b (push μ w) = 2 * (a (push i z)) ^ 2 := sq μ he
  rw [hpair, one_pow, mul_one] at hw₂
  have hf : b (push (f.comp μ) w) = 2 * (a (push (f.comp i) z)) ^ 2 := by
    refine sq (f.comp μ) ?_
    rw [ContinuousMap.comp_assoc, ContinuousMap.comp_assoc, singularHomologyMap_comp,
      singularHomologyMap_comp ℚ f (μ.comp (alongFirst o)), he]
  rw [← push_push, ← push_push,
    eval_push h₄ f b hb _ (by simp only [bd_push, hw, map_zero]) (by rw [part_push, hw₄]),
    eval_push h₂ f a ha _ (by simp [hz]) (by rw [part_push, hz₂]), hw₂, hpair] at hf
  linarith

variable [PathConnectedSpace Y]

/-- The Lefschetz number of a self-map in the presence of the two axes. -/
theorem number_of_axes (h₁ : Subsingleton (SingularHomology ℚ X 1))
    (h₂ : Module.finrank ℚ (SingularHomology ℚ Y 2) = 1)
    (h₄ : Module.finrank ℚ (SingularHomology ℚ Y 4) = 1)
    (hv : ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology ℚ Y n))
    (μ : C(X × X, Y)) (o : X)
    (hi : Function.Surjective (singularHomologyMap ℚ (μ.comp (alongFirst o)) 2))
    (he : singularHomologyMap ℚ (μ.comp (alongSecond o)) 2 =
      singularHomologyMap ℚ (μ.comp (alongFirst o)) 2)
    (f : C(Y, Y)) : Lefschetz.number f = 1 + tr f 2 + (tr f 2) ^ 2 := by
  have hs := trace_square_of_axes h₁ h₂ h₄ μ o hi he f
  rw [Lefschetz.number_eq_sum f 4 (fun n hn ↦ hv n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (4 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (hv 1 (by decide) (by decide) (by decide)),
    trace_vanish f 3 (hv 3 (by decide) (by decide) (by decide)), hs]
  ring

/-- The trace formula implies the fixed-point property for a compact CW complex. -/
theorem fixed_of_axes [CompactSpace Y] [CWComplexSpace Y]
    (h₁ : Subsingleton (SingularHomology ℚ X 1))
    (h₂ : Module.finrank ℚ (SingularHomology ℚ Y 2) = 1)
    (h₄ : Module.finrank ℚ (SingularHomology ℚ Y 4) = 1)
    (hv : ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology ℚ Y n))
    (μ : C(X × X, Y)) (o : X)
    (hi : Function.Surjective (singularHomologyMap ℚ (μ.comp (alongFirst o)) 2))
    (he : singularHomologyMap ℚ (μ.comp (alongSecond o)) 2 =
      singularHomologyMap ℚ (μ.comp (alongFirst o)) 2) : FixedPointProperty Y := by
  refine ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ ?_⟩
  rw [number_of_axes h₁ h₂ h₄ hv μ o hi he]
  exact ne_of_gt (by nlinarith [sq_nonneg (2 * tr (X := Y) ⟨f, hf⟩ 2 + 1)])

end TopologyByExample.SquareTrace
