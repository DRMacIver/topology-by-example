/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.2: sets with the same cardinality as the reals

This item lists several sets that have the same cardinality as the reals: a bounded interval, the
sets of binary and of natural-number sequences, the sequences of naturals and of reals, the plane,
the continuous real functions on the unit interval, and the transcendental numbers. The book's
chain of equalities is rendered as one theorem per pair, each comparing a set with `ℝ`, since
equality is transitive. The interval `[0, ε]` for `ε > 0` is `Set.Icc 0 ε`; the sequence spaces are
`ℕ → Fin 2`, `ℕ → ℕ` and `ℕ → ℝ`; the continuous functions from `[0, 1]` to `ℝ` are
`C(↥(Set.Icc 0 1), ℝ)`; and the transcendental numbers are the complement `algebraicNumbersᶜ` of the
algebraic numbers in `ℝ`. Nothing in the statement is deferred. Each comparison is proved below
from Mathlib's cardinal arithmetic, together with the countability of the algebraic numbers: the
continuous functions are bounded by their values on a countable dense set of points.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The rational points of the unit interval, as a subset of the subtype `[0, 1]`. -/
private def ratPointsIcc : Set (Set.Icc (0 : ℝ) 1) :=
  {x | ∃ q : ℚ, (q : ℝ) = x}

private theorem ratPointsIcc_countable : Set.Countable ratPointsIcc := by
  show Set.Countable (Subtype.val ⁻¹' Set.range (Rat.cast : ℚ → ℝ))
  exact (Set.countable_range (Rat.cast : ℚ → ℝ)).preimage Subtype.val_injective

private theorem ratPointsIcc_dense : Dense ratPointsIcc := by
  rw [Subtype.dense_iff]
  intro x hx
  have h1 : Ioo (0 : ℝ) 1 ⊆ closure (Ioo (0 : ℝ) 1 ∩ Set.range (Rat.cast : ℚ → ℝ)) :=
    (Rat.denseRange_cast : Dense (Set.range (Rat.cast : ℚ → ℝ))).open_subset_closure_inter
      isOpen_Ioo
  have h2 : closure (Ioo (0 : ℝ) 1 ∩ Set.range (Rat.cast : ℚ → ℝ)) ⊆
      closure (Subtype.val '' ratPointsIcc) := by
    apply closure_mono
    rintro y ⟨hy, q, rfl⟩
    exact ⟨⟨(q : ℝ), ⟨hy.1.le, hy.2.le⟩⟩, ⟨q, rfl⟩, rfl⟩
  have hx' : x ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact hx
  exact closure_minimal (h1.trans h2) isClosed_closure hx'

/-- Two continuous functions on `[0, 1]` that agree on the rational points are equal. -/
private theorem continuous_ext_ratPointsIcc (f g : C(↥(Set.Icc (0 : ℝ) 1), ℝ))
    (h : ∀ t ∈ ratPointsIcc, f t = g t) : f = g := by
  have heq : (⇑f : ↥(Set.Icc (0 : ℝ) 1) → ℝ) = ⇑g :=
    Continuous.ext_on ratPointsIcc_dense f.continuous g.continuous (fun t ht => h t ht)
  exact ContinuousMap.ext fun x => congrFun heq x

/-- The cardinality of the continuous functions on `[0, 1]` is at most the continuum. -/
private theorem mk_continuous_Icc_le :
    Cardinal.mk C(↥(Set.Icc (0 : ℝ) 1), ℝ) ≤ Cardinal.mk (ratPointsIcc → ℝ) := by
  refine Cardinal.mk_le_of_injective (f := fun f : C(↥(Set.Icc (0 : ℝ) 1), ℝ) =>
    fun t : ratPointsIcc => f t.1) ?_
  intro f g hfg
  exact continuous_ext_ratPointsIcc f g fun t ht => congrFun hfg ⟨t, ht⟩

private theorem mk_ratPoints_arrow_le :
    Cardinal.mk (ratPointsIcc → ℝ) ≤ Cardinal.mk ℝ := by
  have hne : Cardinal.mk ℝ ≠ 0 := by
    rw [Cardinal.mk_real]
    exact (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_continuum).ne'
  calc Cardinal.mk (ratPointsIcc → ℝ) = Cardinal.mk ℝ ^ Cardinal.mk ratPointsIcc :=
        (Cardinal.power_def ℝ ratPointsIcc).symm
    _ ≤ Cardinal.mk ℝ ^ Cardinal.aleph0 :=
        Cardinal.power_le_power_left hne (Cardinal.le_aleph0_iff_set_countable.2 ratPointsIcc_countable)
    _ = Cardinal.mk ℝ := by
        rw [Cardinal.mk_real, Cardinal.continuum_power_aleph0]

/-- Halbeisen 5.2. For every positive real `ε`, the closed interval `[0, ε]` has the cardinality of
the reals. -/
theorem card_Icc_zero_eq_real (ε : ℝ) (hε : 0 < ε) :
    Cardinal.mk (Set.Icc (0 : ℝ) ε) = Cardinal.mk ℝ := by
  rw [Cardinal.mk_Icc_real hε, Cardinal.mk_real]

/-- Halbeisen 5.2. The space of functions from `ℕ` to `{0, 1}` has the cardinality of the reals. -/
theorem card_nat_two_eq_real : Cardinal.mk (ℕ → Fin 2) = Cardinal.mk ℝ := by
  rw [← Cardinal.power_def (Fin 2) ℕ, Cardinal.mk_fin, Cardinal.mk_nat, Nat.cast_ofNat,
    Cardinal.two_power_aleph0, Cardinal.mk_real]

/-- Halbeisen 5.2. The space of functions from `ℕ` to `ℕ` has the cardinality of the reals. -/
theorem card_nat_nat_eq_real : Cardinal.mk (ℕ → ℕ) = Cardinal.mk ℝ := by
  rw [← Cardinal.power_def ℕ ℕ, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0, Cardinal.mk_real]

/-- Halbeisen 5.2. The plane `ℝ × ℝ` has the cardinality of the reals. -/
theorem card_real_prod_real_eq : Cardinal.mk (ℝ × ℝ) = Cardinal.mk ℝ := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]

