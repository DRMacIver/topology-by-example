/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsSpace
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.CantorCopiesPowers

/-!
# Countable iterations and compact subspaces of row powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

namespace MatchedRun

variable (C : MatchedRun) (J : Type) [Countable J]

/-- A countable power of a countable power is Lindelöf. -/
theorem powerful : PowerfullyLindelof (J → C.Space) := by
  have := C.power (ℕ × J)
  let e : (ℕ × J → C.Space) ≃ₜ (ℕ → J → C.Space) := Homeomorph.piCurry
  have : HereditarilyLindelofSpace (ℕ → J → C.Space) :=
    e.symm.isInducing.hereditarilyLindelofSpace
  exact inferInstanceAs (LindelofSpace (ℕ → J → C.Space))

/-- Each countably infinite power contains a copy of the Cantor set. -/
theorem cantor [Infinite J] : ContainsCantorSet (J → C.Space) := by
  have := C.uncountable
  let e : (J → C.Space) ≃ₜ (ℕ → C.Space) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ C.Space)
      (Classical.choice (Cardinal.eq.mp ((mk_eq_aleph0 J).trans mk_nat.symm)))
  apply (ContainsCantorSet.invariant e).mpr
  apply ContainsCantorSet.power_iff.mpr
  rw [← subsingleton_iff_indiscreteTopology, not_subsingleton_iff_nontrivial]
  infer_instance

end MatchedRun

/-- In contrast, finite powers of the diamond example have only countable
compact subsets. -/
theorem Construction.compact_sets (C : Construction) (J : Type) [Finite J] :
    CompactSetsCountable (J → C.Space) :=
  fun _ h ↦ C.compact_countable h.isCountablyCompact

end TopologyByExample.DiamondRows
