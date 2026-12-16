/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Slices.FiniteT0.BundlePart02

/-!
# Computing unfloored cardinal functions from a finite poset

For the upper set topology the isolated points are exactly the maximal elements.
The maximal point mask gives the density, π-weight and cellularity in one computation.
The minimal point mask counts the closed points and gives the Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

open Cardinals.Unfloored Cardinal

variable (c : Code)

/-- Weight counts the rows of a finite poset code. -/
theorem unfloored_weight : weight c.Space = c.n := by
  rw [weight_eq_mk, mk_fintype, card_space]

/-- Density counts the set bits of the maximal point mask. -/
theorem unfloored_density : density c.Space = popc c.n c.maxMask := by
  classical
  rw [density_eq_mk_isolated]
  simp only [FiniteT0.isOpen_singleton_iff_isMax]
  change #({x : c.Space // IsMax x}) = _
  rw [mk_fintype, Fintype.card_subtype, popc_eq_card_filter testBit_maxMask]

/-- π-weight counts the set bits of the maximal point mask. -/
theorem unfloored_piWeight : piWeight c.Space = popc c.n c.maxMask := by
  rw [piWeight_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens, unfloored_density]

/-- Cellularity counts the set bits of the maximal point mask. -/
theorem unfloored_cellularity : cellularity c.Space = popc c.n c.maxMask := by
  rw [cellularity_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens, unfloored_density]

/-- The Lindelöf degree counts the set bits of the minimal point mask. -/
theorem unfloored_lindelofDegree : lindelofDegree c.Space = popc c.n c.minMask := by
  classical
  rw [lindelofDegree_eq_mk_closed]
  simp only [FiniteT0.isClosed_singleton_iff_isMin]
  change #({x : c.Space // IsMin x}) = _
  rw [mk_fintype, Fintype.card_subtype, popc_eq_card_filter testBit_minMask]

/-- One minimal point with two incomparable points above it. -/
private def fork : Code := ⟨[1, 3, 5], by decide +kernel⟩

example : density fork.Space = 2 ∧ lindelofDegree fork.Space = 1 := by
  rw [unfloored_density, unfloored_lindelofDegree,
    show popc fork.n fork.maxMask = 2 by decide +kernel,
    show popc fork.n fork.minMask = 1 by decide +kernel, Nat.cast_ofNat, Nat.cast_one]
  exact ⟨rfl, rfl⟩

example : cellularity (⟨[], by decide⟩ : Code).Space = 0 := by
  rw [unfloored_cellularity, ← Nat.cast_zero (R := Cardinal)]
  exact congrArg Nat.cast (by decide +kernel)

end TopologyByExample.FinitePoset.Code
