/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Bundle
public import TopologyByExample.Spaces.PermutedPower.Cover
import all TopologyByExample.Theorems.CWTorus
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The universal covering over the reflected-base bundle

The action on the base and the independent actions on the seventeen
fibre factors use different subgroups of the product of the two
triangle groups. Both act on the same pair of hyperbolic planes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open SemidirectProduct

namespace TopologyByExample.TriangleGroups.Reflected

open PermutedPower (Universal contractible coordinates)

instance totalAction : MulAction TotalGroup Universal where
  smul g z := (g.right • z.1, fun i ↦ g.left i • z.2 ((ρ g.right)⁻¹ i))
  one_smul z := by
    change ((1 : Deck) • z.1, fun i ↦ (1 : Letters.Gamma) • z.2 ((ρ 1)⁻¹ i)) = z
    simp only [map_one, inv_one, Equiv.Perm.one_apply, one_smul]
  mul_smul g h z := by
    refine Prod.ext (mul_smul g.right h.right z.1) (funext fun i ↦ ?_)
    change (g.left i * φ g.right h.left i) • z.2 ((ρ (g.right * h.right))⁻¹ i) =
      g.left i • h.left ((ρ g.right)⁻¹ i) • z.2 ((ρ h.right)⁻¹ ((ρ g.right)⁻¹ i))
    rw [φ_apply, map_mul, mul_inv_rev, Equiv.Perm.mul_apply, mul_smul]

theorem totalAction_apply (g : TotalGroup) (z : Universal) :
    g • z = (g.right • z.1, fun i ↦ g.left i • z.2 ((ρ g.right)⁻¹ i)) := rfl

instance continuous_total : ContinuousConstSMul TotalGroup Universal :=
  ⟨fun g ↦ ((continuous_const_smul g.right).comp continuous_fst).prodMk
    (continuous_pi fun i ↦ (continuous_const_smul (g.left i)).comp
      ((continuous_apply ((ρ g.right)⁻¹ i)).comp continuous_snd))⟩

/-- Project the covering of each fibre factor, then descend by the base group. -/
def projectTotal (z : Universal) : Space := bundle (z.1, PairedPlanes.project ∘ z.2)

theorem covering : IsQuotientCoveringMap projectTotal TotalGroup := by
  refine FlatBundle.extensionCover base_cover (CWComplexes.pi_cover PairedPlanes.covering 17)
    inl (rightHom (φ := φ)) rightHom_surjective range_inl_eq_ker_rightHom ?_ ?_
  · intro g z
    exact Prod.ext rfl (funext fun i ↦ PairedPlanes.covering.map_smul (g.left i))
  intro a z
  rw [totalAction_apply, right_inl, left_inl, map_one, inv_one, one_smul]
  rfl

theorem universal : IsQuotientCoveringMap projectTotal TotalGroup ∧
    ContractibleSpace Universal ∧ Nonempty (Universal ≃ₜ (Fin 72 → ℝ)) :=
  ⟨covering, contractible, ⟨coordinates⟩⟩

theorem pathConnected : PathConnectedSpace Space := by
  have := contractible
  exact covering.surjective.pathConnectedSpace covering.continuous

theorem nonempty : Nonempty Space := pathConnected.nonempty

theorem connected : ConnectedSpace Space := by
  have := pathConnected
  infer_instance

theorem preconnected : PreconnectedSpace Space := connected.toPreconnectedSpace

theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover covering contractible

/-- The extension group identified with the fundamental group at an arbitrary point. -/
def fundamentalGroup (x : Space) : TotalGroup ≃* FundamentalGroup Space x :=
  (LabelCover.group_of_cover covering contractible x).some

assert_standard_axioms universal
assert_standard_axioms aspherical

end TopologyByExample.TriangleGroups.Reflected
