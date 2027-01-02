/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Markers
public import TopologyByExample.Theorems.AlphaChoice.Subsequence
import all TopologyByExample.Theorems.AlphaInjection

/-!
# A local α₁.₅ test with a path in the target

Only the constant function at one endpoint is used. Cofinite
capture in infinitely many rows upgrades an arbitrary pointwise
null real sequence to quasinormal convergence. In particular the
first gap is impossible in these spaces with metrizable target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open Alpha SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space Y] {a b : Y}

/-- At a constant map to the endpoint of a nontrivial path, α₁.₅
already forces QN on the domain. -/
theorem qn_of_endpoint (p : Path a b) (hab : a ≠ b)
    (h : Selects .half (constant X a)) : QN X := by
  intro f hf
  rcases isEmpty_or_nonempty X with hx | hx
  · exact ⟨accuracy, accuracy_pos, accuracy_tendsto, isEmptyElim⟩
  obtain ⟨s, k, hs, he, hb⟩ := marked_rows p hab (Classical.choice hx) f hf
  obtain ⟨φ, d, hφ, hd⟩ := h.uniform_subsequence hs he
  let r (i) := 2 * accuracy (φ i)
  have hr : Tendsto r atTop (𝓝 0) := by
    simpa only [r, comp_apply, mul_zero] using
      (tendsto_const_nhds (x := (2 : ℝ))).mul (accuracy_tendsto.comp hφ.tendsto_atTop)
  refine QuasiNull.of_cutoffs (fun i ↦ mul_pos zero_lt_two (accuracy_pos _)) hr
    (d := fun i ↦ d i + k (φ i)) fun x ↦ ?_
  have hc : Continuous (fun z : PointwiseFunctionSpace X Y ↦ z.toFun x) :=
    (continuous_apply x).comp isEmbedding_toFun.continuous
  have hu : {z : PointwiseFunctionSpace X Y | z.toFun x ≠ b} ∈ 𝓝 (constant X a) :=
    (isClosed_singleton.isOpen_compl.preimage hc).mem_nhds hab
  filter_upwards [hd _ hu] with i hi m hm
  have hj : d i ≤ m - k (φ i) := Nat.le_sub_of_add_le hm
  refine le_of_not_gt fun hbig ↦ hi _ hj (hb _ _ _ ?_)
  rw [Nat.sub_add_cancel ((Nat.le_add_left _ _).trans hm)]
  exact hbig.le

/-- One target with a nontrivial path suffices to test QN. -/
theorem qn_of_half_path (hp : ¬TotallyPathDisconnectedSpace Y)
    (h : Space .half (PointwiseFunctionSpace X Y)) : QN X := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  exact qn_of_endpoint p hab (h.out _)

/-- A metrizable target containing a nonconstant path has the same
upper α-profile as the real line. -/
theorem half_iff_qn [PseudoMetrizableSpace Y] (hp : ¬TotallyPathDisconnectedSpace Y) :
    Space .half (PointwiseFunctionSpace X Y) ↔ QN X :=
  ⟨qn_of_half_path hp, fun h ↦ one_half (one_of_qn h)⟩

end TopologyByExample.PointwiseFunctionSpace
