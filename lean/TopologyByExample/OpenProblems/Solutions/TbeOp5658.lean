/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-!
# TBE-OP-5658: the Michael line is not strongly 2-homogeneous

We prove `¬ FrontierMined.PartialMatchMichaelLineHasStrongly2Homogeneous`. In the Michael line
every irrational point is isolated, while the rational point `0` is not, since its neighbourhoods
are its Euclidean neighbourhoods. An autohomeomorphism sends isolated points to isolated points,
so none sends `√2` to `0`, and in particular no autohomeomorphism sends the pair `(√2, 0)` to
`(0, √2)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5658

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- The rational point `0` of the Michael line is not isolated. -/
theorem not_isOpen_singleton_zero :
    ¬IsOpen ({MichaelLine.toReal.symm 0} : Set MichaelLine) := by
  intro h
  have hz : ¬Irrational (MichaelLine.toReal (MichaelLine.toReal.symm 0)) := by simp
  obtain ⟨t, ht, hts⟩ :=
    (MichaelLine.mem_nhds_of_not_irrational hz).1 (h.mem_nhds rfl)
  rw [Equiv.apply_symm_apply, Metric.mem_nhds_iff] at ht
  obtain ⟨ε, hε, hball⟩ := ht
  have hmem : MichaelLine.toReal.symm (ε / 2) ∈ MichaelLine.toReal ⁻¹' t := by
    simp only [Set.mem_preimage, Equiv.apply_symm_apply]
    exact hball (by rw [Metric.mem_ball, Real.dist_eq]; rw [abs_of_pos (by linarith)]; linarith)
  have := hts hmem
  rw [Set.mem_singleton_iff, MichaelLine.toReal.symm.injective.eq_iff] at this
  linarith

/-- TBE-OP-5658 fails: the Michael line is not strongly 2-homogeneous, because no
autohomeomorphism sends the isolated point `√2` to the non-isolated point `0`. -/
theorem disproved : ¬FrontierMined.PartialMatchMichaelLineHasStrongly2Homogeneous := by
  have hx : IsOpen ({MichaelLine.toReal.symm (Real.sqrt 2)} : Set MichaelLine) :=
    MichaelLine.isOpen_singleton (by simpa using irrational_sqrt_two)
  refine not_stronglyTwoHomogeneousSpace_of_forall_ne ?_
    (forall_ne_of_isOpen_singleton hx not_isOpen_singleton_zero)
  intro heq
  exact not_isOpen_singleton_zero (heq ▸ hx)

end TopologyByExample.OpenProblems.Solutions.TbeOp5658
