/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module
public import TopologyByExample.OpenProblems.Resolved.Opit1MobiOrderedCpMauldin
public import TopologyByExample.Theorems.SUnit.Transport
public import Mathlib.RingTheory.Algebraic.Basic
public import Mathlib.Algebra.Polynomial.Degree.SmallDegree

/-!
# Finite Bernoulli classes from the unit equation

Problem TBE-OP-1314 (R. D. Mauldin, *Problems in topology arising from analysis*, Open Problems
in Topology, Ch. 32, Problem 1.8, the continuous-image counterpart) asks whether, for every
`r ∈ [0, 1]`, only finitely many `s ∈ [0, 1]` make the Bernoulli measures `μ(r)` and `μ(s)` on
`{0, 1}^ℕ` continuous images of each other. This file resolves the question via the two-term unit
equation for number fields.

A continuous image of `μ(s)` onto `μ(r)` gives an integer polynomial `p` with `p(s) = r` and
`p(0), p(1) ∈ {0, 1}`. At a transcendental `r` this forces `s ∈ {r, 1 - r}`
(`transcendental_bound`). At an algebraic `r ∈ (0, 1)`, every mutual image `s` lies in the ring
`ℤ[r, 1/r, 1/(1 - r)]`, and `s` and `1 - s` are units of that ring (`mutual_units`). Hence
finiteness of the solutions of the unit equation `a + b = 1` in that ring, a consequence of the
`S`-unit theorem for number fields, gives the catalogue statement (`finite_of_unit_equation`),
and also the finiteness of each topological equivalence class, problem TBE-OP-0569
(`homeo_finite_of_unit_equation`). The two final theorems apply the unit equation.

## Main results

* `transcendental_bound`: at a transcendental parameter only `r` and `1 - r` are mutual images.
* `mutual_units`: a mutual image of an interior parameter is a unit of `factorRing r` whose
  complement is also a unit.
* `finite_of_unit_equation`: the unit-equation hypothesis implies
  `MauldinCantorMeasureMutualContClassFinite`.
* `homeo_finite_of_unit_equation`: the same hypothesis implies
  `MauldinCantorMeasureHomeoClassFinite`.

The original reduction proofs were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

The reduction and the corollary for homeomorphisms were prepared by Claude (Anthropic's AI
model) working under the direction of Lucas Wiman (lucaswiman). The application of the S-unit
theorem was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Polynomial TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
open TopologyByExample.OpenProblems.Solutions.TbeOp1750

namespace TopologyByExample.OpenProblems.Solutions.BernoulliClasses

private def poly : Test → ℤ[X]
  | .leaf b => if b then 1 else 0
  | .fork l u => (1 - X) * poly l + X * poly u

private theorem eval_poly (r : ℝ) (t : Test) : aeval r (poly t) = t.mass r := by
  induction t with
  | leaf b => cases b <;> simp [poly, Test.mass]
  | fork l u hl hu => simp [poly, Test.mass, hl, hu]

private theorem endpoint (t : Test) (b : Bool) :
    (poly t).eval (if b then 1 else 0) ∈ ({0, 1} : Set ℤ) := by
  induction t with
  | leaf c => cases c <;> simp [poly]
  | fork l u hl hu => cases b <;> simpa [poly] using (by assumption : _)

private theorem factor_poly {r s : ℝ} (h : BernoulliContinuousImage r s) :
    ∃ p : ℤ[X], aeval s p = r ∧ p.eval 0 ∈ ({0, 1} : Set ℤ) ∧ p.eval 1 ∈ ({0, 1} : Set ℤ) := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨t, _, hm⟩ := (pushforward_iff.mp hf).2 (.fork (.leaf false) (.leaf true))
  exact ⟨poly t, by simpa [eval_poly, Test.mass] using (eval_poly s t).trans hm,
    endpoint t false, endpoint t true⟩

