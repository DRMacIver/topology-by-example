/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.CirclePhase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Three independent directions in a plane configuration

The first point can be put at the origin and the other points on
concentric circles of different radii. For at least four points this
realises three independent directions and hence a retract with nonzero
third homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function CategoryTheory

namespace TopologyByExample

/-- Ordered configurations of `k` distinct points in the complex plane. -/
abbrev PlaneConfigurations (k : ℕ) := {p : Fin k → ℂ // Injective p}

namespace PlaneConfigurations

variable {k : ℕ}

/-- The direction from the point indexed by `i` to that indexed by `j`. -/
def direction (i j : Fin k) (h : j ≠ i) : C(PlaneConfigurations k, Circle) where
  toFun x := circlePhase (x.val j - x.val i) (sub_ne_zero.mpr (x.property.ne h))
  continuous_toFun := continuous_circlePhase
    (((continuous_apply j).comp continuous_subtypeVal).sub
      ((continuous_apply i).comp continuous_subtypeVal)) (fun x ↦ sub_ne_zero.mpr (x.property.ne h))

private def angle (n : ℕ) : C(Circle × Circle × Circle, Circle) :=
  match n with
  | 1 => ⟨fun x ↦ x.1, continuous_fst⟩
  | 2 => ⟨fun x ↦ x.2.1, continuous_fst.comp continuous_snd⟩
  | 3 => ⟨fun x ↦ x.2.2, continuous_snd.comp continuous_snd⟩
  | _ => ContinuousMap.const _ 1

private def radial (k : ℕ) : C(Circle × Circle × Circle, PlaneConfigurations k) where
  toFun t := ⟨fun i ↦ (i.val : ℝ) • (angle i.val t : ℂ), by
    intro i j h
    have he := congrArg norm h
    simp only [norm_smul, Real.norm_natCast, Circle.norm_coe, mul_one] at he
    exact Fin.ext (Nat.cast_injective (R := ℝ) he)⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦
      (continuous_subtypeVal.comp (angle i.val).continuous).const_smul (i.val : ℝ)

private theorem direction_radial (i : Fin k) (h : i.val ≠ 0) (t : Circle × Circle × Circle) :
    direction ⟨0, by omega⟩ i (by simp [Fin.ext_iff, h]) (radial k t) = angle i.val t := by
  apply Circle.ext
  change NormedSpace.normalize ((i.val : ℝ) • (angle i.val t : ℂ) -
    ((0 : ℕ) : ℝ) • (angle 0 t : ℂ)) = _
  rw [Nat.cast_zero, zero_smul, sub_zero,
    NormedSpace.normalize_smul_of_pos (by exact_mod_cast Nat.pos_of_ne_zero h),
    NormedSpace.normalize_eq_self_of_norm_eq_one (Circle.norm_coe _)]

/-- At least four distinct points support a three-torus retract. -/
theorem three_torus_retract (hk : 4 ≤ k) :
    ∃ r : C(PlaneConfigurations k, Circle × Circle × Circle),
    ∃ s : C(Circle × Circle × Circle, PlaneConfigurations k), LeftInverse r s := by
  let i (n : ℕ) (h : n < k) : Fin k := ⟨n, h⟩
  let a := i 0 (by omega)
  let b := i 1 (by omega)
  let c := i 2 (by omega)
  let d := i 3 (by omega)
  refine ⟨(direction a b (by simp [a, b, i])).prodMk
    ((direction a c (by simp [a, c, i])).prodMk (direction a d (by simp [a, d, i]))),
    radial k, fun t ↦ ?_⟩
  exact Prod.ext (direction_radial b (by simp [b, i]) t)
    (Prod.ext (direction_radial c (by simp [c, i]) t) (direction_radial d (by simp [d, i]) t))

/-- No space with zero third rational homology can dominate the ordered
configuration space of four or more points up to homotopy. -/
theorem no_homotopy_section {X : Type} [TopologicalSpace X]
    (hk : 4 ≤ k) (hz : Subsingleton (SingularHomology ℚ X 3))
    (p : C(X, PlaneConfigurations k)) (s : C(PlaneConfigurations k, X)) :
    ¬ (p.comp s).Homotopic (ContinuousMap.id _) := by
  intro h
  obtain ⟨r, i, hi⟩ := three_torus_retract hk
  have he : ((r.comp p).comp (s.comp i)).Homotopic (ContinuousMap.id _) := by
    have ha : r.comp i = ContinuousMap.id _ := ContinuousMap.ext hi
    have hb := ((ContinuousMap.Homotopic.refl r).comp h).comp
      (ContinuousMap.Homotopic.refl i)
    exact hb.trans (ha ▸ ContinuousMap.Homotopic.refl (r.comp i))
  let T := Circle × Circle × Circle
  have hs : Subsingleton (SingularHomology ℚ T 3) := by
    refine subsingleton_of_forall_eq 0 fun z ↦ ?_
    have h1 := singularHomologyMap_congr_homotopic ℚ he 3
    rw [singularHomologyMap_comp, singularHomologyMap_id] at h1
    have h2 := congrArg (fun f ↦ f z) h1
    rw [ModuleCat.comp_apply, hz.elim (singularHomologyMap ℚ (s.comp i) 3 z) 0, map_zero] at h2
    exact h2.symm
  have ht := (singularHomologyCircleProdSuccEquiv ℚ (Circle × Circle) 2).symm.toEquiv.subsingleton
  let e := (singularHomologyTorusEquiv ℚ).2.2.1
  have hh := congrArg (fun x ↦ e x.2) (ht.elim (0, e.symm 0) (0, e.symm 1))
  simp at hh

end PlaneConfigurations

end TopologyByExample
