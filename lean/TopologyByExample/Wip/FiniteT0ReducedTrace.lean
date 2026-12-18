/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02

/-!
# A fixed point criterion for a map acting trivially on reduced homology

A chain endomorphism sending every cycle to a boundary has alternating trace zero.
At each degree, project onto the boundaries and split off a complement to the
cycles. The part of the endomorphism between the two remaining summands has
zero trace. The proof adapts the exact-complex argument in `LefschetzHopf`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Module LinearMap

namespace TopologyByExample.FiniteT0.Lefschetz

variable {K : Type*} [Field K]
variable {V : ℕ → Type*} [∀ n, AddCommGroup (V n)] [∀ n, Module K (V n)]
  [∀ n, FiniteDimensional K (V n)]

/-- The alternating trace vanishes if the induced maps on homology vanish. -/
theorem sum_alternating_trace_of_boundaries (d : ∀ n, V (n + 1) →ₗ[K] V n)
    (hd₀ : Function.Surjective (d 0))
    (hdd : ∀ n, d n ∘ₗ d (n + 1) = 0)
    (φ : ∀ n, Module.End K (V n)) (hφ : ∀ n, d n ∘ₗ φ (n + 1) = φ n ∘ₗ d n)
    (hex : ∀ n x, d n x = 0 → φ (n + 1) x ∈ LinearMap.range (d (n + 1)))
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
    have hcycles : P ∘ₗ φ (n + 1) ∘ₗ (LinearMap.id - Q) =
        φ (n + 1) ∘ₗ (LinearMap.id - Q) := by
      ext x
      change P (φ (n + 1) (x - Q x)) = φ (n + 1) (x - Q x)
      obtain ⟨y, hy⟩ := hex n (x - Q x) (by
        rw [map_sub, show d n (Q x) = d n x from congr($(hσ n) x), sub_self])
      rw [← hy]
      exact congr($(hσ (n + 1)) y)
    have hPQ : Q ∘ₗ P = 0 := by
      ext x
      change σ n (d n (d (n + 1) (σ (n + 1) x))) = 0
      have hzero : d n (d (n + 1) (σ (n + 1) x)) = 0 := congr($(hdd n) _)
      rw [hzero, map_zero]
    have hsplit : φ (n + 1) = φ (n + 1) ∘ₗ (LinearMap.id - Q) + φ (n + 1) ∘ₗ Q := by
      rw [← LinearMap.comp_add, sub_add_cancel, LinearMap.comp_id]
    have hrest : trace K (V (n + 1)) (φ (n + 1) ∘ₗ (LinearMap.id - Q)) = a (n + 1) := by
      calc
        _ = trace K (V (n + 1)) (P ∘ₗ φ (n + 1) ∘ₗ (LinearMap.id - Q)) := by rw [hcycles]
        _ = trace K (V (n + 1)) ((LinearMap.id - Q) ∘ₗ P ∘ₗ φ (n + 1)) := by
          rw [← LinearMap.comp_assoc, trace_comp_comm']
        _ = trace K (V (n + 1)) (P ∘ₗ φ (n + 1)) := by
          rw [← LinearMap.comp_assoc, LinearMap.sub_comp, LinearMap.id_comp, hPQ, sub_zero]
        _ = a (n + 1) := by rw [trace_comp_comm', hP]
    rw [hsplit, map_add, hrest]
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

/-- A monotone map killing all reduced homology classes has a fixed point. -/
theorem exists_fixedPoint_of_boundaries {α : Type*} [PartialOrder α] [Finite α]
    (h₀ : Function.Surjective (boundary α 0)) {f : α → α} (hf : Monotone f)
    (h : ∀ n x, boundary α n x = 0 →
      chainMap f (n + 1) x ∈ LinearMap.range (boundary α (n + 1))) :
    ∃ x, f x = x := by
  by_contra hno
  simp only [not_exists] at hno
  have := Fintype.ofFinite α
  have : Subsingleton (ChainSpace α (Fintype.card α + 1)) := by
    have := isEmpty_chain_of_lt (α := α) (Nat.lt_succ_self (Fintype.card α))
    infer_instance
  have hsum := sum_alternating_trace_of_boundaries (V := ChainSpace α) (boundary α)
    h₀ boundary_comp_boundary (chainMap f)
    (boundary_comp_chainMap hf) h (Fintype.card α + 1) this
  rw [Finset.sum_range_succ'] at hsum
  simp only [trace_chainMap_eq_zero hf hno, mul_zero, Finset.sum_const_zero, zero_add,
    trace_chainMap_zero, pow_zero, mul_one] at hsum
  exact one_ne_zero hsum

end TopologyByExample.FiniteT0.Lefschetz
