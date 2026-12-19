/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.Basic
public import TopologyByExample.Forcing.Laver.LocalColors
public import TopologyByExample.Forcing.Examples.LaverModel
import all TopologyByExample.Forcing.Proper.Laver

/-!
# The Laver fusion orders as a uniform iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Equality of the three defining parameters determines a forcing poset. -/
theorem ForcingPoset.eq_of_data {N : Set ZFSet.{u}} [TransitiveModel N]
    {P Q : ForcingPoset N} (h : P.P = Q.P ∧ P.le = Q.le ∧ P.one = Q.one) : P = Q := by
  cases P
  cases Q
  obtain ⟨rfl, rfl, rfl⟩ := h
  rfl

/-- Bounded comparison of Laver conditions, uniform in the ambient model. -/
theorem exists_laverTreeTest :
    ∃ test : (ℕ → ZFSet.{u}) → Prop, PureDelta0 test ∧
      ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {n R T : ZFSet.{u}},
        R ∈ (laverPoset N).P → T ∈ (laverPoset N).P →
        (test (treeParams n R T) ↔ LaverLeAt N n R T) := by
  have hraw := (PureDelta0.subset.{u} 0 1).and
    (PureDelta0.bex 1 ((pureDelta0_isLaverStem 3 2 0).and
      ((pureDelta0_isLaverStem 3 1 0).and
        (PureDelta0.ball 2 ((pureDelta0_mem_keepNodes 5 4 3 1 6 0).imp
          (PureDelta0.mem 0 2))))))
  exact ⟨_, hraw, fun {_} [_] {_ _ _} hr ht ↦ laverLeAt_iff_pureDelta0 hr ht⟩

/-- Uniform fusion, narrowing and definability for the Laver iteration. -/
@[instance_reducible] def laverTreeIteration : TreeIteration.{u} := by
  exact {
    spec := laverIterSpec
    proper := laverIterSpec_allProper
    poset := laverPoset
    eval := fun M {_} hξ {_} hG ↦ ForcingPoset.eq_of_data (laverIterStageQ_eval M hξ hG)
    leAt := fun N [_] ↦ LaverLeAt N
    le h := laverPoset_le_iff.mpr ⟨h.1, h.2.1, h.2.2.1⟩
    refl h := LaverLeAt.refl (mem_laverP.mp h)
    test := exists_laverTreeTest.choose
    pure := exists_laverTreeTest.choose_spec.1
    test_iff := exists_laverTreeTest.choose_spec.2
    fusion hs hf hd := laver_fusion hs hf hd
    width := laverWidth
    narrow := fun {_} [_] {_ _} hT n hA ha hd {_} [_] D ↦
      laver_narrow_antichain (mem_laverP.mp hT) n hA ha hd D
  }

end TopologyByExample.Forcing