/-- At a transcendental parameter only the parameter and its complement can be mutual factors. -/
theorem transcendental_bound {r s : ℝ} (hr : Transcendental ℤ r)
    (h₁ : BernoulliContinuousImage r s) (h₂ : BernoulliContinuousImage s r) :
    s = r ∨ s = 1 - r := by
  obtain ⟨p, hp, _, _⟩ := factor_poly h₁
  obtain ⟨q, hq, h0, h1⟩ := factor_poly h₂
  have hc : p.comp q = X := transcendental_iff_injective.mp hr (by simp [aeval_comp, hq, hp])
  have hd := congrArg natDegree hc
  rw [natDegree_comp, natDegree_X] at hd
  have hdq : q.natDegree = 1 := Nat.eq_one_of_dvd_one ⟨p.natDegree, by grind⟩
  obtain ⟨a, b, eq⟩ := exists_eq_X_add_C_of_natDegree_le_one hdq.le
  rw [eq] at h0 h1 hq
  simp only [eval_add, eval_mul, eval_C, eval_X, mul_zero, zero_add, mul_one, mem_insert_iff,
    mem_singleton_iff] at h0 h1
  simp only [map_add, map_mul, aeval_X, eq_intCast] at hq
  have ha : a ≠ 0 := by
    rintro rfl
    simp [eq] at hdq
  rcases h0 with h | h <;> subst b
  · have : a = 1 := by omega
    left
    simpa [this] using hq.symm
  · have : a = -1 := by omega
    right
    simp [this] at hq
    linarith

/-- The fixed real subring in which mutual Bernoulli factors solve the unit equation. -/
def factorRing (r : ℝ) : Subring ℝ := Subring.closure {r, r⁻¹, (1 - r)⁻¹}

private theorem coe_aeval {R : Subring ℝ} (a : R) (p : ℤ[X]) :
    ((aeval a p : R) : ℝ) = aeval (a : ℝ) p := by
  induction p using Polynomial.induction_on' with
  | add f g hf hg => simp [hf, hg]
  | monomial n z => simp [aeval_monomial]

