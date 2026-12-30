/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartWGroup.Strip

/-!
# Equal-height pairs at a long cut in a W-group

In a topological group the quotient of two points detects when
they are close, independently of their position. A winning point
strategy therefore controls pairs throughout a strip near a closed
cofinal set of cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open TopologicalSpace

/-- The pair can be approximated by pairs at equal height,
with both horizontal coordinates tending to the cut from below. -/
def Paired {L T X : Type*} [LinearOrder L] [TopologicalSpace X]
    (f : L × T → X) (c : L) (p q : X) : Prop :=
  ∀ b < c, ∀ U ∈ 𝓝 p, ∀ V ∈ 𝓝 q,
    ∃ x ∈ Ioo b c, ∃ z ∈ Ioo b c, ∃ t, f (x, t) ∈ U ∧ f (z, t) ∈ V

open Order

variable {L : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
  [OrderTopology L] [NoMaxOrder L]
  (bound : ∀ S : Set L, S.Countable → BddAbove S)

variable [Nonempty L] {T X : Type*} [TopologicalSpace T] [SeparableSpace T]
  [TopologicalSpace X] [T2Space X]

private theorem separate {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {e : X → G} (he : IsEmbedding e) {p q : X} (hne : p ≠ q) :
    ∃ W ∈ 𝓝 (1 : G), ∃ U ∈ 𝓝 p, ∃ V ∈ 𝓝 q, ∀ x ∈ U, ∀ y ∈ V, e x / e y ∉ W := by
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation hne
  obtain ⟨A, ha, heq⟩ := he.isInducing.isOpen_iff.mp hv
  have hq' : e q ∈ A := heq.symm.subset hq
  have hm : (1, e q) ∈ (fun z : G × G ↦ z.1 * z.2) ⁻¹' A := by
    simpa only [mem_preimage, one_mul] using hq'
  obtain ⟨W, hw, B, hb, hs⟩ := mem_nhds_prod_iff.mp
    ((ha.preimage continuous_mul).mem_nhds hm)
  refine ⟨W, hw, U, hu.mem_nhds hp, e ⁻¹' B, he.continuous.continuousAt.preimage_mem_nhds hb,
    fun x hx y hy hz ↦ ?_⟩
  have hmem : e x / e y * e y ∈ A := hs (show (e x / e y, e y) ∈ W ×ˢ B from ⟨hz, hy⟩)
  rw [div_mul_cancel] at hmem
  exact disjoint_left.mp hd hx (heq.subset hmem)

include bound

/-- For a map to a Hausdorff subspace of a W-group, paired points
must coincide at every cut in a closed cofinal set. -/
theorem paired_unique {D : Set L} (dense : Dense D)
    (small : ∀ b, (D ∩ Iio b).Countable) [h : EmbedsInWGroup X]
    {f : L × T → X} (hf : Continuous f) :
    ∃ C : Set L, IsClosed C ∧ IsCofinal C ∧
      ∀ c ∈ C, ∀ p q, Paired f c p q → p = q := by
  obtain ⟨G, τ, g, w, e, he⟩ := h.out
  obtain ⟨_, _⟩ := g.out
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  let d (z : L × L × T) := e (f (z.1, z.2.2)) / e (f z.2)
  have hcont := he.continuous.comp hf
  have hd : Continuous d :=
    (hcont.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))).div'
      (hcont.comp continuous_snd)
  obtain ⟨C, hc, hu, ht⟩ := reflect_diagonal bound dense small hd (1 : G)
    (fun _ _ ↦ div_self' _)
  refine ⟨C, hc, hu, fun c hC p q hpq ↦ ?_⟩
  by_contra hn
  obtain ⟨W, hw, U, hU, V, hV, hs⟩ := separate he hn
  obtain ⟨b, hb, h⟩ := ht c hC W hw
  obtain ⟨x, hx, y, hy, t, hx', hy'⟩ := hpq b hb U hU V hV
  exact hs _ hx' _ hy' (h x hx y hy t)

end TopologyByExample.ChartWGroup
