/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.C0Dual
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Cardinality of ℓp and of the dual of C(K)

The cardinal of real ℓp on a nonempty set X, for a finite exponent at least
one, is the maximum of the continuum and the number of sequences in X.
Upper bounds use countable supports, lower bounds encode graphs of sequences
using a summable sequence of positive weights.

For scattered locally compact spaces the duality with ℓ₁ gives the same
cardinal for the dual of the functions vanishing at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open Cardinal hiding univ
open scoped ZeroAtInfty ENNReal

namespace TopologyByExample.BanachCK
 
universe u v

/-- Encode the support and its values by sequences. -/
theorem mk_le_of_countable_support {E : Type u} {X : Type v} [Nonempty X] {f : E → X → ℝ}
    (hi : Function.Injective f) (hf : ∀ e, {x | f e x ≠ 0}.Countable) :
    lift.{v} #E ≤ lift.{u} (max 𝔠 (#X ^ ℵ₀)) := by
  classical
  choose b hb using fun e ↦ countable_iff_exists_subset_range.mp (hf e)
  let code (e : E) : (ℕ → X) × (ℕ → ℝ) := (b e, f e ∘ b e)
  have hinj : Function.Injective code := by
    intro v w heq
    obtain ⟨hs, hv⟩ : b v = b w ∧ f v ∘ b v = f w ∘ b w := Prod.mk.inj heq
    apply hi
    funext x
    rw [← hs] at hv
    by_cases h : x ∈ range (b v)
    · obtain ⟨i, rfl⟩ := h
      exact congrFun hv i
    have h' : x ∉ range (b w) := hs ▸ h
    exact (not_not.mp (fun hn ↦ h (hb v hn)) : f v x = 0).trans
      (not_not.mp (fun hn ↦ h' (hb w hn)) : f w x = 0).symm
  have hc : #((ℕ → X) × (ℕ → ℝ)) ≤ max 𝔠 (#X ^ ℵ₀) := by
    simp only [mk_prod, mk_arrow, mk_nat, lift_aleph0, lift_uzero, mk_real, lift_continuum,
      continuum_power_aleph0]
    rw [mul_comm]
    exact (mul_le_mul' (le_max_left _ _) (le_max_right _ _)).trans_eq
      (Cardinal.mul_eq_self (aleph0_le_continuum.trans (le_max_left _ _)))
  exact (lift_mk_le_lift_mk_of_injective hinj).trans (lift_le.mpr hc)

/-- The graph of a sequence can be encoded by the support of a vector. -/
private theorem power_aleph0_le_mk_lp {X : Type*} [Infinite X] {p : ℝ≥0∞} (hp : 1 ≤ p) :
    #X ^ ℵ₀ ≤ #(lp (fun _ : X ↦ ℝ) p) := by
  classical
  have he : #(ℕ × X) ≤ #X := by
    simp only [mk_prod, mk_nat, lift_aleph0, lift_uzero, aleph0_mul_mk_eq, le_refl]
  obtain ⟨e⟩ := he
  let graph (f : ℕ → X) (n : ℕ) := e (n, f n)
  have hinj (f) : Function.Injective (graph f) :=
    fun _ _ h ↦ congrArg Prod.fst (e.injective h)
  let w (n : ℕ) := ((1 : ℝ) / 2) ^ n
  let code (f : ℕ → X) : lp (fun _ : X ↦ ℝ) p :=
    ⟨Function.extend (graph f) w 0, by
      have h : Summable (Function.extend (graph f) w 0) :=
        (summable_extend_zero (hinj f)).mpr summable_geometric_two
      exact Memℓp.of_exponent_ge (memℓp_gen (by simpa using h.norm)) hp⟩
  have hc : Function.Injective code := by
    intro f g h
    funext n
    have hm : graph f n ∈ range (graph g) := by
      by_contra hn
      have heq : code f (graph f n) = code g (graph f n) := h ▸ rfl
      change Function.extend (graph f) w 0 _ = Function.extend (graph g) w 0 _ at heq
      rw [(hinj f).extend_apply, Function.extend_apply' _ _ _ hn] at heq
      exact (show w n ≠ 0 by dsimp [w]; positivity) heq
    obtain ⟨m, hm⟩ := hm
    obtain ⟨rfl, hv⟩ := Prod.mk.inj (e.injective hm)
    exact hv.symm
  simpa only [mk_arrow, lift_uzero, mk_nat, lift_aleph0] using mk_le_of_injective hc

/-- Exact cardinality of ℓp for all finite exponents at least one. -/
theorem mk_lp (X : Type*) [Nonempty X] {p : ℝ≥0∞} (hp : 1 ≤ p) (ht : p ≠ ∞) :
    #(lp (fun _ : X ↦ ℝ) p) = max 𝔠 (#X ^ ℵ₀) := by
  classical
  have ht' : 0 < p.toReal := ENNReal.toReal_pos (one_pos.trans_le hp).ne' ht
  apply le_antisymm
  · apply lift_le.mp
    refine mk_le_of_countable_support (f := fun w ↦ (w : X → ℝ)) (fun _ _ h ↦ lp.ext h) ?_
    intro w
    exact ((lp.memℓp w).summable ht').countable_support.mono fun x hx ↦
      (Real.rpow_ne_zero (norm_nonneg _) ht'.ne').mpr (norm_ne_zero_iff.mpr hx)
  obtain ⟨x⟩ := ‹Nonempty X›
  have h : 𝔠 ≤ #(lp (fun _ : X ↦ ℝ) p) := by
    have hi : Function.Injective (lp.single (E := fun _ : X ↦ ℝ) p x) :=
      Function.LeftInverse.injective (g := fun v : lp (fun _ : X ↦ ℝ) p ↦ v x)
        (lp.single_apply_self (E := fun _ : X ↦ ℝ) p x)
    simpa only [mk_real, lift_continuum, lift_uzero] using lift_mk_le_lift_mk_of_injective hi
  refine max_le h ?_
  rcases le_total #X 𝔠 with hX | hX
  · exact ((power_le_power_right hX).trans_eq continuum_power_aleph0).trans h
  have : Infinite X := infinite_iff.mpr (aleph0_le_continuum.trans hX)
  exact power_aleph0_le_mk_lp hp

variable {X : Type*} [TopologicalSpace X] [T2Space X] [ScatteredSpace X]

/-- Cardinality of the dual of the continuous functions on a scattered compactum. -/
theorem mk_dual [CompactSpace X] [Nonempty X] :
    #(C(X, ℝ) →L[ℝ] ℝ) = max 𝔠 (#X ^ ℵ₀) :=
  (mk_congr (dualEquivL1 X).toEquiv).trans (mk_lp X le_rfl ENNReal.one_ne_top)

/-- Cardinality of the dual of the functions vanishing at infinity. -/
theorem C0.mk_dual [WeaklyLocallyCompactSpace X] [Nonempty X] :
    #(C₀(X, ℝ) →L[ℝ] ℝ) = max 𝔠 (#X ^ ℵ₀) :=
  (mk_congr (C0.dualEquivL1 X).toEquiv).trans (mk_lp X le_rfl ENNReal.one_ne_top)

end TopologyByExample.BanachCK
