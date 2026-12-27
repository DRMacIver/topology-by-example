/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Fill
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic.Ring

/-!
# Choosing finitely many labels on the three-sphere

Minimize the distance from one complex power to a rotation of another.
There are no ties along the locus where their p-th powers are equal.
Away from a small neighbourhood of that locus we can therefore forget
the labels and land on the common boundary of p disks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open Metric

theorem finite_roots {p : ℕ} (hp : 0 < p) : {a : Circle | a ^ p = 1}.Finite := by
  classical
  apply (Polynomial.nthRootsFinset p (1 : ℂ)).finite_toSet.preimage
    (Circle.coe_injective.injOn (s := _)) |>.subset
  intro a ha
  exact (Polynomial.mem_nthRootsFinset hp _).mpr (congrArg Circle.coeHom ha)

/-- A disk coordinate and closed choice of labels describing a map to
a family of disks identified along their common boundary. -/
structure Labels (p : ℕ) where
  /-- Disk coordinate. -/
  coord : C(Q, Disk)
  /-- Possible labels for each point. -/
  graph : Set (Q × Circle)
  closed : IsClosed graph
  exists_label : ∀ x, ∃ a, (x, a) ∈ graph
  root : ∀ {x a}, (x, a) ∈ graph → a ^ p = 1
  unique : ∀ {x a b}, (x, a) ∈ graph → (x, b) ∈ graph → a ≠ b → coord x ∈ range rim
  transform : ∀ (u : Circle), u ^ (p * p * p) = 1 → ∀ x,
    coord (scalar u * x) = rim (u ^ (p * p)) * coord x ∧
      ∀ a, (x, a) ∈ graph → (scalar u * x, u ^ (p * p) * a) ∈ graph

namespace Labels

private def s (p : ℕ) (x : Q) := first x ^ p
private def t (p : ℕ) (x : Q) := second x ^ (p + p * p)
private def sep (p : ℕ) (x : Q) := s p x ^ p - t p x ^ p
private def cost (p : ℕ) (x : Q) (a : Circle) := ‖t p x - a * s p x‖

private theorem cont_s (p : ℕ) : Continuous (s p) := continuous_first.pow _
private theorem cont_t (p : ℕ) : Continuous (t p) := continuous_second.pow _
private theorem cont_sep (p : ℕ) : Continuous (sep p) :=
  ((cont_s p).pow p).sub ((cont_t p).pow p)

private theorem cont_cost (p : ℕ) : Continuous (uncurry (cost p)) :=
  (((cont_t p).comp continuous_fst).sub
    (continuous_snd.subtypeVal.mul ((cont_s p).comp continuous_fst))).norm

private theorem cost_rotate (p : ℕ) (u : Circle) (x : Q) (a : Circle) :
    cost p (scalar u * x) (u ^ (p * p) * a) = cost p x a := by
  have e : t p (scalar u * x) - ↑(u ^ (p * p) * a) * s p (scalar u * x) =
      (u : ℂ) ^ (p + p * p) * (t p x - a * s p x) := by
    simp only [s, t, first_scalar, second_scalar, mul_pow, Circle.coe_pow, Circle.coe_mul]
    rw [pow_add]
    ring
  unfold cost
  rw [e, norm_mul, norm_pow, Circle.norm_coe, one_pow, one_mul]

private theorem sep_rotate {p : ℕ} {u : Circle} (hu : u ^ (p * p * p) = 1) (x : Q) :
    sep p (scalar u * x) = ↑(u ^ (p * p)) * sep p x := by
  have e : (u : ℂ) ^ (p * p * p) = 1 := congrArg Circle.coeHom hu
  simp only [sep, s, t, first_scalar, second_scalar, mul_pow, Circle.coe_pow]
  rw [← pow_mul, ← pow_mul (u : ℂ) _ _, add_mul, pow_add, e, mul_one, mul_sub]

