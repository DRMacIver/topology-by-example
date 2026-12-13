/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex

/-!
# Faces indexed by natural numbers, and horn filling for simplices

For a simplicial set `X`, `TopologyByExample.KanHomotopy.fc i s` is the `i`-th face of a
simplex `s : X _⦋d + 1⦌`, with the index a natural number (indices beyond the last one give the
last face). With this convention the first simplicial identity reads
`fc i (fc j s) = fc (j - 1) (fc i s)` for `i < j` (`TopologyByExample.KanHomotopy.fc_fc`), and
the horn-filling property of a Kan complex is stated for families of simplices indexed by
natural numbers (`TopologyByExample.KanHomotopy.exists_fill`). Combinatorial constructions with
horns then reduce to rewriting with conditional identities whose side conditions are
inequalities between natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}}

/-- The `i`-th face of a simplex, with a natural-number index (truncated to the last face). -/
def fc {d : ℕ} (i : ℕ) (s : X _⦋d + 1⦌) : X _⦋d⦌ :=
  X.δ ⟨min i (d + 1), by omega⟩ s

lemma fc_eq {d : ℕ} (i : Fin (d + 2)) (s : X _⦋d + 1⦌) : fc (i : ℕ) s = X.δ i s := by
  have : (⟨min (i : ℕ) (d + 1), by omega⟩ : Fin (d + 2)) = i := Fin.ext (by simp; omega)
  simp only [fc, this]

/-- The first simplicial identity, with natural-number indices. -/
lemma fc_fc {d : ℕ} (s : X _⦋d + 1 + 1⦌) {i j : ℕ} (hij : i < j) (hj : j ≤ d + 2) :
    fc i (fc j s) = fc (j - 1) (fc i s) := by
  obtain ⟨j, rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  have h₀ := SimplicialObject.δ_comp_δ X (n := d) (i := ⟨i, by omega⟩)
    (j := ⟨j, by omega⟩) (Fin.le_def.2 (by simp; omega))
  have h := congrArg (fun (f : X _⦋d + 1 + 1⦌ ⟶ X _⦋d⦌) ↦ f s) h₀
  simp only [types_comp_apply] at h
  rw [← fc_eq, ← fc_eq, ← fc_eq, ← fc_eq] at h
  simpa using h

/-- The `j`-th degeneracy of a simplex, with a natural-number index (truncated to the last
one). -/
def dg {d : ℕ} (j : ℕ) (s : X _⦋d⦌) : X _⦋d + 1⦌ :=
  X.σ ⟨min j d, by omega⟩ s

lemma dg_eq {d : ℕ} (j : Fin (d + 1)) (s : X _⦋d⦌) : dg (j : ℕ) s = X.σ j s := by
  have : (⟨min (j : ℕ) d, by omega⟩ : Fin (d + 1)) = j := Fin.ext (by simp; omega)
  simp only [dg, this]

lemma fc_dg_self {d : ℕ} (s : X _⦋d⦌) {j : ℕ} (hj : j ≤ d) : fc j (dg j s) = s := by
  have h₀ := SimplicialObject.δ_comp_σ_self X (n := d) (i := ⟨j, by omega⟩)
  have h := congrArg (fun (f : X _⦋d⦌ ⟶ X _⦋d⦌) ↦ f s) h₀
  simp only [types_comp_apply, types_id_apply] at h
  rw [← fc_eq, ← dg_eq] at h
  simpa using h

lemma fc_dg_succ {d : ℕ} (s : X _⦋d⦌) {j : ℕ} (hj : j ≤ d) : fc (j + 1) (dg j s) = s := by
  have h₀ := SimplicialObject.δ_comp_σ_succ X (n := d) (i := ⟨j, by omega⟩)
  have h := congrArg (fun (f : X _⦋d⦌ ⟶ X _⦋d⦌) ↦ f s) h₀
  simp only [types_comp_apply, types_id_apply] at h
  rw [← fc_eq, ← dg_eq] at h
  simpa using h

