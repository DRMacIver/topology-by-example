/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedCrossingBridge
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedGeneric
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedCrossingInterface

/-!
# Excluding a localized generic color interface

Continuity of the completed row at a generic point gives opposite color bands.
A nearby retained midpoint belongs to both closed colors by its two oriented
approaches, contradicting the continuity of the original coloring there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- Generic coordinates have singleton fibers in every completed row. -/
theorem lower_eq_upper_of_generic {F : Set Ambient} {c : Horizontal}
    (hc : c ∈ d.genericCoordinates F) (n : ℕ) : d.lower n c = d.upper n c := by
  apply d.singleton_fiber
  rintro ⟨k, hk⟩
  exact hc (Or.inl ⟨(n, k), hk⟩)

/-- A lower endpoint is continuous at every point where its band is a singleton. -/
theorem continuousAt_lower_of_eq {n : ℕ} {c : Horizontal}
    (hc : d.lower n c = d.upper n c) : ContinuousAt (d.lower n) c := by
  apply continuousAt_iff_lower_upperSemicontinuousAt.mpr
  refine ⟨d.lower_semicontinuous n c, ?_⟩
  intro y hy
  have hy' : d.upper n c < y := hc ▸ hy
  filter_upwards [d.upper_semicontinuous n c y hy'] with x hx
  exact (d.lower_le_upper n x).trans_lt hx

/-- An internal midpoint above the boundary and away from a finite deletion
survives in the actual punctured seed. -/
theorem internal_port_mem_thin_diff {n k : ℕ} (hn : n ≠ 0) {F : Set Ambient}
    (hupper : d.port (n, k) ∈ d.upperDomain)
    (hF : d.coordinate (n, k) ∉ Prod.fst '' F) : d.port (n, k) ∈ d.thin \ F := by
  refine ⟨Or.inr ⟨⟨d.port_mem_strip _, hupper⟩, ?_⟩, ?_⟩
  · rintro ⟨l, hl⟩
    exact hn (congrArg Prod.fst (d.coordinate_injective hl).symm)
  · intro h
    exact hF ⟨d.port (n, k), h, rfl⟩

/-- A closed color interface localized to one internal row cannot occur at a
generic point when both colors are genuine relative closure points. -/
theorem no_localized_generic_interface {F : Set Ambient} (hF : F.Finite)
    {A B : Set Ambient} (hA : IsClosed A) (hB : IsClosed B)
    (hcover : d.upperDomain ⊆ A ∪ B)
    (havoid : Disjoint (d.thin \ F) (A ∩ B))
    {n : ℕ} (hn : n ≠ 0) {c : Horizontal} (hcG : c ∈ d.genericCoordinates F)
    {t : ℝ} (hrow : (c, t) ∈ d.row n)
    {U : Set Horizontal} (hU : IsOpen U) (hcU : c ∈ U) {α β : ℝ}
    (hαt : α < t) (htβ : t < β) (hupper : U ×ˢ Ioo α β ⊆ d.upperDomain)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p.1 ∈ d.genericCoordinates F →
      p ∈ A ∩ B → p ∈ d.row n)
    (hpA : ((⟨c, hcG⟩, t) : ↥(d.genericCoordinates F) × ℝ) ∈
      closure (d.genericEmbedding F ⁻¹' (A \ B)))
    (hpB : ((⟨c, hcG⟩, t) : ↥(d.genericCoordinates F) × ℝ) ∈
      closure (d.genericEmbedding F ⁻¹' (B \ A))) : False := by
  let G := d.genericCoordinates F
  let emb := d.genericEmbedding F
  let g : G → ℝ := fun x ↦ d.lower n x
  let UG : Set G := Subtype.val ⁻¹' U
  let cg : G := ⟨c, hcG⟩
  have hceq : d.lower n c = t :=
    le_antisymm hrow.1 (by simpa only [d.lower_eq_upper_of_generic hcG n] using hrow.2)
  have hgc : g cg = t := hceq
  have hg : ContinuousAt g cg :=
    (d.continuousAt_lower_of_eq (d.lower_eq_upper_of_generic hcG n)).comp
      continuous_subtypeVal.continuousAt
  obtain ⟨a, hαa, hat⟩ := exists_between hαt
  obtain ⟨b, htb, hbβ⟩ := exists_between htβ
  have hcovG : UG ×ˢ Ioo α β ⊆ emb ⁻¹' A ∪ emb ⁻¹' B :=
    fun p hp ↦ hcover (hupper ⟨hp.1, hp.2⟩)
  have hintG : ∀ p ∈ UG ×ˢ Ioo α β, p ∈ emb ⁻¹' A ∩ emb ⁻¹' B → p.2 = g p.1 := by
    intro p hp h
    have hr := hinterface (emb p) ⟨hp.1, hp.2⟩ p.1.property h
    have hr' : d.lower n p.1.val ≤ p.2 ∧ p.2 ≤ d.upper n p.1.val := hr
    rw [← d.lower_eq_upper_of_generic p.1.property n] at hr'
    exact (le_antisymm hr'.1 hr'.2).symm
  obtain ⟨V, hV, hcV, hVU, hbands⟩ := opposite_bands_of_graph_interface
    (hA.preimage (d.isEmbedding_genericEmbedding F).continuous)
    (hB.preimage (d.isEmbedding_genericEmbedding F).continuous)
    (hU.preimage continuous_subtypeVal) (show cg ∈ UG from hcU) hg hαa
    (hgc ▸ hat) (hgc ▸ htb) hbβ hcovG hintG
    (show (cg, g cg) ∈ closure (emb ⁻¹' A \ emb ⁻¹' B) by simpa [hgc, emb] using hpA)
    (show (cg, g cg) ∈ closure (emb ⁻¹' B \ emb ⁻¹' A) by simpa [hgc, emb] using hpB)
  obtain ⟨W, hW, hWV⟩ := isOpen_induced_iff.mp hV
  have hcW : c ∈ W := by
    change cg ∈ Subtype.val ⁻¹' W
    rw [hWV]
    exact hcV
  let O : Set Horizontal := W ∩ U ∩
    {x | a < d.lower n x} ∩ {x | d.upper n x < b} ∩ (Prod.fst '' F)ᶜ
  have hO : IsOpen O := (((hW.inter hU).inter
    ((d.lower_semicontinuous n).isOpen_preimage a)).inter
    ((d.upper_semicontinuous n).isOpen_preimage b)).inter (hF.image Prod.fst).isClosed.isOpen_compl
  have hcO : c ∈ O := by
    refine ⟨⟨⟨⟨hcW, hcU⟩, ?_⟩, ?_⟩, ?_⟩
    · change a < d.lower n c
      rw [hceq]
      exact hat
    · change d.upper n c < b
      rw [← d.lower_eq_upper_of_generic hcG n, hceq]
      exact htb
    · exact fun h ↦ hcG (Or.inr h)
  obtain ⟨k, hkO⟩ := (d.dense_coordinate n).exists_mem_open hO ⟨c, hcO⟩
  have hkW : d.coordinate (n, k) ∈ W := hkO.1.1.1.1
  have hkm : d.midpoint (n, k) ∈ Ioo a b :=
    ⟨hkO.1.1.2.trans (d.lower_lt_midpoint _), (d.midpoint_lt_upper _).trans hkO.1.2⟩
  have hport : d.port (n, k) ∈ d.thin \ F := d.internal_port_mem_thin_diff hn
    (hupper ⟨hkO.1.1.1.2, hαa.trans hkm.1, hkm.2.trans hbβ⟩) hkO.2
  have hGdense : Dense G := d.dense_genericCoordinates hF.countable
  have hband_transfer {C D : Set Ambient} (hC : IsClosed C) (hD : IsClosed D)
      (hbands : OppositeBands (emb ⁻¹' C) (emb ⁻¹' D) V g a b) :
      d.port (n, k) ∈ C ∩ D := by
    have hVmem (x : Horizontal) (hxG : x ∈ G) (hxW : x ∈ W) : (⟨x, hxG⟩ : G) ∈ V := by
      rw [← hWV]
      exact hxW
    refine ⟨d.port_mem_of_lower_region hGdense hW hkW hC ?_,
      d.port_mem_of_upper_region hGdense hW hkW hD ?_⟩
    · intro x hxG hxW hx
      exact hbands.1 ⟨x, hxG⟩ (hVmem x hxG hxW) _ hkm hx
    · intro x hxG hxW hx
      have hx' : g ⟨x, hxG⟩ < d.midpoint (n, k) :=
        (d.lower_le_upper n x).trans_lt hx
      exact hbands.2 ⟨x, hxG⟩ (hVmem x hxG hxW) _ hkm hx'
  apply disjoint_left.mp havoid hport
  rcases hbands with h | h
  · exact hband_transfer hA hB h
  · exact (hband_transfer hB hA h).symm

end TopologyByExample.Conj5ThinSeed.StripData
