/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.FixedRoot
public import TopologyByExample.Spaces.BranchHedgehog.Representatives
public import TopologyByExample.Spaces.BranchHedgehog.Cuts
import Mathlib.Tactic.FinCases

/-!
# Exactly three homeomorphism orbits

The root is the only point of uncountable character.
Among the remaining points the tips are distinguished from
the interior points by connectedness of their complements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

private def rep (i : Fin 3) :=
  if i = 0 then root else if i = 1 then arm [] middle else arm [] 1

private def orbit (i : Fin 3) : Quotient (homeoOrbitSetoid Space) :=
  Quotient.mk _ (rep i)

private theorem distinct {i j : Fin 3} (h : i < j) : orbit i ≠ orbit j := by
  intro he
  obtain ⟨e, hm⟩ := Quotient.exact he
  change e (rep i) = rep j at hm
  fin_cases i <;> fin_cases j <;> try exact absurd h (by decide)
  · have hh : e root = arm [] middle := by simpa [rep] using hm
    have hh' := congrArg (coord []) ((fixed_root e).symm.trans hh)
    exact middle_interior.1.ne (by simpa using hh')
  · have hh : e root = arm [] 1 := by simpa [rep] using hm
    simpa using congrArg (coord []) ((fixed_root e).symm.trans hh)
  have hh : e (arm [] middle) = arm [] 1 := by simpa [rep] using hm
  have hp := e.isPreconnected_preimage.mpr (tip_complement [])
  have ht : e ⁻¹' {arm [] 1} = {arm [] middle} := by rw [← hh]; ext; simp
  rw [preimage_compl, ht] at hp
  exact interior_cut [] middle_interior hp

private theorem onto : Surjective orbit := by
  intro q
  obtain ⟨x, rfl⟩ := Quotient.exists_rep q
  obtain ⟨s, hs, e, he⟩ := representatives x
  rcases hs with rfl | rfl | hs
  · exact ⟨0, Quotient.sound (show ∃ f : Space ≃ₜ Space, f (rep 0) = x from ⟨e, he⟩)⟩
  · refine ⟨2, Quotient.sound (show ∃ f : Space ≃ₜ Space, f (rep 2) = x from ⟨e, ?_⟩)⟩
    simpa [rep] using he
  obtain rfl := mem_singleton_iff.mp hs
  refine ⟨1, Quotient.sound (show ∃ f : Space ≃ₜ Space, f (rep 1) = x from ⟨e, ?_⟩)⟩
  simpa [rep] using he

theorem three_orbits : Nat.card (Quotient (homeoOrbitSetoid Space)) = 3 := by
  have hi : Injective orbit := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact (distinct h he).elim
    · exact h
    exact (distinct h he.symm).elim
  exact (Nat.card_congr (Equiv.ofBijective orbit ⟨hi, onto⟩).symm).trans (Nat.card_fin _)

end TopologyByExample.BranchHedgehog
