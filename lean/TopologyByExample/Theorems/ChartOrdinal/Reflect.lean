/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Uniform
public import TopologyByExample.Theorems.ChartWGroup.Reflection

/-!
# Convergence below a closed cofinal set of cuts in W-groups

A continuous image in a topological W-group has small differences
off countable sets. The point game then reflects this control to
initial segments. Every cluster point at such a cut is a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open Order
open scoped Uniformity

variable {X Y L : Type*} [TopologicalSpace X] [T1Space X]
  [TopologicalSpace Y] [ConditionallyCompleteLinearOrder L]
  [TopologicalSpace L] [OrderTopology L] [NoMaxOrder L]

private theorem differences {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (h : ClosedIntersection X) {f : X → G}
    (hf : Continuous f) {V : Set G} (hv : V ∈ 𝓝 1) :
    ∃ D : Set X, D.Countable ∧ ∀ x ∉ D, ∀ y ∉ D, f y * (f x)⁻¹ ∈ V := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have hV : (fun p : G × G ↦ p.2 * p.1⁻¹) ⁻¹' V ∈ 𝓤 G :=
    preimage_mem_comap hv
  exact h.uniform hf hV

/-- On a closed cofinal set of cuts, an injectively indexed net
converges to each of its left cluster points after applying any fixed
continuous map into a subspace of a W-group. -/
theorem ClosedIntersection.reflect (h : ClosedIntersection X)
    (bound : ∀ S : Set L, S.Countable → BddAbove S)
    (small : ∀ b : L, (Iio b).Countable)
    {a : L → X} (ha : Injective a) [e : EmbedsInWGroup Y]
    {f : X → Y} (hf : Continuous f) :
    ∃ C : Set L, IsClosed C ∧ IsCofinal C ∧ ∀ c ∈ C, ∀ p : X,
      (∀ b < c, p ∈ closure (a '' Ioo b c)) →
      ∀ U ∈ 𝓝 (f p), ∃ b < c, ∀ z ∈ Ioo b c, f (a z) ∈ U := by
  obtain ⟨G,τ,g,w,i,hi⟩ := e.out
  obtain ⟨_,_⟩ := g.out
  let d (z : L × L) := i (f (a z.2)) * (i (f (a z.1)))⁻¹
  let lo (z : L × L) := min z.1 z.2
  let upper (z : L × L) := max z.1 z.2
  have hs (b) : {z | upper z < b}.Countable := by
    refine ((small b).prod (small b)).mono ?_
    exact fun _ hz ↦ max_lt_iff.mp hz
  have ht (V : Set G) (hv : V ∈ 𝓝 1) : ∃ b, ∀ z, b ≤ lo z → d z ∈ V := by
    obtain ⟨D,hD,hV⟩ := differences h (hi.continuous.comp hf) hv
    obtain ⟨b,hb⟩ := bound _ (hD.preimage ha)
    obtain ⟨s,hs⟩ := exists_gt b
    refine ⟨s, fun z hz ↦ ?_⟩
    obtain ⟨hz,hz'⟩ := le_min_iff.mp hz
    exact hV _ (fun h ↦ hs.not_ge (hz.trans (hb h))) _
      (fun h ↦ hs.not_ge (hz'.trans (hb h)))
  obtain ⟨C,hc,hu,he⟩ := ChartWGroup.reflect_limit bound lo upper hs d 1 ht
  refine ⟨C, hc, hu, fun c hC p hp U hU ↦ ?_⟩
  rw [hi.isInducing.nhds_eq_comap] at hU
  obtain ⟨A,ha,hsub⟩ := mem_comap.mp hU
  have hA : (fun q : G × G ↦ q.1 * q.2) ⁻¹' A ∈ 𝓝 (1,i (f p)) :=
    continuous_mul.continuousAt.preimage_mem_nhds (by simpa using ha)
  obtain ⟨W,hw,B,hb,hWB⟩ := mem_nhds_prod_iff.mp hA
  obtain ⟨b,hb',hd⟩ := he c hC W hw
  obtain ⟨_,hx,⟨x,hx',rfl⟩⟩ := mem_closure_iff_nhds.mp (hp b hb') _
    ((hi.continuous.comp hf).continuousAt.preimage_mem_nhds hb)
  refine ⟨b,hb', fun z hz ↦ hsub ?_⟩
  have hdz := hd (x,z) (le_min hx'.1.le hz.1.le) (max_lt hx'.2 hz.2)
  have hmem : i (f (a z)) * (i (f (a x)))⁻¹ * i (f (a x)) ∈ A :=
    hWB (show (d (x,z), i (f (a x))) ∈ W ×ˢ B from ⟨hdz,hx⟩)
  rwa [inv_mul_cancel_right] at hmem

end TopologyByExample.ChartOrdinal
