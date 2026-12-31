/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Control
public import TopologyByExample.Theorems.Banach.Shrinking.Bing

/-!
# Bing's criterion on compact metric spaces

Compactness allows one to shrink point inverses instead of inverse images
of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology Filter

namespace TopologyByExample.ConeSquare

open Banach Banach.Shrinking

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] [CompactSpace X] [CompactSpace Y]

/-- On a compact metric space a neighbourhood of the diagonal contains
a uniform distance bound. -/
theorem diagonal_radius {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ δ > 0, ∀ x y : X, dist x y < δ → (x, y) ∈ U := by
  by_cases h : Uᶜ.Nonempty
  · obtain ⟨z, hz, hmin⟩ := ho.isClosed_compl.isCompact.exists_isMinOn h
      (continuous_fst.dist continuous_snd).continuousOn
    have hne : z.1 ≠ z.2 := by
      intro he
      apply hz
      exact (Prod.ext rfl he.symm : z = (z.1, z.1)) ▸ hd _
    refine ⟨dist z.1 z.2, dist_pos.mpr hne, fun x y hxy ↦ ?_⟩
    exact by_contra fun h' ↦ hxy.not_ge (hmin (show (x, y) ∈ Uᶜ from h'))
  · exact ⟨1, zero_lt_one, fun x y _ ↦ by_contra fun h' ↦ h ⟨(x, y), h'⟩⟩

/-- Arbitrarily small point inverses and arbitrarily little motion downstairs
suffice for approximation by homeomorphisms. -/
theorem SmallFibres.near {p : X → Y} (h : SmallFibres p)
    (hp : Continuous p) (hs : Surjective p) : IsNearHomeomorphism p := by
  suffices CanShrink p from this.isNearHomeomorphism hp hs.denseRange
  intro U ho hd V hv he
  obtain ⟨ε, hε, hu⟩ := diagonal_radius ho hd
  obtain ⟨δ, hδ, hw⟩ := diagonal_radius hv he
  obtain ⟨e, hm, hf⟩ := h _ (lt_min hε hδ)
  refine ⟨e, fun _ _ hi ↦ ⟨e, fun x ↦ hi _⟩, fun x ↦ hu _ _
    ((dist_comm _ _).trans_lt ((hm x).trans_le (min_le_left _ _))), fun y ↦ ?_⟩
  let D := (Prod.map e e) ⁻¹' Vᶜ
  have hc : IsClosed D := hv.isClosed_compl.preimage (e.continuous.prodMap e.continuous)
  have hbad := (hp.prodMap hp).isClosedMap D hc
  have hmiss : (y, y) ∉ Prod.map p p '' D := by
    rintro ⟨⟨x, z⟩, hz, h'⟩
    have eq : p x = p z := (congrArg Prod.fst h').trans (congrArg Prod.snd h').symm
    exact hz (hw _ _ ((hf x z eq).trans_le (min_le_right _ _)))
  obtain ⟨S, hS, T, hT, hST⟩ := mem_nhds_prod_iff.mp
    (hbad.isOpen_compl.mem_nhds hmiss)
  refine ⟨S ∩ T, inter_mem hS hT, fun x z hx hz ↦ ?_⟩
  exact by_contra fun h' ↦ hST (show (p x, p z) ∈ S ×ˢ T from ⟨hx.1, hz.2⟩)
    ⟨(x, z), h', rfl⟩

/-- Shrinking a compact metric quotient identifies the two spaces. -/
theorem SmallFibres.homeomorphic {p : X → Y} (h : SmallFibres p)
    (hp : Continuous p) (hs : Surjective p) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨e, -⟩ := h.near hp hs univ isOpen_univ fun _ ↦ mem_univ _
  exact ⟨e⟩

end TopologyByExample.ConeSquare
