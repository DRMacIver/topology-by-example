/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.RowHomeomorphisms
public import TopologyByExample.Theorems.Independence.DelayPrefix
import Mathlib.Topology.Piecewise

/-!
# Compressing a clopen cylinder of tagged supports

Work on one row and leave all specified bits except its zeroth bit
unchanged. We can localize the change to an invariant clopen set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

/-- Restrict a homeomorphism to an invariant clopen set and use the
identity on the complement. -/
theorem localize_homeomorphism {X : Type*} [TopologicalSpace X]
    (e : X ≃ₜ X) {W : Set X} (hc : IsClopen W) (he : ∀ x, e x ∈ W ↔ x ∈ W) :
    ∃ u : X ≃ₜ X, (∀ x ∈ W, u x = e x) ∧ ∀ x ∉ W, u x = x := by
  classical
  have hs (x : X) : e.symm x ∈ W ↔ x ∈ W := by simpa using (he (e.symm x)).symm
  let u : X ≃ₜ X :=
    { toFun := W.piecewise e id
      invFun := W.piecewise e.symm id
      left_inv := fun x ↦ by
        by_cases hx : x ∈ W <;> simp [Set.piecewise, he, hx]
      right_inv := fun x ↦ by
        by_cases hx : x ∈ W <;> simp [Set.piecewise, hs, hx]
      continuous_toFun := e.continuous.piecewise (by simp [hc.frontier_eq]) continuous_id
      continuous_invFun := e.symm.continuous.piecewise (by simp [hc.frontier_eq]) continuous_id }
  exact ⟨u, fun _ hx ↦ piecewise_eq_of_mem _ _ _ hx, fun _ hx ↦ piecewise_eq_of_notMem _ _ _ hx⟩

open CorsonCcc CantorPrefix

namespace Punctured

variable {E : Type} [DecidableEq E] {C : Set (Finset E)}

/-- Compress one row, skipping the first n positive tags. -/
def squeeze (i : E) (n : ℕ) : Space (copies C) ≃ₜ Space (copies C) :=
  rowHomeomorph (fun j ↦ if j = i then compress n else Homeomorph.refl _) fun j ↦ by
    split
    · exact compress_empty n
    rfl

theorem squeeze_row (i : E) (n : ℕ) (x : Space (copies C)) :
    row (squeeze i n x) i = compress n (row x i) := by
  unfold squeeze
  rw [row_homeomorph_apply, ite_eq_left rfl]

theorem squeeze_preserves (i : E) (n : ℕ) (x : Space (copies C))
    (p : E × ℕ) (hp : p ≠ (i, 0)) (hn : p.2 ≤ n) : bits (squeeze i n x) p = bits x p := by
  obtain ⟨j, m⟩ := p
  change row (squeeze i n x) j m = row x j m
  by_cases he : j = i
  · subst j
    cases m with
    | zero => exact (hp rfl).elim
    | succ m =>
      rw [squeeze_row]
      exact compress_preserves n _ m hn
  unfold squeeze
  rw [row_homeomorph_apply, ite_eq_right he]
  rfl

theorem squeeze_hit (i : E) (n : ℕ) (x : Space (copies C)) (hx : x ∈ hit (i, 0)) :
    squeeze i n x ∈ hit (i, 0) := by
  change row (squeeze i n x) i 0 = true
  rw [squeeze_row]
  exact compress_true _ _ hx

/-- The singleton vertex of tag zero has a preimage outside its own
coordinate neighbourhood. -/
theorem squeeze_preimage (h : IsCccComplex C) (i : E) (n : ℕ) :
    (squeeze i n).symm (vertex (copies_complex h) (i, 0)) ∉ hit (i, 0) := by
  let x := vertex (copies_complex h) (i, 0)
  have hx : row x i = push true emptyBits := by
    funext m
    apply Bool.eq_iff_iff.mpr
    unfold row
    rw [bits_vertex]
    cases m <;> simp [push, emptyBits]
  have he : row ((squeeze i n).symm x) i = (compress n).symm (row x i) := by
    rw [Homeomorph.eq_symm_apply, ← squeeze_row, Homeomorph.apply_symm_apply]
  change row ((squeeze i n).symm x) i 0 ≠ true
  rw [he, hx, compress_preimage]
  exact Bool.false_ne_true

end Punctured

end TopologyByExample.Independence
