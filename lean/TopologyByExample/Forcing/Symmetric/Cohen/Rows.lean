/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Distinct
public import TopologyByExample.Forcing.Cohen.Poset

/-!
# The symmetric family of Cohen reals

Use countably many rows and a single canonical name per row. The name for
each real consists of pairs of a check name and a one-bit condition.
The family belongs to the symmetric extension. Its external indexing will
be used to prove that no internal enumeration is possible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.Cohen

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {i j n p : ZFSet.{u}}

/-- Finite partial functions from ω × ω to two, ordered by extension. -/
abbrev forcing (M : Set ZFSet.{u}) [TransitiveZF M] := cohenPoset M ZFSet.omega omega_mem

omit [TransitiveZF M] in
theorem not_finite_omega : ¬ IsFiniteIn M ZFSet.omega := by
  intro h
  exact Set.infinite_range_of_injective (zfNat_injective.{u})
    (h.finite.subset (by rintro _ ⟨n, rfl⟩; exact zfNat_mem_omega n))

/-- In the basic Cohen model both bounds are finite. -/
def matrix (M : Set ZFSet.{u}) [TransitiveZF M] : RowForcing M where
  I := ZFSet.omega
  J := ZFSet.omega
  rows_mem := omega_mem
  cols_mem := omega_mem
  conditions := .finite M
  supports := .finite M
  unused _ _ ha hb := unused_row (.finite M) omega_mem not_finite_omega ha hb
  wide := not_finite_omega
  poset := forcing M
  top := rfl
  mem_iff := mem_cohenPoset_P omega_mem
  le_iff := cohenPoset_le_iff omega_mem
  compat := cohenPoset_union_compat omega_mem

/-- The canonical name of the real on row `i`, independent of the ground. -/
def row (i : ZFSet.{u}) : ZFSet.{u} :=
  imageOf ZFSet.omega fun n ↦ ZFSet.pair (check ∅ n) (RowForcing.bit i n)

/-- The finite support system of row permutations. -/
abbrev system (M : Set ZFSet.{u}) [TransitiveZF M] := (matrix M).system

/-- The unindexed family of all added reals. -/
def reals (G : Set ZFSet.{u}) : ZFSet.{u} := imageOf ZFSet.omega fun i ↦ val G (row i)

theorem mem_reals {x : ZFSet.{u}} :
    x ∈ reals G ↔ ∃ i ∈ ZFSet.omega, x = val G (row i) := mem_imageOf

theorem reals_mem (hG : IsGeneric (forcing M) G) : reals G ∈ (system M).extension G :=
  (matrix M).family_mem hG

theorem row_subset (hG : IsGeneric (forcing M) G) (i : ZFSet.{u}) :
    val G (row i) ⊆ ZFSet.omega :=
  (matrix M).row_subset hG i

theorem row_ne (hG : IsGeneric (forcing M) G) (hi : i ∈ ZFSet.omega)
    (hj : j ∈ ZFSet.omega) (hne : i ≠ j) : val G (row i) ≠ val G (row j) :=
  (matrix M).row_ne hG hi hj hne

end TopologyByExample.Forcing.Symmetric.Cohen
