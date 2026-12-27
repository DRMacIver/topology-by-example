/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedLoci
public import MLC.NearTools

/-!
# Moving targets on the boundary of a boundedness locus

If a family of holomorphic functions avoids two distinct holomorphic
targets on a disc, normalise the targets to zero and one. Schottky's
theorem propagates any pointwise bound at the centre to a bound
on the half disc. Thus a frontier point with bounded values must
be approximated by coincidences with one of the two targets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample

variable {ι : Type*} {F : ι → ℂ → ℂ} {a b : ℂ → ℂ} {x : ℂ} {r : ℝ}

/-- Propagation of pointwise boundedness in a disc with two omitted targets. -/
theorem ball_subset_boundedLocus_of_omits (hS : MLC.Near.Schottky)
    (hr : 0 < r) (hd : ∀ i, DifferentiableOn ℂ (F i) (ball x r))
    (ha : DifferentiableOn ℂ a (ball x r)) (hb : DifferentiableOn ℂ b (ball x r))
    (hsep : ∀ y ∈ ball x r, b y ≠ a y)
    (ho : ∀ y ∈ ball x r, ∀ i, F i y ≠ a y ∧ F i y ≠ b y)
    (hx : x ∈ boundedLocus F) : ball x (r / 2) ⊆ boundedLocus F := by
  let G (i : ι) (z : ℂ) := (F i z - a z) / (b z - a z)
  have hG : x ∈ boundedLocus G :=
    (mem_boundedLocus_affine_iff (hsep _ (mem_ball_self hr))).mpr hx
  obtain ⟨C, hc⟩ := mem_boundedLocus_iff.mp hG
  obtain ⟨B, hB⟩ := hS.disk C
  intro y hy
  apply (mem_boundedLocus_affine_iff (hsep y (ball_subset_ball (half_le_self hr.le) hy))).mp
  refine mem_boundedLocus_iff.mpr ⟨B, fun i ↦ hB (G i) x r hr ?_ ?_ (hc i) y hy⟩
  · exact ((hd i).sub ha).div (hb.sub ha) (fun z hz ↦ sub_ne_zero.mpr (hsep z hz))
  intro z hz
  have hn := sub_ne_zero.mpr (hsep z hz)
  obtain ⟨h₁, h₂⟩ := ho z hz i
  exact ⟨div_ne_zero (sub_ne_zero.mpr h₁) hn, fun he ↦
    h₂ (sub_left_inj.mp ((div_eq_one_iff_eq hn).mp he))⟩

/-- A frontier point with bounded values is a limit of coincidences
with any pair of distinct moving targets defined on a neighbourhood.
The conclusion also applies when the full boundedness locus is not closed. -/
theorem mem_closure_of_frontier_boundedLocus (hS : MLC.Near.Schottky)
    {U D : Set ℂ} (hu : U ∈ 𝓝 x)
    (hd : ∀ i, DifferentiableOn ℂ (F i) U)
    (ha : DifferentiableOn ℂ a U) (hb : DifferentiableOn ℂ b U)
    (hsep : ∀ y ∈ U, b y ≠ a y)
    (hc : ∀ y ∈ U, ∀ i, F i y = a y ∨ F i y = b y → y ∈ D)
    (hx : x ∈ boundedLocus F) (hf : x ∈ frontier (boundedLocus F)) : x ∈ closure D := by
  by_contra hn
  obtain ⟨r, hr, hr'⟩ := Metric.mem_nhds_iff.mp
    (inter_mem hu (isClosed_closure.isOpen_compl.mem_nhds hn))
  have hs := hr'.trans inter_subset_left
  refine hf.2 (mem_interior_iff_mem_nhds.mpr (mem_of_superset (ball_mem_nhds x (half_pos hr))
    (ball_subset_boundedLocus_of_omits hS hr (fun i ↦ (hd i).mono hs)
      (ha.mono hs) (hb.mono hs) (fun _ hy ↦ hsep _ (hs hy)) ?_ hx)))
  intro y hy i
  exact not_or.mp fun h ↦ (hr' hy).2 (subset_closure (hc y (hs hy) i h))

end TopologyByExample
