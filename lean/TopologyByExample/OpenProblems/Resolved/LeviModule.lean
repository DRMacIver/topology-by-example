/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Sl2
import Mathlib.Tactic.Module
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# Second cohomology of `sl₂`

Let `h`, `e`, `f` be endomorphisms of a finite-dimensional real vector space `V` with the relations
of `sl₂`. Every two-cocycle with values in `V` is a coboundary. If the Casimir operator is
injective, there is an explicit formula; otherwise there is an invariant vector, and one uses
induction on the dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Module

namespace TopologyByExample.OpenProblems.Resolved.Levi

variable {V : Type} [AddCommGroup V] [Module ℝ V]

/-- The relations of `sl₂` for three endomorphisms. -/
structure Sl2 (h e f : End ℝ V) : Prop where
  /-- The bracket of `h` and `e`. -/
  he : h * e - e * h = (2 : ℝ) • e
  /-- The bracket of `h` and `f`. -/
  hf : h * f - f * h = -((2 : ℝ) • f)
  /-- The bracket of `e` and `f`. -/
  ef : e * f - f * e = h

namespace Sl2

variable {h e f : End ℝ V} (S : Sl2 h e f)

include S

theorem he_apply (v : V) : h (e v) = e (h v) + (2 : ℝ) • e v := by
  have := LinearMap.congr_fun S.he v
  simp only [LinearMap.sub_apply, mul_apply_eq_comp, LinearMap.smul_apply] at this
  rw [← this]
  abel

theorem hf_apply (v : V) : h (f v) = f (h v) - (2 : ℝ) • f v := by
  have : h (f v) - f (h v) = -((2 : ℝ) • f v) := LinearMap.congr_fun S.hf v
  rw [sub_eq_add_neg, ← this]
  abel

theorem ef_apply (v : V) : e (f v) = f (e v) + h v := by
  have := LinearMap.congr_fun S.ef v
  simp only [LinearMap.sub_apply, mul_apply_eq_comp] at this
  rw [← this]
  abel

/-- The Casimir operator, multiplied by two. -/
def casimir (h e f : End ℝ V) : End ℝ V := h * h + (2 : ℝ) • h + (4 : ℝ) • (f * e)

omit S in
theorem casimir_apply (v : V) :
    casimir h e f v = h (h v) + (2 : ℝ) • h v + (4 : ℝ) • f (e v) := rfl

theorem casimir_h (v : V) : casimir h e f (h v) = h (casimir h e f v) := by
  simp only [casimir_apply, map_add, map_smul, S.hf_apply, S.he_apply]
  module

theorem casimir_e (v : V) : casimir h e f (e v) = e (casimir h e f v) := by
  simp only [casimir_apply, map_add, map_smul, S.he_apply, S.ef_apply]
  module

theorem casimir_f (v : V) : casimir h e f (f v) = f (casimir h e f v) := by
  simp only [casimir_apply, map_add, map_sub, map_smul, S.hf_apply, S.ef_apply]
  module

/-- The operator `e` is nilpotent. -/
theorem exists_pow_eq_zero [FiniteDimensional ℝ V] : ∃ n : ℕ, e ^ n = 0 := by
  by_contra! hcon
  let T : End ℝ (End ℝ V) := LinearMap.mulLeft ℝ h - LinearMap.mulRight ℝ h
  have hT (n : ℕ) : T (e ^ n) = (2 * n : ℝ) • e ^ n := by
    change h * e ^ n - e ^ n * h = _
    induction n with
    | zero => simp
    | succ n ih =>
      have h1 : h * e ^ (n + 1) - e ^ (n + 1) * h =
          (h * e ^ n - e ^ n * h) * e + e ^ n * (h * e - e * h) := by
        rw [pow_succ]
        noncomm_ring
      rw [h1, ih, S.he, smul_mul_assoc, mul_smul_comm, ← pow_succ]
      push_cast
      module
  have h1 := Module.End.eigenvectors_linearIndependent' T (fun n : ℕ ↦ (2 * n : ℝ))
    (fun m n hmn ↦ by simpa using hmn) (fun n ↦ e ^ n)
    fun n ↦ Module.End.hasEigenvector_iff.2 ⟨Module.End.mem_eigenspace_iff.2 (hT n), hcon n⟩
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) h1.finite