/-- Halbeisen 5.2. The space of real sequences `ℕ → ℝ` has the cardinality of the reals. -/
theorem card_nat_real_eq : Cardinal.mk (ℕ → ℝ) = Cardinal.mk ℝ := by
  rw [← Cardinal.power_def ℝ ℕ, Cardinal.mk_nat, Cardinal.mk_real, Cardinal.continuum_power_aleph0]

/-- Halbeisen 5.2. The continuous real-valued functions on the closed unit interval have the
cardinality of the reals. -/
theorem card_continuous_Icc_eq_real :
    Cardinal.mk C(↥(Set.Icc (0 : ℝ) 1), ℝ) = Cardinal.mk ℝ := by
  apply le_antisymm
  · exact (mk_continuous_Icc_le).trans mk_ratPoints_arrow_le
  · refine Cardinal.mk_le_of_injective (f := fun r : ℝ => ContinuousMap.const _ r) ?_
    intro r s h
    have := congrArg (fun f : C(↥(Set.Icc (0 : ℝ) 1), ℝ) =>
      f ⟨0, Set.left_mem_Icc.2 zero_le_one⟩) h
    simpa using this

/-- Halbeisen 5.2. The transcendental numbers, that is the complement of the algebraic numbers in
`ℝ`, have the cardinality of the reals. -/
theorem card_compl_algebraicNumbers_eq_real :
    Cardinal.mk ↥(algebraicNumbersᶜ) = Cardinal.mk ℝ := by
  have hc : Cardinal.mk algebraicNumbers ≤ Cardinal.aleph0 :=
    Cardinal.le_aleph0_iff_set_countable.2 (Algebraic.countable ℤ ℝ)
  have hlt : Cardinal.mk algebraicNumbers < Cardinal.mk ℝ := by
    rw [Cardinal.mk_real]
    exact lt_of_le_of_lt hc Cardinal.aleph0_lt_continuum
  exact Cardinal.mk_compl_of_infinite algebraicNumbers hlt

end Halbeisen
