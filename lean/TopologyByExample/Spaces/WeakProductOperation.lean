/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductLines
public import Mathlib.Topology.Algebra.Monoid

/-!
# Adjoining either a unit or a zero

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [MulOneClass G] {L : Set I}

/-- Multiply active entries. The isolated point is a zero if the
base slot is active, and a unit otherwise. -/
def combine (t : Bool) (x y : Factor G) : Factor G :=
  slot (if t then active x && active y else active x || active y) (value x * value y)

theorem combine_left (i : I) (x : Factor G) :
    combine (baseBit L i) (base G L i) x = x := by
  simp only [combine, active_base, value_base, one_mul]
  cases baseBit L i <;> exact recover x

theorem combine_right (i : I) (x : Factor G) :
    combine (baseBit L i) x (base G L i) = x := by
  simp only [combine, active_base, value_base, mul_one]
  cases baseBit L i <;> simp [recover]

/-- Coordinatewise multiplication preserves finite support. -/
def times (x y : Mixed G L) : Mixed G L :=
  ⟨fun i ↦ combine (baseBit L i) (x.val i) (y.val i),
    ((supp_finite x).union (supp_finite y)).subset (by
      intro i hi
      by_contra hn
      obtain ⟨h₁, h₂⟩ := not_or.mp hn
      apply hi
      change combine (baseBit L i) (x.val i) (y.val i) = base G L i
      rw [show x.val i = base G L i from not_not.mp h₁, combine_left]
      exact not_not.mp h₂)⟩

variable [TopologicalSpace G] [ContinuousMul G]

theorem combine_continuous (t : Bool) :
    Continuous (Function.uncurry (combine (G := G) t)) := by
  let op : Bool × Bool → Bool := fun p ↦ if t then p.1 && p.2 else p.1 || p.2
  have ho : Continuous op := continuous_of_discreteTopology
  have hs : Continuous (Function.uncurry (slot (G := G))) :=
    continuous_prod_of_discrete_left.mpr slot_continuous
  exact hs.comp ((ho.comp ((active_continuous.comp continuous_fst).prodMk
    (active_continuous.comp continuous_snd))).prodMk
    ((value_continuous.comp continuous_fst).mul (value_continuous.comp continuous_snd)))

theorem times_continuous : Continuous (Function.uncurry (times (G := G) (L := L))) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  have h : Continuous (fun p : Mixed G L × Mixed G L ↦ (p.1.val i, p.2.val i)) :=
    ((continuous_coord i).comp continuous_fst).prodMk ((continuous_coord i).comp continuous_snd)
  exact (combine_continuous (baseBit L i)).comp h

end Switch

end TopologyByExample.WeakProduct
