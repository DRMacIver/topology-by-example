/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldBase
public import Mathlib.Topology.Covering.Quotient
import Mathlib.Analysis.Normed.Module.Ball.Action

/-!
# Real projective seven-space as an antipodal quotient

The free antipodal action gives a double cover by the seven-sphere.
Consequently the fundamental group is cyclic of order two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SevenProjective

open CWManifolds

local notation "S" => EuclSphere 7
local notation "G" => Multiplicative (ZMod 2)

/-- The antipodal action of the cyclic group of order two on the seven-sphere. -/
scoped instance : MulAction G S := antipodalAction 7

theorem action (g : G) (x : S) : g • x = if g.toAdd = 0 then x else -x := rfl

scoped instance : ContinuousConstSMul G S where
  continuous_const_smul g := by
    by_cases hg : g.toAdd = 0
    · simp only [action, hg, ite_true]
      exact continuous_id
    · simpa only [action, hg, ite_false] using (continuous_neg : Continuous fun x : S ↦ -x)

scoped instance : IsCancelSMul G S := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g x hx
  by_cases hg : g.toAdd = 0
  · exact Multiplicative.toAdd.injective hg
  rw [action, ite_eq_right hg] at hx
  exact (ne_neg_of_mem_unit_sphere ℝ x hx.symm).elim

/-- Real projective seven-space with the quotient topology. -/
abbrev Space := Quotient (MulAction.orbitRel G S)

/-- The antipodal quotient map. -/
def q : S → Space := Quotient.mk _

/-- The seven-sphere is a double cover of projective seven-space. -/
theorem cover : IsQuotientCoveringMap q G :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

theorem q_neg (x : S) : q (-x) = q x :=
  cover.map_smul (Multiplicative.ofAdd (1 : ZMod 2))

/-- Two representatives determine the same point exactly when they agree up to sign. -/
theorem q_eq (x y : S) : q x = q y ↔ x = y ∨ x = -y := by
  constructor
  · intro h
    obtain ⟨g, rfl⟩ := cover.apply_eq_iff_mem_orbit.mp h
    change g • y = y ∨ g • y = -y
    rw [action]
    split
    · exact .inl rfl
    · exact .inr rfl
  · rintro (rfl | rfl)
    · rfl
    · exact q_neg y

theorem compactSpace : CompactSpace Space := inferInstance

theorem pathConnectedSpace : PathConnectedSpace Space := by
  have : SimplyConnectedSpace S := euclSphere_simplyConnected 5
  exact cover.surjective.pathConnectedSpace cover.continuous

theorem nonempty : Nonempty Space := pathConnectedSpace.nonempty

/-- There is one cell in every dimension from zero through seven. -/
theorem cwComplexSpace : CWComplexSpace Space :=
  cwComplexSpace_of_antipodalQuotient q cover.continuous cover.surjective
    (fun x y ↦ (q_eq x y).trans (or_congr Iff.rfl Subtype.ext_iff))

/-- Every fundamental group is cyclic of order two. -/
theorem fundamentalGroup (x : Space) : Nonempty (FundamentalGroup Space x ≃* G) := by
  have : SimplyConnectedSpace S := euclSphere_simplyConnected 5
  obtain ⟨u, hu⟩ := cover.surjective x
  exact ⟨(cover.fundamentalGroupEquiv (x := x) ⟨u, hu⟩).trans MulOpposite.opMulEquiv.symm⟩

theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  have := pathConnectedSpace
  exact (pi1_zmod2_properties fundamentalGroup).2.2.1

theorem not_simplyConnected : ¬SimplyConnectedSpace Space := by
  have := pathConnectedSpace
  exact (pi1_zmod2_properties fundamentalGroup).1

end TopologyByExample.SevenProjective
