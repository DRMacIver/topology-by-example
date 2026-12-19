/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness in core-compact spaces

In the diagonal argument of Arhangel'skiĭ and Bella, *Countable fan-tightness
versus countable tightness*, Lemma 1, one needs cluster points of selections
in prescribed neighbourhoods. Core compactness supplies them directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoreCompactSpace

variable {X : Type*} [TopologicalSpace X] [CoreCompactSpace X] [CountablyTightSpace X]

/-- A diagonal selection keeps a common closure point of the rows. -/
theorem fanTightness : FanTightness .fin X := by
  constructor
  intro x A ha
  let S := {y : X | ∃ f : ℕ → X, (∀ n, f n ∈ A n) ∧ MapClusterPt y atTop f}
  have hx : x ∈ closure S := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨V, hv, hxv, hw⟩ := exists_wayBelowOpen U hu x hxu
    choose f hf using fun n ↦ mem_closure_iff.mp (ha n) V hv hxv
    obtain ⟨y, hy, hyf⟩ := hw.exists_mapClusterPt (s := f)
      (Eventually.of_forall fun n ↦ (hf n).1)
    exact ⟨y, hy, f, fun n ↦ (hf n).2, hyf⟩
  obtain ⟨C, hC, hc, hxC⟩ := CountablyTightSpace.out S x hx
  have : Countable C := hc
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  choose f hf hcl using fun y : C ↦ hC y.property
  let B (n : ℕ) := (fun y : C ↦ f y n) '' (e ⁻¹' Iic n)
  refine ⟨B, ?_, fun n ↦ ((finite_Iic n).preimage he.injOn).image _, ?_⟩
  · rintro n _ ⟨y, -, rfl⟩
    exact hf y n
  · refine closure_minimal (s := C) ?_ isClosed_closure hxC
    intro z hz
    let y : C := ⟨z, hz⟩
    refine mem_closure_iff.mpr fun U hu hzu ↦ ?_
    obtain ⟨n, hn, hnu⟩ := frequently_atTop.mp
      (mapClusterPt_iff_frequently.mp (hcl y) U (hu.mem_nhds hzu)) (e y)
    exact ⟨f y n, hnu, mem_iUnion.mpr ⟨n, y, hn, rfl⟩⟩

end TopologyByExample.CoreCompactSpace
