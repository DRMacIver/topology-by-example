/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Topology.InductiveDimension.Functions
import Mathlib.Tactic.Positivity

/-!
# A zero-dimensional graph with free values

Away from the zeros of the denominator use the projection.
Over the zeros, the allowed values form a zero-dimensional space.
A countable closed cover joins these two arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace ZeroLayers

variable {M : Type*} [TopologicalSpace M]

/-- The equation d z = f with free coordinate restricted to A. -/
def graph (A : Set ℝ) (d f : M → ℝ) : Set (M × ℝ) :=
  {p | d p.1 * p.2 = f p.1 ∧ (d p.1 = 0 → p.2 ∈ A)}

variable [ZeroDimensionalSpace M] {A : Set ℝ} {d f : M → ℝ}

/-- Any part of the zero-denominator locus lies in M × A. -/
private theorem zero_part [ZeroDimensionalSpace A] {S : Set (graph A d f)}
    (hs : ∀ x ∈ S, d x.val.1 = 0) : ZeroDimensionalSpace S := by
  let i (p : S) : M × A :=
    (p.val.val.1, ⟨p.val.val.2, p.val.property.2 (hs p.val p.property)⟩)
  let j (q : M × A) := (q.1, q.2.val)
  have hc : Continuous (fun p : S ↦ p.val.val) := continuous_subtypeVal.comp continuous_subtypeVal
  have hi : Continuous i := hc.fst.prodMk (hc.snd.subtype_mk _)
  have hj : Continuous j := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  have he : IsInducing (j ∘ i) := IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact (IsInducing.of_comp hi hj he).hasSmallInductiveDimensionLT inferInstance

/-- At nonzero denominators one can recover the omitted coordinate. -/
private theorem away_part (hd : Continuous d) (hf : Continuous f) {S : Set (graph A d f)}
    (hs : ∀ x ∈ S, d x.val.1 ≠ 0) : ZeroDimensionalSpace S := by
  let V := {q : M | d q ≠ 0}
  let i (p : S) : V := ⟨p.val.val.1, hs p.val p.property⟩
  let j (q : V) := (q.val, f q.val / d q.val)
  have hi : Continuous i :=
    ((continuous_subtypeVal.comp continuous_subtypeVal).fst).subtype_mk _
  have hj : Continuous j := continuous_subtypeVal.prodMk
    ((hf.comp continuous_subtypeVal).div (hd.comp continuous_subtypeVal) fun x ↦ x.property)
  have he : IsInducing (j ∘ i) := by
    have eq : j ∘ i = fun p : S ↦ p.val.val := by
      funext p
      refine Prod.ext rfl ?_
      exact (div_eq_iff (hs p.val p.property)).mpr
        (p.val.property.1.symm.trans (mul_comm _ _))
    rw [eq]
    exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
  have : ZeroDimensionalSpace V :=
    (show IsInducing (Subtype.val : V → M) from
      IsInducing.subtypeVal).hasSmallInductiveDimensionLT inferInstance
  exact (IsInducing.of_comp hi hj he).hasSmallInductiveDimensionLT inferInstance

/-- The graph over a zero-dimensional metrizable base, with a
zero-dimensional set of free values, is zero-dimensional. -/
theorem zero_graph [SecondCountableTopology M] [T3Space M] [ZeroDimensionalSpace A]
    (hd : Continuous d) (hf : Continuous f) : ZeroDimensionalSpace (graph A d f) := by
  let w (p : graph A d f) := d p.val.1
  have hw : Continuous w := hd.comp continuous_subtypeVal.fst
  let D : ℕ → Set (graph A d f)
    | 0 => {p | w p = 0}
    | n + 1 => {p | 1 / ((n : ℝ) + 1) ≤ |w p|}
  refine PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union D ?_ ?_ ?_
  · rintro (_ | _)
    · exact isClosed_eq hw continuous_const
    exact isClosed_le continuous_const hw.abs
  · refine eq_univ_of_forall fun p ↦ mem_iUnion.mpr ?_
    by_cases h : w p = 0
    · exact ⟨0, h⟩
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr h)
    exact ⟨n + 1, hn.le⟩
  rintro (_ | n)
  · exact zero_part fun _ hx ↦ hx
  apply away_part hd hf
  intro p hp
  have h : 0 < |w p| := (show 0 < 1 / ((n : ℝ) + 1) by positivity).trans_le hp
  exact abs_pos.mp h

end ZeroLayers

end TopologyByExample.LuzinResolution
