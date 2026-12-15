/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeDihedral.Rigid
public import TopologyByExample.Spaces.ConeDihedral.CompactOpen
public import TopologyByExample.Theorems.CountableSharpAction
public import TopologyByExample.Theorems.HomeomorphismGroupBoost

/-!
# Homeomorphism-group properties of the cone-dihedral space

The cone-dihedral space `Pt = ℤ × D∞` is uniquely homogeneous (its autohomeomorphisms are
exactly the left translations), compact, `T₁` and not Hausdorff. Its homeomorphism group is
isomorphic to `ℤ × D∞`: countable, nonabelian and not torsion. Inversion is not continuous in the
compact-open topology, and the space, being countable and not discrete, is not countable dense
homogeneous.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.ConeDihedral

/-- The cone-dihedral space is uniquely homogeneous: its autohomeomorphisms are the left
translations. -/
instance : UniquelyHomogeneousSpace Pt := by
  refine ⟨fun x y ↦ ⟨mulLeftHomeo (y * x⁻¹), by simp, fun h hh ↦ ?_⟩⟩
  rw [eq_mulLeftHomeo h]
  rw [eq_mulLeftHomeo h, mulLeftHomeo_apply] at hh
  rw [← hh, mul_inv_cancel_right]

instance : CountableHomeomorphismGroup Pt :=
  HomeoGroups.countable_uniquelyHomogeneous_countableHomeo

/-- The homeomorphism group of the cone-dihedral space is not abelian. -/
theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup Pt := by
  rintro ⟨h⟩
  have := congrArg Pt.d (DFunLike.congr_fun (h (mulLeftHomeo ca) (mulLeftHomeo cs)) 1)
  simp [ca, cs] at this

/-- Iterating left translation by `ct` from the identity. -/
theorem iterate_mul_ct (n : ℕ) : (mulLeftHomeo ct : Pt → Pt)^[n] 1 = ⟨n, rr 0⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    ext <;> simp [ct, add_comm]

/-- The homeomorphism group of the cone-dihedral space is not torsion. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup Pt := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hit⟩ := h (mulLeftHomeo ct)
  have := congrArg Pt.z ((iterate_mul_ct n).symm.trans (congrFun hit 1))
  simp at this
  omega

/-- The cone-dihedral space is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace Pt :=
  HomeoGroups.countable_not_discrete_not_cdh not_discreteTopology

/-- The cone-dihedral space has more than one point. -/
instance : Nontrivial Pt := ⟨⟨⟨0, 1⟩, ⟨1, 1⟩, by simp⟩⟩

end TopologyByExample.ConeDihedral
