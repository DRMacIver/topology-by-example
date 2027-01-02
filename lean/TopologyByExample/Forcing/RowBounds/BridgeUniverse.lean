/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Principle
import TopologyByExample.Forcing.Principles.Coding

/-!
# Reading the row bounds in the universe of sets

The codes for natural numbers and indices preserve strict order. The
finite subsets of ω₂ code finite sets of indices, and graphs on pairs
code the tables of children, the bounds and the test functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel Function Set UniverseCode
open scoped Cardinal

/-- The universe of sets in which the model statements are interpreted. -/
private abbrev U := (univ : Set ZFSet.{0})

/-- The indices coded by the members of ω₂. -/
private abbrev idx := UniverseCode.ord aleph2In_univ.{0}

/-- The finite subsets of ω₂ code precisely the finite sets of indices. -/
private def finiteIdx : UniverseCode (Finset Index) (finSubsetsIn U (aleph2In U)) where
  enc A := idx.subsetCode A
  inj _ _ h := Finset.coe_injective (idx.pow.inj h)
  mem_iff A := by
    rw [mem_finSubsetsIn (mem_univ _), and_iff_right (mem_univ _),
      isFiniteIn_iff_exists_hasInjectionIn_omega (mem_univ _)]
    change FinitePartIn U (aleph2In U) A ↔ _
    constructor
    · intro h
      obtain ⟨s, rfl⟩ := (idx.pow.mem_iff A).mp (mem_powersetIn_univ.mpr h.1)
      refine ⟨(idx.finitePart_iff.mp h).toFinset, ?_⟩
      rw [Finite.coe_toFinset]
      rfl
    rintro ⟨s, rfl⟩
    exact idx.finitePart_iff.mpr s.finite_toSet

/-- Coding preserves membership in a finite set of indices. -/
private theorem mem_finiteIdx (s : Index) (A : Finset Index) :
    idx.enc s ∈ finiteIdx.enc A ↔ s ∈ A :=
  idx.enc_mem (s := (A : Set Index))

section Graphs

variable {α β γ : Type} {X Y Z : ZFSet.{0}}

/-- A two-argument function is coded by its graph on pairs. -/
private def table (x : UniverseCode α X) (y : UniverseCode β Y) (z : UniverseCode γ Z) :
    UniverseCode (α → β → γ) (funsIn U (ZFSet.prod X Y) Z) where
  enc f := ((x.pairs y).maps z).enc (uncurry f)
  inj f g h := by
    have he : uncurry f = uncurry g := ((x.pairs y).maps z).inj h
    exact funext fun a ↦ funext fun b ↦ congrFun he (a, b)
  mem_iff w := by
    rw [((x.pairs y).maps z).mem_iff]
    exact ⟨fun ⟨f, hf⟩ ↦ ⟨curry f, hf⟩, fun ⟨f, hf⟩ ↦ ⟨uncurry f, hf⟩⟩

/-- Evaluation of a coded function gives the code of its value. -/
private theorem apply_maps (x : UniverseCode α X) (y : UniverseCode β Y) (f : α → β) (a : α) :
    apply ((x.maps y).enc f) (x.enc a) = y.enc (f a) :=
  x.apply_graph y f a

/-- Evaluating a table at a pair of codes gives the code of the corresponding entry. -/
private theorem apply_table (x : UniverseCode α X) (y : UniverseCode β Y) (z : UniverseCode γ Z)
    (f : α → β → γ) (a : α) (b : β) :
    apply ((table x y z).enc f) (ZFSet.pair (x.enc a) (y.enc b)) = z.enc (f a b) :=
  (x.pairs y).apply_graph z (uncurry f) (a, b)

end Graphs

/-- Membership between indices translates both occurrences of strict order in the lists. -/
private theorem lists_iff (b : ℕ → Index) (e : Index → ℕ → Index) :
    Earlier (aleph2In U) ((nat.maps idx).enc b) ((table idx nat idx).enc e) ∧
      CoversIn U (aleph2In U) ((table idx nat idx).enc e) ↔ Lists b e := by
  unfold Earlier CoversIn Lists
  simp only [idx.all_iff, idx.ex_iff, (nat.maps idx).all_iff, nat.all_iff, nat.ex_iff,
    apply_table, apply_maps, ord_mem_ord, idx.inj.eq_iff, ne_eq, mem_range, not_exists]

/-- Nonmembership between natural numbers gives the weak inequalities for delays and bounds. -/
private theorem bounds_iff (b : ℕ → Index) (e : Index → ℕ → Index) (g : Index → ℕ → ℕ) :
    BoundsIn U (aleph2In U) ((nat.maps idx).enc b) ((table idx nat idx).enc e)
      ((table idx nat nat).enc g) ↔ Bounds b e g := by
  unfold BoundsIn Succeeds Bounds
  simp only [(table nat finiteIdx nat).all_iff, (idx.maps nat).ex_iff, nat.all_iff,
    nat.ex_iff, finiteIdx.ex_iff, idx.all_iff, apply_table, apply_maps, nat_mem_nat,
    nat.inj.eq_iff, mem_finiteIdx, not_lt, idx.inj.eq_iff, ne_eq, mem_range, not_exists]

/-- In the universe of sets the internal row bounds are exactly the stated principle. -/
theorem PrincipleIn.univ_iff : PrincipleIn (univ : Set ZFSet.{0}) ↔ Principle := by
  unfold PrincipleIn Principle
  simp only [(nat.maps idx).ex_iff, (table idx nat idx).ex_iff, (table idx nat nat).ex_iff,
    nat.all_iff, apply_maps, idx.inj.eq_iff, nat.inj.eq_iff, bounds_iff]
  simp only [← and_assoc, lists_iff]
  rfl

/-- The internal injection into ω₂ is equivalent to the continuum bound. -/
theorem continuum_le_univ_iff :
    HasInjectionIn (univ : Set ZFSet.{0}) (powersetIn univ ZFSet.omega) (aleph2In univ) ↔
      (𝔠 : Cardinal.{0}) ≤ ℵ_ 2 := by
  rw [hasInjectionIn_univ_iff, nat.pow.card_eq, Cardinal.mk_set_nat, card_aleph2In_univ]

end TopologyByExample.Forcing.RowBounds
