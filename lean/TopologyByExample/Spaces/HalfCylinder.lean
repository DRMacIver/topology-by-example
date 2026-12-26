/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfCylinderTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Spaces.TinyBundle006
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# The F-space property and weight of half-cylinder remainders

Extend the difference of absolute values of two functions on the remainder.
After multiplication by the height, the regions where this extension is at
least one or at most negative one have disjoint Stone–Čech hulls. These hulls
separate the original cozero sets. For a second-countable cross section,
separability bounds the weight of the compactification and its remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HalfCylinder

variable (K : Type) [TopologicalSpace K]

/-- A second-countable cross section gives weight at most the continuum. -/
theorem weightAtMostContinuum [SecondCountableTopology K] :
    WeightAtMostContinuum (Space K) := by
  have : SeparableSpace (StoneCech (Base K)) :=
    denseRange_stoneCechUnit.separableSpace continuous_stoneCechUnit
  have hw : WeightAtMostContinuum (StoneCech (Base K)) :=
    CompactHausdorff.separable_regular_weightAtMostContinuum
  obtain ⟨B, hB, hc⟩ := hw.out
  exact ⟨_, hB.induced (Subtype.val : Space K → StoneCech (Base K)), Cardinal.mk_image_le.trans hc⟩

private def band (H : StoneCech (Base K) → ℝ) : Set (Base K) :=
  {x | 1 ≤ H (stoneCechUnit x) * x.1.val}

private theorem isClosed_band {H : StoneCech (Base K) → ℝ} (hH : Continuous H) :
    IsClosed (band K H) :=
  isClosed_le continuous_const ((hH.comp continuous_stoneCechUnit).mul
    (continuous_subtypeVal.comp continuous_fst))

variable [CompactSpace K]

private theorem mem_bandHull {H : StoneCech (Base K) → ℝ} (hH : Continuous H)
    (p : Space K) (hp : 0 < H p.val) : p.val ∈ closure (stoneCechUnit '' band K H) := by
  obtain ⟨δ, hδ, hδp⟩ := exists_between hp
  refine mem_closure_iff.mpr fun U hU hpU ↦ ?_
  obtain ⟨_, ⟨hxU, hxδ⟩, x, hx, rfl⟩ := mem_closure_iff.mp
    (mem_tailClosure K p.property (1 / δ)) (U ∩ {q | δ < H q})
    (hU.inter (isOpen_lt continuous_const hH)) ⟨hpU, hδp⟩
  have hle : 1 ≤ δ * x.1.val := (div_le_iff₀' hδ).mp hx
  have hlt : δ < H (stoneCechUnit x) := hxδ
  exact ⟨_, hxU, x, hle.trans (mul_le_mul_of_nonneg_right hlt.le x.1.property), rfl⟩

/-- For compact Hausdorff cross sections, the Stone–Čech remainder is an F-space. -/
theorem fSpace [T2Space K] : FSpace (Space K) := by
  refine ⟨fun f g hdisj ↦ ?_⟩
  let h : C(Space K, ℝ) := ⟨fun x ↦ |f x| - |g x|, f.continuous.abs.sub g.continuous.abs⟩
  obtain ⟨H, _, he⟩ := h.exists_restrict_eq_forall_mem_of_closed (t := univ)
    (fun _ ↦ trivial) ⟨0, trivial⟩ (isClosed_remainder K)
  have hH (x : Space K) : H x.val = |f x| - |g x| :=
    congrArg (fun φ : C(Space K, ℝ) ↦ φ x) he
  have hd : Disjoint (band K H) (band K fun p ↦ -H p) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    change 1 ≤ -H (stoneCechUnit x) * x.1.val at hy
    rw [neg_mul] at hy
    exact (not_lt.mpr (neg_nonpos.mpr (zero_le_one.trans hx))) (zero_lt_one.trans_le hy)
  have hd' := disjoint_stoneCech_hulls (isClosed_band K H.continuous)
    (isClosed_band K H.continuous.neg) hd
  have hA : Subtype.val '' {x : Space K | f x ≠ 0} ⊆ closure (stoneCechUnit '' band K H) := by
    rintro _ ⟨x, hx, rfl⟩
    have hg : g x = 0 := by_contra fun hne ↦ disjoint_left.mp hdisj hx hne
    apply mem_bandHull K H.continuous x
    rw [hH, hg, abs_zero, sub_zero]
    exact abs_pos.mpr hx
  have hB : Subtype.val '' {x : Space K | g x ≠ 0} ⊆
      closure (stoneCechUnit '' band K fun p ↦ -H p) := by
    rintro _ ⟨x, hx, rfl⟩
    have hf : f x = 0 := by_contra fun hne ↦ disjoint_left.mp hdisj hne hx
    apply mem_bandHull K H.continuous.neg x
    change 0 < -H x.val
    rw [hH, hf, abs_zero, zero_sub, neg_neg]
    exact abs_pos.mpr hx
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hx hy
  exact disjoint_left.mp hd' (closure_minimal hA isClosed_closure hx)
    (closure_minimal hB isClosed_closure hy)

end TopologyByExample.HalfCylinder
