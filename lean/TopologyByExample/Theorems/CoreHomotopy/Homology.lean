/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart12
public import TopologyByExample.Theorems.ProjectionEuler
import all TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.ProjectionNegative

/-!
# Integral homology and Euler characteristic of open wedges

The positive-degree groups split, and degree zero contributes a single
copy of the coefficient ring when the wedge is path connected. The upper
degree bound for finite total homology can be taken larger than both
bounds for the two pieces. The Euler characteristic loses one for the
point of intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open CWComplexes hiding HasEuler
open IndependentProjection

open Wedge Wedge.IsOpenWedge

variable {W : Type} [TopologicalSpace W] {A B : Set W} {p : W}

private theorem finite_succ (h : IsOpenWedge A B p) (R : Type) [CommRing R] (k : ℕ)
    [Module.Finite R (SingularHomology R A (k + 1))]
    [Module.Finite R (SingularHomology R B (k + 1))] :
    Module.Finite R (SingularHomology R W (k + 1)) :=
  Module.Finite.equiv (h.singularHomologyEquiv R k)

/-- A connected open wedge has finitely generated total integral homology
if and only if both summands do. -/
theorem fg_homology_iff [PathConnectedSpace W] (h : IsOpenWedge A B p) :
    FinitelyGeneratedHomologySpace W ↔
      FinitelyGeneratedHomologySpace A ∧ FinitelyGeneratedHomologySpace B := by
  refine ⟨fun hw ↦ ⟨retract_fg (incl A) h.retraction h.retraction_incl hw,
    retract_fg (incl B) h.symm.retraction h.symm.retraction_incl hw⟩, ?_⟩
  rintro ⟨ha, hb⟩
  obtain ⟨m, hm⟩ := ha.bounded
  obtain ⟨n, hn⟩ := hb.bounded
  refine ⟨⟨max m n + 1, ?_⟩, ?_⟩
  · rintro (_ | k) hk
    · omega
    have := hm (k + 1) (by omega)
    have := hn (k + 1) (by omega)
    exact (h.singularHomologyEquiv ℤ k).symm.toEquiv.subsingleton
  · rintro (_ | k)
    · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
    have := ha.fg (k + 1)
    have := hb.fg (k + 1)
    exact finite_succ h ℤ k

/-- Torsion in any degree comes exactly from torsion in the summands. -/
theorem tf_homology_iff [PathConnectedSpace W] [PathConnectedSpace A] [PathConnectedSpace B]
    (h : IsOpenWedge A B p) :
    TorsionFreeHomologySpace W ↔ TorsionFreeHomologySpace A ∧ TorsionFreeHomologySpace B :=
  FinitePoset.PerfectWedge.torsion h (Homeomorph.refl A) (Homeomorph.refl B)

/-- The first homology group vanishes exactly when it vanishes on both sides. -/
theorem first_iff (h : IsOpenWedge A B p) :
    TrivialFirstHomologySpace W ↔ TrivialFirstHomologySpace A ∧ TrivialFirstHomologySpace B := by
  refine ⟨fun hw ↦ ⟨retract_trivial (incl A) h.retraction h.retraction_incl hw,
    retract_trivial (incl B) h.symm.retraction h.symm.retraction_incl hw⟩, ?_⟩
  rintro ⟨ha, hb⟩
  have := ha.out
  have := hb.out
  exact ⟨(h.singularHomologyEquiv ℤ 0).symm.toEquiv.subsingleton⟩

/-- Reduced Euler characteristics add under an open wedge. -/
theorem euler_wedge (h : IsOpenWedge A B p) {m n : ℤ} (ha : HasEuler A m)
    (hb : HasEuler B n) : HasEuler W (m + n - 1) := by
  have hi : HasEulerOver ℚ (A ∩ B : Set W) 1 := by
    rw [h.inter_eq]
    have := contractible_acyclic (X := ({p} : Set W))
    have := acyclic_rationallyAcyclic (X := ({p} : Set W))
    exact HasEulerOver.of_acyclic
  exact hasEuler_iff_over_rat.mpr (HasEulerOver.union h.isOpen_left h.isOpen_right h.union_eq
    (hasEuler_iff_over_rat.mp ha) (hasEuler_iff_over_rat.mp hb) hi)

end TopologyByExample.CoreHomotopy
