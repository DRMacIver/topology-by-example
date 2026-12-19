/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Regular

/-!
# A measure obstruction to sequentiality of pointwise convergence

Bounding the outer measure of the image of the set of deviations from a
constant gives a sequentially closed condition. A continuous map onto the
unit interval then precludes sequentiality, even with a nonmetrizable
target containing a nonconstant path.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology MeasureTheory
open scoped ENNReal

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space Y]

/-- A bound on the outer measure of the image of the set of deviations from
a constant is preserved by pointwise sequential limits. -/
theorem isSeqClosed_measure_support [MeasurableSpace Z] (μ : Measure Z) (q : X → Z)
    (b : Y) (r : ℝ≥0∞) :
    IsSeqClosed {g : PointwiseFunctionSpace X Y | μ (q '' {x | g.toFun x ≠ b}) ≤ r} := by
  intro u f hu hf
  let E (n : ℕ) := q '' {x | (u n).toFun x ≠ b}
  let B (n : ℕ) := ⋂ m ≥ n, E m
  have mono : Monotone B := fun _ _ h _ hx ↦ mem_iInter₂.mpr fun m hm ↦
    mem_iInter₂.mp hx m (h.trans hm)
  have sub : q '' {x | f.toFun x ≠ b} ⊆ ⋃ n, B n := by
    rintro _ ⟨x, hx, rfl⟩
    have he := ((continuous_eval x).continuousAt.tendsto.comp hf).eventually
      (isOpen_compl_singleton.mem_nhds hx)
    obtain ⟨n, hn⟩ := eventually_atTop.1 he
    exact mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun m hm ↦ ⟨x, hn m hm, rfl⟩⟩
  refine (measure_mono sub).trans ?_
  rw [mono.measure_iUnion]
  exact iSup_le fun n ↦ (measure_mono (iInter₂_subset n le_rfl)).trans (hu n)

/-- A positive outer measure image in a space with an outer regular measure
vanishing on points obstructs sequentiality when the target has a nonconstant path. -/
theorem not_sequential_of_measure_image [CompletelyRegularSpace X]
    [TopologicalSpace Z] [MeasurableSpace Z] (μ : Measure Z) [μ.OuterRegular]
    [NullSingletonClass μ] {q : X → Z} (hq : Continuous q) (hm : 0 < μ (range q))
    (hp : ¬TotallyPathDisconnectedSpace Y) :
    ¬SequentialSpace (PointwiseFunctionSpace X Y) := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  obtain ⟨r, hr, hr'⟩ := exists_between hm
  intro h
  let f : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  let A := {g : PointwiseFunctionSpace X Y | μ (q '' {x | g.toFun x ≠ b}) ≤ r}
  have hc : IsClosed A := isSeqClosed_iff_isClosed.mp (isSeqClosed_measure_support μ q b r)
  have hf : f ∈ closure A := by
    refine mem_closure_iff.mpr fun N hN ha ↦ ?_
    obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (hN.mem_nhds ha)
    have hsmall : μ (q '' (F : Set X)) < r := by
      rwa [(F.finite_toSet.image q).measure_zero μ]
    obtain ⟨U, hu, ho, hmU⟩ := exists_isOpen_lt_of_lt _ r hsmall
    obtain ⟨g, hg, he⟩ := exists_path_interpolant p F.finite_toSet
      (ho.preimage hq) (image_subset_iff.mp hu)
    refine ⟨g, hF g (fun x hx ↦ ?_), le_trans (measure_mono ?_) hmU.le⟩
    · rw [hg x hx]
      exact mem_of_mem_nhds (hv x)
    rintro _ ⟨x, hx, rfl⟩
    exact by_contra fun hxu ↦ hx (he x hxu)
  rw [hc.closure_eq] at hf
  have eq : {x | f.toFun x ≠ b} = univ := eq_univ_of_forall fun _ ↦ hab
  change μ (q '' {x | f.toFun x ≠ b}) ≤ r at hf
  rw [eq, image_univ] at hf
  exact hr'.not_ge hf

/-- A continuous surjection onto the unit interval suffices. -/
theorem not_sequential_of_surjective_interval [CompletelyRegularSpace X]
    {q : X → unitInterval} (hq : Continuous q) (hs : Function.Surjective q)
    (hp : ¬TotallyPathDisconnectedSpace Y) :
    ¬SequentialSpace (PointwiseFunctionSpace X Y) := by
  apply not_sequential_of_measure_image (volume : Measure ℝ) (continuous_subtypeVal.comp hq) _ hp
  rw [range_comp, hs.range_eq, image_univ, Subtype.range_coe, Real.volume_Icc]
  simp

end TopologyByExample.PointwiseFunctionSpace
