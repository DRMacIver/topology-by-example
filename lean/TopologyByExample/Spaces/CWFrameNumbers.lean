/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameLift
public import TopologyByExample.Spaces.CWFrameChange
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# Homology and Euler characteristic of the four-square complex

The finite order has free integral homology of ranks three and four in
degrees two and four. McCord comparison preserves the integral lattice
in the rational second homology. In particular a continuous self-map
acts integrally in the basis supplied by the directions of the spheres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open ComplexPlane FinitePoset CWComplexes McCord Topology

/-- The finite realisation is compact. -/
theorem positive_compact : CompactSpace Positive := compactSpace_realization

/-- Chains give a finite simplicial decomposition. -/
theorem positive_cw : CWComplexSpace Positive := Realization.cwComplexSpace

/-- Simple connectivity passes from the order to its realisation. -/
theorem positive_simple : SimplyConnectedSpace Positive := by
  let g : WeakComparison (WithUpperSet P) P :=
    WeakComparison.ofHomeomorph Topology.IsUpperSet.WithUpperSetHomeomorph
  exact (Realization.weakComparison.simplyConnectedSpace_iff.trans
    g.simplyConnectedSpace_iff).mpr simpleP

attribute [local instance] positive_simple

/-- A simply connected complex is nonempty. -/
theorem positive_nonempty : Nonempty Positive := inferInstance

/-- In particular the complex is connected. -/
theorem positive_connected : PreconnectedSpace Positive := inferInstance

/-- One representative in each open simplex suffices. -/
theorem positive_orbits : FinitelyManyOrbitsSpace Positive :=
  SphereGadgets.realization_hasFiniteIsotopyReps.finitelyManyOrbits

/-- Identify the three independent coordinates in second homology. -/
def second (R : Type) [CommRing R] :
    SingularHomology R Positive 2 ≃ₗ[R] (Fin 3 → R) :=
  ((homologyP R 2).trans (secondP R)).trans (LinearEquiv.piCongrRight fun _ ↦ secondS R)

/-- The four product classes give the fourth homology group. -/
def fourth (R : Type) [CommRing R] :
    SingularHomology R Positive 4 ≃ₗ[R] (Fin 4 → R) :=
  (homologyP R 4).trans (fourthP R)

private theorem vanish (R : Type) [CommRing R] (n : ℕ) (h : 0 < n) (h₂ : n ≠ 2) (h₄ : n ≠ 4) :
    Subsingleton (SingularHomology R Positive n) := by
  have := vanishP R n h h₂ h₄
  exact (homologyP R n).toEquiv.subsingleton

/-- The integral homology is torsion-free. -/
theorem positive_free : TorsionFreeHomologySpace Positive := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  have aux {d : ℕ} (e : SingularHomology ℤ Positive n ≃ₗ[ℤ] (Fin d → ℤ)) : x = 0 := by
    apply e.injective
    rw [map_zero]
    funext i
    have he := congrArg (fun t ↦ e t i) hx
    simp only [map_nsmul, map_zero, Pi.smul_apply, Pi.zero_apply, nsmul_eq_mul] at he
    exact (mul_eq_zero.mp he).resolve_left (by exact_mod_cast hk)
  by_cases h₀ : n = 0
  · subst n
    let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := Positive)
    have h := congrArg e hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at h
    exact e.map_eq_zero_iff.mp ((mul_eq_zero.mp h).resolve_left (by exact_mod_cast hk))
  by_cases h₂ : n = 2
  · subst n
    exact aux (second ℤ)
  by_cases h₄ : n = 4
  · subst n
    exact aux (fourth ℤ)
  exact (vanish ℤ n (Nat.pos_of_ne_zero h₀) h₂ h₄).elim _ _

/-- The only nonzero traces are in even degrees. -/
theorem positive_number (f : C(Positive, Positive)) :
    Lefschetz.number f = 1 + tr f 2 + tr f 4 := by
  rw [Lefschetz.number_eq_sum f 4 (fun n hn ↦ vanish ℚ n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (4 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (vanish ℚ 1 (by decide) (by decide) (by decide)),
    trace_vanish f 3 (vanish ℚ 3 (by decide) (by decide) (by decide))]
  ring

/-- Four independent directions for the quadratic evaluations. -/
theorem rank_fourth : Module.finrank ℚ (SingularHomology ℚ Positive 4) = 4 := by
  rw [(fourth ℚ).finrank_eq, Module.finrank_pi, Fintype.card_fin]

/-- The alternating sum of ranks is eight. -/
theorem positive_id : Lefschetz.number (ContinuousMap.id Positive) = 8 := by
  have : Module.Finite ℚ (SingularHomology ℚ Positive 2) := Module.Finite.equiv (second ℚ).symm
  have : Module.Finite ℚ (SingularHomology ℚ Positive 4) := Module.Finite.equiv (fourth ℚ).symm
  rw [positive_number, tr, tr, singularHomologyMap_id, singularHomologyMap_id,
    ModuleCat.hom_id, ModuleCat.hom_id, LinearMap.trace_id, LinearMap.trace_id,
    rank_fourth, (second ℚ).finrank_eq, Module.finrank_pi, Fintype.card_fin]
  norm_num

/-- Nonzero Euler characteristic. -/
theorem positive_nonzero : ¬EulerCharacteristicZeroSpace Positive := by
  intro h
  have he := number_id_of_euler_zero h
  rw [positive_id] at he
  norm_num at he

/-- Fourth homology is nontrivial. -/
theorem positive_not_rational : ¬RationallyAcyclicSpace Positive := by
  intro h
  have := h.vanish 4 (by decide)
  have hd := rank_fourth
  rw [Module.finrank_zero_of_subsingleton] at hd
  contradiction

/-- Transport an endomorphism to the order model. -/
def action (R : Type) [CommRing R] (f : C(Positive, Positive)) :
    SingularHomology R P 2 →ₗ[R] SingularHomology R P 2 :=
  (homologyP R 2).toLinearMap.comp
    ((singularHomologyMap R f 2).hom.comp (homologyP R 2).symm.toLinearMap)

/-- A self-map preserves the lattice transported through McCord comparison. -/
theorem preserve (f : C(Positive, Positive)) (x : SingularHomology ℤ P 2) :
    toRat P (action ℤ f x) = action ℚ f (toRat P x) := by
  obtain ⟨y, rfl⟩ := (homologyP ℤ 2).surjective x
  have h (t : SingularHomology ℤ Positive 2) :
      toRat P (homologyP ℤ 2 t) = homologyP ℚ 2 (toRat Positive t) := by
    rw [homologyP_apply, homologyP_apply, toRat_map]
  simp only [action, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
    LinearEquiv.symm_apply_apply, h]
  rw [toRat_map]

end TopologyByExample.CWFrame
