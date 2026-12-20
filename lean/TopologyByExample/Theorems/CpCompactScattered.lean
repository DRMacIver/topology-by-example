/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness
public import TopologyByExample.Theorems.ScatteredImages
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Pointwise convergence on a scattered compactum

A countable collection of continuous maps from a scattered compactum to
a metric space has countable joint image. Thus only countably many
coordinates matter for any one countable tightness witness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [ScatteredSpace X] [MetrizableSpace Y]

/-- Continuous images of scattered compacta in metrizable spaces are countable. -/
theorem ScatteredSpace.countable_range {g : X → Y} (hg : Continuous g) :
    (range g).Countable := by
  have : CompactSpace (range g) := isCompact_iff_compactSpace.mp (isCompact_range hg)
  let := metrizableSpaceMetric (range g)
  have : ScatteredSpace (range g) := ScatteredSpace.of_continuous_surjective
    (hg.subtype_mk _) rangeFactorization_surjective
  exact countable_coe_iff.mp ScatteredSpace.countable

namespace PointwiseFunctionSpace

open CoverGames

/-- Fréchet–Urysohn pointwise convergence on compact scattered spaces. -/
theorem frechet_of_compact_scattered :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  classical
  have ht : CountablyTightSpace (PointwiseFunctionSpace X Y) :=
    countablyTight_of_omega (countableSubcover_omega_iff_lindelof_fin.mpr
      fun _ ↦ inferInstance) inferInstance
  constructor
  intro A f hf
  obtain ⟨B, hB, hc, hz⟩ := ht.out _ _ hf
  let C := insert f B
  have : Countable C := (hc.insert f).to_subtype
  let e : X → C → Y := fun x g ↦ g.val.toFun x
  have he : Continuous e := continuous_pi fun g ↦ g.val.toContinuousMap.continuous
  let := Encodable.ofCountable C
  let := metrizableSpaceMetric Y
  let := PiCountable.metricSpace (F := fun _ : C ↦ Y)
  have : Countable (range e) := (ScatteredSpace.countable_range he).to_subtype
  obtain ⟨r, hr⟩ := (rangeFactorization_surjective (f := e)).hasRightInverse
  let p : PointwiseFunctionSpace X Y → range e → Y := fun g i ↦ g.toFun (r i)
  have hp : Continuous p := continuous_pi fun i ↦ continuous_eval (r i)
  have hpz : p f ∈ closure (p '' B) := image_closure_subset_closure_image hp (mem_image_of_mem p hz)
  rw [← seqClosure_eq_closure] at hpz
  obtain ⟨u, hu, huf⟩ := hpz
  choose v hv huv using hu
  refine ⟨v, fun n ↦ hB (hv n), isEmbedding_toFun.tendsto_nhds_iff.mpr
    (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  let i := rangeFactorization e x
  have eq (g : PointwiseFunctionSpace X Y) (hg : g ∈ C) : p g i = g.toFun x :=
    congrFun (congrArg Subtype.val (hr i)) ⟨g, hg⟩
  have ht' := tendsto_pi_nhds.mp huf i
  rw [eq f (mem_insert _ _)] at ht'
  exact ht'.congr fun n ↦ (congrFun (huv n).symm i).trans
    (eq _ (mem_insert_of_mem _ (hv n)))

end PointwiseFunctionSpace

end TopologyByExample
