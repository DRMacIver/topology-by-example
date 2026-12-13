/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastFan
public import TopologyByExample.Wip.FiniteT0FastDoubleRows
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Pinning the free involution on the Higman double

The nonidentity automorphism moves every point. One or two tips above a
largest principal ideal force every original point to be fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.HigmanDouble

theorem pinned (x : w000.Space) : Fan.Pinned x := by
  intro e he hx
  rcases alternatives e he with h | h
  · exact h
  obtain ⟨m, move⟩ := freeMark
  have eq : m.e x = x := Code.Space.ext ((move x).trans ((h x).symm.trans (congrArg _ hx)))
  exact (Bool.false_ne_true ((m.fixed x).mp eq)).elim

/-- Attach tips to the first maximum with a largest ideal. -/
def tips (k : ℕ) (hk : k = 1 ∨ k = 2 ∨ k = 3) : Certified (Fan.word 1686118528 k) :=
  let p := FixedWedge.choosePoint witnessModel rfl
  ⟨Fan.model witnessModel.model p.point k, by
    unfold Model.Realises
    rw [← Fan.word_eq _ _ hk]
    exact Fan.agrees witnessModel.correct (fun _ ↦ pinned _) rfl rfl rfl p.spec.1 p.spec.2.1 hk⟩

/-- A rigid order of 191 points. -/
def singleModel : Certified 1687167168 := tips 1 (by decide)

/-- Two interchangeable tips on 190 fixed points. -/
def pairModel : Certified 1687167104 := tips 2 (by decide)

theorem single : wordRow32 1687167168 ∈ realisedRows := singleModel.mem
theorem pair : wordRow32 1687167104 ∈ realisedRows := pairModel.mem

assert_standard_axioms single
assert_standard_axioms pair

end TopologyByExample.FinitePoset.DoubleCylinder.HigmanDouble
