/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Resolved.CpGrid
import TopologyByExample.OpenProblems.Resolved.CpSquareSeries
import TopologyByExample.OpenProblems.Resolved.CpSquareIsolated

/-!
# A continuous surjection of Cₚ(X) onto its square for metrizable X

On the nonisolated points we read pairs of function values from disjoint
samples on successively finer covers. At each precision the decoder stops
locally as soon as the input has small oscillation. Tietze extension lets
the encoder force it to wait until the target can be approximated accurately.
The resulting uniformly summable corrections preserve all earlier readings.

A separate curve handles the isolated points. No compactness, separability
or completeness assumption on the domain is needed.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.CpSquare

/-- The assertion also holds on finite spaces, including the empty space. -/
public theorem onto_square (X : Type) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ∃ f : CpSpace X → CpSpace X × CpSpace X, Continuous f ∧ Function.Surjective f := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  let F := {x : X | ¬ IsOpen ({x} : Set X)}
  have hd (x : X) (hx : x ∉ F) : IsOpen ({x} : Set X) := not_not.mp hx
  have hc : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    exact fun x hx ↦ ⟨{x}, Set.singleton_subset_iff.mpr hx, hd x hx, rfl⟩
  obtain ⟨I, ⟨d⟩⟩ := grid F hc (fun _ h ↦ h)
  obtain ⟨L, hL, hb, hs⟩ := curve E
  obtain ⟨H, hH, hu⟩ := d.solve hc L hL hb hs
  exact extend_square hc hd H hH hu

/-- TBE-OP-2726, the metrizable case of the continuous surjection question. -/
public theorem op2726 : Opit1MobiOrderedCpMauldin.CpContinuousSurjectionOntoSquareMetrizable := by
  intro X _ _ _
  exact onto_square X

end TopologyByExample.OpenProblems.Resolved.CpSquare
