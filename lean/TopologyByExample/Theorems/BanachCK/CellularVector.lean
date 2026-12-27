/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.CellularUpper
import TopologyByExample.Theorems.Banach.Norming
import TopologyByExample.Theorems.BanachCK.TensorElementary

/-!
# A cellularity bound for vector-valued functions

An isomorphic copy of c₀(I) in functions with separable coefficients
forces the cardinality of I to be at most the cellularity of the domain.
Each member of a countable norming family yields a scalar operator
and accounts for a collection of columns controlled by cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Cardinal Topology TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

open Banach Cardinals

universe u

variable {X I : Type u} [TopologicalSpace X] [TopologicalSpace I] [DiscreteTopology I]

/-- A common positive lower bound on a subset of the columns controls the size
of that subset by the cellularity of X. -/
theorem mk_large_columns_le_cellularity (T : C₀(I, ℝ) →L[ℝ] C₀(X, ℝ))
    {ε : ℝ} (he : 0 < ε) : #{i : I | ε < ‖T (c0Unit i)‖} ≤ cellularity X := by
  let A := {i : I | ε < ‖T (c0Unit i)‖}
  rcases finite_or_infinite A with h | h
  · exact (lt_aleph0_of_finite _).le.trans (aleph0_le_cellularity X)
  obtain ⟨M, hm⟩ := bounded_multiplicity_unit T he
  let U (a : A) := {x : X | ε < ‖T (c0Unit a.val) x‖}
  have ho (a : A) : IsOpen (U a) :=
    isOpen_lt continuous_const (T (c0Unit a.val)).continuous.norm
  have hn (a : A) : (U a).Nonempty := by
    by_contra h
    exact a.property.not_ge ((norm_le he.le).mpr fun x ↦ le_of_not_gt fun hx ↦ h ⟨x, hx⟩)
  have hb (s : Finset A) (hs : (⋂ a ∈ s, U a).Nonempty) : s.card ≤ M := by
    obtain ⟨x, hx⟩ := hs
    let e : A ↪ I := Embedding.subtype _
    rw [← Finset.card_map (f := e)]
    refine hm _ ⟨x, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hi
    exact mem_iInter₂.mp hx a ha
  exact (HasCellularFamily.of_bounded_multiplicity ho hn hb).mk_le_cellularity

/-- A countable family of scalar operators suffices if every coordinate
has a large image under at least one of the operators. -/
theorem mk_le_cellularity_of_countable_family (S : ℕ → C₀(I, ℝ) →L[ℝ] C₀(X, ℝ))
    {ε : ℝ} (he : 0 < ε) (hu : ∀ i, ∃ n, ε < ‖S n (c0Unit i)‖) : #I ≤ cellularity X := by
  let A (n : ℕ) := {i | ε < ‖S n (c0Unit i)‖}
  have hc (n : ℕ) : #(A n) ≤ cellularity X := mk_large_columns_le_cellularity (S n) he
  have ha : (⋃ n, A n) = Set.univ := eq_univ_of_forall fun i ↦ mem_iUnion.mpr (hu i)
  calc
    #I = lift.{0} #(⋃ n, A n) := by rw [ha, mk_univ, lift_uzero]
    _ ≤ Cardinal.sum fun n ↦ #(A n) := mk_iUnion_le_sum_mk_lift
    _ ≤ Cardinal.sum fun _ : ℕ ↦ cellularity X := Cardinal.sum_le_sum _ _ hc
    _ = cellularity X := by
      rw [Cardinal.sum_const, lift_uzero, mk_nat, lift_aleph0, mul_comm,
        mul_aleph0_eq (aleph0_le_cellularity _)]

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]

/-- The cellularity bound for an arbitrary operator whose columns have norms
bounded away from zero, with separable coefficients. -/
theorem mk_le_cellularity_of_lt_norm_unit {T : C₀(I, ℝ) →L[ℝ] C₀(X, E)}
    {ε : ℝ} (he : 0 < ε) (hu : ∀ i, ε < ‖T (c0Unit i)‖) : #I ≤ cellularity X := by
  obtain ⟨p, -, hp⟩ := exists_norming_sequence E
  let S (n : ℕ) := (postcompose (X := X) (p n)).comp T
  refine mk_le_cellularity_of_countable_family S he fun i ↦ ?_
  obtain ⟨x, hx⟩ : ∃ x, ε < ‖T (c0Unit i) x‖ := by
    by_contra! h
    exact (hu i).not_ge ((norm_le he.le).mpr h)
  obtain ⟨n, hn⟩ := hp _ _ hx
  refine ⟨n, hn.trans_le ?_⟩
  refine le_trans ?_ (norm_apply_le (S n (c0Unit i)) x)
  rw [Real.norm_eq_abs]
  exact le_abs_self _

/-- A copy of c₀(I) in functions with separable coefficients bounds the
number of coordinates by the cellularity of the domain. -/
theorem mk_le_cellularity_of_isEmbedding {T : C₀(I, ℝ) →L[ℝ] C₀(X, E)}
    (h : IsEmbedding T) : #I ≤ cellularity X := by
  obtain ⟨_, he, hu⟩ := exists_lt_norm_unit h
  exact mk_le_cellularity_of_lt_norm_unit he hu

end TopologyByExample.BanachCK.C0
