/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralEdges
public import TopologyByExample.Theorems.CellLike.PointedExtension

/-!
# Vertex potentials on a simplex

A function on the vertices gives a degree-zero cochain.
The differentials of two such cochains agree precisely when
the functions differ by a constant. Thus a transition function
in characteristic two determines a normalized degree-one cocycle
naturally in the simplex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace KOne

variable {n m : ℕ}

/-- The degree-zero cochain with the given vertex values. -/
def potential (a : Fin (n + 1) → F) : Co (Simplex n) :=
  part 0 fun x ↦ a (x.simplex 0)

theorem normal (a : Fin (n + 1) → F) : Normal 0 (potential a) := by
  refine ⟨pure_part _ _, ?_⟩
  rintro x ⟨k, h, _⟩
  exact pure_part _ _ _ (Nat.ne_of_gt ((Nat.zero_le _).trans_lt h))

theorem potential_val (a : Fin (n + 1) → F) (x : Simplex n _⦋0⦌) :
    potential a (.mk x) = a (x 0) := part_mk _ _

theorem potential_pull (a : Fin (n + 1) → F) (u : ⦋m⦌ ⟶ ⦋n⦌) :
    pull (SSet.stdSimplex.map u) (potential a) = potential (a ∘ u.toOrderHom) := by
  apply ((normal _).pull _).ext (normal _)
  intro x
  rw [pull_mk, potential_val, potential_val]
  rfl

theorem differential_of_const {a b : Fin (n + 1) → F} (c : F) (h : ∀ i, a i + b i = c) :
    d (potential a) = d (potential b) := by
  have he : potential a + potential b = c • unitCo _ := by
    apply ((normal a).add (normal b)).ext ((Normal.one _).smul c)
    intro x
    rw [Pi.add_apply, potential_val, potential_val, h, Pi.smul_apply, unitCo_mk,
      smul_eq_mul, ite_eq_left rfl, mul_one]
  apply eq_of_sum_zero
  rw [← map_add, he, map_smul, d_unitCo, smul_zero]

theorem differential_natural (a : EdgeCycle F (Fin (n + 1))) (u : ⦋m⦌ ⟶ ⦋n⦌) :
    pull (SSet.stdSimplex.map u) (d (potential (a.val 0))) =
      d (potential ((a.read u.toOrderHom).val 0)) := by
  rw [← d_pull, potential_pull]
  apply differential_of_const (a.val 0 (u.toOrderHom 0))
  intro i
  change a.val 0 (u.toOrderHom i) + a.val (u.toOrderHom 0) (u.toOrderHom i) = _
  rw [← a.add 0 (u.toOrderHom 0) (u.toOrderHom i), cancel_right]

theorem differential_inj {a b : EdgeCycle F (Fin (n + 1))}
    (h : d (potential (a.val 0)) = d (potential (b.val 0))) : a = b := by
  have hd : d (potential (a.val 0) + potential (b.val 0)) = 0 := by
    rw [map_add, h, twice_zero]
  have he := (Simplex.acyclic n).scalar.normal ((normal _).add (normal _)) hd
  have hz : potential (a.val 0) + potential (b.val 0) = 0 := by
    rcases he with he | he
    · exact he
    have e := congrFun he (.mk (Simplex.origin n))
    rw [Pi.add_apply, potential_val, potential_val, unitCo_mk] at e
    change a.val 0 0 + b.val 0 0 = 1 at e
    rw [a.diag, b.diag, add_zero] at e
    exact (zero_ne_one e).elim
  have hv (i : Fin (n + 1)) : a.val 0 i = b.val 0 i := by
    have e := congrFun (eq_of_sum_zero hz) (.mk (SSet.stdSimplex.const n i (Opposite.op ⦋0⦌)))
    rw [potential_val, potential_val] at e
    exact e
  apply EdgeCycle.ext
  intro i j
  rw [← a.diff 0, ← b.diff 0, hv i, hv j]

end KOne

end TopologyByExample.CellLike
