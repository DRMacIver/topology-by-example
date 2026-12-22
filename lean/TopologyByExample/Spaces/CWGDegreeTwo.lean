/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGDegree
public import TopologyByExample.Spaces.CWGCharts

/-!
# The degree of the projected transition map for G₂

The second unit of an octonion frame lies on the equator of the first sphere.
Identifying that equator with the sphere in the intersection of the two
orthogonal complements transfers the degree calculation to the two orbit maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGTwo

open CWGBundle Metric
open scoped RealInnerProductSpace

/-- The equator in the imaginary octonions is the sphere in the subspace of
octonions perpendicular to both 1 and the first chosen imaginary unit. -/
def equatorFive : six.Equator ≃ₜ S5 where
  toFun x := ⟨⟨x.val.val.val, x.val.val.property,
    Submodule.mem_orthogonal_singleton_iff_inner_right.mpr (six.equator_inner x)⟩,
    mem_sphere_zero_iff_norm.mpr (CWGDegree.unit_norm x)⟩
  invFun y := ⟨⟨⟨y.val.val, y.val.property.1⟩,
    Submodule.mem_orthogonal_singleton_iff_inner_right.mpr
      (show ⟪e1, y.val.val⟫ = 0 from
        Submodule.mem_orthogonal_singleton_iff_inner_right.mp y.val.property.2)⟩,
    mem_sphere_zero_iff_norm.mpr (CWGDegree.unit_norm y)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    have h : Continuous (fun x : six.Equator ↦ x.val.val.val) :=
      continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_subtypeVal)
    exact (h.subtype_mk _).subtype_mk _
  continuous_invFun := by
    have h : Continuous (fun y : S5 ↦ y.val.val) :=
      continuous_subtypeVal.comp continuous_subtypeVal
    exact ((h.subtype_mk _).subtype_mk _).subtype_mk _

/-- The equatorial change of trivialization followed by the second orbit map
induces twice a linear isomorphism on integral fifth homology. -/
theorem transition_degree :
    ∃ e : SingularHomology ℤ six.Equator 5 ≃ₗ[ℤ] SingularHomology ℤ S5 5,
      ∀ x, singularHomologyMap ℤ ((⟨five.proj, five.continuous_proj⟩ : C(H, S5)).comp
        six.transition) 5 x = (2 : ℤ) • e x := by
  let p : C(H, S5) := ⟨five.proj, five.continuous_proj⟩
  let q : C(six.H, six.Equator) := equatorFive.symm.toContinuousMap.comp p
  have hi (g : G) (x y : S6) : ⟪(g • x).val, (g • y).val⟫ = ⟪x.val, y.val⟫ :=
    (act6 g).inner_map_map x.val y.val
  obtain ⟨e, he⟩ := CWGDegree.transition_degree six hi finrank_V6
    (equatorFive.symm five.pole) q (fun _ ↦ rfl)
  let r := equatorFive.toContinuousMap
  have eq : p.comp six.transition = r.comp (q.comp six.transition) := rfl
  refine ⟨e.trans (homotopyEquivSingularHomologyEquiv ℤ equatorFive.toHomotopyEquiv 5),
    fun x ↦ ?_⟩
  rw [eq, ← CWGDegree.push_comp, he, map_zsmul]
  rfl

end TopologyByExample.CWGTwo
