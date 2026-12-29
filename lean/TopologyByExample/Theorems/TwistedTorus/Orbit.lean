/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Plane
public import TopologyByExample.Theorems.TwistedTorus.Deck
public import Mathlib.Topology.Covering.Quotient

/-!
# The quotient of the product with a hyperplane

On the first factor act by the original group, and on the second by
the permutation representation followed by the integral translation.
The orbit space is the associated torus bundle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Topology Set

variable {Γ ι U : Type*} [Group Γ] [Fintype ι] [MulAction Γ U]
  (ρ : Γ →* Equiv.Perm ι)

/-- The diagonal affine action on the covering product. -/
instance affineAction : MulAction (Deck ρ) (U × Plane ι) where
  smul g x := (g.right • x.1, embed g.left.toAdd + permute (ρ g.right) x.2)
  one_smul x := by
    change ((1 : Γ) • x.1, embed 0 + permute (ρ 1) x.2) = x
    rw [map_one, permute_one, map_zero, zero_add, one_smul]
  mul_smul g h x := by
    refine Prod.ext (mul_smul g.right h.right x.1) ?_
    change embed (g * h).left.toAdd + permute (ρ (g.right * h.right)) x.2 =
      embed g.left.toAdd + permute (ρ g.right)
        (embed h.left.toAdd + permute (ρ h.right) x.2)
    rw [mul_translation, map_add, map_mul, permute_mul, embed_permute, map_add, add_assoc]

theorem affine_smul (g : Deck ρ) (x : U × Plane ι) :
    g • x = (g.right • x.1, embed g.left.toAdd + permute (ρ g.right) x.2) := rfl

/-- The torus bundle, as an orbit space. -/
abbrev Bundle (U : Type*) [MulAction Γ U] :=
  MulAction.orbitRel.Quotient (Deck ρ) (U × Plane ι)

/-- The projection to the bundle. -/
def q : U × Plane ι → Bundle ρ U := Quotient.mk _

theorem q_eq {x y : U × Plane ι} :
    q ρ x = q ρ y ↔ ∃ g : Deck ρ, g • y = x := Quotient.eq

theorem q_smul (g : Deck ρ) (x : U × Plane ι) : q ρ (g • x) = q ρ x :=
  (q_eq ρ).mpr ⟨g, rfl⟩

theorem q_surjective : Function.Surjective (q ρ (U := U)) := Quotient.mk_surjective

variable [TopologicalSpace U]

theorem q_quotient : IsQuotientMap (q ρ (U := U)) := isQuotientMap_quotient_mk'

theorem q_continuous : Continuous (q ρ (U := U)) := (q_quotient ρ).continuous

theorem continuous_affine [ContinuousConstSMul Γ U] (g : Deck ρ) :
    Continuous (fun x : U × Plane ι ↦ g • x) := by
  have hp : Continuous (permute (R := ℝ) (ρ g.right)) :=
    (permute (R := ℝ) (ρ g.right)).toContinuousLinearEquiv.continuous
  exact (continuous_fst.const_smul g.right).prodMk
    (continuous_const.add (hp.comp continuous_snd))

end TopologyByExample.TwistedTorus
