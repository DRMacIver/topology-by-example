/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# The Hopf trace formula for exact complexes

Let `⋯ → V 2 → V 1 → V 0 → 0` be an exact sequence of finite-dimensional vector spaces, with
differentials `d n : V (n + 1) → V n`, the last of them surjective, and with `V N = 0` for some
`N`. For every chain endomorphism `φ` (so `d n ∘ φ (n + 1) = φ n ∘ d n`), the alternating sum of
the traces `∑ n < N, (-1) ^ n tr (φ n)` vanishes. This is the case of an acyclic complex of the
Hopf trace formula, the linear-algebra half of the Lefschetz fixed-point theorem.

The proof picks generalized inverses `σ n : V n → V (n + 1)`, with `d n ∘ σ n ∘ d n = d n`, and
writes `a n = tr (φ (n + 1) ∘ σ n ∘ d n)`. Then `tr (φ 0) = a 0` and
`tr (φ (n + 1)) = a (n + 1) + a n`, so the alternating sum telescopes to `± a (N - 1)`, which is
a trace on `V N = 0`.

## Main results

* `TopologyByExample.Lefschetz.exists_comp_comp_eq`: generalized inverses of linear maps.
* `TopologyByExample.Lefschetz.sum_alternating_trace_eq_zero`: the trace formula for exact
  complexes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Module LinearMap

namespace TopologyByExample.Lefschetz

variable {K : Type*} [Field K]

/-- Every linear map between vector spaces has a generalized inverse `σ`, with
`f ∘ σ ∘ f = f`. -/
theorem exists_comp_comp_eq {V W : Type*} [AddCommGroup V] [Module K V] [AddCommGroup W]
    [Module K W] (f : V →ₗ[K] W) : ∃ σ : W →ₗ[K] V, f ∘ₗ σ ∘ₗ f = f := by
  obtain ⟨r, hr⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨l, hl⟩ := (LinearMap.range f).subtype.exists_leftInverse_of_injective
    (Submodule.ker_subtype _)
  refine ⟨r ∘ₗ l, LinearMap.ext fun x ↦ ?_⟩
  have h1 : l (f x) = f.rangeRestrict x := by
    have := congr($hl (f.rangeRestrict x))
    simpa using this
  have h2 : f.rangeRestrict (r (f.rangeRestrict x)) = f.rangeRestrict x := congr($hr _)
  have h3 := congrArg Subtype.val h2
  simpa [h1] using h3

variable {V : ℕ → Type*} [∀ n, AddCommGroup (V n)] [∀ n, Module K (V n)]
  [∀ n, FiniteDimensional K (V n)]

