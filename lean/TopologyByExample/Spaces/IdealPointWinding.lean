/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRound
public import TopologyByExample.Theorems.SparseCubeGenerators

/-!
# The fundamental group of the circle-valued example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- The usual integer invariant for a loop in the circle. -/
def winding : FundamentalGroup Round 0 ≃* Multiplicative ℤ :=
  (Circle.nonempty_fundamentalGroup_mulEquiv_int 1).some

theorem round_not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace (Cp Round) := by
  have := domain_uncountable
  have : Nontrivial (FundamentalGroup Round 0) := winding.toEquiv.surjective.nontrivial
  exact (family.functionModel Round).not_fg

/-- Up to isomorphism, the fundamental group is the group of all
countably supported tuples of integers on the whole domain. -/
theorem round_group (x : Cp Round) :
    ∃ f : FundamentalGroup (Cp Round) x →* (family.Domain → Multiplicative ℤ),
      Injective f ∧ range f = {a | (mulSupport a).Countable} := by
  let M := family.functionModel Round
  obtain ⟨z, hz⟩ := M.origin
  have := round_path
  have := M.path_connected
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x z
  let u : (family.Domain → FundamentalGroup Round 0) ≃* (family.Domain → Multiplicative ℤ) :=
    MulEquiv.piCongrRight fun _ ↦ winding
  have hu (a) : mulSupport (u a) = mulSupport a := by
    ext i
    change winding (a i) ≠ 1 ↔ a i ≠ 1
    rw [map_ne_one_iff winding winding.injective]
  refine ⟨u.toMonoidHom.comp ((M.projection hz).comp e.toMonoidHom),
    u.injective.comp ((M.projection_injective hz).comp e.injective), ?_⟩
  ext a
  constructor
  · rintro ⟨b, rfl⟩
    change (mulSupport (u (M.projection hz (e b)))).Countable
    rw [hu]
    exact M.projection_small hz _
  intro ha
  have h : (mulSupport (u.symm a)).Countable := by
    rw [← hu, u.apply_symm_apply]
    exact ha
  obtain ⟨b, hb⟩ := M.lift_projection hz _ h
  exact ⟨e.symm b, by
    change u (M.projection hz (e (e.symm b))) = a
    rw [e.apply_symm_apply, hb, u.apply_symm_apply]⟩

end Ranked

end TopologyByExample.IdealPoint
