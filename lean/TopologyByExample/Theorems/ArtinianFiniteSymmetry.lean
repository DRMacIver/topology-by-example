/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.UpperBoundMaps
import Mathlib.Tactic.TypeStar

/-!
# Discrete and star orders among finite spaces

Use the finite order tests to identify the possible actions on a
completely normal semiregular space and on a space of dimension at most
one with a dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FinitePoset

variable {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X]

/-- Rigidity rules out branching in a semiregular finite forest. -/
theorem discrete_of_rigid [RigidSpace X] [CompletelyNormalSpace X] [SemiregularSpace X] :
    DiscreteTopology X := by
  classical
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  refine FiniteT0.discreteTopology_iff_le_eq.mpr fun a b hab ↦ ?_
  by_contra h
  obtain ⟨c, d, hcd, ht⟩ := exists_swap
    (FiniteT0.completelyNormalSpace_iff_comparable_below.mp inferInstance)
    (FiniteT0.semiregularSpace_iff_common_upper_bounds.mp inferInstance) (hab.lt_of_ne h)
  have he := rigidSpace_iff.mp (inferInstance : RigidSpace X) _ ht c
  rw [Equiv.swap_apply_left] at he
  exact hcd he.symm

/-- In a nonnormal finite T₀ space of dimension at most one with a
dispersion point the automorphisms act on at most two leaves. -/
theorem abelian_of_dispersion [hd : HasDispersionPoint X] [DimAtMostOneSpace X]
    (hn : ¬NormalSpace X) : AbelianHomeomorphismGroup X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  obtain ⟨p, hstar, h⟩ := HasDispersionPoint.exists_star hd
  have top (a : X) : a ≤ p := by
    rcases h with h | h
    · exact (hn (FiniteT0.normalSpace_iff_unique_minimum_below.mpr
        fun _ b c hb hc _ _ ↦ ((hb (h b)).trans (h c)).antisymm
          ((hc (h c)).trans (h b)))).elim
    exact h a
  have hmin (b : X) (hb : b ≠ p) : b ∈ minimalBelow p := by
    refine ⟨fun a hle ↦ ?_, top b⟩
    have ha : a ≠ p := fun e ↦ hb ((top b).antisymm (e ▸ hle))
    exact (hstar a b ha hb hle).ge
  have fix (f : Equiv.Perm X) (hf : PreservesOrder f) (x : X) (hx : x ∉ ({p} : Set X)ᶜ) :
      f x = x := by
    obtain rfl : x = p := not_not.mp hx
    exact (top _).antisymm (by simpa using (hf (f.symm x) x).mpr (top _))
  refine abelianHomeomorphismGroup_iff.mpr fun f g hf hg ↦
    perm_comm_of_three {p}ᶜ ?_ f g (fix f hf) (fix g hg)
  intro x hx y hy z hz
  by_contra! ne
  have h3 : ({x, y, z} : Set X).ncard = 3 :=
    ncard_eq_three.mpr ⟨x, y, z, ne.1, ne.2.1, ne.2.2, rfl⟩
  have hs : ({x, y, z} : Set X) ⊆ minimalBelow p :=
    insert_subset (hmin _ hx) (insert_subset (hmin _ hy) (singleton_subset_iff.mpr (hmin _ hz)))
  have hle := (ncard_le_ncard hs (toFinite _)).trans (dimAtMostOneSpace_iff.mp inferInstance p)
  omega

end TopologyByExample.FinitePoset
