/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierLift
public import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.UrysohnsLemma

/-!
# A separation criterion for boundary values

Suppose a closed map from the closure of a domain in a proper metric
space parametrises the complement of a closed planar set bijectively on
the domain, and takes its boundary into the closed set. If deleting a
point leaves the closed set preconnected, deleting the whole fibre
leaves the parametrising boundary preconnected, provided it is bounded.

For the proof, a separation of the punctured boundary would give a
continuous real function on the punctured closure, supported inside a
bounded region and taking values zero and one full turn on the two
sides. Its circle exponential descends to the punctured plane by
assigning one on the omitted set. A global lift would have to take
equal values on both sides, which is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Real Set Topology

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] [ProperSpace X] {D S B : Set X}

/-- Urysohn separation on a subspace with the separating function zero
outside a compact set in the ambient space. -/
theorem exists_compactly_supported_separator_of_closed_cover
    (hb : IsClosed B) (hk : IsBounded B) {C E : Set X} (hc : IsClosed C) (he : IsClosed E)
    (hsub : B ∩ S ⊆ C ∪ E) (hdis : B ∩ S ∩ (C ∩ E) = ∅)
    {x y : X} (hx : x ∈ B ∩ S) (hxc : x ∈ C) (hy : y ∈ B ∩ S) (hye : y ∈ E) :
    ∃ v : X → ℝ, ContinuousOn v S ∧ (∃ A, IsCompact A ∧ EqOn v 0 Aᶜ) ∧
      (∀ z ∈ B ∩ S, Circle.exp (v z) = 1) ∧ v x ≠ v y := by
  classical
  obtain ⟨r, hr⟩ := hk.subset_ball x
  let i : S → X := Subtype.val
  have hi : Continuous i := continuous_subtypeVal
  have hd : Disjoint (i ⁻¹' (C ∪ (ball x r)ᶜ)) (i ⁻¹' (B ∩ E)) := by
    rw [disjoint_left]
    intro z hzc hze
    rcases hzc with hzc | hzc
    · exact eq_empty_iff_forall_notMem.mp hdis (i z) ⟨⟨hze.1, z.property⟩, hzc, hze.2⟩
    · exact hzc (hr hze.1)
  obtain ⟨u, hu, hw, -⟩ := exists_continuous_zero_one_of_isClosed
    ((hc.union isOpen_ball.isClosed_compl).preimage hi) ((hb.inter he).preimage hi) hd
  let v (z : X) := if h : z ∈ S then 2 * π * u ⟨z, h⟩ else 0
  have h0 {z : X} (hz : z ∈ S) (h : z ∈ C ∪ (ball x r)ᶜ) : v z = 0 := by
    have heq : u ⟨z, hz⟩ = 0 := hu (x := ⟨z, hz⟩) h
    simp [v, hz, heq]
  have h1 {z : X} (hz : z ∈ B ∩ S) (h : z ∈ E) : v z = 2 * π := by
    have heq : u ⟨z, hz.2⟩ = 1 := hw (x := ⟨z, hz.2⟩) ⟨hz.1, h⟩
    simp [v, hz.2, heq]
  refine ⟨v, ?_, ⟨closedBall x r, isCompact_closedBall _ _, ?_⟩, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    exact ((continuous_const (y := 2 * π)).mul u.continuous).congr
      (fun z ↦ by simp [Set.domRestrict, v, z.property])
  · intro z hz
    by_cases h : z ∈ S
    · exact h0 h (Or.inr fun h' ↦ hz (ball_subset_closedBall h'))
    · simp [v, h]
  · intro z hz
    rcases hsub hz with h | h
    · rw [h0 hz.2 (Or.inl h), Circle.exp_zero]
    · rw [h1 hz h, Circle.exp_two_pi]
  · rw [h0 hx.2 (Or.inl hxc), h1 hy hye]
    exact (mul_pos two_pos pi_pos).ne

variable {F : X → ℂ} {K : Set ℂ} {p : ℂ}

