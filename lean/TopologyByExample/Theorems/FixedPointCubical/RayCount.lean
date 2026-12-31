/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Heights

/-!
# Counting just the part of a boundary inside a test region

Suppose the load is a single interior lift all along the edge of
the test region. Inside, add one to the load. Outside, keep zero.
This function has no jump at the edge of the region and records
exactly the boundary crossings in its interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

variable {W : Set Pt}

/-- Every point of the interface has a unique lift, an interior one. -/
def Central (π : X → Pt) (S : Set X) (W : Set Pt) : Prop :=
  ∀ a ∈ frontier W, ∃ x ∈ interior S, layer π S a = {x}

theorem Central.no_edge (h : Central π S W) (hs : IsClosed S)
    (hx : x ∈ frontier S) : π x ∉ frontier W := by
  intro he
  obtain ⟨y, hy, hy'⟩ := h _ he
  have hxy : x = y := mem_singleton_iff.mp (hy' ▸
    (show x ∈ layer π S (π x) from ⟨hs.frontier_subset hx, rfl⟩))
  exact hx.2 (hxy.symm ▸ hy)

theorem Central.near (h : Central π S W) (hp : Sheet π) (hs : IsCompact S)
    (ha : a ∈ frontier W) : ∀ᶠ b in 𝓝 a, loadAt π S b = 1 := by
  obtain ⟨x, hx, hx'⟩ := h a ha
  filter_upwards [hp.constant_load hs (show layer π S a ⊆ interior S by
    rw [hx']; exact singleton_subset_iff.mpr hx)] with b hb
  simp [hb, show loadAt π S a = 1 by simp [loadAt, hx']]

open Classical in
/-- Corrected load restricted to the test region. -/
def count (π : X → Pt) (S : Set X) (W : Set Pt) (a : Pt) : Bit :=
  if a ∈ W then 1 + loadAt π S a else 0

omit [MetricSpace X] in
theorem count_final (hw : IsCompact (closure W)) (π : X → Pt) (S : Set X) (a : Pt) :
    ∀ᶠ t in atTop, count π S W (vertical a t) = 0 := by
  obtain ⟨r, hr⟩ := hw.bddAbove_image (continuous_apply (2 : Axis)).continuousOn
  filter_upwards [eventually_gt_atTop r] with t ht
  apply ite_eq_right
  intro he
  exact ht.not_ge (hr ⟨_, subset_closure he, vertical_height ..⟩)

theorem Sheet.count_start (hp : Sheet π) (hs : IsCompact S) (ho : IsOpen W)
    (hw : a ∈ W) (hn : a ∉ π '' S) :
    ∀ᶠ t in 𝓝 (a 2), count π S W (vertical a t) = 1 := by
  have hv : Tendsto (vertical a) (𝓝 (a 2)) (𝓝 a) := by
    simpa only [vertical_start] using (continuous_vertical a).tendsto (a 2)
  filter_upwards [hv.eventually (hp.no_load hs hn), hv (ho.mem_nhds hw)] with t ht ht'
  rw [count, ite_eq_left (show vertical a t ∈ W from ht'), ht, add_zero]

theorem Packed.count_jump [Finite ι] (h : Packed π U A V P) (ha : Fresh a)
    (ho : IsOpen W) (hc : Central π (solid π V P) W) (ht : a 2 ≤ t) :
    Jump (fun v ↦ count π (solid π V P) W (vertical a v)) t
      (t ∈ heights π a (frontier (solid π V P) ∩ π ⁻¹' W)) := by
  have hv := (continuous_vertical a).continuousAt (x := t)
  by_cases hw : vertical a t ∈ W
  · have he : t ∈ heights π a (frontier (solid π V P) ∩ π ⁻¹' W) ↔
        t ∈ heights π a (frontier (solid π V P)) := by
      rw [mem_heights ht, mem_heights ht]
      exact ⟨fun ⟨x, hx, he⟩ ↦ ⟨x, hx.1, he⟩,
        fun ⟨x, hx, he⟩ ↦ ⟨x, ⟨hx, show π x ∈ W by rwa [he]⟩, he⟩⟩
    rw [he]
    apply ((h.load_jump ha ht).add 1).congr
    filter_upwards [hv.preimage_mem_nhds (ho.mem_nhds hw)] with v hv'
    exact ite_eq_left hv'
  refine Jump.flat (b := 0) ?_ ?_
  · by_cases hh : vertical a t ∈ closure W
    · have hh' : vertical a t ∈ frontier W := ⟨hh, fun he ↦ hw (interior_subset he)⟩
      filter_upwards [hv.eventually (hc.near h.sheet h.compact hh')] with v hv'
      simp only [count, hv', bit_double, ite_self]
    filter_upwards [hv.preimage_mem_nhds (isClosed_closure.isOpen_compl.mem_nhds hh)]
      with v hv'
    exact ite_eq_right fun he ↦ hv' (subset_closure he)
  rw [mem_heights ht]
  exact fun ⟨x, hx, he⟩ ↦ hw (he ▸ (show π x ∈ W from hx.2))

end TopologyByExample.FixedPointIndex.Cubical
