/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Correction

/-!
# Normalization as a natural projection of cochain complexes

The elementary homotopies stabilize in each degree. The resulting operator is
a natural retraction onto normalized cochains, homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {m n : ℕ} {c : Co X}

/-- Apply the first `m` elementary corrections. -/
def pass : ℕ → Co X →ₗ[F] Co X
  | 0 => LinearMap.id
  | k + 1 => (correct k).comp (pass k)

@[simp] theorem pass_zero (c : Co X) : pass 0 c = c := rfl

theorem pass_step (m : ℕ) (c : Co X) : pass (m + 1) c = correct m (pass m c) := rfl

theorem pass_early (m : ℕ) (c : Co X) : Early m (pass m c) := by
  induction m with
  | zero => intro _ _ h; omega
  | succ m ih => exact Early.on_correct ih

theorem d_pass (m : ℕ) (c : Co X) : d (pass m c) = pass m (d c) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [pass_step, d_correct, ih, pass_step]

theorem pass_pull (m : ℕ) (f : X ⟶ Y) (b : Co Y) : pass m (pull f b) = pull f (pass m b) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [pass_step, ih, correct_pull, pass_step]

theorem d_eq_on {b : Co X} (x : X.S) (h : ∀ y : X.S, y.dim + 1 = x.dim → c y = b y) :
    d c x = d b x := by
  obtain ⟨k, t, rfl⟩ := x.mk_surjective
  cases k with
  | zero => rfl
  | succ k =>
    rw [d_mk, d_mk]
    exact Finset.sum_congr rfl fun i _ ↦ h _ rfl

private theorem d_lower_zero (c : Co X) (x : X.S) (hx : x.dim < m) : d (lower m c) x = 0 := by
  calc
    _ = d (0 : Co X) x := d_eq_on x fun y hy ↦ lower_zero _ (by omega)
    _ = 0 := by rw [map_zero]; rfl

theorem pass_stable (c : Co X) (x : X.S) (h : x.dim < m) (hm : m ≤ n) :
    pass n c x = pass m c x := by
  induction n, hm using Nat.le_induction with
  | base => rfl
  | succ n hn ih =>
    rw [pass_step, correct_eval, d_lower_zero _ x (h.trans_le hn),
      lower_zero x (h.trans_le hn), add_zero, add_zero, ih]

/-- The natural normalization operator. -/
def normCo : Co X →ₗ[F] Co X where
  toFun b x := pass (x.dim + 1) b x
  map_add' _ _ := by funext; simp
  map_smul' _ _ := by funext; simp

theorem pass_norm (c : Co X) (x : X.S) (h : x.dim < m) : pass m c x = normCo c x :=
  pass_stable c x (Nat.lt_succ_self _) h

theorem nrm_normCo (c : Co X) : Nrm (normCo c) := by
  rintro @⟨k, x⟩ hx
  change x ∈ X.degenerate k at hx
  cases k with
  | zero => simp at hx
  | succ k =>
    rw [X.degenerate_eq_iUnion_range_σ] at hx
    obtain ⟨i, y, rfl⟩ := Set.mem_iUnion.mp hx
    exact pass_early (k + 2) c i (by omega) y

@[simp] theorem d_normCo (c : Co X) : d (normCo c) = normCo (d c) := by
  funext x
  rw [← pass_norm (d c) x (Nat.lt_succ_self _), ← d_pass]
  exact d_eq_on x fun y hy ↦ (pass_norm c y (by omega)).symm

theorem normCo_pull (f : X ⟶ Y) (b : Co Y) : normCo (pull f b) = pull f (normCo b) := by
  funext x
  rw [← pass_norm _ x (Nat.lt_succ_self _), pass_pull]
  exact pass_norm b (x.map f) (Nat.lt_succ_self _)

end TopologyByExample.CellLike