/-- **Hopf trace formula, acyclic case.** For an exact sequence
`⋯ → V 2 → V 1 → V 0 → 0` of finite-dimensional vector spaces with `V N = 0`, and a chain
endomorphism `φ`, the alternating sum of the traces of `φ n` over `n < N` is zero. -/
theorem sum_alternating_trace_eq_zero (d : ∀ n, V (n + 1) →ₗ[K] V n)
    (hd₀ : Function.Surjective (d 0))
    (hex : ∀ n, LinearMap.ker (d n) ≤ LinearMap.range (d (n + 1)))
    (hdd : ∀ n, d n ∘ₗ d (n + 1) = 0)
    (φ : ∀ n, Module.End K (V n)) (hφ : ∀ n, d n ∘ₗ φ (n + 1) = φ n ∘ₗ d n)
    (N : ℕ) (hN : Subsingleton (V N)) :
    ∑ n ∈ Finset.range N, (-1 : K) ^ n * trace K (V n) (φ n) = 0 := by
  choose σ hσ using fun n ↦ exists_comp_comp_eq (d n)
  let a : ℕ → K := fun n ↦ trace K (V (n + 1)) (φ (n + 1) ∘ₗ σ n ∘ₗ d n)
  -- `tr (φ n ∘ d n ∘ σ n) = a n`
  have hP (n : ℕ) : trace K (V n) (φ n ∘ₗ d n ∘ₗ σ n) = a n := by
    have : φ n ∘ₗ d n ∘ₗ σ n = d n ∘ₗ (φ (n + 1) ∘ₗ σ n) := by
      rw [← LinearMap.comp_assoc, ← hφ, LinearMap.comp_assoc]
    rw [this, ← trace_comp_comm', LinearMap.comp_assoc]
  have h₀ : trace K (V 0) (φ 0) = a 0 := by
    have hds : d 0 ∘ₗ σ 0 = LinearMap.id := by
      ext x
      obtain ⟨y, rfl⟩ := hd₀ x
      exact congr($(hσ 0) y)
    rw [← hP, hds, LinearMap.comp_id]
  have hsucc (n : ℕ) : trace K (V (n + 1)) (φ (n + 1)) = a (n + 1) + a n := by
    set P := d (n + 1) ∘ₗ σ (n + 1)
    set Q := σ n ∘ₗ d n
    have hPQ : (LinearMap.id - P) ∘ₗ Q = LinearMap.id - P := by
      ext x
      have hx : x - Q x ∈ LinearMap.range (d (n + 1)) := by
        apply hex
        simp only [LinearMap.mem_ker, map_sub, Q, LinearMap.comp_apply]
        rw [show d n (σ n (d n x)) = d n x from congr($(hσ n) x), sub_self]
      obtain ⟨y, hy⟩ := hx
      have hPy : P (d (n + 1) y) = d (n + 1) y := congr($(hσ (n + 1)) y)
      rw [hy, map_sub] at hPy
      simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply]
      linear_combination (norm := module) hPy
    have hQφP : Q ∘ₗ φ (n + 1) ∘ₗ P = 0 := by
      ext x
      simp only [Q, P, LinearMap.comp_apply, LinearMap.zero_apply]
      have h1 : d n (φ (n + 1) (d (n + 1) (σ (n + 1) x))) =
          φ n (d n (d (n + 1) (σ (n + 1) x))) := congr($(hφ n) _)
      have h2 : d n (d (n + 1) (σ (n + 1) x)) = 0 := congr($(hdd n) _)
      rw [h1, h2, map_zero, map_zero]
    have hsplit : φ (n + 1) = φ (n + 1) ∘ₗ P + φ (n + 1) ∘ₗ (LinearMap.id - P) := by
      rw [← LinearMap.comp_add, add_sub_cancel, LinearMap.comp_id]
    have hrest : trace K (V (n + 1)) (φ (n + 1) ∘ₗ (LinearMap.id - P)) = a n := by
      calc trace K (V (n + 1)) (φ (n + 1) ∘ₗ (LinearMap.id - P))
          = trace K (V (n + 1)) ((φ (n + 1) ∘ₗ (LinearMap.id - P)) ∘ₗ Q) := by
            rw [LinearMap.comp_assoc, hPQ]
        _ = trace K (V (n + 1)) (Q ∘ₗ φ (n + 1) ∘ₗ (LinearMap.id - P)) := by
            rw [trace_comp_comm']
        _ = trace K (V (n + 1)) (Q ∘ₗ φ (n + 1)) := by
            rw [LinearMap.comp_sub, LinearMap.comp_sub, LinearMap.comp_id, hQφP, sub_zero]
        _ = a n := by
            rw [← trace_comp_comm']
    rw [hsplit, map_add, hP, hrest]
  have key (M : ℕ) : ∑ n ∈ Finset.range (M + 1), (-1 : K) ^ n * trace K (V n) (φ n) =
      (-1) ^ M * a M := by
    induction M with
    | zero => simp [h₀]
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, hsucc, pow_succ]
      ring
  cases N with
  | zero => simp
  | succ M =>
    rw [key]
    have : a M = 0 := by
      have h0 : φ (M + 1) ∘ₗ σ M ∘ₗ d M = 0 := Subsingleton.elim _ _
      simp only [a, h0, map_zero]
    simp [this]

end TopologyByExample.Lefschetz
