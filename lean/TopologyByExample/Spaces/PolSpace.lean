/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# Pol's refinement of the countable power of the first uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

namespace TopologyByExample.Pol

/-- A countable ordinal. -/
abbrev Level := (Ordinal.omega 1 : Ordinal.{0}).ToType

/-- A sequence of countable ordinals with Pol's topology. -/
structure Space where
  /-- The sequence of coordinates. -/
  coord : ℕ → Level

/-- All coordinates lie below the same bound. -/
def initial (a : Level) : Set Space := {x | ∀ n, x.coord n < a}

noncomputable section

/-- The coordinate ordinals carry the discrete topology in the product. -/
local instance : TopologicalSpace Level := ⊥
local instance : DiscreteTopology Level := ⟨rfl⟩

instance : TopologicalSpace Space :=
  induced Space.coord inferInstance ⊓ generateFrom (Set.range initial)

theorem isOpen_initial (a : Level) : IsOpen (initial a) :=
  (inf_le_right : (inferInstance : TopologicalSpace Space) ≤ _) _
    (isOpen_generateFrom_of_mem ⟨a, rfl⟩)

theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨_, inf_le_left, ?_⟩
  let : TopologicalSpace Space := induced Space.coord inferInstance
  exact (Topology.IsEmbedding.induced (f := Space.coord)
    (fun ⟨x⟩ ⟨y⟩ h ↦ by cases h; rfl)).metrizableSpace

theorem cardinality : #Space = 𝔠 := by
  let e : Space ≃ (ℕ → Level) := ⟨Space.coord, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, mk_arrow, lift_id, lift_id, mk_nat, mk_toType, Ordinal.card_omega]
  exact le_antisymm ((power_le_power_right aleph_one_le_continuum).trans_eq continuum_power_aleph0)
    (two_power_aleph0.symm.trans_le (power_le_power_right (by
      exact le_trans (by simp) aleph0_lt_aleph_one.le)))

theorem isolated : HasIsolatedPoint Space := by
  have h : (1 : Ordinal.{0}) < Ordinal.omega 1 :=
    Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one
  let z : Level := Ordinal.ToType.mk ⟨0, zero_lt_one.trans h⟩
  let a : Level := Ordinal.ToType.mk ⟨1, h⟩
  let p : Space := ⟨fun _ ↦ z⟩
  refine ⟨p, ?_⟩
  have he : initial a = {p} := by
    ext x
    constructor
    · intro hx
      apply Set.mem_singleton_iff.mpr
      suffices x.coord = p.coord by cases x; exact congrArg Space.mk this
      funext n
      apply Ordinal.ToType.mk.symm.injective
      have hn := Ordinal.ToType.mk.symm.strictMono (hx n)
      simp only [a, OrderIso.symm_apply_apply] at hn
      simp only [p, z, OrderIso.symm_apply_apply]
      let b := (Ordinal.ToType.mk.symm (x.coord n)).val
      have hb : b < 1 := hn
      have eq : (⟨b, hb⟩ : Set.Iio (1 : Ordinal.{0})) = ⟨0, zero_lt_one' Ordinal⟩ :=
        Subsingleton.elim _ _
      have hzero : b = 0 := congrArg Subtype.val eq
      exact Subtype.ext hzero
    · rintro rfl n
      exact Ordinal.ToType.mk.strictMono (Subtype.mk_lt_mk.mpr zero_lt_one)
  rw [← he]
  exact isOpen_initial a

end
end TopologyByExample.Pol
