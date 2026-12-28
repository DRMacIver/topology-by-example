/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaItineraries
public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
import TopologyByExample.Theorems.ProperChoices

/-!
# Continuous coding of the real Julia sets up to the interval

The sign coding depends jointly continuously on the real parameter
and the binary sequence. It semiconjugates the full shift to the
quadratic and is onto every fibre, including the limiting interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

/-- The point of the filled Julia set with the prescribed weak signs,
for a real parameter at most minus two. -/
noncomputable def realJuliaPoint (b : Iic (-2 : ℝ)) (s : ℕ → Bool) : ℂ :=
  (existsUnique_realJuliaPoint b.property s).choose

variable (b : Iic (-2 : ℝ)) (s : ℕ → Bool)

/-- The chosen point has a bounded orbit with the stated signs. -/
theorem realJuliaPoint_spec :
    realJuliaPoint b s ∈ filledJuliaSet b.val ∧
      HasQuadraticSigns b.val (realJuliaPoint b s) s :=
  (existsUnique_realJuliaPoint b.property s).choose_spec.1

/-- The sign coding takes values on the Julia set. -/
theorem realJuliaPoint_mem_juliaSet :
    realJuliaPoint b s ∈ juliaSet b.val := by
  rw [juliaSet_eq_filledJuliaSet_of_le_neg_two b.property]
  exact (realJuliaPoint_spec b s).1

/-- A bounded orbit with the given signs must be the chosen one. -/
theorem eq_realJuliaPoint {z : ℂ} (hz : z ∈ filledJuliaSet b.val)
    (hs : HasQuadraticSigns b.val z s) : z = realJuliaPoint b s :=
  (existsUnique_realJuliaPoint b.property s).unique ⟨hz, hs⟩ (realJuliaPoint_spec b s)

/-- The sign coding covers every Julia point. -/
theorem range_realJuliaPoint : range (realJuliaPoint b) = juliaSet b.val := by
  refine Subset.antisymm (range_subset_iff.mpr (realJuliaPoint_mem_juliaSet b)) ?_
  intro z hz
  obtain ⟨s, hs⟩ := exists_quadratic_signs b.val z
  exact ⟨s, (eq_realJuliaPoint b s (juliaSet_subset_filledJuliaSet _ hz) hs).symm⟩

/-- Advancing the quadratic orbit discards the first sign. -/
theorem quadraticMap_realJuliaPoint :
    quadraticMap b.val (realJuliaPoint b s) = realJuliaPoint b (fun i ↦ s (i + 1)) := by
  obtain ⟨hz, hs⟩ := realJuliaPoint_spec b s
  refine eq_realJuliaPoint b _ (quadraticMap_mem_filledJuliaSet_iff.mpr hz) (fun i ↦ ?_)
  rw [← iterate_succ_apply]
  exact hs (i + 1)

/-- The coding is simultaneous, including when the parameter tends
to minus two. Properness supplies compact control over each compact
parameter interval. -/
theorem continuous_realJuliaPoint :
    Continuous (fun p : Iic (-2 : ℝ) × (ℕ → Bool) ↦ realJuliaPoint p.1 p.2) := by
  let T := Iic (-2 : ℝ) × (ℕ → Bool)
  let g (p : T) := (p.1.val : ℂ)
  have hg : Continuous g := Complex.continuous_ofReal.comp
    (continuous_subtypeVal.comp continuous_fst)
  let R (p : T) (x : quadraticFilledJuliaGraph) :=
    HasQuadraticSigns x.val.1 x.val.2 p.2
  have hr : IsClosed {a : T × quadraticFilledJuliaGraph | R a.1 a.2} :=
    isClosed_hasQuadraticSigns ((continuous_subtypeVal.comp continuous_snd).fst)
      ((continuous_subtypeVal.comp continuous_snd).snd) continuous_fst.snd
  have hu (p : T) : ∃! x : quadraticFilledJuliaGraph, x.val.1 = g p ∧ R p x := by
    obtain ⟨hz, hs⟩ := realJuliaPoint_spec p.1 p.2
    refine ⟨⟨(g p, realJuliaPoint p.1 p.2), hz⟩, ⟨rfl, hs⟩, ?_⟩
    rintro ⟨⟨a, z⟩, h⟩ ⟨he, ht⟩
    change a = g p at he
    subst a
    exact Subtype.ext (Prod.ext rfl (eq_realJuliaPoint p.1 p.2 h ht))
  obtain ⟨φ, hφ⟩ := exists_continuous_choice_of_proper
    isProperMap_fst_quadraticFilledJuliaGraph hg hr hu
  refine (continuous_subtypeVal.comp φ.continuous).snd.congr (fun p ↦ ?_)
  obtain ⟨he, hs⟩ := hφ p
  have hm : (φ p).val.2 ∈ filledJuliaSet (φ p).val.1 := (φ p).property
  change HasQuadraticSigns (φ p).val.1 (φ p).val.2 p.2 at hs
  change (φ p).val.1 = g p at he
  rw [he] at hm hs
  exact eq_realJuliaPoint p.1 p.2 hm hs

end TopologyByExample
