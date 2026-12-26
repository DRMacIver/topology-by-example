/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.CPGeometry
public import TopologyByExample.Spaces.BlowUp.CPPowers
public import TopologyByExample.Theorems.LefschetzCompression

/-!
# Fixed points in complex projective spaces

The fixed-point property is equivalent to even complex dimension.
The same classification holds for homeomorphisms and after taking
the product with any rationally acyclic compact CW complex. In odd
dimension the quaternionic structure of the vector space induces
a fixed-point-free involution.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Projectivization
open scoped ComplexConjugate

namespace TopologyByExample.BlowUp.CP

variable {m n : ℕ}

section Involution

variable (e : Fin (n + 1) ≃ Bool × Fin m)

private def turn (x : E (n + 1)) (i : Fin (n + 1)) : ℂ :=
  if (e i).1 then conj (x (e.symm (false, (e i).2)))
  else -conj (x (e.symm (true, (e i).2)))

private theorem turn_continuous : Continuous (turn e) := by
  apply continuous_pi
  intro i
  unfold turn
  split
  · exact continuous_star.comp (continuous_apply _)
  · exact (continuous_star.comp (continuous_apply _)).neg

private theorem turn_smul (a : ℂ) (x : E (n + 1)) :
    turn e (a • x) = conj a • turn e x := by
  funext i
  simp only [turn, Pi.smul_apply, smul_eq_mul, map_mul]
  split <;> simp

private theorem turn_twice (x : E (n + 1)) : turn e (turn e x) = -x := by
  funext i
  rcases h : e i with ⟨b, j⟩
  cases b <;> simp [turn, h, (e.eq_symm_apply.mpr h).symm]

private theorem turn_ne {x : E (n + 1)} (hx : x ≠ 0) : turn e x ≠ 0 := by
  intro h
  have he := turn_twice e x
  rw [h, show turn e 0 = 0 by ext; simp [turn]] at he
  exact hx (neg_eq_zero.mp he.symm)

private def turnPoint (x : CP n) : CP n :=
  mk ℂ (turn e x.rep) (turn_ne e x.rep_ne_zero)

private theorem turnPoint_mk (v : E (n + 1)) (hv : v ≠ 0) :
    turnPoint e (mk ℂ v hv) = mk ℂ (turn e v) (turn_ne e hv) := by
  obtain ⟨a, ha⟩ := exists_smul_eq_mk_rep ℂ v hv
  refine (mk_eq_mk_iff' ℂ _ _ _ _).mpr ⟨conj a.val, ?_⟩
  rw [← ha, Units.smul_def, turn_smul]

private theorem turnPoint_continuous : Continuous (turnPoint e) := by
  rw [(isOpenQuotientMap_mk' (K := ℂ) (V := E (n + 1))).isQuotientMap.continuous_iff]
  exact (continuous_mk (K := ℂ) ((turn_continuous e).comp continuous_subtypeVal)
    (fun v : {v : E (n + 1) // v ≠ 0} ↦ turn_ne e v.property)).congr
      (fun v ↦ (turnPoint_mk e _ v.property).symm)

private theorem turnPoint_twice (x : CP n) : turnPoint e (turnPoint e x) = x := by
  induction x using Projectivization.ind with
  | h v hv =>
    rw [turnPoint_mk, turnPoint_mk, mk_eq_mk_iff']
    exact ⟨-1, (neg_one_smul ℂ v).trans (turn_twice e v).symm⟩

private theorem turnPoint_ne (x : CP n) : turnPoint e x ≠ x := by
  induction x using Projectivization.ind with
  | h v hv =>
    intro h
    rw [turnPoint_mk, mk_eq_mk_iff'] at h
    obtain ⟨a, ha⟩ := h
    have he : (conj a * a) • v = (-1 : ℂ) • v := by
      rw [← smul_smul, ha, ← turn_smul, ha]
      exact (turn_twice e v).trans (neg_one_smul ℂ v).symm
    have hc := smul_left_injective ℂ hv he
    rw [Complex.conj_mul'] at hc
    have : ‖a‖ ^ 2 = (-1 : ℝ) := by exact_mod_cast hc
    exact (sq_nonneg ‖a‖).not_gt (this.trans_lt (by norm_num))

end Involution

/-- Every odd-dimensional complex projective space has a fixed-point-free
involutive homeomorphism. -/
theorem exists_involution (hn : Odd n) :
    ∃ g : CP n ≃ₜ CP n, Function.Involutive g ∧ ∀ x, g x ≠ x := by
  obtain ⟨m, rfl⟩ := hn
  let e : Fin (2 * m + 1 + 1) ≃ Bool × Fin (m + 1) :=
    Fintype.equivOfCardEq (by simp; omega)
  exact ⟨⟨⟨turnPoint e, turnPoint e, turnPoint_twice e, turnPoint_twice e⟩,
    turnPoint_continuous e, turnPoint_continuous e⟩, turnPoint_twice e, turnPoint_ne e⟩

/-- The fixed-point property in even complex dimension. -/
theorem fixed (hn : Even n) : FixedPointProperty (CP n) := by
  have := cw n
  exact ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ (number_pos hn _).ne'⟩

/-- A product with any rationally acyclic compact CW complex has the
fixed-point property exactly in even complex dimension, even when only
homeomorphisms are tested. -/
theorem product_iff (n : ℕ) (Y : Type) [TopologicalSpace Y] [CompactSpace Y]
    [CWComplexSpace Y] [RationallyAcyclicSpace Y] :
    (FixedPointProperty (CP n × Y) ↔ Even n) ∧
      (HomeomorphismFixedPointProperty (CP n × Y) ↔ Even n) := by
  have := cw n
  have h (hn : Even n) : FixedPointProperty (CP n × Y) :=
    (Lefschetz.compactCW_prod (CP n) Y).2 fun f ↦ (number_pos hn f).ne'
  have j (h : HomeomorphismFixedPointProperty (CP n × Y)) : Even n := by
    rcases Nat.even_or_odd n with hn | hn
    · exact hn
    obtain ⟨g, _, hg⟩ := exists_involution hn
    obtain ⟨x, hx⟩ := h.out (g.prodCongr (Homeomorph.refl Y))
    exact (hg x.1 (congrArg Prod.fst hx)).elim
  have imp (h : FixedPointProperty (CP n × Y)) : HomeomorphismFixedPointProperty (CP n × Y) :=
    ⟨fun g ↦ h.out g g.continuous⟩
  exact ⟨⟨j ∘ imp, h⟩, ⟨j, imp ∘ h⟩⟩

/-- Both fixed-point properties of complex projective space are equivalent
to even complex dimension. -/
theorem fixed_iff (n : ℕ) :
    (FixedPointProperty (CP n) ↔ Even n) ∧
      (HomeomorphismFixedPointProperty (CP n) ↔ Even n) := by
  have j (h : HomeomorphismFixedPointProperty (CP n)) : Even n := by
    rcases Nat.even_or_odd n with hn | hn
    · exact hn
    obtain ⟨g, _, hg⟩ := exists_involution hn
    obtain ⟨x, hx⟩ := h.out g
    exact (hg x hx).elim
  have imp (h : FixedPointProperty (CP n)) : HomeomorphismFixedPointProperty (CP n) :=
    ⟨fun g ↦ h.out g g.continuous⟩
  exact ⟨⟨j ∘ imp, fixed⟩, ⟨j, imp ∘ fixed⟩⟩

end TopologyByExample.BlowUp.CP
