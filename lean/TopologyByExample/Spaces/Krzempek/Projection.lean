/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Pair
public import TopologyByExample.Spaces.Krzempek.Continuum
public import Mathlib.Data.Set.Card

/-!
# A two-to-one continuous map on an indecomposable arc-like continuum

This is a variant of Example 2 in J. Krzempek, *An exactly two-to-one map
from an indecomposable chainable continuum*, Bull. Polish Acad. Sci. Math.
52 (2004), 335–339. Here the bonding map has three full branches and
reflection exchanges the ends. The row and the pairing on its interior
are built explicitly from inverse limits of odd cosine folds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

/-- The image space with its product subspace topology. -/
abbrev Target := ↥(range signal)

instance : CompactSpace Target := isCompact_iff_compactSpace.mp (isCompact_range continuous_signal)

instance : ConnectedSpace Target :=
  isConnected_iff_connectedSpace.mp (isConnected_range continuous_signal)

/-- The continuous two-to-one map from the tripled row onto its image. -/
def projection : C(Space, Target) :=
  ⟨rangeFactorization signal, continuous_signal.subtype_mk _⟩

theorem projection_surjective : Surjective projection := by
  rintro ⟨_, z, rfl⟩
  exact ⟨z, rfl⟩

instance : Nontrivial Target := by
  let c : Code := fun _ ↦ 0
  refine ⟨projection (pack (slot 0 one, c)), projection (pack (left, c)), fun he ↦ ?_⟩
  have hw := signal_weight (show signal (pack (slot 0 one, c)) = signal (pack (left, c)) from
    congrArg Subtype.val he)
  rcases weight_eq_zero.mp (hw.trans (weight_eq_zero.mpr (.inl rfl))) with h | h
  · exact zero_ne_one_block (congrArg (fun x : Row ↦ x.val 0) h.symm)
  · exact zero_ne_one_block (congrArg (fun x : Row ↦ x.val 1) h)

theorem fibre_pair (y : Target) :
    ∃ z w : Space, z ≠ w ∧ projection ⁻¹' {y} = {z, w} := by
  obtain ⟨z, rfl⟩ := projection_surjective y
  obtain ⟨w, h, he⟩ := exists_pair z
  refine ⟨z, w, h.symm, Set.ext fun u ↦ ?_⟩
  change projection u = projection z ↔ u = z ∨ u = w
  rw [Subtype.ext_iff]
  exact he u

theorem exactly_two_to_one (y : Target) :
    (projection ⁻¹' {y}).Finite ∧ (projection ⁻¹' {y}).ncard = 2 := by
  obtain ⟨z, w, h, he⟩ := fibre_pair y
  rw [he]
  exact ⟨Set.finite_singleton w |>.insert z, Set.ncard_pair h⟩

end TopologyByExample.Krzempek