private def best (p : ℕ) : Set (Q × Circle) :=
  {q | q.2 ^ p = 1 ∧ ∀ b : Circle, b ^ p = 1 → cost p q.1 q.2 ≤ cost p q.1 b}

private theorem closed_best (p : ℕ) : IsClosed (best p) := by
  rw [best, ofPred_and]
  refine (isClosed_eq (continuous_snd.pow p) continuous_const).inter ?_
  simp only [ofPred_forall]
  exact isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦ isClosed_le (cont_cost p)
    ((cont_cost p).comp (continuous_fst.prodMk continuous_const))

private theorem exists_best {p : ℕ} (hp : 0 < p) (x : Q) : ∃ a, (x, a) ∈ best p := by
  obtain ⟨a, ha, h⟩ := (finite_roots hp).isCompact.exists_isMinOn ⟨1, one_pow p⟩
    (show Continuous (cost p x) from
      (cont_cost p).comp (continuous_const.prodMk continuous_id)).continuousOn
  exact ⟨a, ha, fun b hb ↦ h hb⟩

private theorem best_rotate {p : ℕ} {u : Circle} (hu : u ^ (p * p * p) = 1)
    {x : Q} {a : Circle} (ha : (x, a) ∈ best p) :
    (scalar u * x, u ^ (p * p) * a) ∈ best p := by
  have e : (u ^ (p * p)) ^ p = 1 := by rw [← pow_mul, hu]
  have h : a ^ p = 1 := ha.1
  refine ⟨(mul_pow _ _ p).trans (by rw [h, e, mul_one]), fun b hb ↦ ?_⟩
  have h' := ha.2 ((u ^ (p * p))⁻¹ * b) (by rw [mul_pow, inv_pow, e, hb, inv_one, one_mul])
  rw [← cost_rotate p u x a, ← cost_rotate p u x ((u ^ (p * p))⁻¹ * b),
    mul_inv_cancel_left] at h'
  exact h'

