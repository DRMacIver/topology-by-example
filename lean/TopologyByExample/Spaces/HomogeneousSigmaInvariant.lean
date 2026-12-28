/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSupports

/-!
# Invariant countable subproducts

For separable T₁ factors a continuous selfmap preserves a countable
subproduct. Iterate the operation of adjoining supports of images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} [TopologicalSpace X] {b : A → X}

/-- Truncations to an increasing sequence of coordinate sets converge on their union. -/
theorem tendsto_fill {C : ℕ → Set A} (h : Monotone C) (hc : ∀ n, (C n).Countable)
    {x : sigmaSet b} (hx : x ∈ sector b (⋃ n, C n)) :
    Tendsto (fun n ↦ fill b (hc n) (read (C n) x)) atTop (𝓝 x) := by
  apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  by_cases hi : i ∈ ⋃ n, C n
  · obtain ⟨k, hk⟩ := mem_iUnion.mp hi
    filter_upwards [eventually_ge_atTop k] with n hn
    exact (fill_inside (hc n) (read (C n) x) (h hn hk)).symm
  refine Eventually.of_forall fun n ↦ (hx i hi).trans ?_
  exact (fill_outside (hc n) (read (C n) x) (fun h' ↦ hi (mem_iUnion.mpr ⟨n, h'⟩))).symm

/-- A continuous selfmap leaves invariant some countable sector. -/
theorem invariant [T1Space X] [SeparableSpace X] {f : sigmaSet b → sigmaSet b}
    (hf : Continuous f) :
    ∃ D : Set A, D.Countable ∧ MapsTo f (sector b D) (sector b D) := by
  let Family := {C : Set A // C.Countable}
  have step (C : Family) : ∃ D : Family,
      C.val ⊆ D.val ∧ MapsTo f (sector b C.val) (sector b D.val) := by
    obtain ⟨D, hd, he⟩ := enlarge hf C.val C.property
    exact ⟨⟨D, hd⟩, he⟩
  choose F hF using step
  let V (n : ℕ) := F^[n] ⟨∅, countable_empty⟩
  let C (n : ℕ) := (V n).val
  have he (n : ℕ) : C (n + 1) = (F (V n)).val :=
    congrArg Subtype.val (Function.iterate_succ_apply' _ _ _)
  have hm : Monotone C := monotone_nat_of_le_succ fun n ↦ by
    rw [he]
    exact (hF (V n)).1
  have hc (n : ℕ) : (C n).Countable := (V n).property
  refine ⟨⋃ n, C n, countable_iUnion hc, fun x hx ↦ ?_⟩
  apply (closed_sector b _).mem_of_tendsto ((hf.tendsto x).comp (tendsto_fill hm hc hx))
  refine Eventually.of_forall fun n ↦ sector_mono (subset_iUnion C (n + 1)) ?_
  rw [he]
  exact (hF (V n)).2 (fill_mem (hc n) _)

end TopologyByExample.HomogeneousSigma
