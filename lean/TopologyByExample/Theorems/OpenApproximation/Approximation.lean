/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.Motions
import Mathlib.Topology.Sequences

/-!
# Uniform approximation estimates for motions

Finite tests furnish uniform graph approximations. A compact continuous relation which
is constant on quotient fibres has uniform Hausdorff variation in quotient coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

variable {X : Type} [MetricSpace X]
variable {Y : Type} [MetricSpace Y] {G : Changes X} {A B : Set X}

/-- The graph of a motion postcomposed with a given homeomorphism. -/
def Motion.post (D : Motion G B) (f : X ≃ₜ X) (hf : MapsTo f B A) : Family A B where
  value x := f '' D.value x
  closed := by
    convert D.closed.preimage (continuous_fst.prodMk (f.symm.continuous.comp continuous_snd))
      using 1
    ext p
    simp only [mem_preimage, mem_ofPred, comp_apply, and_congr_right_iff]
    intro _
    constructor
    · rintro ⟨z, hz, he⟩
      rw [← he, f.symm_apply_apply]
      exact hz
    · exact fun h ↦ ⟨_, h, f.apply_symm_apply _⟩
  lower := by
    rintro x hx U hu ⟨_, ⟨y, hy, rfl⟩, hv⟩
    obtain ⟨V, hV, hxV, hv'⟩ :=
      D.lower x hx (f ⁻¹' U) (hu.preimage f.continuous) ⟨y, hy, hv⟩
    refine ⟨V, hV, hxV, ?_⟩
    intro z hz hzb
    obtain ⟨w, hw, hw'⟩ := hv' z hz hzb
    exact ⟨_, mem_image_of_mem _ hw, hw'⟩
  subset x hx := image_subset_iff.mpr fun _ hy ↦ hf (D.subset _ hx hy)
  nonempty x hx := (D.nonempty x hx).image _

/-- The finite test gives arbitrary uniform density of a permitted homeomorphism in the
graph, measured after the given postcomposition. -/
theorem Motion.approximate (D : Motion G B) (hb : IsCompact B)
    (f : X ≃ₜ X) (hf : MapsTo f B A) (ha : IsCompact A) {ε : ℝ} (hε : 0 < ε) :
    ∃ h : X ≃ₜ X, G.accepts h ∧ (∀ x, x ∉ interior B → h x = x) ∧
      (∀ x ∈ B, h x ∈ D.value x) ∧
      ∀ x ∈ B, ∀ y ∈ (D.post f hf).value x,
        ∃ z ∈ B, dist x z < ε ∧ dist y (f (h z)) < ε := by
  let S := {p : X × X | p.1 ∈ B ∧ p.2 ∈ (D.post f hf).value p.1}
  have hs : IsCompact S := (D.post f hf).compact_graph ha hb
  let W (p : S) := Metric.ball p.val.1 (ε / 2) ×ˢ Metric.ball p.val.2 (ε / 2)
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover W
    (fun _ ↦ Metric.isOpen_ball.prod Metric.isOpen_ball) fun p hp ↦ mem_iUnion.mpr
    ⟨⟨p, hp⟩, Metric.mem_ball_self (half_pos hε), Metric.mem_ball_self (half_pos hε)⟩
  let U (p : t) := Metric.ball p.val.val.1 (ε / 2)
  let V (p : t) := f ⁻¹' Metric.ball p.val.val.2 (ε / 2)
  have hw (p : t) : D.Hits (U p) (V p) := by
    obtain ⟨z, hz, he⟩ := p.val.property.2
    refine ⟨_, p.val.property.1, Metric.mem_ball_self (half_pos hε), z, hz, ?_⟩
    exact mem_preimage.mpr (by rw [he]; exact Metric.mem_ball_self (half_pos hε))
  obtain ⟨h, hh, hi, hr, hw'⟩ := D.approx U V (fun _ ↦ Metric.isOpen_ball)
    (fun _ ↦ Metric.isOpen_ball.preimage f.continuous) hw
  refine ⟨h, hh, hi, hr, ?_⟩
  intro x hx y hy
  obtain ⟨p, hp, hxy⟩ := mem_iUnion₂.mp (ht (show (x, y) ∈ S from ⟨hx, hy⟩))
  obtain ⟨z, hz, hzx, hzy⟩ := hw' ⟨p, hp⟩
  have bound {a b c : X} (ha : a ∈ Metric.ball c (ε / 2))
      (hb : b ∈ Metric.ball c (ε / 2)) : dist a b < ε :=
    (dist_triangle a c b).trans_lt ((add_lt_add (Metric.mem_ball.mp ha)
      ((dist_comm _ _).trans_lt (Metric.mem_ball.mp hb))).trans_eq (add_halves ε))
  exact ⟨z, hz, bound hxy.1 hzx, bound hxy.2 hzy⟩

/-- A continuous compact family varies uniformly with a quotient parameter, provided
that equal quotient parameters give equal values. -/
theorem Family.uniform (D : Family A B) (ha : IsCompact A) (hb : IsCompact B)
    (q : X → Y) (hq : ContinuousOn q B)
    (hs : ∀ x ∈ B, ∀ y ∈ B, q x = q y → D.value x = D.value y)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ B, ∀ y ∈ B, dist (q x) (q y) ≤ δ →
      ∀ a ∈ D.value x, ∃ b ∈ D.value y, dist a b < ε := by
  by_contra! hn
  choose x hx y hy hd z hz hfar using fun n ↦ hn (scale n) (scale_pos n)
  let p (n : ℕ) := ((x n, z n), y n)
  obtain ⟨⟨⟨a, b⟩, c⟩, ⟨⟨ha', hb'⟩, hc'⟩, φ, hφ, ht⟩ :=
    ((D.compact_graph ha hb).prod hb).tendsto_subseq
      (x := p) (fun n ↦ ⟨⟨hx n, hz n⟩, hy n⟩)
  have h₁ : Tendsto (x ∘ φ) atTop (𝓝[B] a) :=
    tendsto_nhdsWithin_iff.mpr ⟨ht.fst_nhds.fst_nhds, .of_forall fun _ ↦ hx _⟩
  have h₂ : Tendsto (y ∘ φ) atTop (𝓝[B] c) :=
    tendsto_nhdsWithin_iff.mpr ⟨ht.snd_nhds, .of_forall fun _ ↦ hy _⟩
  have h₃ : Tendsto (z ∘ φ) atTop (𝓝 b) := ht.fst_nhds.snd_nhds
  have ht' := ((hq _ ha').tendsto.comp h₁).dist ((hq _ hc').tendsto.comp h₂)
  have he : q a = q c := dist_le_zero.mp (le_of_tendsto_of_tendsto ht'
    (scale_zero.comp hφ.tendsto_atTop) (.of_forall fun n ↦ hd (φ n)))
  have hbc : b ∈ D.value c := hs a ha' c hc' he ▸ hb'
  obtain ⟨V, hv, hcV, hm⟩ := D.lower c hc' _ Metric.isOpen_ball
    ⟨b, hbc, Metric.mem_ball_self (half_pos hε)⟩
  have hV : ∀ᶠ n in atTop, y (φ n) ∈ V := h₂.mono_right nhdsWithin_le_nhds (hv.mem_nhds hcV)
  have hU : ∀ᶠ n in atTop, z (φ n) ∈ Metric.ball b (ε / 2) :=
    h₃ (Metric.ball_mem_nhds _ (half_pos hε))
  obtain ⟨n, hy', hz'⟩ := (hV.and hU).exists
  obtain ⟨w, hw, hw'⟩ := hm _ hy' (hy (φ n))
  exact (hfar (φ n) w hw).not_gt ((dist_triangle _ b _).trans_lt
    ((add_lt_add (Metric.mem_ball.mp hz')
      ((dist_comm _ _).trans_lt (Metric.mem_ball.mp hw'))).trans_eq (add_halves ε)))

end TopologyByExample.OpenApproximation
