/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Ideal
public import TopologyByExample.Forcing.Cichon.InternalNull.Projection

/-!
# The null ideal of a transitive model

The codes are sequences of clopens with summable measures. A set is null
when all of its Cantor points lie in the limsup of a single sequence
belonging to the model. Test this on the Baire space of the model using
the surjection which remembers the nonzero coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter

open ZFSet Cichon

/-- A real test for membership in a coded null set. -/
def NullTest (c x : ℕ → ℕ) : Prop := Visits c (bits x)

/-- A null subset of the internal Cantor space. -/
def NullIn (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u}) : Prop :=
  S ⊆ cantorRealsIn N ∧ ∃ c, Inside N c ∧ ∀ a ∈ S, Visits c (sequence a)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {p : ZFSet.{u}}

theorem CantorMap.fibres (h : CantorMap N p) : Internal.OnFibres N NullTest p := by
  intro c _ f hf g hg he x y hx hy
  rw [NullTest, NullTest, hx.bits_eq, hy.bits_eq, (h.zeros f hf).eq, (h.zeros g hg).eq, he]

theorem CantorMap.projected (h : CantorMap N p) :
    ProjectedIn N NullTest (cantorRealsIn N) p = NullIn N := by
  funext S
  apply propext
  constructor
  · rintro ⟨hS, c, hi, hc⟩
    refine ⟨hS, c, hi, fun a ha => ?_⟩
    obtain ⟨f, hf, hfa⟩ := h.surj.2 a (hS ha)
    have he := apply_eq_of_mem (isFunction_of_isFunc h.surj.1) hfa
    obtain ⟨x, _, hx⟩ := readsReal_inside hf
    have ht := hc f hf (he.symm ▸ ha) x hx
    rwa [NullTest, hx.bits_eq, (h.zeros f hf).eq, he] at ht
  · rintro ⟨hS, c, hi, hc⟩
    refine ⟨hS, c, hi, fun f hf ha x hx => ?_⟩
    rw [NullTest, hx.bits_eq, (h.zeros f hf).eq]
    exact hc _ ha

/-- Every interpreted graph of the test gives a presentation on Cantor space. -/
theorem CantorMap.presentation (h : CantorMap N p) (hi : Internal N NullTest) :
    Presentation N NullTest (cantorRealsIn N) p (hi.projected p) (NullIn N) := by
  rw [← h.projected]
  exact hi.project cantorRealsIn_mem h.mem h.surj h.fibres

end TopologyByExample.Forcing.Reflection
