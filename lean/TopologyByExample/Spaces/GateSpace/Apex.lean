/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Data
import Mathlib.Tactic.Linarith

/-!
# The apex and its neighbourhoods

All coordinates lie between zero and the radius. Consequently radius
zero specifies the apex uniquely, and arbitrarily small radii give a
neighbourhood basis there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.GateSpace

open Gate

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  (π : C(B, Parameters))

theorem continuous_radius : Continuous (radius (π := π)) :=
  (continuous_fst.comp continuous_subtypeVal).congr fun x ↦ (radius_val x).symm

/-- Height one needs no label or parameter restrictions. -/
def trunkRaw (b : B) (r : ℝ) (hr : r ∈ Icc 0 1) : Raw π where
  r := r
  h := 1
  b := b
  w _ := 0
  rad := hr
  ht := right_mem_Icc.mpr zero_le_one
  wt _ := left_mem_Icc.mpr zero_le_one
  bound h := (lt_irrefl _ h).elim
  full _ h := (lt_irrefl _ h).elim
  large _ h := (lt_irrefl _ h).elim
  pair _ h := (lt_irrefl _ h).elim

variable [Nonempty B]

/-- Point on the common trunk at a prescribed radius. -/
def trunk (r : ℝ) (hr : r ∈ Icc 0 1) : X π :=
  place (trunkRaw π (Classical.arbitrary B) r hr)

/-- The common point of radius zero. -/
def apex : X π := trunk π 0 (left_mem_Icc.mpr zero_le_one)

theorem apex_val : (apex π).val = (0, 0, 0, 0) := by
  simp only [apex, trunk, place, Raw.encode, trunkRaw, zero_mul]
  rfl

@[simp] theorem radius_apex : radius (apex π) = 0 := by
  rw [radius_val, apex_val]

variable {π}

theorem radius_eq_zero_iff (x : X π) : radius x = 0 ↔ x = apex π := by
  refine ⟨fun hx ↦ ?_, fun h ↦ h.symm ▸ radius_apex π⟩
  apply Subtype.ext
  change (raw x).r = 0 at hx
  rw [apex_val, ← encode_raw x, Raw.encode, hx, zero_mul]
  simp only [zero_mul]
  rfl

theorem radius_pos_iff (x : X π) : 0 < radius x ↔ x ≠ apex π :=
  (radius_mem x).1.lt_iff_ne.trans (ne_comm.trans (radius_eq_zero_iff x).not)

theorem place_trunk (p : Raw π) (hh : p.h = 1) : place p = trunk π p.r p.rad := by
  apply Subtype.ext
  simp only [trunk, place, Raw.encode, trunkRaw, hh, sub_self, mul_zero, zero_mul, amp_one]

omit [Nonempty B] in
private theorem tendsto_mul {Z : Type*} {l : Filter Z} {r : Z → ℝ}
    (hr : Tendsto r l (𝓝 0)) (hn : ∀ z, 0 ≤ r z) {f : Z → ℝ}
    (hf : ∀ z, f z ∈ Icc 0 1) : Tendsto (fun z ↦ r z * f z) l (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hr
    (fun z ↦ mul_nonneg (hn z) (hf z).1) (fun z ↦ mul_le_of_le_one_right (hn z) (hf z).2)

/-- A map converges to the apex as soon as its radius tends to zero. -/
theorem tendsto_apex {Z : Type*} {l : Filter Z} {f : Z → X π}
    (hr : Tendsto (fun z ↦ radius (f z)) l (𝓝 0)) : Tendsto f l (𝓝 (apex π)) := by
  rw [IsInducing.subtypeVal.tendsto_nhds_iff, apex_val]
  have hn (z : Z) : 0 ≤ radius (f z) := (radius_mem _).1
  have hu (z : Z) : 1 - height (f z) ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (height_mem _).2, sub_le_self _ (height_mem _).1⟩
  have he : Subtype.val ∘ f = fun z ↦
      (radius (f z), radius (f z) * height (f z),
        fun j ↦ radius (f z) * (1 - height (f z)) * (coordinates B (base (f z)) j : ℝ),
        fun i ↦ radius (f z) * weight i (f z)) := by
    funext z
    exact (encode_raw (f z)).symm
  rw [he]
  refine hr.prodMk_nhds ((tendsto_mul hr hn (fun z ↦ height_mem (f z))).prodMk_nhds
    ((tendsto_pi_nhds.mpr fun j ↦ ?_).prodMk_nhds (tendsto_pi_nhds.mpr fun i ↦ ?_)))
  · exact tendsto_mul (tendsto_mul hr hn hu) (fun z ↦ mul_nonneg (hn z) (hu z).1)
      (fun z ↦ (coordinates B (base (f z)) j).property)
  · exact tendsto_mul hr hn (fun z ↦ weight_mem i (f z))

/-- Every neighbourhood of the apex contains all sufficiently small radii. -/
theorem nhds_apex (π : C(B, Parameters)) {U : Set (X π)} (hu : U ∈ 𝓝 (apex π)) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x, radius x < δ → x ∈ U := by
  have ht : Tendsto id (comap (radius (π := π)) (𝓝 0)) (𝓝 (apex π)) :=
    tendsto_apex tendsto_comap
  obtain ⟨V, hv, hs⟩ := mem_comap.mp (show U ∈ comap (radius (π := π)) (𝓝 0) from ht hu)
  obtain ⟨δ, hd, hδ⟩ := Metric.mem_nhds_iff.mp hv
  refine ⟨δ, hd, fun x hx ↦ hs (hδ ?_)⟩
  rwa [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg (radius_mem x).1]

end TopologyByExample.GateSpace
