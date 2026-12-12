/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.CompactAbelianAction
public import TopologyByExample.Theorems.SharpOrbits

/-!
# Finiteness of compact homogeneous spaces with abelian homeomorphism group

In a compatible group structure, sharp transitivity forces inversion to be the
identity. Characters then take only the values 1 and −1, so a nontrivial character
disconnects the space. Sharp transitivity now gives discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.CompactAbelian

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private theorem disconnected_of_exponent_two [CommGroup X] [IsTopologicalGroup X]
    [Nontrivial X] (h : ∀ x : X, x⁻¹ = x) : ¬PreconnectedSpace X := by
  obtain ⟨x, hx⟩ := exists_ne (1 : X)
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact X x hx
  let f (z : X) := (χ z : ℂ)
  have hf : Continuous f := continuous_subtypeVal.comp χ.continuous
  have hf1 : f 1 = 1 := by simp [f]
  have hx1 : f x ≠ 1 := fun e ↦ hχ (Circle.coe_eq_one.mp e)
  have dichotomy (z : X) : f z = 1 ∨ f z = -1 := by
    apply sq_eq_one_iff.mp
    have hz : z ^ 2 = 1 := by simpa only [sq, h z] using inv_mul_cancel z
    exact congrArg (fun w : Circle ↦ (w : ℂ))
      ((map_pow χ z 2).symm.trans ((congrArg χ hz).trans (map_one χ)))
  have hc : IsClopen {z | f z = 1} := by
    refine ⟨isClosed_eq hf continuous_const, ?_⟩
    have he : {z | f z = 1} = {z | f z ≠ -1} := by
      ext z
      exact ⟨fun hz ↦ by change f z = 1 at hz; change f z ≠ -1; rw [hz]; norm_num,
        fun hz ↦ (dichotomy z).resolve_right hz⟩
    rw [he]
    exact isOpen_ne_fun hf continuous_const
  intro hconn
  rcases preconnectedSpace_iff_clopen.mp hconn _ hc with hempty | huniv
  · exact Set.ne_empty_iff_nonempty.mpr ⟨1, hf1⟩ hempty
  · exact hx1 (show x ∈ {z | f z = 1} from huniv.symm ▸ Set.mem_univ x)

/-- A compact Hausdorff uniquely homogeneous space admitting a compatible group
structure is discrete. -/
theorem compact_t2_uniquelyHomogeneous_admitsGroup_discrete [UniquelyHomogeneousSpace X]
    [AdmitsTopologicalGroupStructure X] : DiscreteTopology X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have hi : Homeomorph.inv X = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out 1 1).unique inv_one rfl
  have h (x : X) : x⁻¹ = x := DFunLike.congr_fun hi x
  rcases subsingleton_or_nontrivial X with _ | _
  · infer_instance
  have hc (x y : X) : x * y = y * x := by rw [← h (x * y), mul_inv_rev, h, h]
  let : CommGroup X := { g with mul_comm := hc }
  exact uniquelyHomogeneous_disconnected_discrete (disconnected_of_exponent_two h)

/-- A compact Hausdorff homogeneous space whose homeomorphism group is abelian
is finite. -/
theorem compact_t2_homogeneous_abelian_finite [HomogeneousSpace X]
    [AbelianHomeomorphismGroup X] : Finite X := by
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  have : AdmitsTopologicalGroupStructure X := compact_t2_homogeneous_abelian_admitsGroup
  have : DiscreteTopology X := compact_t2_uniquelyHomogeneous_admitsGroup_discrete
  exact discrete_uniquelyHomogeneous_finite

end TopologyByExample.HomeoGroups
