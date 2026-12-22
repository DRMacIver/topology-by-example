/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderTwoLifts
import TopologyByExample.Theorems.PartialLiftFillings
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.PathComponentTorsion
import TopologyByExample.Theorems.SingularHomologyHurewicz
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.DendriteRecognition

/-!
# Integral homology under partial lifts

In each path component of an aspherical space the marked chains provide
an acyclic resolution. Partial lifts through a free group make every
cycle above degree one bound in its orbit complex. In degree one we use
the Hurewicz isomorphism and torsion-freeness of the abelianization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.LiftedGroups

open CWComplexes CWComplexes.CyclicChains

universe u

variable {X : Type u} [TopologicalSpace X] [AsphericalSpace X]

private theorem higher_of_equiv [PathConnectedSpace X] {G : Type u} [Group G]
    (x : X) (e : G ≃* FundamentalGroup X x) (hl : PartialLifts G) (n : ℕ) :
    Subsingleton (SingularHomology ℤ X (n + 2)) := by
  apply AveragedCones.of_marked_chains x e
  intro A _ _ d dd de h₀ hp π onto orbit proj
  obtain ⟨a₀, -⟩ := onto 0 (ContinuousMap.const _ x)
  have zero (c : SingularHomology ℤ X (n + 2)) : c = 0 := by
    let f := singularHomologySuccEquivConcrete ℤ X (n + 1)
    apply f.injective
    rw [map_zero]
    obtain ⟨w, hw⟩ := (concreteBSucc ℤ X (n + 1)).mkQ_surjective (f c)
    rw [← hw, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    obtain ⟨z, hz⟩ := project_surjective _ (onto (n + 2)) w.val
    have hc : concreteBoundary ℤ X (n + 1) w.val = 0 := w.property
    have hd : project (π (n + 1)) (d (n + 1) z) = 0 := by rw [← proj, hz, hc]
    obtain ⟨b, hb⟩ := hl.bounds A d dd de h₀ hp a₀ (π (n + 1)) (π (n + 2))
      (onto _) (orbit _) (orbit _) z hd
    rw [← proj, hz] at hb
    exact ⟨project (π (n + 3)) b, Subtype.ext hb⟩
  exact ⟨fun a b ↦ (zero a).trans (zero b).symm⟩

/-- A path connected aspherical space with partial lifts has trivial
integral singular homology above degree one. -/
theorem higher [PathPreconnectedSpace X] (hl : LiftedGroups X) (n : ℕ) :
    Subsingleton (SingularHomology ℤ X (n + 2)) := by
  cases isEmpty_or_nonempty X
  · exact isEmpty_singularHomology_subsingleton ℤ _
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  let x := Classical.arbitrary X
  exact higher_of_equiv x (MulEquiv.refl _) (hl x) n

/-- An aspherical space with partial lifts at every basepoint has
torsion-free integral homology in all degrees. -/
theorem torsionFree (hl : LiftedGroups X) : TorsionFreeHomologySpace X := by
  apply torsionFreeHomology_of_pathComponents
  intro x
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := asphericalSpace_pathComponent x
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  let e := (HighLeverage.fundamentalGroupPathComponentEquiv x).symm
  constructor
  rintro (_ | _ | n) z k hk hz
  · exact singularHomology_zero_torsionFree z k hk hz
  · let f := e.abelianizationCongr.trans (hurewiczH1 y)
    obtain ⟨a, ha⟩ := f.surjective (Multiplicative.ofAdd z)
    have h : a ^ k = 1 := by
      apply f.injective
      rw [map_pow, ha, map_one]
      exact hz
    rw [(hl x).abelianization a k hk h, map_one] at ha
    exact congrArg Multiplicative.toAdd ha.symm
  exact (higher_of_equiv y e (hl x) n).elim _ _

/-- Vanishing first homology suffices for acyclicity in the nonempty
path connected aspherical case. -/
theorem acyclic [PathPreconnectedSpace X] (hne : ¬IsEmpty X) [h : TrivialFirstHomologySpace X]
    (hl : LiftedGroups X) : AcyclicSpace X := by
  have : Nonempty X := not_isEmpty_iff.mp hne
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, ?_⟩
  rintro (_ | _ | n) hn
  · exact (Nat.not_succ_le_zero _ hn).elim
  · exact h.out
  exact hl.higher n

/-- Finite generation of the fundamental group suffices for finite generation
of total homology in the path connected aspherical case. -/
theorem fg [PathPreconnectedSpace X] [FinitelyGeneratedFundamentalGroupSpace X]
    (hl : LiftedGroups X) : FinitelyGeneratedHomologySpace X := by
  have fg (n : ℕ) [Subsingleton (SingularHomology ℤ X n)] :
      Module.Finite ℤ (SingularHomology ℤ X n) :=
    ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  refine ⟨⟨2, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [add_comm]
    exact hl.higher k
  · cases isEmpty_or_nonempty X
    · have := isEmpty_singularHomology_subsingleton (X := X) ℤ n
      exact fg _
    · have := PathPreconnectedSpace.pathConnectedSpace (X := X)
      match n with
      | 0 => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
      | 1 => exact PolishSpaces.fg_first_of_fg_pi
      | k + 2 =>
        have := hl.higher k
        exact fg _

end TopologyByExample.LiftedGroups
