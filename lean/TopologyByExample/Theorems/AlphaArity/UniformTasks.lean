/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformCells
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Listing all smaller families of coordinates

Only a set of coordinates matters in selecting the diagonal. Under the
σ-centred form of Martin's axiom, sets of fewer than continuum many data
can be listed in continuum many steps. This is where the passage from
countable products to all smaller products uses cardinal arithmetic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Arity.Uniform

open TopologyByExample.Alpha.Matrix SetTheory

/-- Use the branches as codes for any nonempty set of size at most
the continuum. -/
theorem codes {X : Type} [Nonempty X] (h : #X ≤ 𝔠) :
    ∃ f : Branch → X, Surjective f := by
  obtain ⟨e⟩ : #X ≤ #Branch := h.trans_eq mk_set_nat.symm
  exact ⟨invFun e, invFun_surjective e.injective⟩

/-- The tasks either ensure maximality at a row-finite set or select for
a small family of coordinates and a prescribed answer and colour. -/
abbrev Task := Set D ⊕ ({A : Set Datum // #A < 𝔠} × Branch × ℕ)

/-- The initial ordinal of the continuum. -/
abbrev Level := continuum.{0}.ord.ToType

/-- The number of stages. -/
theorem levels : #Level = 𝔠 := mk_ord_toType _

/-- Every proper initial segment is smaller than the continuum. -/
theorem fewer (i : Level) : #(Iio i) < 𝔠 :=
  (mk_Iio_lt i (by rw [levels, Ordinal.type_toType])).trans_eq levels

private theorem data : #Datum ≤ 𝔠 := by
  let f (q : Datum) := (q.target, q.cells, q.branch, q.exception)
  have hf : Injective f := by
    rintro ⟨x, s, b, h⟩ ⟨y, t, c, k⟩
    simp [f]
  apply (mk_le_of_injective hf).trans
  simp only [mk_prod, lift_id, mk_arrow, mk_eq_aleph0 Cell, mk_eq_aleph0 D,
    aleph0_power_aleph0, mk_option, Branch, mk_set_nat]
  have he : 𝔠 + 1 = 𝔠 :=
    add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)
  rw [he, continuum_mul_self, continuum_mul_self, aleph0_mul_continuum]

private theorem maps {X : Type} (h : MartinsAxiomSigmaCentredFull) (hx : #X ≤ 𝔠)
    (i : Level) : #(Iio i → X) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  refine (power_le_power_right hx).trans ?_
  rcases le_total #(Iio i) ℵ₀ with he | he
  · exact (power_le_power_left continuum_ne_zero he).trans_eq continuum_power_aleph0
  conv_lhs => arg 1; rw [← two_power_aleph0]
  rw [← power_mul, mul_eq_right he he aleph0_ne_zero]
  exact (two_pow_eq_continuum_of_maSigmaCentred h he (fewer i)).le

/-- A set of size at most the continuum has at most continuum many
subsets of size below the continuum. -/
theorem small_sets {X : Type} (h : MartinsAxiomSigmaCentredFull) (hx : #X ≤ 𝔠) :
    #{A : Set X // #A < 𝔠} ≤ 𝔠 := by
  let T (i : Level) := range (fun f : Iio i → X ↦ range f)
  have hs : {A : Set X | #A < 𝔠} ⊆ ⋃ i, T i := by
    intro A ha
    have ho : (#A).ord < Ordinal.type (α := Level) LT.lt := by
      rw [Ordinal.type_toType]
      exact ord_lt_ord.mpr ha
    let i : Level := Ordinal.enum LT.lt ⟨_, ho⟩
    have hi : #(Iio i) = #A := by
      change (Ordinal.typein LT.lt i).card = #A
      dsimp only [i]
      rw [Ordinal.typein_enum, card_ord]
    obtain ⟨e⟩ := Cardinal.eq.mp hi
    refine mem_iUnion.mpr ⟨i, fun j ↦ (e j).val, Set.ext fun q ↦ ?_⟩
    refine ⟨?_, fun hq ↦ ⟨e.symm ⟨q, hq⟩, by simp⟩⟩
    rintro ⟨j, rfl⟩
    exact (e j).property
  refine (mk_le_mk_of_subset hs).trans ((mk_iUnion_le T).trans ?_)
  rw [levels]
  exact (mul_le_mul_right (ciSup_le' fun i ↦ mk_range_le.trans (maps h hx i)) _).trans_eq
    continuum_mul_self

/-- Enumerate the tasks in continuum many stages. -/
theorem enumeration (h : MartinsAxiomSigmaCentredFull) :
    ∃ e : Level → Task, Surjective e := by
  have hT : #Task ≤ #Level := by
    rw [levels, mk_sum, lift_id, lift_id, mk_set, mk_eq_aleph0 D, two_power_aleph0,
      mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id, Branch, mk_set_nat, mk_nat]
    grw [small_sets h data]
    rw [continuum_mul_aleph0, continuum_mul_self, continuum_add_self]
  obtain ⟨e⟩ := hT
  exact ⟨invFun e, invFun_surjective e.injective⟩

end TopologyByExample.Alpha.Arity.Uniform
