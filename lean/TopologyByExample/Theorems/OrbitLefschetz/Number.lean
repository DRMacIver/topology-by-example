/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Bridge

/-!
# The Lefschetz number on a finite comparison complex

In each degree the composite through homology has the same trace
as the induced endomorphism. The alternating trace is consequently
the Lefschetz number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open Lefschetz

variable {X : Type} [TopologicalSpace X] {A : ℕ → Type}
  {d : ∀ n, V (A (n + 1)) →ₗ[ℚ] V (A n)}
  (i : ∀ n, V (A n) →ₗ[ℚ] ConcreteChain ℚ X n)
  (p : ∀ n, ConcreteChain ℚ X n →ₗ[ℚ] V (A n))
  (ic : ∀ n z, bd X n (i (n + 1) z) = i n (d n z))
  (pc : ∀ n z, d n (p (n + 1) z) = p n (bd X n z))
  (ip : Related (A := Simplex X) (bd X) (fun n ↦ (i n).comp (p n)) (fun _ ↦ .id))
  (f : C(X, X))

variable [CompactSpace X] [CWComplexSpace X] [∀ n, Finite (A n)]

include ic pc ip in
theorem number_eq (N : ℕ) (hb : ∀ n, N < n → IsEmpty (A n)) :
    number f = alternating (fun n ↦ (p n).comp ((concreteMapChain ℚ f n).comp (i n))) N := by
  obtain ⟨_, hf⟩ := cw_finite_homology X
  obtain ⟨r⟩ := exists_retraction X
  have := hb (N + 1) (Nat.lt_succ_self _)
  rw [(factor_chains i p ic pc r f).alternating_eq N]
  let u n := (fromHomology p r n).comp (toHomology i r f n)
  have ht (n : ℕ) : LinearMap.trace ℚ _ (singularHomologyMap ℚ f n).hom =
      LinearMap.trace ℚ _ (u n) := by
    have := (hf n).1
    rw [← factor_homology i p ip r f]
    exact LinearMap.trace_comp_comm' _ _
  unfold number
  simp_rw [ht]
  apply finsum_eq_sum_of_support_subset
  intro n hn
  apply Finset.mem_range.mpr
  by_contra! hle
  have := hb n hle
  exact hn (by simp only [show u n = 0 from Subsingleton.elim _ _, map_zero, mul_zero])

include ic pc ip in
theorem number_via_model (u : ∀ n, Module.End ℚ (V (A n)))
    (hu : Related d u (fun n ↦ (p n).comp ((concreteMapChain ℚ f n).comp (i n))))
    (N : ℕ) (hb : ∀ n, N < n → IsEmpty (A n)) : number f = alternating u N := by
  have := hb (N + 1) (Nat.lt_succ_self _)
  exact (number_eq i p ic pc ip f N hb).trans (hu.alternating_eq N).symm

end TopologyByExample.OrbitLefschetz
