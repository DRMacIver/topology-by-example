/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.OnePointCompactlyGenerated
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Theorems.UniformConeCovering

/-!
# Sequentiality through double Jones corkscrews and Hewitt condensations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In a double Jones space a sequentially closed set is closed on each chart,
and meeting arbitrarily remote levels forces the corresponding end. -/
theorem DoubleJones.Data.sequential {Y : Type*} [TopologicalSpace Y] [SequentialSpace Y]
    (d : DoubleJones.Data Y) : SequentialSpace (DoubleJones.Space d) := by
  refine ⟨fun S hs ↦ ?_⟩
  rw [← isOpen_compl_iff,d.isOpen_iff]
  refine ⟨fun n ↦ ?_,?_,?_⟩
  · rw [preimage_compl]
    exact (hs.preimage (d.continuous_chart n).seqContinuous).isClosed.isOpen_compl
  · intro h
    by_contra! bad
    choose m hm y hy using fun n : ℕ ↦ bad (-(n : ℤ))
    apply h
    refine hs (x := fun n ↦ d.chart (m n) (y n)) (fun n ↦ not_not.mp (hy n)) ?_
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨N,hN⟩ := (d.isOpen_iff.mp ho).2.1 hu
    filter_upwards [eventually_ge_atTop (-N).toNat] with n hn
    exact hN _ ((hm n).trans (by omega)) _
  · intro h
    by_contra! bad
    choose m hm y hy using fun n : ℕ ↦ bad (n : ℤ)
    apply h
    refine hs (x := fun n ↦ d.chart (m n) (y n)) (fun n ↦ not_not.mp (hy n)) ?_
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨N,hN⟩ := (d.isOpen_iff.mp ho).2.2 hu
    filter_upwards [eventually_ge_atTop N.toNat] with n hn
    exact hN _ (le_trans (by omega) (hm n)) _

/-- Tests on compact subsets suffice in a sequential space. -/
theorem kcSpace_onePoint_of_sequential {X : Type*} [TopologicalSpace X] [SequentialSpace X]
    [KCSpace X] : KCSpace (OnePoint X) :=
  kcSpace_onePoint_of_compactlyGeneratedSpace

namespace HewittBaseCondensation

/-- The final topology is determined by sequential spaces. -/
theorem sequential_condensed {B : Type} [TopologicalSpace B] [SequentialSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} :
    SequentialSpace (Condensed B attach) := by
  have := DoubleJones.Data.sequential BernsteinNiemytzkiCorkscrew.gluing
  refine ⟨fun S hs ↦ HewittBaseCondensation.isClosed_iff.mpr ⟨?_,fun i ↦ ?_⟩⟩
  · exact (hs.preimage continuous_base.seqContinuous).isClosed
  · exact (hs.preimage (continuous_copy i).seqContinuous).isClosed

/-- The condensation over the comb is sequential. -/
theorem sequential_comb : SequentialSpace HewittCondensedComb := sequential_condensed

/-- The condensation over the uniform-height cone is sequential. -/
theorem sequential_cone : SequentialSpace HewittCondensedBernsteinCone := by
  have : FirstCountableTopology (UniformCone BernsteinPlane.carrier) :=
    UniformCone.firstCountableTopology_iff.mpr inferInstance
  exact sequential_condensed

end HewittBaseCondensation

end TopologyByExample
