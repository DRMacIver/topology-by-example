/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerSuspensionClasses
public import TopologyByExample.Spaces.CWPowerCup
public import TopologyByExample.Theorems.SparseTwin034

/-!
# Nonvanishing of the suspended square

The two open cones in a suspension are contractible, and their overlap retracts
onto the equator. Local primitives for a degree-three cocycle give a degree-two
class on the equator. The cup-one primitive identity identifies the corresponding
class for its square with the ordinary cup square of this degree-two class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.CWPower

variable {X : Type} [TopologicalSpace X]

/-- On a union of two contractible open sets, nonvanishing of the ordinary square
on the overlap implies nonvanishing of the suspended operation. -/
theorem sq_of_cover {U V : Set X} [ContractibleSpace U] [ContractibleSpace V]
    (hU : IsOpen U) (hV : IsOpen V) (hcov : U ∪ V = univ)
    (hs : ∀ b : Co (U ∩ V : Set X) 2, δ b = 0 → ¬Exact b → ¬Exact (square b))
    (a : Co X 3) (ha : δ a = 0) (hne : ¬Exact a) : ¬Exact (sq a) := by
  obtain ⟨b, hb⟩ := exact_contractible (pull (mvInclUToX U) a)
    (by rw [δ_pull, ha, pull_zero])
  obtain ⟨c, hc⟩ := exact_contractible (pull (mvInclVToX V) a)
    (by rw [δ_pull, ha, pull_zero])
  have he := overlap_eq hb hc
  have h := not_exact_overlap hU hV hcov ha hne hb hc
  intro hx
  apply hs _ (by rw [δ_add, he, co_add_self]) h
  have hp := exact_overlap hx (b := primitive b) (c := primitive c)
    (by rw [δ_primitive, hb, pull_sq]) (by rw [δ_primitive, hc, pull_sq])
  rw [pull_primitive, pull_primitive] at hp
  have hv := hp.add (primitive_diff _ _ he)
  rw [← add_assoc, co_add_self, zero_add] at hv
  exact hv

open CWSuspension in
/-- The degree-three square detects every nonzero class of the suspension whenever
the ordinary square detects every nonzero degree-two class of the base. -/
theorem suspension [Nonempty X] [CompactSpace X] [T2Space X]
    (hs : ∀ b : Co X 2, δ b = 0 → ¬Exact b → ¬Exact (square b))
    (a : Co (CWSuspension X) 3) (ha : δ a = 0) (hne : ¬Exact a) : ¬Exact (sq a) := by
  have := lower_contractible (X := X)
  have := upper_contractible (X := X)
  exact sq_of_cover (open_away 1) (open_away 0) cover
    (square_equiv middleEquiv.symm hs) a ha hne

/-- On this suspension the operation detects exactly the coboundaries. -/
theorem suspension_iff [Nonempty X] [CompactSpace X] [T2Space X]
    (hs : ∀ b : Co X 2, δ b = 0 → ¬Exact b → ¬Exact (square b))
    (a : Co (CWSuspension X) 3) (ha : δ a = 0) : Exact (sq a) ↔ Exact a := by
  constructor
  · intro h
    by_contra hne
    exact suspension hs a ha hne h
  · rintro ⟨b, rfl⟩
    exact ⟨primitive b, δ_primitive b⟩

end TopologyByExample.CWPower
