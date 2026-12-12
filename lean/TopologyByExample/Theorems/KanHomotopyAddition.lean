/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import TopologyByExample.Theorems.KanHomotopyAbelian

/-!
# The homotopy addition theorem for Kan complexes

Let `X` be a Kan complex with a vertex `x` and let `n ≥ 2`. If `T` is an `(n + 1)`-simplex of
`X` all of whose faces `σ₀, …, σ_{n+1}` are pointed `n`-simplices, then in the abelian group
`π n X x` the alternating sum of the classes of the faces vanishes:
`∑ᵢ (-1)ⁱ [σᵢ] = 0`, written multiplicatively in
`TopologyByExample.KanHomotopy.Adm.homotopy_addition`.

The proof removes the faces one at a time: `TopologyByExample.KanHomotopy.Adm.move` replaces
the faces `σₖ, σₖ₊₂` by `1, σₖ₊₂ · σₖ` without changing the alternating product, and a simplex
whose only non-constant faces are the last two expresses that these two are homotopic.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

lemma prod_range_eq_of_two {M : Type*} [CommMonoid M] {N k : ℕ} (hk : k + 2 < N)
    {F G : ℕ → M} (h : ∀ q, q ≠ k → q ≠ k + 2 → F q = G q)
    (h₂ : F k * F (k + 2) = G k * G (k + 2)) :
    ∏ q ∈ Finset.range N, F q = ∏ q ∈ Finset.range N, G q := by
  have h₁ : k ∈ Finset.range N := Finset.mem_range.2 (by omega)
  have h₂' : k + 2 ∈ (Finset.range N).erase k := by simp; omega
  rw [← Finset.mul_prod_erase _ _ h₁, ← Finset.mul_prod_erase _ _ h₁,
    ← Finset.mul_prod_erase _ _ h₂', ← Finset.mul_prod_erase _ _ h₂',
    ← mul_assoc, ← mul_assoc, h₂]
  congr 1
  refine Finset.prod_congr rfl fun q hq ↦ h q ?_ ?_
  · simp at hq; omega
  · simp at hq; omega

namespace Adm

variable [KanComplex X]

/-- The alternating product of the classes of the faces of a simplex with pointed faces. -/
noncomputable def altProd (T : Adm X (n + 1) x) : π (n + 2) X x :=
  ∏ q ∈ Finset.range (n + 4), (π.mk (T.face q)) ^ ((-1 : ℤ) ^ q)

lemma altProd_move (k : ℕ) (hk : k ≤ n + 1) (T : Adm X (n + 1) x)
    {r : X.PtSimplex (n + 2) x}
    (m : (T.face (k + 2)).MulStruct (T.face k) r ⟨k, by omega⟩) :
    (move k hk T m).altProd = T.altProd := by
  refine prod_range_eq_of_two (k := k) (by omega) (fun q h₁ h₂ ↦ by simp [move_face, h₁, h₂])
    ?_
  simp only [move_face, ↓reduceIte, show k + 2 ≠ k by omega]
  rw [← π.mul_eq_of_mulStruct_of_index m, ← π.one_eq, one_zpow, one_mul, mul_zpow, pow_add,
    neg_one_sq, mul_one, mul_comm]

/-- **Homotopy addition theorem.** -/
theorem homotopy_addition (T : Adm X (n + 1) x) : T.altProd = 1 := by
  suffices ∀ d k, k + d = n + 2 → ∀ T : Adm X (n + 1) x,
      (∀ q < k, T.face q = .const) → T.altProd = 1 from
    this (n + 2) 0 (by omega) T (fun q hq ↦ by omega)
  intro d
  induction d with
  | zero =>
    intro k hk T hT
    subst hk
    have hr : π.mk (T.face (n + 2)) = π.mk (T.face (n + 3)) :=
      (π.mk_eq_mk_iff' ⟨n + 2, by omega⟩).2 ⟨T.toRelStruct _ rfl rfl
        (fun q hq h₁ h₂ ↦ hT q (by simp at h₁ h₂; omega))⟩
    rw [altProd, Finset.prod_range_succ, Finset.prod_range_succ, hr, mul_assoc, ← zpow_add,
      Finset.prod_eq_one (fun q hq ↦ by rw [hT q (by simpa using hq), ← π.one_eq, one_zpow])]
    simp [pow_succ]
  | succ d ih =>
    intro k hk T hT
    let m := π.group.mulStruct (T.face (k + 2)) (T.face k) ⟨k, by omega⟩
    rw [← altProd_move k (by omega) T m]
    refine ih (k + 1) (by omega) _ (fun q hq ↦ ?_)
    rw [move_face]
    split_ifs with h₁ h₂
    · rfl
    · omega
    · exact hT q (by omega)

end Adm

end TopologyByExample.KanHomotopy
