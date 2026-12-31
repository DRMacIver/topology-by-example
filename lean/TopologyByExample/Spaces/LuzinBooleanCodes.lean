/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Instances.ZMod

/-!
# Codes for a transfinite sequence of generators

A code lists countably many finite binary patterns. The coordinates mentioned by a
code form a countable set, and all countable sets of coordinates occur. Under CH
we can arrange for every code to occur cofinally often along the countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal

/-- The compact Boolean group in which we work. -/
abbrev Cube := OmegaOne → ZMod 2

/-- A finite list of coordinate requirements, possibly inconsistent. -/
abbrev Pattern := Finset (OmegaOne × ZMod 2)

/-- A sequence of finite patterns. -/
abbrev Code := ℕ → Pattern

/-- The coordinates mentioned in a code. -/
def support (q : Code) : Set OmegaOne :=
  ⋃ n, Prod.fst '' (q n : Set (OmegaOne × ZMod 2))

/-- A coordinate mentioned by any pattern belongs to the support. -/
theorem mem_support {q : Code} {n : ℕ} {a : OmegaOne × ZMod 2} (h : a ∈ q n) :
    a.1 ∈ support q :=
  mem_iUnion.mpr ⟨n, mem_image_of_mem _ h⟩

/-- The support of a code is countable. -/
theorem countable_support (q : Code) : (support q).Countable :=
  countable_iUnion fun n ↦ (q n).countable_toSet.image _

/-- Every countable set of coordinates occurs as a support. -/
theorem exists_support {S : Set OmegaOne} (hs : S.Countable) : ∃ q : Code, support q = S := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ ∅, by simp only [support, Finset.coe_empty, image_empty, iUnion_empty]⟩
  obtain ⟨f, rfl⟩ := hs.exists_eq_range hn
  refine ⟨fun n ↦ {(f n, 0)}, ?_⟩
  ext i
  simp only [support, mem_iUnion, Finset.coe_singleton, image_singleton, mem_singleton_iff,
    mem_range, eq_comm]

/-- The size of the index set. -/
theorem mk_index : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- There are aleph one finite patterns. -/
theorem mk_pattern : #Pattern = #OmegaOne := by
  have hw := aleph0_le_mk OmegaOne
  rw [mk_finset_of_infinite, mk_prod, lift_uzero, lift_uzero,
    mul_eq_left hw (mk_le_aleph0.trans hw) (mk_ne_zero _)]

/-- CH bounds the set of codes by the number of stages. -/
theorem mk_code (h : continuum.{0} = ℵ₁) : #Code = #OmegaOne := by
  rw [mk_arrow, lift_uzero, lift_uzero, mk_nat, mk_pattern, mk_index, ← h,
    continuum_power_aleph0]

/-- A schedule in which each code occurs arbitrarily late. -/
def Repeats (q : OmegaOne → Code) : Prop :=
  ∀ t : Code, ∀ a : OmegaOne, ∃ i > a, q i = t

/-- Every code is assigned uncountably many stages, hence an unbounded set of stages. -/
theorem exists_schedule (h : continuum.{0} = ℵ₁) : ∃ q, Repeats q := by
  have he : #(Code × OmegaOne) = #OmegaOne := by
    rw [mk_prod, lift_uzero, lift_uzero, mk_code h, mul_eq_self (aleph0_le_mk _)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun i ↦ (e.symm i).1, fun t a ↦ ?_⟩
  let f (i : OmegaOne) := e (t, i)
  have hf : Function.Injective f := fun _ _ h' ↦ (Prod.mk.inj (e.injective h')).2
  have hu : ∃ i, a < f i := by
    by_contra! hn
    exact not_countable_univ (((OmegaOne.countable_Iic a).preimage hf).mono fun i _ ↦ hn i)
  obtain ⟨i, hi⟩ := hu
  exact ⟨f i, hi, by simp only [f, Equiv.symm_apply_apply]⟩

end TopologyByExample.LuzinBoolean
