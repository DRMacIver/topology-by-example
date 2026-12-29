/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Ends
public import TopologyByExample.Theorems.FixedPointCancellation.Three.Source
public import TopologyByExample.Theorems.DirectionalCancellation.Remove

/-!
# Cancelling the ends of an invariant segment after changing the source

Choose a small closed ball in the expanding germ for a transverse change.
The alteration can affect a fixed germ only at the source, which is
itself removed in the next step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {f : X ≃ₜ X} {O : Set X}

private theorem post_source {K : Set X} {x y : X} {J : Isotopy X}
    (h : Removable (f.trans (J.map 1)) O x y) (hJ : J ∈ Isotopy.supportedIn K)
    (hc : IsClosed K) (hs : K ⊆ O)
    (hf : ∀ z ∈ K, f z = z → z = x) (hg : ∀ z ∈ K, J.map 1 (f z) = z → z = x) :
    Removable f O x y := by
  obtain ⟨F, hF, he, ha⟩ := h
  have hj : J ∈ Isotopy.supportedIn O := fun t z hz ↦ hJ t z fun h ↦ hz (hs h)
  refine ⟨J.trans F, Isotopy.trans_mem_supportedIn hj hF, fun z ↦ (he z).trans ?_, ?_⟩
  · constructor
    · rintro ⟨hz, hx, hy⟩
      have hn : z ∉ K := fun h ↦ hx (hg z h hz)
      exact ⟨(J.map 1).injective (hz.trans (hJ 1 z hn).symm), hx, hy⟩
    rintro ⟨hz, hx, hy⟩
    exact ⟨(congrArg (J.map 1) hz).trans (hJ 1 z fun h ↦ hx (hf z h hz)), hx, hy⟩
  intro z hz hx hy
  have hn : z ∉ K := fun h ↦ hx (hf z h hz)
  have h' := (congrArg (J.map 1) hz).trans (hJ 1 z hn)
  filter_upwards [hc.isOpen_compl.mem_nhds hn, ha z h' hx hy] with u hu hu'
  exact (congrArg (F.map 1) (hJ 1 u hu)).trans hu'

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TietzeExtension.{0, 0} (ℝ × E)] {e : ℝ × E → X}

/-- An invariant segment can be cancelled if at the source one can
change a transverse doubling germ to a halving germ. -/
theorem remove_axis_of_installs
    (h : Installs ((2 : ℝ) • (LinearMap.id : E →ₗ[ℝ] E)) ((1 / 2 : ℝ) • LinearMap.id))
    (he : IsOpenEmbedding e) (ho : IsOpen O)
    (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O)
    (hmove : ∀ s ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1,
      f (e (s, 0)) = e (u, 0) ∧ (s ∈ Ioo (0 : ℝ) 1 → s < u))
    (h₀ : ∀ᶠ p in 𝓝 (0 : ℝ × E), f (e p) = e ((2 : ℝ) • p))
    (h₁ : ∀ᶠ p in 𝓝 ((1, 0) : ℝ × E),
      f (e p) = e ((1, 0) + (1 / 2 : ℝ) • (p - (1, 0)))) :
    Removable f O (e (0, 0)) (e (1, 0)) := by
  have hO : ∀ᶠ p in 𝓝 (0 : ℝ × E), e p ∈ O :=
    (ho.preimage he.continuous).mem_nhds (ha 0 (left_mem_Icc.mpr zero_le_one))
  obtain ⟨r, hr, hball⟩ := nhds_basis_closedBall.mem_iff.mp (h₀.and hO)
  obtain ⟨H, hh, haxis, hf, hs⟩ := source_saddle hr h
  obtain ⟨J, hj, heq⟩ := extend_compact_isotopy he (isCompact_closedBall _ _) hh
  let K := e '' closedBall 0 r
  have hc : IsClosed K := ((isCompact_closedBall _ _).image he.continuous).isClosed
  have hfix : ∀ z ∈ K, f z = z → z = e (0, 0) := by
    rintro _ ⟨p, hp, rfl⟩ hz
    have he' := he.injective ((hball hp).1.symm.trans hz)
    rw [two_smul, add_eq_right] at he'
    exact congrArg e he'
  have hout : ∀ᶠ p in 𝓝 ((1, 0) : ℝ × E), f (e p) ∉ K := by
    apply (hc.isOpen_compl.preimage (f.continuous.comp he.continuous)).mem_nhds
    have h₁' : f (e (1, 0)) = e (1, 0) := by simpa using h₁.self_of_nhds
    change f (e (1, 0)) ∉ K
    rw [h₁']
    intro hz
    exact one_ne_zero (congrArg Prod.fst (he.injective (hfix _ hz h₁')))
  have hforward : DirectionalCancellation.Forward (f.trans (J.map 1)) e := by
    refine forward_of_saddle he (fun s hs ↦ ?_) ?_ ?_
    · obtain ⟨u, hu, hfu, hlt⟩ := hmove _ hs
      refine ⟨u, hu, ?_, hlt⟩
      rw [Homeomorph.trans_apply, hfu, heq, haxis]
    · filter_upwards [h₀, hs] with p hp hp'
      rw [Homeomorph.trans_apply, hp, heq, hp']
    filter_upwards [hout, h₁] with p hp hp'
    rw [Homeomorph.trans_apply, hj 1 _ hp, hp']
  refine post_source (hforward.removable he ho ha) hj hc ?_ hfix ?_
  · exact image_subset_iff.mpr fun p hp ↦ (hball hp).2
  rintro _ ⟨p, hp, rfl⟩ hz
  rw [(hball hp).1, heq] at hz
  exact congrArg e (hf p (he.injective hz))

end TopologyByExample.FixedPointIndex.Cancellation.Three
