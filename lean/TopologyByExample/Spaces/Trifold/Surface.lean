/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Model
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.NormImage
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.RowsSaturated
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Packets

/-!
# The action on the last surface

Independence of the two labels provides the centralizer lifts
for twisted cochains. Relative perfectness of the last kernel
gives the two global vanishing conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters TriangleGroups.Dual Dual.Twisted
open Reflected (Deck left right σ)

attribute [local instance] Signature.infinite

/-- The regular surface used for the third coordinate. -/
def fibreSurface : Surface second where
  K := K
  corner := K_corner
  order := realizes.exact_order

theorem surface_conditions : Conditions fibreSurface.action where
  coinvariants := fun f h v ↦ fibreSurface.coinvariants relative f h v
  fixed m := fibreSurface.fixed_modulo m relative
  norms := fibreSurface.norm_image

theorem surface_independent : Independent right fibreSurface.action := by
  intro k hk g
  have hμ : μ g ∈ G := by rw [← range_label]; exact ⟨_, rfl⟩
  obtain ⟨y, hy, hσ⟩ := independent hμ (G.one_mem)
  let u : Deck := ⟨(1, y), (map_one first_realizes.hom).trans hσ.symm⟩
  have hu : left u = 1 := rfl
  refine ⟨u, ?_, ?_⟩
  · change u * k = k * u
    apply fibre.ext
    · rw [map_mul, map_mul, hu, one_mul, mul_one]
    rw [map_mul, map_mul, hk, mul_one, one_mul]
  have hm : y * g⁻¹ ∈ fibreSurface.K :=
    MonoidHom.mem_ker.mpr (by rw [map_mul, map_inv, hy, mul_inv_cancel])
  apply LinearMap.ext
  intro v
  have he := fibreSurface.action_ker _ hm (fibreSurface.action g v)
  rw [Twisted.act_mul, Twisted.act_inv] at he
  exact he

theorem surface_monodromy : Monodromy base three right fibreSurface.K where
  toFibre := fibreData
  difference g := by
    change three g * (two g)⁻¹ ∈ μ.ker
    rw [MonoidHom.mem_ker, map_mul, map_inv, two_three, mul_inv_cancel]

theorem surface_saturated (n) :
    Saturated (differential row (fibreSurface.action.comp right) n) :=
  rows_saturated diagram first_realizes.exact_order Reflected.realizes.exact_order finite_row
    Reflected.right_onto surface_independent surface_conditions n

assert_standard_axioms surface_saturated

end TopologyByExample.TriangleGroups.Trifold
