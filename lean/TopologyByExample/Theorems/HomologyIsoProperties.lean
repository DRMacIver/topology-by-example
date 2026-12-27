/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyIso
public import TopologyByExample.Theorems.SparseTwin029

/-!
# Homological properties of a homology equivalence

Transport vanishing, torsion freeness and finite-dimensional Euler
characteristics along the induced linear isomorphisms. The integral
degree-zero comparison also transports path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.HomologyIso

open CWComplexes

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {p : C(X, Y)}

/-- An integral homology equivalence preserves and reflects vanishing of first homology. -/
theorem trivialFirst_iff (h : HomologyIso ℤ p) :
    TrivialFirstHomologySpace X ↔ TrivialFirstHomologySpace Y := by
  constructor
  · intro hx
    have := hx.out
    exact ⟨(h.equiv 1).symm.toEquiv.subsingleton⟩
  · intro hy
    have := hy.out
    exact ⟨(h.equiv 1).toEquiv.subsingleton⟩

/-- Torsion is detected on either side of an integral homology equivalence. -/
theorem torsionFree_iff (h : HomologyIso ℤ p) :
    TorsionFreeHomologySpace X ↔ TorsionFreeHomologySpace Y := by
  constructor
  · intro hx
    refine ⟨fun n x k hk he ↦ (h.equiv n).symm.injective ?_⟩
    rw [map_zero]
    exact hx.out n _ k hk (by rw [← map_nsmul, he, map_zero])
  · intro hy
    refine ⟨fun n x k hk he ↦ (h.equiv n).injective ?_⟩
    rw [map_zero]
    exact hy.out n _ k hk (by rw [← map_nsmul, he, map_zero])

/-- Transfer of rational acyclicity including the path-connectedness condition. -/
theorem rational_iff (h : HomologyIso ℚ p) (b : HomologyIso ℤ p) :
    RationallyAcyclicSpace X ↔ RationallyAcyclicSpace Y := by
  constructor
  · intro hx
    refine ⟨b.pathConnected_iff.mp hx.pathConnected, fun n hn ↦ ?_⟩
    have := hx.vanish n hn
    exact (h.equiv n).symm.toEquiv.subsingleton
  · intro hy
    refine ⟨b.pathConnected_iff.mpr hy.pathConnected, fun n hn ↦ ?_⟩
    have := hy.vanish n hn
    exact (h.equiv n).toEquiv.subsingleton

/-- Transfer the Euler characteristic when total homology is finite over a field. -/
theorem hasEuler_iff {K : Type} [Field K] (h : HomologyIso K p) {z : ℤ} :
    HasEulerOver K X z ↔ HasEulerOver K Y z :=
  ⟨HasEulerOver.of_equiv fun n ↦ (h.equiv n).symm, HasEulerOver.of_equiv h.equiv⟩

end TopologyByExample.HomologyIso
