/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Models

/-!
# Induction on pairs of standard simplices

The input boundary of an operation only uses its values on models of lower
total dimension. This gives a recursion principle for constructing operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- Model values of an operation. -/
def Op.values (F : Op K X j) : Values K X j :=
  fun m n f g ↦ F.app f g (top m) (top n)

/-- Apply a bilinear identity on generators to arbitrary pairs. -/
theorem bilinear_ext {M : Type} [AddCommGroup M] [Module K M]
    {F G : Total K A →ₗ[K] Total K B →ₗ[K] M}
    (h : ∀ m n (p : C(Delta m, A)) (q : C(Delta n, B)),
      F (gen p) (gen q) = G (gen p) (gen q)) (x : Total K A) (y : Total K B) :
    F x y = G x y := by
  induction x using total_induction with
  | zero => simp
  | add x x' hx hx' => simp [hx, hx']
  | smul r x hx => simp [hx]
  | single m p =>
    induction y using total_induction with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | smul r y hy => simp only [map_smul, hy]
    | single n q => exact h m n p q

/-- Agreement on lower models suffices for agreement on the input boundary. -/
theorem diff_congr {F G : Op K X j} {m n : ℕ}
    (h : ∀ i l, i + l < m + n → ∀ u v, F.values i l u v = G.values i l u v)
    (f : C(Delta m, X)) (g : C(Delta n, X)) :
    diff (F.app f g) (top m) (top n) = diff (G.app f g) (top m) (top n) := by
  have he {i l : ℕ} (hlt : i + l < m + n) (p : C(Delta i, Delta m))
      (q : C(Delta l, Delta n)) :
      F.app f g (gen p) (gen q) = G.app f g (gen p) (gen q) := by
    rw [F.on_gen, G.on_gen]
    exact congrArg (push _) (h i l hlt _ _)
  rw [diff_apply, diff_apply]
  congr 1
  · cases m with
    | zero => simp [top]
    | succ m =>
      simp only [top, bd_gen_succ, concreteBoundary_single, map_sum, map_smul,
        LinearMap.sum_apply, LinearMap.smul_apply, inc_single, one_smul]
      exact Finset.sum_congr rfl fun i _ ↦
        congrArg (((-1 : K) ^ i.val) • ·) (he (i := m) (l := n) (by omega) _ _)
  · cases n with
    | zero => simp [top]
    | succ n =>
      simp only [top, bd_gen_succ, concreteBoundary_single, map_sum, map_smul,
        LinearMap.smul_apply, inc_single, one_smul, parity_gen]
      simp only [he (i := m) (l := n) (by omega)]

/-- An operation whose vanishing on a pair of models follows from vanishing on
its input boundary vanishes everywhere. -/
theorem Op.vanish (F : Op K X j)
    (h : ∀ m n f g, diff (F.app f g) (top m) (top n) = 0 → F.values m n f g = 0)
    (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B) : F.app f g x y = 0 := by
  let Z : Op K X j := ⟨fun _ _ ↦ 0, by intros; simp⟩
  have hz (d : ℕ) : ∀ m n, m + n = d → ∀ u v, F.values m n u v = 0 := by
    induction d using Nat.strong_induction_on with
    | ind d ih =>
      rintro m n rfl u v
      apply h
      rw [diff_congr (F := F) (G := Z) (fun i l hl ↦ ih (i + l) hl i l rfl)]
      simp [Z, diff_apply]
  refine bilinear_ext (G := 0) ?_ x y
  intro m n p q
  rw [F.on_gen]
  change push _ (F.values m n _ _) = 0
  rw [hz _ m n rfl, map_zero]

/-- Solve a recursion whose right hand side uses an operation only on the
input boundary of the given model. -/
theorem exists_recursive_op
    (step : ∀ m n : ℕ, C(Delta m, X) → C(Delta n, X) →
      Total K (j.obj (Delta m) (Delta n)) → Total K (j.obj (Delta m) (Delta n))) :
    ∃ F : Op K X j, ∀ m n f g, F.values m n f g =
      step m n f g (diff (F.app f g) (top m) (top n)) := by
  let next (v : Values K X j) : Values K X j := fun m n f g ↦
    step m n f g (diff ((extendOp v).app f g) (top m) (top n))
  let seq : ℕ → Values K X j := Nat.rec (fun _ _ _ _ ↦ 0) (fun _ v ↦ next v)
  have stable (d : ℕ) : ∀ e, d ≤ e → ∀ m n, m + n < d →
      ∀ u v, seq d m n u v = seq e m n u v := by
    induction d with
    | zero => intros; omega
    | succ d ih =>
      rintro (_ | e) h m n hmn f g
      · omega
      change next (seq d) m n f g = next (seq e) m n f g
      apply congrArg (step m n f g)
      refine diff_congr (F := extendOp (seq d)) (G := extendOp (seq e)) ?_ f g
      intro i l hl u v
      simp only [Op.values, extendOp_top]
      exact ih e (by omega) i l (by omega) u v
  let v : Values K X j := fun m n ↦ seq (m + n + 1) m n
  refine ⟨extendOp v, fun m n f g ↦ ?_⟩
  rw [Op.values, extendOp_top]
  change next (seq (m + n)) m n f g = _
  apply congrArg (step m n f g)
  refine diff_congr (F := extendOp (seq (m+n))) (G := extendOp v) ?_ f g
  intro i l hl u w
  simp only [Op.values, extendOp_top]
  exact (stable (i + l + 1) (m + n) (by omega) i l (by omega) u w).symm

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
