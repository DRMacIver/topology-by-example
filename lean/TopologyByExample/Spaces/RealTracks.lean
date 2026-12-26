/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealTracksBasic
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.CompactHausdorffClasses
import Mathlib.Topology.Order.DenselyOrdered

/-!
# Separation and connectedness of real tracks

The roots reflect closed partitions and zero sets to the real line.
A track through a vertex suffices to test the closure there of a cozero set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.RealTracks

open Space ZeroSets

/-- A partition into closed sets induces such a partition of the line. -/
theorem sigmaConnected : RadialMore.SigmaConnected Space := by
  have h : RadialMore.SigmaConnected ℝ := RadialMore.path
  constructor
  intro g hg x y
  have he := factor hg
  have ht (n : ℕ) : IsClosed {z | g (root z) = n} :=
    closed_trace (hg n) fun z ↦ by
      change g z = n ↔ g (root (value z)) = n
      rw [he z]
  exact (he x).trans ((h.out (g ∘ root) ht _ _).trans (he y).symm)

/-- The labels of the roots give an unbounded continuous function. -/
theorem not_pseudocompact : ¬ PseudocompactSpace Space := by
  intro h
  obtain ⟨M, hm⟩ :=
    (h.bddAbove_and_bddBelow_range ⟨value, continuous_value⟩).1
  exact (lt_add_one M).not_ge (hm ⟨root (M + 1), rfl⟩)

private theorem vertex_closure (f : C(Space, ℝ)) {t : Track} {b : Branch}
    (h : vertex t b ∈ closure {z | f z ≠ 0}) :
    b ∈ closure {y | f (vertex t y) ≠ 0} := by
  refine mem_closure_iff.mpr fun V ho hb ↦ ?_
  obtain ⟨z, hz, hf⟩ := mem_closure_iff.mp h _ (isOpen_patch t ho) (.inl (mem_image_of_mem _ hb))
  rcases hz with ⟨c, hc, rfl⟩ | ⟨c, hc, rfl⟩
  · exact ⟨c, hc, hf⟩
  have he := factor (g := f) (fun _ ↦ isClosed_singleton.preimage f.continuous) (vertex t c)
  exact ⟨c, hc, fun hzero ↦ hf (he.symm.trans hzero)⟩

/-- Closures of disjoint cozero sets are disjoint. -/
theorem fSpace : FSpace Space := by
  refine ⟨fun f g hd ↦ disjoint_left.mpr fun {z} hf hg ↦ ?_⟩
  cases z with
  | root x =>
    obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp hf _ (isOpen_root x) rfl
    obtain ⟨_, rfl, hy⟩ := mem_closure_iff.mp hg _ (isOpen_root x) rfl
    exact disjoint_left.mp hd hx hy
  | vertex t b =>
    have : ExtremallyDisconnected Branch := SingleUltrafilter.extremallyDisconnected
    have h : FSpace Branch := CompactHausdorff.extremallyDisconnected_fSpace
    let j : C(Branch, Space) := ⟨vertex t, continuous_vertex t⟩
    have h' := h.out (f.comp j) (g.comp j) (hd.preimage j)
    exact disjoint_left.mp h' (vertex_closure f hf) (vertex_closure g hg)

private theorem closed_roots {S : Set Space} (hs : IsZeroSet S) : IsClosed (root ⁻¹' S) := by
  obtain ⟨f, hf, rfl⟩ := hs
  obtain ⟨g, hg, rfl⟩ := (functions f).mp hf
  exact isClosed_singleton.preimage hg

/-- The two sides of zero cannot be enlarged to disjoint zero sets. -/
theorem not_zeroSetFSpace : ¬ ZeroSetFSpace Space := by
  intro h
  let U := {z | value z < 0}
  let V := {z | 0 < value z}
  have hu : IsCozero U := by
    refine ⟨fun z ↦ max (-value z) 0, continuous_value.neg.max continuous_const, ?_⟩
    ext z
    simp [U]
  have hv : IsCozero V := by
    refine ⟨fun z ↦ max (value z) 0, continuous_value.max continuous_const, ?_⟩
    ext z
    simp [V]
  obtain ⟨A, B, ha, hb, hs, ht, hd⟩ :=
    h.out U V hu hv (disjoint_left.mpr fun {z} hl hr ↦ lt_asymm (show value z < 0 from hl) hr)
  have hl : Iio (0 : ℝ) ⊆ root ⁻¹' A := fun _ hz ↦ hs hz
  have hr : Ioi (0 : ℝ) ⊆ root ⁻¹' B := fun _ hz ↦ ht hz
  exact disjoint_left.mp hd
    (closure_minimal hl (closed_roots ha) (show (0 : ℝ) ∈ closure (Iio 0) by simp))
    (closure_minimal hr (closed_roots hb) (show (0 : ℝ) ∈ closure (Ioi 0) by simp))

end TopologyByExample.RealTracks