/-- Deleting a subset of the omitted set with the circle lifting property
at infinity preserves the following implication. If the images of two
remaining boundary points are in one component, no relatively clopen
partition of the remaining boundary separates the points. -/
theorem inter_nonempty_of_mem_connectedComponentIn_boundary_image_of_lifts
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    {H : Set ℂ} (hHK : H ⊆ K) (hlift : HasCircleLiftsAtInfinity H)
    {C E : Set X} (hc : IsClosed C) (he' : IsClosed E)
    (hsub : frontier D \ F ⁻¹' H ⊆ C ∪ E)
    {x y : X} (hx : x ∈ frontier D \ F ⁻¹' H) (hxc : x ∈ C)
    (hy : y ∈ frontier D \ F ⁻¹' H) (hye : y ∈ E)
    (hconn : F y ∈ connectedComponentIn (K \ H) (F x)) :
    ((frontier D \ F ⁻¹' H) ∩ (C ∩ E)).Nonempty := by
  classical
  let S := closure D ∩ F ⁻¹' Hᶜ
  have hdS : D ⊆ S := fun z hz ↦
    ⟨subset_closure hz, fun he ↦ hbij.mapsTo hz (hHK he)⟩
  have hS : IsPreconnected S := hd.subset_closure hdS inter_subset_left
  have he : frontier D \ F ⁻¹' H = frontier D ∩ S :=
    Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.1.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩
  rw [he] at hx hy hsub ⊢
  by_contra hn
  obtain ⟨v, hv, ⟨A, ha, ha0⟩, hexp, hxy⟩ :=
    exists_compactly_supported_separator_of_closed_cover isClosed_frontier hb hc he'
      hsub (not_nonempty_iff_eq_empty.mp hn) hx hxc hy hye
  have : Nonempty X := ⟨x⟩
  let g (z : ℂ) := if z ∈ K then (1 : Circle) else Circle.exp (v (Function.invFunOn F D z))
  have hgK (z : ℂ) (hz : z ∈ K) : g z = 1 := ite_eq_left hz
  have hgf (z : X) (hz : z ∈ S) : g (F z) = Circle.exp (v z) := by
    by_cases h : z ∈ D
    · unfold g
      rw [ite_eq_right (hbij.mapsTo h), hbij.injOn.leftInvOn_invFunOn h]
    · have hfr : z ∈ frontier D := ⟨hz.1, fun hi ↦ h (interior_subset hi)⟩
      exact (hgK _ (hm hfr)).trans (hexp z ⟨hfr, hz⟩).symm
  have hgc : ContinuousOn g Hᶜ :=
    continuousOn_of_closed_image_cover isClosed_closure hk
      (hbij.image_eq.symm.le.trans (image_mono subset_closure)) hproper
      (continuousOn_const.congr (fun z hz ↦ hgK z hz.1))
      ((Circle.exp.continuous.comp_continuousOn hv).congr (fun z hz ↦ hgf z hz))
  have ht : Tendsto g (cobounded ℂ) (𝓝 1) := by
    have hcomp := (ha.inter_right isClosed_closure).image_of_continuousOn
      (hf.mono inter_subset_right)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [isBounded_def.mp hcomp.isBounded] with z hz
    by_cases h : z ∈ K
    · exact (hgK z h).symm
    · obtain ⟨w, hw, rfl⟩ := hbij.surjOn h
      have hwa : w ∉ A := fun hw' ↦ hz ⟨w, ⟨hw', subset_closure hw⟩, rfl⟩
      rw [hgf w (hdS hw), ha0 hwa]
      exact Circle.exp_zero.symm
  obtain ⟨L, hl, heL⟩ := hlift g hgc ht
  have h₁ (z : ℂ) (hz : z ∈ K \ H) : Circle.exp (L z) = 1 :=
    (heL hz.2).trans (hgK _ hz.1)
  have h₂ (z : X) (hz : z ∈ S) : Circle.exp ((L ∘ F) z - v z) = 1 := by
    rw [Circle.exp_sub, Function.comp_apply, show Circle.exp (L (F z)) = g (F z) from heL hz.2,
      hgf z hz, div_self']
  have hT := connectedComponentIn_subset (K \ H) (F x)
  have heq := Circle.isCoveringMap_exp.constOn_of_comp isPreconnected_connectedComponentIn
    (hl.mono (hT.trans (show K \ H ⊆ Hᶜ from fun _ h ↦ h.2)))
    (fun a ha b hb ↦ (h₁ a (hT ha)).trans (h₁ b (hT hb)).symm)
    (mem_connectedComponentIn (show F x ∈ K \ H from ⟨hm hx.1, hx.2.2⟩)) hconn
  have hlF := hl.comp (hf.mono (show S ⊆ closure D from inter_subset_left)) (fun _ h ↦ h.2)
  have hdif := Circle.isCoveringMap_exp.constOn_of_comp hS (hlF.sub hv)
    (fun a ha b hb ↦ (h₂ a ha).trans (h₂ b hb).symm) hx.2 hy.2
  change L (F x) - v x = L (F y) - v y at hdif
  rw [heq] at hdif
  exact hxy (sub_right_injective hdif)

/-- Two boundary points cannot be separated in the punctured boundary
by a relatively clopen partition if their images are in a common
component of the punctured omitted set. -/
theorem inter_nonempty_of_mem_connectedComponentIn_boundary_image
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    (hp : p ∈ K) {C E : Set X} (hc : IsClosed C) (he' : IsClosed E)
    (hsub : frontier D \ F ⁻¹' {p} ⊆ C ∪ E)
    {x y : X} (hx : x ∈ frontier D \ F ⁻¹' {p}) (hxc : x ∈ C)
    (hy : y ∈ frontier D \ F ⁻¹' {p}) (hye : y ∈ E)
    (hconn : F y ∈ connectedComponentIn (K \ {p}) (F x)) :
    ((frontier D \ F ⁻¹' {p}) ∩ (C ∩ E)).Nonempty :=
  inter_nonempty_of_mem_connectedComponentIn_boundary_image_of_lifts hd hb hf hproper hk hbij hm
    (singleton_subset_iff.mpr hp) (hasCircleLiftsAtInfinity_singleton p) hc he' hsub hx hxc hy hye
    hconn

/-- If the omitted set remains preconnected after deleting a point,
the parametrising boundary remains preconnected after deleting the whole
fibre over that point. This is a topological fact about a closed map
which is a bijection in the interior. -/
theorem isPreconnected_frontier_sdiff_preimage_of_isPreconnected_sdiff
    (hd : IsPreconnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : MapsTo F (frontier D) K)
    (hp : p ∈ K) (hkp : IsPreconnected (K \ {p})) :
    IsPreconnected (frontier D \ F ⁻¹' {p}) := by
  rw [isPreconnected_closed_iff]
  rintro C E hc he hsub ⟨x, hx, hxc⟩ ⟨y, hy, hye⟩
  exact inter_nonempty_of_mem_connectedComponentIn_boundary_image hd hb hf hproper hk hbij
    hm hp hc he hsub hx hxc hy hye
    (hkp.subset_connectedComponentIn ⟨hm hx.1, hx.2⟩ Subset.rfl ⟨hm hy.1, hy.2⟩)

end TopologyByExample
