/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Sizes
import Mathlib.Tactic

/-!
# Locally compact scattered spaces of successor height

A single construction gives the two requested spaces at successive pairs
of alephs. Take a topological sum of copies indexed by the smaller aleph.

Both consistency results are known: J. C. Martínez (Proc. Amer. Math. Soc. 115 (1992) 473–477)
forces spaces of height `κ⁺` and width `κ`, and P. Koepke and J. C. Martínez (J. Symbolic
Logic 60 (1995) 940–951) obtain them in `L`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TallLevels

open Set Filter Topology
open Cardinal hiding univ

open Forcing.TallOrder

theorem exists_tall {W : Cardinal.{0}} (hW : ℵ₀ ≤ W) {o : Ordinal.{0}}
    (ho : o = (Order.succ W).ord)
    (h : InModel (Set.univ : Set ZFSet.{0}) o.toZFSet) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
      #((univ \ iteratedDerivedSet (univ : Set X) 1 : Set X)) = W ∧
      (∀ α : Ordinal.{0}, #((iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X)) ≤ W) ∧
      iteratedDerivedSet (univ : Set X) o = ∅ ∧
      ∀ β < o, (iteratedDerivedSet (univ : Set X) β).Nonempty := by
  subst o
  obtain ⟨R⟩ := transfer h
  exact ⟨R.Pt W.out, inferInstance, inferInstance, inferInstance, inferInstance,
    System.Pt.size_isolated R hW, System.Pt.size_level R hW, System.Pt.empty_at_length _ _,
    fun _ ↦ System.Pt.nonempty_derivative R hW⟩

/-- TBE-OP-0180, the positive consistency direction. -/
theorem op0180 (h : Principle 0) :
    Opit2Ch01To17.BagariaLcsSpaceWidthAlephOneHeightOmegaTwoZfc := by
  obtain ⟨X, t, hl, hs, hd, _, hw, he⟩ := exists_tall (aleph0_le_aleph 1)
    (o := Ordinal.omega 2) (by rw [succ_aleph, ord_aleph, one_add_one_eq_two]) (by
      simpa [Principle] using h)
  exact ⟨X, t, hl, hs, hd, hw, he⟩

/-- TBE-OP-1676, the positive consistency direction. -/
theorem op1676 (h : Principle 1) :
    CardinalInvariantsAndPartitions.LcsSpaceAlephTwoIsolatedHeightOmegaThreeZfc := by
  obtain ⟨X, t, hl, hs, hd, hi, _, he⟩ := exists_tall (aleph0_le_aleph 2)
    (o := Ordinal.omega 3) (by rw [succ_aleph, ord_aleph]; norm_num) (by
      simpa [Principle] using h)
  exact ⟨X, t, hl, hs, hd, hi, he⟩

end TopologyByExample.OpenProblems.Resolved.TallLevels