lemma fc_dg_of_lt {d : ℕ} (s : X _⦋d + 1⦌) {i j : ℕ} (hij : i < j) (hj : j ≤ d + 1) :
    fc i (dg j s) = dg (j - 1) (fc i s) := by
  obtain ⟨j, rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  have h₀ := SimplicialObject.δ_comp_σ_of_le X (n := d) (i := ⟨i, by omega⟩)
    (j := ⟨j, by omega⟩) (Fin.le_def.2 (by simp; omega))
  have h := congrArg (fun (f : X _⦋d + 1⦌ ⟶ X _⦋d + 1⦌) ↦ f s) h₀
  simp only [types_comp_apply] at h
  rw [← fc_eq, ← fc_eq, ← dg_eq, ← dg_eq] at h
  simpa using h

lemma fc_dg_of_gt {d : ℕ} (s : X _⦋d + 1⦌) {i j : ℕ} (hij : j + 1 < i) (hi : i ≤ d + 2) :
    fc i (dg j s) = dg j (fc (i - 1) s) := by
  obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
  have h₀ := SimplicialObject.δ_comp_σ_of_gt X (n := d) (i := ⟨i, by omega⟩)
    (j := ⟨j, by omega⟩) (Fin.lt_def.2 (by simp; omega))
  have h := congrArg (fun (f : X _⦋d + 1⦌ ⟶ X _⦋d + 1⦌) ↦ f s) h₀
  simp only [types_comp_apply] at h
  rw [← fc_eq, ← fc_eq, ← dg_eq, ← dg_eq] at h
  simpa using h

/-- The degenerate simplex at a vertex. -/
def pt (x : X _⦋0⦌) (d : ℕ) : X _⦋d⦌ := yonedaEquiv (SSet.const x : Δ[d] ⟶ X)

@[simp]
lemma fc_pt (x : X _⦋0⦌) {d : ℕ} (i : ℕ) : fc i (pt x (d + 1)) = pt x d := by
  simp only [fc, pt, ← stdSimplex.yonedaEquiv_δ_comp, comp_const]

@[simp]
lemma dg_pt (x : X _⦋0⦌) {d : ℕ} (j : ℕ) : dg j (pt x d) = pt x (d + 1) := by
  simp only [dg, pt, ← stdSimplex.yonedaEquiv_σ_comp, comp_const]

lemma pt_zero (x : X _⦋0⦌) : pt x 0 = x := by
  rw [pt, ← yonedaEquiv_symm_zero, Equiv.apply_symm_apply]

/-- Horn filling in a Kan complex, for families of simplices indexed by natural numbers. -/
lemma exists_fill [KanComplex X] {d : ℕ} (c : ℕ) (hc : c ≤ d + 2) (v : ℕ → X _⦋d + 1⦌)
    (hv : ∀ i j : ℕ, i < j → j ≤ d + 2 → i ≠ c → j ≠ c → fc i (v j) = fc (j - 1) (v i)) :
    ∃ w : X _⦋d + 1 + 1⦌, ∀ i : ℕ, i ≤ d + 2 → i ≠ c → fc i w = v i := by
  let α (j : Fin (d + 3)) (_ : j ≠ ⟨c, by omega⟩) : Δ[d + 1] ⟶ X := yonedaEquiv.symm (v j)
  have hα : horn.IsCompatible α := by
    rw [horn.isCompatible_iff]
    intro j k hj hk hjk
    simp only [α, stdSimplex.δ_comp_yonedaEquiv_symm]
    congr 1
    have := hv j k hjk (by omega) (fun h ↦ hj (Fin.ext h)) (fun h ↦ hk (Fin.ext h))
    rw [← fc_eq, ← fc_eq]
    simpa using this.symm
  refine ⟨yonedaEquiv hα.liftOfKanComplex, fun i hi hic ↦ ?_⟩
  have hne : (⟨i, by omega⟩ : Fin (d + 3)) ≠ ⟨c, by omega⟩ := fun h ↦ hic (by
    have := congrArg Fin.val h; simpa using this)
  rw [show i = ((⟨i, by omega⟩ : Fin (d + 3)) : ℕ) from rfl, fc_eq,
    ← stdSimplex.yonedaEquiv_δ_comp, hα.δ_liftOfKanComplex _ hne]
  simp [α]

end TopologyByExample.KanHomotopy
