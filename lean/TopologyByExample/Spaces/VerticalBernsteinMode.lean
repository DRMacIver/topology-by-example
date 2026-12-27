/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinScale

/-!
# Two choices of motion space

The parameter space is either unrestricted or subject to a single prescribed scale.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Constraint on a prospective generator. -/
inductive Mode
  /-- All motions are allowed. -/
  | free
  /-- Prescribe the scaling of the first coordinate. -/
  | scale (c : ℂˣ)

namespace Mode

/-- Permitted motions. -/
def permits : Mode → Set Motion
  | free => univ
  | scale c => {g | Scales c g}

/-- Constraint in the inverse direction. -/
noncomputable def rev : Mode → Mode
  | free => free
  | scale c => scale c⁻¹

/-- Allowed small displacements of a given point. -/
def region : Mode → V → Region
  | free, _ => none
  | scale _, x => some x.1

/-- Require preservation of the fibres for auxiliary shears. -/
def strict : Mode → Bool
  | free => false
  | scale _ => true

variable {m : Mode} {f g : Motion}

@[simp] theorem rev_rev (m : Mode) : m.rev.rev = m := by cases m <;> simp [rev]

@[simp] theorem rev_region (m : Mode) (x : V) : m.rev.region x = m.region x := by
  cases m <;> rfl

theorem self_mem (m : Mode) (x : V) : x ∈ (m.region x).carrier := by
  cases m
  · trivial
  · rfl

theorem rev_mem (h : f ∈ m.permits) : f⁻¹ ∈ m.rev.permits := by
  cases m
  · trivial
  · exact Scales.inv h

theorem mul_mem (h : f ∈ m.permits) (hg : m.strict = true → ∀ x, (g x).1 = x.1) :
    g * f ∈ m.permits := by
  cases m
  · trivial
  · exact fun x ↦ (hg rfl _).trans (h x)

theorem closed (m : Mode) : IsClosed m.permits := by
  cases m with
  | free => exact isClosed_univ
  | scale c =>
    have h (x : V) : Continuous fun f : Motion ↦ (f x).1 :=
      (Motion.continuous_apply continuous_id continuous_const).fst
    change IsClosed {f : Motion | ∀ x, (f x).1 = c.val * x.1}
    rw [Set.ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_eq (h x) continuous_const

end Mode

end TopologyByExample.VerticalBernstein
