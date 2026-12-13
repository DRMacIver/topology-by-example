/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0843.Baire
public import TopologyByExample.OpenProblems.Solutions.TbeOp0843.Compact
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# Countability and infinite cardinality from the second pointwise function space

We prove the countability case of Tkachuk's Problem 4.6.7 in volume 1
and the infinite-cardinal statement of Problem 4.5.11 in volume 4.
We bound the character on a countable cover by finite witness tests inspired
by Krupski's *On the t-equivalence relation* (arXiv:1207.6699, Theorem 2.2).
Baire category converts the character bound to a cardinal bound. To separate
finite from infinite spaces, transfer σ-compactness directly by the same tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp3534

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0843

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Infinite upper bounds on cardinality pass across a homeomorphism of second
pointwise function spaces. -/
theorem mk_le_of_homeo [T35Space X]
    (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) {κ : Cardinal.{0}}
    (hk : ℵ₀ ≤ κ) (hy : #Y ≤ κ) : #X ≤ κ := by
  have : T35Space (CpSpace X) := by unfold CpSpace; infer_instance
  have : T35Space (CpSpace Y) := by unfold CpSpace; infer_instance
  apply mk_le_of_cover hk (fun i : ℕ × ℕ ↦
    Stratum e.symm (1 / ((i.1 : ℝ) + 1)) i.2)
  · exact fun _ ↦ character_stratum _ hk (by positivity) (character_cp Y hk hy) _
  · intro f
    obtain ⟨m, n, h⟩ := mem_stratum e.symm f
    exact ⟨(m, n), h⟩

/-- A finite space cannot have the same second pointwise function space,
up to homeomorphism, as an infinite one. -/
theorem finite_of_homeo [T35Space X] [T35Space Y] [Finite X]
    (e : CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) : Finite Y := by
  have : T35Space (CpSpace Y) := by unfold CpSpace; infer_instance
  have : Nonempty (CpSpace X) := ⟨zero X⟩
  have := sigma_of_finite X
  have := sigma_of_homeo e
  exact finite_of_sigma

/-- TBE-OP-0843. -/
theorem countability : TkachukCpOpenProblems.DoubleCpHomeoPreservesCountability := by
  rintro X Y _ _ _ _ hY ⟨e⟩
  exact mk_le_aleph0_iff.mp (mk_le_of_homeo e le_rfl mk_le_aleph0)

/-- TBE-OP-1475. -/
theorem cardinality : TkachukCpVol4.CpCpHomeoPreservesCardinality := by
  rintro X Y _ _ κ _ _ hk ⟨e⟩ rfl
  have : Infinite X := by
    by_contra! hf
    exact (not_finite_iff_infinite.mpr (aleph0_le_mk_iff.mp hk)) (finite_of_homeo e)
  exact le_antisymm (mk_le_of_homeo e hk le_rfl) (mk_le_of_homeo e.symm (aleph0_le_mk X) le_rfl)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0843