/-- Both bit weights of a mutual factor are units of the fixed ring at the original parameter. -/
theorem mutual_units {r s : ℝ} (hr0 : 0 < r) (hr1 : r < 1)
    (h₁ : BernoulliContinuousImage r s) (h₂ : BernoulliContinuousImage s r) :
    ∃ a : factorRing r, (a : ℝ) = s ∧ IsUnit a ∧ IsUnit (1 - a) := by
  obtain ⟨p, hp, p0, p1⟩ := factor_poly h₁
  obtain ⟨q, hq, _, _⟩ := factor_poly h₂
  let R := factorRing r
  let b : R := ⟨r, Subring.subset_closure (by simp)⟩
  let a : R := aeval b q
  have ha : (a : ℝ) = s := (coe_aeval b q).trans hq
  have he : aeval a p = b := Subtype.ext ((coe_aeval a p).trans (ha ▸ hp))
  have hur : IsUnit b := by
    apply IsUnit.of_mul_eq_one_right (⟨r⁻¹, Subring.subset_closure (by simp)⟩ : R)
    exact Subtype.ext (inv_mul_cancel₀ hr0.ne')
  have huv : IsUnit (1 - b) := by
    apply IsUnit.of_mul_eq_one_right (⟨(1 - r)⁻¹, Subring.subset_closure (by simp)⟩ : R)
    exact Subtype.ext (inv_mul_cancel₀ (sub_pos.mpr hr1).ne')
  let P := p.map (Int.castRingHom R)
  have ev (z : ℤ) : P.eval (z : R) = (p.eval z : ℤ) := by
    unfold P
    rw [eval_map]
    exact eval₂_at_apply (Int.castRingHom R) z
  have hpa : P.eval a = b := by simpa [P, eval_map, aeval_def] using he
  have unit_diff {z : R} (hz : z = 0 ∨ z = 1) : IsUnit (b - z) := by
    rcases hz with rfl | rfl
    · simpa using hur
    · simpa only [neg_sub] using huv.neg
  have aux (z : ℤ) (hz : p.eval z ∈ ({0, 1} : Set ℤ)) : IsUnit (a - (z : R)) := by
    apply isUnit_of_dvd_unit (sub_dvd_eval_sub a (z : R) P)
    rw [hpa, ev]
    apply unit_diff
    rcases hz with h | h
    · left; simp [h]
    · right; simp [Set.mem_singleton_iff.mp h]
  refine ⟨a, ha, by simpa using aux 0 p0, ?_⟩
  simpa only [Int.cast_one, neg_sub] using (aux 1 p1).neg

private theorem endpoint_image {r s : ℝ} (hr : r = 0 ∨ r = 1) (h : BernoulliContinuousImage s r) :
    s = 0 ∨ s = 1 := by
  obtain ⟨p, hp, h0, h1⟩ := factor_poly h
  have ev (z : ℤ) : aeval (z : ℝ) p = (p.eval z : ℤ) := eval₂_at_apply (Int.castRingHom ℝ) z
  rcases hr with rfl | rfl
  · have hz := ev 0
    rw [Int.cast_zero, hp] at hz
    rcases h0 with h | h <;> simp_all
  · have ho := ev 1
    rw [Int.cast_one, hp] at ho
    rcases h1 with h | h <;> simp_all

/-- The arithmetic finiteness statement suffices for the full catalogue claim. -/
theorem finite_of_unit_equation
    (H : ∀ r : ℝ, IsAlgebraic ℤ r → 0 < r → r < 1 →
      {a : factorRing r | IsUnit a ∧ IsUnit (1 - a)}.Finite) :
    MauldinCantorMeasureMutualContClassFinite := by
  intro r hr0 hr1
  by_cases he : r = 0 ∨ r = 1
  · exact ((finite_singleton (1 : ℝ)).insert 0).subset fun _ hs ↦ endpoint_image he hs.2.2.2
  by_cases halg : IsAlgebraic ℤ r
  · have hr := lt_of_le_of_ne hr0 (fun h ↦ he (Or.inl h.symm))
    have hr' := lt_of_le_of_ne hr1 (fun h ↦ he (Or.inr h))
    apply ((H r halg hr hr').image Subtype.val).subset
    rintro s ⟨_, _, hs, hr''⟩
    obtain ⟨a, ha, hunit⟩ := mutual_units hr hr' hs hr''
    exact ⟨a, hunit, ha⟩
  · exact ((finite_singleton (1 - r)).insert r).subset fun _ hs ↦
      transcendental_bound halg hs.2.2.1 hs.2.2.2

/-- The same hypothesis bounds each topological equivalence class (problem TBE-OP-0569): a
homeomorphism carrying one Bernoulli measure to the other makes each a continuous image of the
other. -/
theorem homeo_finite_of_unit_equation
    (H : ∀ r : ℝ, IsAlgebraic ℤ r → 0 < r → r < 1 →
      {a : factorRing r | IsUnit a ∧ IsUnit (1 - a)}.Finite) :
    MauldinCantorMeasureHomeoClassFinite := by
  intro r hr0 hr1
  apply (finite_of_unit_equation H r hr0 hr1).subset
  rintro s ⟨hs0, hs1, h, hp⟩
  obtain ⟨-, hp'⟩ := pushforward_iff.mp hp
  exact ⟨hs0, hs1, ⟨h, hp⟩,
    ⟨h.symm, pushforward_iff.mpr ⟨h.symm.continuous, preserves_symm h hp'⟩⟩⟩

/-- TBE-OP-1314. Every mutual continuous image class of Bernoulli measures is finite. -/
theorem proved : MauldinCantorMeasureMutualContClassFinite :=
  finite_of_unit_equation (fun r hr _ _ ↦ UnitEquation.finite_factorRing r hr)

/-- TBE-OP-0569. Every homeomorphism class of Bernoulli measures is finite. -/
theorem homeo_proved : MauldinCantorMeasureHomeoClassFinite :=
  homeo_finite_of_unit_equation (fun r hr _ _ ↦ UnitEquation.finite_factorRing r hr)

end TopologyByExample.OpenProblems.Solutions.BernoulliClasses
