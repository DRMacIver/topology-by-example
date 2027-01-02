/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Endpoints
public import TopologyByExample.Theorems.AlphaCp.Boolean
public import TopologyByExample.Theorems.AlphaTwoRamseyTargets
public import Mathlib.Tactic.TFAE

/-!
# Two levels of selection for pointwise function spaces

A nonconstant path in the target or strong zero-dimensionality of the
domain identifies both levels with intrinsic properties of the domain.
For ultrametrizable targets use the two levels for clopen sets instead.
In all three settings only the second gap is possible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Nontrivial Y]

/-- Under either hypothesis the first two properties are equivalent
to QN on the domain. The last three are equivalent to wQN and to
the Ramsey property for pointwise convergence. -/
theorem alpha_profile [MetrizableSpace Y]
    (h : ¬ TotallyPathDisconnectedSpace Y ∨ StronglyZeroDimensionalSpace X) :
    List.TFAE [Space .one (PointwiseFunctionSpace X Y), Space .half (PointwiseFunctionSpace X Y),
      QN X] ∧
    List.TFAE [Space .two (PointwiseFunctionSpace X Y), Space .three (PointwiseFunctionSpace X Y),
      Space .four (PointwiseFunctionSpace X Y), Ramsey (PointwiseFunctionSpace X Y), wQN X] := by
  constructor
  · tfae_have 1 → 2 := one_half
    tfae_have 2 → 3 := by
      intro ha
      rcases h with hp | hx
      · exact qn_of_half_path hp ha
      exact one_iff_qn.mp (one_of_strong (one_bool_of_half (Y := Y)))
    tfae_have 3 → 1 := one_of_qn
    tfae_finish
  tfae_have 1 → 2 := two_three
  tfae_have 2 → 3 := three_four
  tfae_have 4 ↔ 3 := ramsey_iff_four (h.imp (fun hp ↦ ⟨inferInstance, hp⟩)
    (fun hx ↦ Or.inl ⟨hx, inferInstance⟩))
  tfae_have 3 → 5 := by
    intro ha
    apply two_iff_wqn.mp
    rcases h with hp | hx
    · exact two_of_path hp
    exact two_of_strong (Y := Y)
  tfae_have 5 → 1 := two_of_wqn
  tfae_finish

/-- For ultrametrizable targets the same two tiers are read off
from Boolean-valued functions on the domain. -/
theorem ultra_profile (hy : UltrametrizableSpace Y) :
    List.TFAE [Space .one (PointwiseFunctionSpace X Y), Space .half (PointwiseFunctionSpace X Y),
      Space .one (PointwiseFunctionSpace X Bool)] ∧
    List.TFAE [Space .two (PointwiseFunctionSpace X Y), Space .three (PointwiseFunctionSpace X Y),
      Space .four (PointwiseFunctionSpace X Y), Ramsey (PointwiseFunctionSpace X Y),
      Space .two (PointwiseFunctionSpace X Bool)] := by
  constructor
  · tfae_have 1 → 2 := one_half
    tfae_have 2 → 3 := by
      intro ha
      have := (alpha_ultra hy .half).mp ha
      exact one_bool_of_half (Y := Bool)
    tfae_have 3 → 1 := (alpha_ultra hy .one).mpr
    tfae_finish
  tfae_have 1 → 2 := two_three
  tfae_have 2 → 3 := three_four
  tfae_have 4 ↔ 3 := ramsey_iff_four (.inr (.inr hy))
  tfae_have 3 → 5 := fun ha ↦ (alpha_ultra hy .two).mp (two_of_ultra_target hy ha)
  tfae_have 5 → 1 := (alpha_ultra hy .two).mpr
  tfae_finish

end TopologyByExample.PointwiseFunctionSpace