private theorem best_zero {p : ℕ} (hp : 0 < p) {x : Q} (hx : sep p x = 0)
    {a : Circle} (ha : (x, a) ∈ best p) : (a : ℂ) = t p x / s p x := by
  have h := (sub_eq_zero.mp hx : s p x ^ p = t p x ^ p)
  have hs : s p x ≠ 0 := by
    intro he
    have hf : first x = 0 := eq_zero_of_pow_eq_zero he
    have ht : t p x ≠ 0 := pow_ne_zero _ (second_ne_zero_of_first_eq_zero hf)
    exact pow_ne_zero p ht (h.symm.trans (by rw [he, zero_pow hp.ne']))
  have hr : (t p x / s p x) ^ p = 1 := by rw [div_pow, ← h, div_self (pow_ne_zero _ hs)]
  have hn : ‖t p x / s p x‖ = 1 := by
    apply (pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.ne').mp
    rw [← norm_pow, hr, norm_one]
  let b : Circle := ⟨_, mem_sphere_zero_iff_norm.mpr hn⟩
  have le := ha.2 b (Circle.ext hr)
  have hc : cost p x b = 0 := by
    change ‖t p x - t p x / s p x * s p x‖ = 0
    rw [div_mul_cancel₀ _ hs, sub_self, norm_zero]
  rw [hc] at le
  apply (eq_div_iff hs).mpr
  exact (sub_eq_zero.mp (norm_le_zero_iff.mp le)).symm

private theorem lower_bound {p : ℕ} (hp : 0 < p) : ∃ ε : ℝ, 0 < ε ∧
    ∀ (x : Q) (a b : Circle), (x, a) ∈ best p → (x, b) ∈ best p →
      a ≠ b → ε ≤ ‖sep p x‖ := by
  have := compact_Q
  let roots := {a : Circle | a ^ p = 1}
  let ties := ⋃ a ∈ roots, ⋃ b ∈ roots \ {a},
    {x | (x, a) ∈ best p} ∩ {x | (x, b) ∈ best p}
  have ht : IsClosed ties :=
    (finite_roots hp).isClosed_biUnion fun a _ ↦
      (finite_roots hp).sdiff.isClosed_biUnion fun b _ ↦
        ((closed_best p).preimage (continuous_id.prodMk continuous_const)).inter
          ((closed_best p).preimage (continuous_id.prodMk continuous_const))
  have h : 0 ∉ sep p '' ties := by
    rintro ⟨x, hx, e⟩
    simp only [ties, mem_iUnion, mem_inter_iff, Set.mem_sdiff, mem_singleton_iff,
      mem_ofPred_eq, exists_prop] at hx
    obtain ⟨a, _, b, ⟨_, hb⟩, ha, hb'⟩ := hx
    exact hb (Circle.ext ((best_zero hp e hb').trans (best_zero hp e ha).symm))
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp
    ((ht.isCompact.image (cont_sep p)).isClosed.isOpen_compl.mem_nhds h)
  refine ⟨ε, hε, fun x a b ha hb hab ↦ le_of_not_gt fun hlt ↦ ?_⟩
  have hx : x ∈ ties := mem_iUnion₂.mpr ⟨a, ha.1, mem_iUnion₂.mpr
    ⟨b, ⟨hb.1, hab.symm⟩, ha, hb⟩⟩
  exact he (mem_ball_zero_iff.mpr hlt) ⟨x, hx, rfl⟩

private def shrink (ε : ℝ) (hε : 0 < ε) (z : ℂ) : Disk :=
  ⟨z / ↑(max ε ‖z‖), mem_closedBall_zero_iff.mpr <| by
    have h : 0 < max ε ‖z‖ := lt_of_lt_of_le hε (le_max_left _ _)
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg h.le, div_le_iff₀ h, one_mul]
    exact le_max_right _ _⟩

private theorem cont_shrink (ε : ℝ) (hε : 0 < ε) : Continuous (shrink ε hε) :=
  (continuous_id.div (Complex.continuous_ofReal.comp
    (continuous_const.max continuous_id.norm)) (fun _ ↦ Complex.ofReal_ne_zero.mpr
      (ne_of_gt (lt_of_lt_of_le hε (le_max_left _ _))))).subtype_mk _

private theorem shrink_rim {ε : ℝ} (hε : 0 < ε) {z : ℂ} (hz : ε ≤ ‖z‖) :
    shrink ε hε z ∈ range rim := by
  apply (mem_range_rim _).mpr
  have h := lt_of_lt_of_le hε hz
  change ‖z / ↑(max ε ‖z‖)‖ = 1
  rw [max_eq_right hz, norm_div, Complex.norm_real, Real.norm_of_nonneg h.le, div_self h.ne']

private theorem shrink_rotate {ε : ℝ} (hε : 0 < ε) (a : Circle) (z : ℂ) :
    shrink ε hε (a * z) = rim a * shrink ε hε z := by
  apply Subtype.ext
  change ((a : ℂ) * z) / ↑(max ε ‖(a : ℂ) * z‖) = a * (z / ↑(max ε ‖z‖))
  rw [norm_mul, Circle.norm_coe, one_mul, mul_div_assoc]

/-- The required equivariant map exists for every positive number of labels. -/
theorem nonempty {p : ℕ} (hp : 0 < p) : Nonempty (Labels p) := by
  obtain ⟨ε, hε, h⟩ := lower_bound hp
  refine ⟨⟨⟨_, (cont_shrink ε hε).comp (cont_sep p)⟩, best p, closed_best p, exists_best hp,
    fun ha ↦ ha.1, fun ha hb hab ↦ shrink_rim hε (h _ _ _ ha hb hab),
    fun u hu x ↦ ⟨?_, fun _ ha ↦ best_rotate hu ha⟩⟩⟩
  change shrink ε hε (sep p (scalar u * x)) = rim (u ^ (p * p)) * shrink ε hε (sep p x)
  rw [sep_rotate hu, shrink_rotate]

end Labels

end TopologyByExample.MaltsevCompact
