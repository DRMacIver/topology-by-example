/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowOrder
public import TopologyByExample.OpenProblems.Resolved.BlowTube
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Spaces.CWFreeCrossMV
import TopologyByExample.Theorems.HomologyLocalization
import all TopologyByExample.Spaces.CWTubeMV

/-!
# Rational homology of the space of disjoint face pairs

If the faces of a complex have the rational homology of a point then so do the faces of the
Alexander dual. By Mayer–Vietoris the space of disjoint face pairs then has the rational
homology of a sphere.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology TopologyByExample.McCord TopologyByExample.CWTube

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

variable {V : Type} [Fintype V] (K : Complex V)

theorem torsional_iff_faces [LinearOrder V] : Torsional (Dual.simplices K) ↔
    RationallyAcyclicSpace (Realization (Faces K)) :=
  (torsional_iff_flags K).trans
    ((torsional_flags_iff (Faces K)).trans
      Realization.weakComparison.rationallyAcyclicSpace_iff.symm)

/-- The Alexander dual of a rationally acyclic complex is rationally acyclic. -/
theorem rational_dual [Nonempty V] (h : RationallyAcyclicSpace (Realization (Faces K))) :
    RationallyAcyclicSpace (Realization (Faces K.dual)) := by
  let : LinearOrder V := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  exact (torsional_iff_faces K.dual).mp (torsional_dual K ((torsional_iff_faces K).mpr h))

private theorem vanish_first (h : RationallyAcyclicSpace (Realization (Faces K))) (n : ℕ) :
    Subsingleton (SingularHomology ℚ (MV.U K) (n + 1)) := by
  have := h.vanish (n + 1) (by omega)
  exact (CWComplexes.rationalHomologyEquivOfIntegral n (MV.equivU K (n + 1))).toEquiv.subsingleton

private theorem vanish_second (h : RationallyAcyclicSpace (Realization (Faces K.dual))) (n : ℕ) :
    Subsingleton (SingularHomology ℚ (MV.W K) (n + 1)) := by
  have := h.vanish (n + 1) (by omega)
  exact (CWComplexes.rationalHomologyEquivOfIntegral n (MV.equivW K (n + 1))).toEquiv.subsingleton

variable {m : ℕ} (hV : Fintype.card V = 2 * m + 5)
  (hK : RationallyAcyclicSpace (Realization (Faces K)))

include hV hK

/-- The space of pairs has the rational homology of the ambient sphere in one degree less. -/
theorem exists_rational_shift (n : ℕ) :
    Nonempty (SingularHomology ℚ (CWTube.Space K) (n + 1) ≃ₗ[ℚ]
      SingularHomology ℚ (EuclSphere (2 * m + 3)) (n + 1 + 1)) := by
  have : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  have hd := rational_dual K hK
  obtain ⟨h⟩ := exists_ambientHomeo (V := V) hV
  have := vanish_first K hK n
  have := vanish_first K hK (n + 1)
  have := vanish_second K hd n
  have := vanish_second K hd (n + 1)
  let e := CrossMV.shift (R := ℚ) (MV.openU K) (MV.openW K) (MV.cover K) (n + 1)
  let e1 := CWComplexes.rationalHomologyEquivOfIntegral n (MV.equivInter K (n + 1))
  let e2 := CWComplexes.rationalHomologyEquivOfIntegral (n + 1)
    (MV.compareDown (Ambient V) (n + 1 + 1))
  exact ⟨e1.trans (e.symm.trans (e2.symm.trans
    (homotopyEquivSingularHomologyEquiv ℚ h.toHomotopyEquiv (n + 1 + 1))))⟩

theorem rational_vanish (n : ℕ) (hn : 1 ≤ n) (h : n ≠ 2 * m + 1 + 1) :
    Subsingleton (SingularHomology ℚ (CWTube.Space K) n) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hn
  obtain ⟨e⟩ := exists_rational_shift K hV hK n
  have := singularHomology_euclSphere_subsingleton ℚ (2 * m + 3) (by omega) (n + 1 + 1)
    (by omega) (by omega)
  exact e.toEquiv.subsingleton

theorem rational_top :
    Module.finrank ℚ (SingularHomology ℚ (CWTube.Space K) (2 * m + 1 + 1)) = 1 := by
  obtain ⟨e⟩ := exists_rational_shift K hV hK (2 * m + 1)
  rw [(e.trans (singularHomologyEuclSphereTopEquiv ℚ (2 * m + 3) (by omega))).finrank_eq,
    Module.finrank_self]

end TopologyByExample.OpenProblems.Resolved.BlowUp
