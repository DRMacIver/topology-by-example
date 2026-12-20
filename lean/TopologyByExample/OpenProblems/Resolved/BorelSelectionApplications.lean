/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.BorelSelection

/-!
# Consequences of Borel's conjecture for six catalogue statements

Each application has Borel's conjecture as an explicit hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open SelectionAndReals RecentProgress3Part2 SelectionPrinciples

/-- Agreement with the catalogue definition of strong measure zero. -/
theorem borelConjecture_iff :
    BorelConjecture ↔ ∀ X : Set ℝ, IsStrongMeasureZero X → X.Countable := Iff.rfl

/-- TBE-OP-0206 follows from Borel's conjecture. -/
theorem op0206_of_borelConjecture (h : BorelConjecture) :
    HurewiczRothbergerTimesRothbergerIsRothberger := by
  intro X Y hx _ hy
  exact (h.rothberger_product hx hy).2

/-- TBE-OP-0286 follows from Borel's conjecture. -/
theorem op0286_of_borelConjecture (h : BorelConjecture) :
    GammaSpaceTimesRothbergerIsRothberger := by
  intro X Y hx hy
  exact (h.rothberger_product (GerlitsNagy.rothberger hx) hy).2

/-- TBE-OP-0287 follows from Borel's conjecture. -/
theorem op0287_of_borelConjecture (h : BorelConjecture) :
    HurewiczAndRothbergerPreservedByProducts := by
  intro X Y _ hx _ hy
  obtain ⟨hh, hr⟩ := h.rothberger_product hx hy
  refine ⟨?_, hr⟩
  intro U hu
  obtain ⟨F, hs, hg⟩ := hh U (fun n ↦ (hu n).1) (fun n ↦ (hu n).2)
  exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hs n⟩, hg⟩

/-- Borel's conjecture implies the negation of TBE-OP-1061. -/
theorem not_op1061_of_borelConjecture (h : BorelConjecture) :
    ¬ GerlitsNagyMetrizableGammaSpaceCardP := by
  rintro ⟨X, t, hm, hx, he⟩
  exact (GerlitsNagy.cardinal_lt_pseudoIntersectionNumber hx h).ne he

/-- TBE-OP-1408 follows from Borel's conjecture. -/
theorem op1408_of_borelConjecture (h : BorelConjecture) :
    GerlitsNagyMetricSigmaPropertyImpliesGammaSpace := by
  intro X t _ hm hx
  exact GerlitsNagyDelta.gerlitsNagy_of_borelConjecture hx h

/-- TBE-OP-1409 follows from Borel's conjecture. -/
theorem op1409_of_borelConjecture (h : BorelConjecture) :
    GerlitsNagySigmaPropertyImpliesGammaSpace := by
  intro X t ht hx
  exact GerlitsNagyDelta.gerlitsNagy_of_borelConjecture hx h

end TopologyByExample.OpenProblems.Solutions