attribute [local instance 100] LieRing.ofAssociativeRing in
/-- If the Casimir operator is not injective, then there is an invariant vector. -/
theorem exists_invariant [FiniteDimensional ℝ V] (hc : ¬ Function.Injective (casimir h e f)) :
    ∃ v : V, v ≠ 0 ∧ h v = 0 ∧ e v = 0 ∧ f v = 0 := by
  obtain ⟨v, hv, hv0⟩ : ∃ v, casimir h e f v = 0 ∧ v ≠ 0 := by
    by_contra! hcon
    exact hc ((injective_iff_map_eq_zero _).2 hcon)
  by_cases hh : h = 0
  · have he : e = 0 := by
      have := S.he
      rw [hh, zero_mul, mul_zero, sub_zero] at this
      simpa using this.symm
    have hf : f = 0 := by
      have := S.hf
      rw [hh, zero_mul, mul_zero, sub_zero] at this
      simpa using this.symm
    exact ⟨v, hv0, by rw [hh]; rfl, by rw [he]; rfl, by rw [hf]; rfl⟩
  have t : IsSl2Triple h e f := by
    refine ⟨hh, S.ef, ?_, ?_⟩
    · rw [Ring.lie_def, S.he, two_smul, two_nsmul]
    · rw [Ring.lie_def, S.hf, two_smul, two_nsmul]
  -- a vector in the kernel that is killed by `e`
  obtain ⟨u, hu, hu0, heu⟩ : ∃ u, casimir h e f u = 0 ∧ u ≠ 0 ∧ e u = 0 := by
    classical
    obtain ⟨n, hn⟩ := S.exists_pow_eq_zero
    have hex : ∃ n, (e ^ n) v = 0 := ⟨n, by rw [hn]; rfl⟩
    obtain ⟨m, hm⟩ : ∃ m, Nat.find hex = m + 1 := Nat.exists_eq_succ_of_ne_zero fun h ↦ by
      have h1 := Nat.find_spec hex
      rw [h, pow_zero] at h1
      exact hv0 h1
    have h1 := Nat.find_spec hex
    rw [hm, pow_succ'] at h1
    have h2 (k : ℕ) : casimir h e f ((e ^ k) v) = 0 := by
      induction k with
      | zero => exact hv
      | succ k ih => rw [pow_succ', mul_apply_eq_comp, S.casimir_e, ih, map_zero]
    exact ⟨(e ^ m) v, h2 m, Nat.find_min hex (by lia), h1⟩
  rw [casimir_apply, heu, map_zero, smul_zero, add_zero] at hu
  by_cases h2 : h u + (2 : ℝ) • u = 0
  · have P : t.HasPrimitiveVectorWith u (-2 : ℝ) :=
      ⟨hu0, by
        change h u = _
        rw [eq_neg_of_add_eq_zero_left h2, neg_smul], heu⟩
    obtain ⟨n, hn⟩ := P.exists_nat
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  · have h3 : h (h u + (2 : ℝ) • u) = 0 := by rw [map_add, map_smul, hu]
    have h4 : e (h u + (2 : ℝ) • u) = 0 := by
      have h5 := S.he_apply u
      rw [heu, map_zero, smul_zero, add_zero] at h5
      rw [map_add, map_smul, ← h5, heu, smul_zero, add_zero]
    have P : t.HasPrimitiveVectorWith (h u + (2 : ℝ) • u) (0 : ℝ) :=
      ⟨h2, h3.trans (zero_smul ℝ _).symm, h4⟩
    have h5 := P.pow_toEnd_f_eq_zero_of_eq_nat (n := 0) (by simp)
    rw [zero_add, pow_one] at h5
    exact ⟨_, h2, h3, h4, h5⟩

/-- The solution of the equations of a coboundary when the Casimir operator is injective. -/
theorem solve_injective [FiniteDimensional ℝ V] (hc : Function.Injective (casimir h e f))
    {a b c : V} (hz : h c = e b - f a) : ∃ u v w : V, a + h u - e w - (2 : ℝ) • u = 0 ∧
      b + h v - f w + (2 : ℝ) • v = 0 ∧ c + e v - f u - w = 0 := by
  have hs := LinearMap.injective_iff_surjective.1 hc
  obtain ⟨u, hu⟩ := hs (h a - (2 : ℝ) • e c)
  obtain ⟨v, hv⟩ := hs (h b + (2 : ℝ) • f c)
  obtain ⟨w, hw⟩ := hs (-((2 : ℝ) • e b) - (2 : ℝ) • f a)
  have hhc : h (h c) = e (h b) + (2 : ℝ) • e b - f (h a) + (2 : ℝ) • f a := by
    rw [hz, map_sub, S.he_apply, S.hf_apply]
    abel
  refine ⟨-u, -v, -w, hc ?_, hc ?_, hc ?_⟩
  · simp only [map_add, map_sub, map_neg, map_smul, map_zero, S.casimir_h, S.casimir_e, hu, hw,
      casimir_apply, S.he_apply, S.ef_apply, hz]
    module
  · simp only [map_add, map_sub, map_neg, map_smul, map_zero, S.casimir_h, S.casimir_f, hv, hw,
      casimir_apply, S.hf_apply, hz]
    module
  · simp only [map_add, map_sub, map_neg, map_smul, map_zero, S.casimir_f, S.casimir_e, hu, hv, hw,
      casimir_apply, S.ef_apply, hhc]
    module

/-- Every two-cocycle is a coboundary. -/
theorem solve [FiniteDimensional ℝ V] {a b c : V} (hz : h c = e b - f a) :
    ∃ u v w : V, a + h u - e w - (2 : ℝ) • u = 0 ∧
      b + h v - f w + (2 : ℝ) • v = 0 ∧ c + e v - f u - w = 0 := by
  induction hn : finrank ℝ V using Nat.strong_induction_on generalizing V with
  | _ n ih =>
  by_cases hc : Function.Injective (casimir h e f)
  · exact S.solve_injective hc hz
  obtain ⟨x, hx0, hxh, hxe, hxf⟩ := S.exists_invariant hc
  let K : Submodule ℝ V := Submodule.span ℝ {x}
  have hK (g : End ℝ V) (hg : g x = 0) : K ≤ K.comap g := by
    rw [Submodule.span_singleton_le_iff_mem, Submodule.mem_comap, hg]
    exact K.zero_mem
  let h' := K.mapQ K h (hK h hxh)
  let e' := K.mapQ K e (hK e hxe)
  let f' := K.mapQ K f (hK f hxf)
  have S' : Sl2 h' e' f' := by
    refine ⟨?_, ?_, ?_⟩
    · ext v
      exact congrArg K.mkQ (LinearMap.congr_fun S.he v)
    · ext v
      exact congrArg K.mkQ (LinearMap.congr_fun S.hf v)
    · ext v
      exact congrArg K.mkQ (LinearMap.congr_fun S.ef v)
  have hlt : finrank ℝ (V ⧸ K) < n := by
    have h1 := K.finrank_quotient_add_finrank
    have h2 : finrank ℝ K = 1 := finrank_span_singleton hx0
    lia
  obtain ⟨u, v, w, h1, h2, h3⟩ := ih _ hlt S' (a := K.mkQ a) (b := K.mkQ b) (c := K.mkQ c)
    (congrArg K.mkQ hz) rfl
  obtain ⟨u, rfl⟩ := K.mkQ_surjective u
  obtain ⟨v, rfl⟩ := K.mkQ_surjective v
  obtain ⟨w, rfl⟩ := K.mkQ_surjective w
  have g1 : a + h u - e w - (2 : ℝ) • u ∈ K := (Submodule.Quotient.mk_eq_zero K).1 h1
  have g2 : b + h v - f w + (2 : ℝ) • v ∈ K := (Submodule.Quotient.mk_eq_zero K).1 h2
  have g3 : c + e v - f u - w ∈ K := (Submodule.Quotient.mk_eq_zero K).1 h3
  obtain ⟨α, hα⟩ := Submodule.mem_span_singleton.1 g1
  obtain ⟨β, hβ⟩ := Submodule.mem_span_singleton.1 g2
  obtain ⟨γ, hγ⟩ := Submodule.mem_span_singleton.1 g3
  refine ⟨u + (α / 2) • x, v - (β / 2) • x, w + γ • x, ?_, ?_, ?_⟩
  · rw [map_add, map_smul, hxh, map_add, map_smul, hxe]
    refine Eq.trans ?_ (sub_eq_zero.2 hα.symm)
    module
  · rw [map_sub, map_smul, hxh, map_add, map_smul, hxf]
    refine Eq.trans ?_ (sub_eq_zero.2 hβ.symm)
    module
  · rw [map_sub, map_smul, hxe, map_add, map_smul, hxf]
    refine Eq.trans ?_ (sub_eq_zero.2 hγ.symm)
    module

end Sl2

end TopologyByExample.OpenProblems.Resolved.Levi
