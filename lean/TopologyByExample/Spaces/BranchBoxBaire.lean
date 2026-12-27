/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxDiagonal
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint

/-!
# A closed copy of Baire space in every power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open PiNat

variable {A : Set Branch}

/-- Fix all the words and vary the sequence of extra data. -/
theorem continuous_pack (A : Set Branch) (w : ℕ → Word) : Continuous (pack A w) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  rw [ContinuousAt, tendsto_def]
  intro U hu
  obtain ⟨N, F, _, hs⟩ := Space.basis.mp hu
  refine mem_of_superset ((isOpen_cylinder (fun _ ↦ ℕ) x N).mem_nhds
    (self_mem_cylinder _ _)) ?_
  intro y hy
  refine hs _ fun n ↦ ⟨rfl, fun hn ↦ ?_, fun _ _ ↦ Iff.rfl⟩
  exact congrArg (Letter.mk n (w n)) (mem_cylinder_iff.mp hy n hn).symm

theorem closed_pack (A : Set Branch) (w : ℕ → Word) : IsClosedEmbedding (pack A w) :=
  Function.LeftInverse.isClosedEmbedding (f := data) (g := pack A w) (fun _ ↦ rfl)
    continuous_data (continuous_pack A w)

theorem not_local (A : Set Branch) : ¬WeaklyLocallyCompactSpace (Space A) :=
  fun _ ↦ BaireSpace.not_weaklyLocallyCompactSpace (closed_pack A 0).weaklyLocallyCompactSpace

theorem not_scattered (A : Set Branch) : ¬ScatteredSpace (Space A) := by
  intro h
  have hs := scatteredSpace_of_continuous_of_finite_preimage (continuous_pack A 0)
    fun y ↦ (finite_singleton y).preimage (closed_pack A 0).injective.injOn
  exact not_subsingleton ℕ (scatteredSpace_pi_nat_iff.mp hs)

/-- A successful test at every position makes a clopen copy. -/
theorem clopen_pack (a : A) : IsClopen (range (pack A (word a))) := by
  refine ⟨(closed_pack _ _).isClosed_range, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ ⟨t, rfl⟩
  refine Space.basis.mpr ⟨0, {a}, finite_singleton _, fun y h ↦ ⟨data y, ?_⟩⟩
  refine UniformFun.toFun.injective (funext fun n ↦ ?_)
  have hl : n = (y.coord n).level := (h n).1
  have hw : (y.coord n).text = word a (y.coord n).level :=
    ((h n).2.2 a (mem_singleton _)).mp rfl
  change Letter.mk n (word a n) (y.coord n).datum = y.coord n
  exact congrArg₂ (fun m v ↦ Letter.mk m v (y.coord n).datum) hl
    ((congrArg (word a) hl).trans hw.symm)

end TopologyByExample.BranchBox
