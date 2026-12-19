/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.CWSphereGadgets
public import TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Spaces.CWFreeCrossModel
public import TopologyByExample.Spaces.CWHigmanDoubleSymmetry

/-!
# An aspherical finite complex with the homology of a three-sphere and a free involution

The two strips over the rim of the cylinder on the twisted diagonal of the
Higman square have a common torus. Realizing the chains in their union
preserves asphericity and homology. The exchange of factors on each strip
acts freely, since every pair has at least one coordinate on the rim.

The calculation of Euler characteristic is adapted from `FiniteT0FastHigmanSphere`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CWFreeCross

open FinitePoset FinitePoset.HigmanAspherical CWComplexes

/-- Index the vertices of the order complex by a finite type. -/
local instance : Fintype ↥FreeRim.unionSpace := Fintype.ofFinite _

/-- The CW realization of the two strips. -/
abbrev Space : Type := McCord.Realization ↥FreeRim.unionSpace

private def comparison : WeakComparison Space (WithUpperSet ↥FreeRim.unionSpace) :=
  McCord.Realization.weakComparison

private def upper : WeakComparison (WithUpperSet ↥FreeRim.unionSpace) ↥FreeRim.unionSpace :=
  WeakComparison.ofHomeomorph IsUpperSet.WithUpperSetHomeomorph

/-- Each open simplex is a cell. -/
theorem cw : CWComplexSpace Space := McCord.Realization.cwComplexSpace

/-- Finitely many closed simplices cover the complex. -/
theorem compact : CompactSpace Space := McCord.compactSpace_realization

/-- Both strips are path connected and share a torus. -/
theorem pathConnected : PathConnectedSpace Space :=
  (comparison.pathConnectedSpace_iff.trans upper.pathConnectedSpace_iff).mpr FreeRim.pathConnected

/-- Asphericity of the strip union transfers along the McCord comparison. -/
theorem asph : AsphericalSpace Space :=
  (comparison.asphericalSpace_iff.trans upper.asphericalSpace_iff).mpr FreeRim.asph

/-- McCord's comparison transfers the third homology group and the vanishing
in other positive degrees. -/
theorem groups {R : Type} [CommRing R] [IsNoetherianRing R]
    (hz : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R FreeRim.Model n)) :
    Nonempty (SingularHomology R Space 3 ≃ₗ[R] R) ∧
    ∀ n, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology R Space n) := by
  obtain ⟨⟨e⟩, vanish⟩ := FreeRim.homology hz
  let f (n : ℕ) := (comparison.homologyEquiv R n).trans (upper.homologyEquiv R n)
  refine ⟨⟨(f 3).trans e⟩, fun n hn h ↦ ?_⟩
  have := vanish n hn h
  exact (f n).toEquiv.subsingleton

attribute [local instance] cw compact pathConnected asph

/-- In particular the first integral homology is zero. -/
theorem trivialFirst : TrivialFirstHomologySpace Space :=
  ⟨(groups FreeRim.acyclic.vanish).2 1 le_rfl (by decide)⟩

/-- The integral homology groups are all free abelian. -/
theorem homology : TorsionFreeHomologySpace Space := by
  obtain ⟨⟨e⟩, hv⟩ := groups FreeRim.acyclic.vanish
  refine ⟨fun n x k hk hx ↦ ?_⟩
  have aux (f : SingularHomology ℤ Space n ≃ₗ[ℤ] ℤ) : x = 0 := by
    apply f.injective
    have hf := congrArg f hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hf
    exact ((mul_eq_zero.mp hf).resolve_left (by exact_mod_cast hk)).trans (map_zero f).symm
  by_cases hn : n = 0
  · subst n
    exact aux (pathConnectedSingularHomologyZeroEquiv ℤ)
  by_cases ht : n = 3
  · subst n
    exact aux e
  exact (hv n (by omega) ht).elim _ _

/-- The two nonzero rational Betti numbers are one in degrees zero and three. -/
theorem euler : EulerCharacteristicZeroSpace Space := by
  have := FreeRim.acyclic
  have hq : RationallyAcyclicSpace FreeRim.Model := acyclic_rationallyAcyclic
  obtain ⟨⟨e⟩, hv⟩ := groups hq.vanish
  let e₀ := pathConnectedSingularHomologyZeroEquiv (X := Space) ℚ
  refine ⟨4, fun n hn ↦ hv n (by omega) (by omega), ?_, ?_⟩
  · intro n
    by_cases hn : n = 0
    · subst n
      exact Module.Finite.equiv e₀.symm
    by_cases ht : n = 3
    · subst n
      exact Module.Finite.equiv e.symm
    have : Subsingleton (SingularHomology ℚ Space n) := hv n (by omega) ht
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  · have h₃ : Module.finrank ℚ (SingularHomology ℚ Space 3) = 1 :=
      e.finrank_eq.trans (Module.finrank_self ℚ)
    have h₁ : Subsingleton (SingularHomology ℚ Space 1) := hv 1 le_rfl (by decide)
    have h₂ : Subsingleton (SingularHomology ℚ Space 2) := hv 2 (by decide) (by decide)
    have h₀ := e₀.finrank_eq.trans (Module.finrank_self ℚ)
    norm_num [Finset.sum_range_succ, h₀, h₃, Module.finrank_zero_of_subsingleton]

/-- Rational acyclicity is incompatible with Euler characteristic zero. -/
theorem notRational : ¬RationallyAcyclicSpace Space :=
  fun _ ↦ rationallyAcyclic_not_eulerCharacteristicZero euler

/-- Asphericity and compactness rule out torsion in the fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  cw_compact_connected_aspherical_torsionFree

private theorem notSimple : ¬SimplyConnectedSpace Space := by
  intro h
  have : AcyclicSpace Space := cw_compact_simplyConnected_aspherical_acyclic
  exact notRational acyclic_rationallyAcyclic

/-- A finite torsion-free fundamental group would vanish. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  have := torsionFree
  exact notSimple pathConnected_finite_torsionFree_simplyConnected

/-- An abelian fundamental group would coincide with its trivial abelianization. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := by
  intro h
  have := trivialFirst
  exact notSimple pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected

/-- One point per open simplex gives finitely many representatives up to isotopy. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  SphereGadgets.realization_hasFiniteIsotopyReps

/-- Each isotopy class of points lies in one homeomorphism orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := reps.finitelyManyOrbits

/-- No nonempty chain can be invariant under this order involution. -/
theorem exists_free :
    ∃ e : Space ≃ₜ Space, (∀ z, e (e z) = z) ∧ ∀ z, e z ≠ z := by
  obtain ⟨ho, hf, hs⟩ := FreeRim.rotation_spec
  exact CWHigmanDouble.free_realization FreeRim.rotation hs ho hf

/-- The involution induced by exchanging the two Higman factors of each cylinder. -/
def free : Space ≃ₜ Space := exists_free.choose

/-- The involution moves every point. -/
theorem free_ne (z : Space) : free z ≠ z := exists_free.choose_spec.2 z

/-- The involution has square the identity. -/
theorem free_twice (z : Space) : free (free z) = z := exists_free.choose_spec.1 z

/-- The free involution gives a second point for every point in the complex. -/
theorem nontrivial : Nontrivial Space :=
  let z := Classical.arbitrary Space
  ⟨free z, z, free_ne z⟩

/-- The complex fails the homeomorphism fixed-point property. -/
theorem noHfpp : ¬HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨z, hz⟩ := h.out free
  exact free_ne z hz

end TopologyByExample.CWFreeCross
