/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.UnitInterval

/-!
# A latitude parametrization of spheres

The map from the cylinder over the round sphere onto the next round sphere identifies
the entire top and bottom separately. All its other fibers are singletons.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

private abbrev Vec (k : ℕ) := EuclideanSpace ℝ (Fin k)

/-- The unit sphere of dimension n in Euclidean (n+1)-space. -/
abbrev Round (n : ℕ) := sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1

private def consVec {k : ℕ} (z : ℝ) (v : Vec k) : Vec (k + 1) :=
  WithLp.toLp 2 (Fin.cons z fun i => v i)

private lemma cons_norm {k : ℕ} (z : ℝ) (v : Vec k) :
    ‖consVec z v‖ ^ 2 = z ^ 2 + ‖v‖ ^ 2 := by
  rw [EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_succ, EuclideanSpace.real_norm_sq_eq]
  rfl

private lemma cont_cons {k : ℕ} : Continuous (fun p : ℝ × Vec k => consVec p.1 p.2) := by
  apply (PiLp.continuous_toLp _ _).comp
  apply continuous_pi
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact continuous_fst
  · exact (PiLp.continuous_apply _ _ j).comp continuous_snd

private def level (t : I) := 2 * (t : ℝ) - 1

private def width (t : I) := Real.sqrt (1 - level t ^ 2)

private lemma sq_width (t : I) : width t ^ 2 = 1 - level t ^ 2 := by
  apply Real.sq_sqrt
  dsimp [level]
  nlinarith [mul_nonneg t.prop.1 (sub_nonneg.mpr t.prop.2)]

private lemma width_zero_iff (t : I) : width t = 0 ↔ t = 0 ∨ t = 1 := by
  constructor
  · intro h
    have he := sq_width t
    rw [h, zero_pow (by decide : 2 ≠ 0), level] at he
    have hh : (t : ℝ) * ((t : ℝ) - 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp hh with h0 | h1
    · exact Or.inl (Subtype.ext h0)
    · exact Or.inr (Subtype.ext (sub_eq_zero.mp h1))
  · rintro (rfl | rfl) <;> norm_num [width, level]

/-- Parametrization of the next sphere by height and direction within each latitude. -/
def latitude (n : ℕ) (p : I × Round n) : Round (n + 1) := by
  refine ⟨consVec (level p.1) (width p.1 • p.2.val), ?_⟩
  rw [mem_sphere_zero_iff_norm]
  have h := cons_norm (level p.1) (width p.1 • p.2.val)
  rw [norm_smul, norm_eq_of_mem_sphere p.2, mul_one, Real.norm_eq_abs,
    abs_of_nonneg (show 0 ≤ width p.1 from Real.sqrt_nonneg _), sq_width] at h
  nlinarith [norm_nonneg (consVec (level p.1) (width p.1 • p.2.val))]

/-- The latitude parametrization is continuous at the poles as well. -/
theorem continuous_latitude (n : ℕ) : Continuous (latitude n) := by
  have hl : Continuous level :=
    (continuous_const.mul continuous_subtypeVal).sub continuous_const
  have hw : Continuous width := (continuous_const.sub (hl.pow 2)).sqrt
  exact ((cont_cons (k := n + 1)).comp <|
    (hl.comp continuous_fst).prodMk ((hw.comp continuous_fst).smul
          (continuous_subtypeVal.comp continuous_snd))).subtype_mk _

/-- Latitude and direction determine a unique point, with precisely the two pole
identifications. -/
theorem latitude_eq_iff (n : ℕ) (p q : I × Round n) :
    latitude n p = latitude n q ↔
      p.1 = q.1 ∧ (p.1 = 0 ∨ p.1 = 1 ∨ p.2 = q.2) := by
  rcases p with ⟨t, x⟩
  rcases q with ⟨s, y⟩
  constructor
  · intro h
    have hlevel : level t = level s := congrArg (fun v : Round (n + 1) => v.val 0) h
    have ht : t = s := Subtype.ext (by dsimp [level] at hlevel; linarith)
    subst s
    refine ⟨rfl, ?_⟩
    by_cases hw : width t = 0
    · exact ((width_zero_iff t).mp hw).imp_right Or.inl
    · right; right
      apply Subtype.ext
      ext i
      have hi := congrArg (fun v : Round (n + 1) => v.val i.succ) h
      change width t * x.val i = width t * y.val i at hi
      exact mul_left_cancel₀ hw hi
  · rintro ⟨rfl, ht | ht | rfl⟩
    · apply Subtype.ext
      change consVec (level t) (width t • _) = consVec (level t) (width t • _)
      rw [(width_zero_iff t).mpr (Or.inl ht), zero_smul, zero_smul]
    · apply Subtype.ext
      change consVec (level t) (width t • _) = consVec (level t) (width t • _)
      rw [(width_zero_iff t).mpr (Or.inr ht), zero_smul, zero_smul]
    · rfl

/-- Every point of the round sphere has a latitude representation. -/
theorem surjective_latitude (n : ℕ) : Function.Surjective (latitude n) := by
  classical
  intro u
  let z := u.val 0
  let w : Vec (n + 1) := WithLp.toLp 2 (fun i => u.val i.succ)
  have hcons : consVec z w = u.val := by
    ext i
    exact Fin.cases rfl (fun _ => rfl) i
  have hz := cons_norm z w
  rw [hcons, norm_eq_of_mem_sphere u] at hz
  let t : I := ⟨(z + 1) / 2, by
    constructor <;> nlinarith [sq_nonneg ‖w‖, sq_nonneg (z - 1), sq_nonneg (z + 1)]⟩
  have ht : level t = z := by dsimp [level, t]; ring
  have hw : width t = ‖w‖ := by
    have hs := sq_width t
    rw [ht] at hs
    apply (sq_eq_sq₀ (show 0 ≤ width t from Real.sqrt_nonneg _) (norm_nonneg w)).mp
    linarith
  have ex : ∃ x : Round n, width t • x.val = w := by
    by_cases h0 : w = 0
    · let b : Vec (n + 1) := EuclideanSpace.single 0 1
      refine ⟨⟨b, by simp [b]⟩, ?_⟩
      rw [hw, h0, norm_zero, zero_smul]
    · have hn := norm_ne_zero_iff.mpr h0
      refine ⟨⟨‖w‖⁻¹ • w, ?_⟩, ?_⟩
      · simp [norm_smul, hn]
      · simp [hw, smul_smul, hn]
  obtain ⟨x, hx⟩ := ex
  refine ⟨(t, x), Subtype.ext ?_⟩
  change consVec (level t) (width t • x.val) = u.val
  rw [ht, hx, hcons]

/-- The round sphere has its usual one-point compactification model. -/
def roundHomeo (n : ℕ) : OnePoint (Fin n → ℝ) ≃ₜ Round n :=
  onePointEquivSphereOfFinrankEq (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
