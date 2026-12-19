/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactAction
public import TopologyByExample.Spaces.CayleyCompactProperties
public import TopologyByExample.Spaces.CayleyCompactEnds
public import TopologyByExample.Spaces.CayleyExamples

/-!
# Countably infinite groups on compact metric continua

Take an infinite countable group H, and a trivial group or a group of
order two as the finite factor. The latter choice allows a translation
moving all points, including the vertices at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Ends

/-- Extra cyclic factor used to move the points at infinity. -/
abbrev Pair := Multiplicative (ZMod 2)

variable (H F : Type) [Group H] [Group F] [Infinite H] [Countable H] [Finite F]

/-- Compact network with symmetry group H × F. -/
abbrev Space := (orbit H F).Space

theorem connected : PreconnectedSpace (Space H F) := (orbit H F).connected

theorem metrizable : MetrizableSpace (Space H F) := by
  let := secondCountable H F
  exact (orbit H F).metrizable

theorem orbits : ¬FinitelyManyOrbitsSpace (Space H F) := (orbit H F).orbits

theorem not_cdh : ¬CountableDenseHomogeneousSpace (Space H F) := by
  let := secondCountable H F
  exact (orbit H F).not_cdh

theorem infinite : ¬FiniteHomeomorphismGroup (Space H F) := (orbit H F).infinite

theorem countable : CountableHomeomorphismGroup (Space H F) := (orbit H F).countable

theorem abelian (hh : ∀ a b : H, a * b = b * a) (hf : ∀ a b : F, a * b = b * a) :
    AbelianHomeomorphismGroup (Space H F) :=
  (orbit H F).abelian fun a b ↦ Prod.ext (hh a.1 b.1) (hf a.2 b.2)

theorem nonabelian (h : ∃ a b : H, a * b ≠ b * a) :
    ¬AbelianHomeomorphismGroup (Space H F) := by
  obtain ⟨a, b, he⟩ := h
  exact (orbit H F).nonabelian ⟨(a, 1), (b, 1), fun e ↦ he (congrArg Prod.fst e)⟩

theorem torsion (h : Periodic H) : TorsionHomeomorphismGroup (Space H F) := by
  apply (orbit H F).torsion
  rintro ⟨a, b⟩
  obtain ⟨k, hk, he⟩ := h a
  refine ⟨k * orderOf b, Nat.mul_pos hk (orderOf_pos b), Prod.ext ?_ ?_⟩
  · change a ^ (k * orderOf b) = 1
    rw [pow_mul, he, one_pow]
  · change b ^ (k * orderOf b) = 1
    rw [mul_comm k, pow_mul, pow_orderOf_eq_one, one_pow]

theorem nontorsion (h : AperiodicElement H) : ¬TorsionHomeomorphismGroup (Space H F) := by
  obtain ⟨a, he⟩ := h
  exact (orbit H F).nontorsion ⟨(a, 1), fun k hk e ↦ he k hk (congrArg Prod.fst e)⟩

theorem fixed : HomeomorphismFixedPointProperty (Space H Unit) := by
  refine (orbit H Unit).fixed (OnePoint.infty, WithTopology.toTopology ⊥ ()) fun a ↦ ?_
  exact Prod.ext rfl (Subsingleton.elim _ _)

theorem free : ¬HomeomorphismFixedPointProperty (Space H Pair) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : Pair)
  apply (orbit H Pair).no_fixed (1, a)
  rintro ⟨x, y⟩ he
  have hy : a * y.ofTopology = y.ofTopology :=
    congrArg (fun z : Base H Pair ↦ z.2.ofTopology) he
  exact ha (mul_right_cancel (hy.trans (one_mul _).symm))

end Ends

end TopologyByExample.Cayley.Compact
