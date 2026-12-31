/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.ColourCover
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# An obstruction to finite covering dimension

In a nonempty space of countable π-weight and finite covering
dimension every closed discrete set meets the closure of some
nonempty open set in only finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace ClosureTests

variable {X : Type*} [TopologicalSpace X]

private theorem finite_dense {m : ℕ} (V : Fin m → Set X)
    (ho : ∀ i, IsOpen (V i)) (hd : ∀ i, Dense (V i)) : Dense (⋂ i, V i) := by
  have all (s : Finset (Fin m)) : Dense (⋂ i ∈ s, V i) := by
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s _ ih =>
      rw [Finset.set_biInter_insert]
      exact (hd i).inter_of_isOpen_left ih (ho i)
  simpa using all Finset.univ

theorem ColourCover.obstruction [Nonempty X] {n : ℕ} (C : ColourCover X (Fin (n + 2))) :
    ¬ CoveringDimLe X n := by
  intro h
  obtain ⟨V, ho, hs, hc, hm⟩ := h _ C.U C.opened C.covers
  obtain ⟨x, hx⟩ := (finite_dense V ho (C.dense_shrinking ho hs hc)).nonempty
  have hall : {i : Fin (n + 2) | x ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ mem_iInter.mp hx i
  have := hm x
  rw [hall, ncard_univ, Nat.card_fin] at this
  omega

/-- The obstruction comes from finite open covers with an arbitrarily
large unavoidable intersection. -/
theorem dimension [Nonempty X] [CountablePiWeight X] {F : Set X}
    (hc : IsClosed F) (hd : IsDiscrete F) (h : Hits F) : ¬ FiniteDimensionalSpace X := by
  rintro ⟨n, hn⟩
  exact (cover hc hd h (Fin (n + 2))).some.obstruction hn

end ClosureTests

end TopologyByExample.LineBridges
