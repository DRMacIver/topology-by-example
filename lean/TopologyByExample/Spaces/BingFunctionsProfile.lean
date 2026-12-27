/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsReindex
public import TopologyByExample.Spaces.BingFunctionsShift
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Invariants of the finite-range function spaces

An infinite label set splits into two equal parts. Swapping the parts
and translating the functions gives a homeomorphism without fixed
points, although every deformation of the identity has stationary
points when the label set is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

open Cardinal

variable {A : Type*}

instance : Nontrivial (Space A) := by
  refine ⟨binary ∅, binary univ, fun he => ?_⟩
  have h := congrArg (fun x => coord x (∅ : Set A)) he
  simp at h

/-- Noncontractibility follows from the classification of maps. -/
theorem not_contractible_uncountable [Uncountable A] : ¬ContractibleSpace (Space A) :=
  fun h => not_countable (contractible_iff.mp h)

/-- A fixed-point-free homeomorphism exists for every infinite label set. -/
theorem not_homeomorphismFixedPoint_infinite [Infinite A] :
    ¬HomeomorphismFixedPointProperty (Space A) := by
  have he : #(A × Bool) = #A := by
    rw [mk_prod, lift_uzero, mk_bool, lift_ofNat]
    exact Cardinal.mul_eq_left (aleph0_le_mk A)
      ((natCast_le_aleph0 (n := 2)).trans (aleph0_le_mk A)) two_ne_zero
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact fun h => not_homeomorphismFixedPoint (A := A)
    ((Homeomorph.homeomorphismFixedPointProperty_iff (reindexEquiv e)).mpr h)

end TopologyByExample.BingFunctions
